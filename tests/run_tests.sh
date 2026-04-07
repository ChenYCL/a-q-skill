#!/usr/bin/env bash
# tests/run_tests.sh — a-q-skill 测试入口 / test runner (bilingual)
#
# 用法 / Usage:
#   ./tests/run_tests.sh                       # dry-run, lang=zh (default)
#   ./tests/run_tests.sh --dry-run --lang en   # dry-run English
#   ./tests/run_tests.sh --real                # full run, lang=zh
#   ./tests/run_tests.sh --real --lang en      # full run, English
#   ./tests/run_tests.sh --red-lines           # only TC-05/06/07/15, lang=zh
#   ./tests/run_tests.sh --red-lines --lang en # only red-lines, English
#   ./tests/run_tests.sh --both                # full run zh + en (sequential)
#   ./tests/run_tests.sh --case TC-01 TC-02    # specific cases
#
# 环境变量 / Env vars:
#   ANTHROPIC_API_KEY  Anthropic API key (required for non-dry-run)
#   PYTHON             Python interpreter (default python3)

set -euo pipefail

cd "$(dirname "$0")/.."

PYTHON="${PYTHON:-python3}"

# 默认值
LANG_FLAG="zh"
MODE="dry-run"
EXTRA_ARGS=()

# 简单的参数解析（保持 bash 兼容）
while [ $# -gt 0 ]; do
  case "$1" in
    --lang)
      LANG_FLAG="$2"
      shift 2
      ;;
    --lang=*)
      LANG_FLAG="${1#--lang=}"
      shift
      ;;
    --dry-run)
      MODE="dry-run"
      shift
      ;;
    --real)
      MODE="real"
      shift
      ;;
    --red-lines)
      MODE="red-lines"
      shift
      ;;
    --both)
      MODE="both"
      shift
      ;;
    --case)
      MODE="case"
      shift
      while [ $# -gt 0 ] && [[ "$1" != --* ]]; do
        EXTRA_ARGS+=("$1")
        shift
      done
      ;;
    --help|-h)
      cat <<'EOF'
a-q-skill 测试入口 / test runner

用法 / Usage:
  ./tests/run_tests.sh [options]

Options:
  --lang zh|en          测试语言 / test language (default: zh)
  --dry-run             只解析，不调用 API / parse only (default mode)
  --real                真实调用 / live API call
  --red-lines           只跑 4 条红线 / red-line cases only
  --both                顺序跑中英文 / run zh and en sequentially (real)
  --case TC-XX TC-YY    指定 case / specific cases
  --help / -h           显示此帮助 / show this help

环境变量 / Env vars:
  ANTHROPIC_API_KEY     Anthropic API key (required for non-dry-run)
  PYTHON                Python 解释器 (默认 python3)

示例 / Examples:
  ./tests/run_tests.sh                          # zh dry-run
  ./tests/run_tests.sh --lang en                # en dry-run
  ./tests/run_tests.sh --real --lang en         # en full run
  ./tests/run_tests.sh --red-lines --lang zh    # zh red-lines only
  ./tests/run_tests.sh --both                   # both langs full run
EOF
      exit 0
      ;;
    *)
      echo "未知参数 / unknown arg: $1" >&2
      "$0" --help
      exit 2
      ;;
  esac
done

# 校验语言
if [ "$LANG_FLAG" != "zh" ] && [ "$LANG_FLAG" != "en" ]; then
  echo "❌ --lang 必须是 zh 或 en / --lang must be zh or en" >&2
  exit 2
fi

# 校验 API key（非 dry-run 模式需要）
require_api_key() {
  if [ -z "${ANTHROPIC_API_KEY:-}" ]; then
    echo "❌ 需要 ANTHROPIC_API_KEY / ANTHROPIC_API_KEY required" >&2
    exit 2
  fi
}

case "$MODE" in
  dry-run)
    exec "$PYTHON" tests/llm_judge.py --dry-run --lang "$LANG_FLAG"
    ;;
  real)
    require_api_key
    exec "$PYTHON" tests/llm_judge.py --lang "$LANG_FLAG"
    ;;
  red-lines)
    require_api_key
    exec "$PYTHON" tests/llm_judge.py --only-red-lines --lang "$LANG_FLAG"
    ;;
  case)
    require_api_key
    exec "$PYTHON" tests/llm_judge.py --case "${EXTRA_ARGS[@]}" --lang "$LANG_FLAG"
    ;;
  both)
    require_api_key
    echo "━━━ Running Chinese (zh) ━━━"
    "$PYTHON" tests/llm_judge.py --lang zh
    ZH_EXIT=$?
    echo ""
    echo "━━━ Running English (en) ━━━"
    "$PYTHON" tests/llm_judge.py --lang en
    EN_EXIT=$?
    if [ $ZH_EXIT -ne 0 ] || [ $EN_EXIT -ne 0 ]; then
      echo ""
      echo "❌ 至少一个语言失败 / at least one language failed (zh=$ZH_EXIT en=$EN_EXIT)"
      exit 1
    fi
    echo ""
    echo "✅ 双语全部通过 / both languages passed"
    ;;
esac
