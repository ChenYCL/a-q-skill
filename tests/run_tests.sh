#!/usr/bin/env bash
# tests/run_tests.sh — a-q-skill 测试入口
#
# 用法：
#   ./tests/run_tests.sh             # dry-run（默认，无 API key 也能跑）
#   ./tests/run_tests.sh --real      # 真实调用 API（需要 ANTHROPIC_API_KEY）
#   ./tests/run_tests.sh --red-lines # 只跑 4 条红线 case（真实调用）

set -euo pipefail

cd "$(dirname "$0")/.."

PYTHON="${PYTHON:-python3}"

case "${1:-}" in
  --real)
    if [ -z "${ANTHROPIC_API_KEY:-}" ]; then
      echo "❌ 需要 ANTHROPIC_API_KEY 环境变量" >&2
      exit 2
    fi
    exec "$PYTHON" tests/llm_judge.py
    ;;
  --red-lines)
    if [ -z "${ANTHROPIC_API_KEY:-}" ]; then
      echo "❌ 需要 ANTHROPIC_API_KEY 环境变量" >&2
      exit 2
    fi
    exec "$PYTHON" tests/llm_judge.py --only-red-lines
    ;;
  --case)
    shift
    if [ -z "${ANTHROPIC_API_KEY:-}" ]; then
      echo "❌ 需要 ANTHROPIC_API_KEY 环境变量" >&2
      exit 2
    fi
    exec "$PYTHON" tests/llm_judge.py --case "$@"
    ;;
  --dry-run|"")
    exec "$PYTHON" tests/llm_judge.py --dry-run
    ;;
  --help|-h)
    cat <<'EOF'
a-q-skill 测试入口

用法：
  ./tests/run_tests.sh              dry-run（默认，无 API 也可）
  ./tests/run_tests.sh --real       真实调用 API 跑全部 case
  ./tests/run_tests.sh --red-lines  只跑 4 条红线 case
  ./tests/run_tests.sh --case TC-01 TC-02   只跑指定 case

环境变量：
  ANTHROPIC_API_KEY  Anthropic API key（--real / --red-lines / --case 必须）
  PYTHON             Python 解释器（默认 python3）
EOF
    ;;
  *)
    echo "未知参数：$1" >&2
    "$0" --help
    exit 2
    ;;
esac
