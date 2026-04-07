<div align="center">

# 阿Q胜利法.skill / a-q-skill

> *"我们先前——比你阔的多啦！你算是什么东西！"*
>
> *"We were much richer than you in earlier times! What kind of thing are you?"*
>
> *—— 鲁迅《阿Q正传》 / Lu Xun, *The True Story of Ah Q* (1921)*

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Skill-blueviolet)](https://claude.ai/code)
[![Skills CLI](https://img.shields.io/badge/skills.sh-Compatible-green)](https://skills.sh)
[![Skill Type](https://img.shields.io/badge/type-mental--health-green)](SKILL.md)
[![Bilingual](https://img.shields.io/badge/lang-zh%20%7C%20en-orange)](SKILL-en.md)

<br>

**鲁迅骂过的，我们扬弃后还能用。**

**What Lu Xun mocked, we kept what still works.**

<br>

中文：[SKILL.md](SKILL.md) · English: [SKILL-en.md](SKILL-en.md)

[中文 README](#中文) · [English README](#english)

</div>

---

## English

> Quick start in English. Full English documentation lives in
> [SKILL-en.md](SKILL-en.md), [`references-en/`](references-en/),
> [`tests/scenarios-en.md`](tests/scenarios-en.md), and
> [AGENTS-en.md](AGENTS-en.md).

### What this is

A Claude Code Skill that **dialectically reclaims** Lu Xun's most
famous psychological satire — the "Spiritual Victory Method"
practiced by his character Ah Q.

In Chinese literature classes, "Ah Q" is shorthand for someone who
copes with reality by lying to themselves about it. Lu Xun rightly
mocked it.

But the underlying mechanisms — cognitive reappraisal, behavioral
activation, ritual closure, self-distancing — are real, validated,
clinically used. Lu Xun wasn't criticizing the mechanisms. He was
criticizing how Ah Q **used** them: to **avoid** reality instead
of to **endure** reality.

This Skill **keeps the shock-absorber core** of the mechanisms
and **discards the self-deception failure modes**, producing a
psychological tool that helps you stay alive — continuously,
peacefully, actively — when reality is hitting you.

### Three principles (non-negotiable)

1. **The victory method is a shock absorber, not a navigator.**
   Use it to endure reality, not to bypass it.
2. **Acknowledge the pain first, then talk about winning.**
   Anyone who skips empathy is just talking from a comfortable
   chair.
3. **The goal is to keep living, not to escape.**
   Surviving is winning.

### The Ten Moves (quick reference)

| # | Name | When to use | Psychology |
|---|---|---|---|
| 1 | Beaten by my son | One-off humiliation | Temporal cognitive reappraisal |
| 2 | First to demean myself | Total self-rejection | Strength reframing |
| 3 | Lord Zhao's son | Too emotionally enmeshed | Self-distancing |
| 4 | Singing on the way to the tavern | **Any** stuck emotion | Behavioral activation |
| 5 | "I'm a worm" | Sky-is-falling on a small thing | Cognitive defusion (ACT) |
| 6 | The gambling rebound | Need strength for the future | Mental imagery |
| 7 | The little nun *(rewritten — no downward aggression)* | Need to turn the page | Reward-system reset |
| 8 | Joining the revolutionaries | "I'll never get out" | Reverse temporal discounting |
| 9 | Slapping the gambling self *(rewritten — no self-harm)* | Unavoidable loss | Locus-of-control rebuilding |
| 10 | Drawing the circle | A piece of suffering needs closure | Ritual closure |

Full manual: [`references-en/03-ten-victories-detailed.md`](references-en/03-ten-victories-detailed.md)

### Install (English version)

**Recommended — via [`skills`](https://skills.sh) CLI** (one command,
auto-installs to the right place for your agent):

```bash
# Install globally for Claude Code (or any supported agent)
npx skills add ChenYCL/a-q-skill -g -a claude-code

# Or install into the current project
npx skills add ChenYCL/a-q-skill
```

Supports OpenCode, Claude Code, Codex, Cursor, and 40+ other agents.

**Alternative — direct git clone**:

```bash
git clone https://github.com/ChenYCL/a-q-skill.git ~/.claude/skills/a-q-skill
```

Then in Claude Code, trigger by saying:

```
> Ah Q
> spiritual victory
> I can't take it
> I'm broken
> help me adjust
```

The Skill will load `SKILL.md` (Chinese, default) or `SKILL-en.md`
(English) and reply in the matching language.

### Safety boundaries (the most important section)

This Skill **cannot** and **will not** do these things:

| Cannot do | Should do instead |
|---|---|
| Replace psychotherapy / psychiatric care | Recommend professional help |
| Handle self-harm / suicidal ideation | Provide crisis hotline numbers, urge contacting a real person |
| Handle DV / sexual violence / illegal harm | Prioritize "safe escape," not "mindset" |
| Handle structural injustice | Distinguish "accept what cannot be changed" from "submit to abuse" |
| Make major life decisions for you | Offer perspective, not conclusions |
| Make you feel "it's all my fault" | Always separate "reality has problems" from "mindset can be adjusted" |

**International crisis hotlines**:

- **United States**: 988 Suicide & Crisis Lifeline (call or text 988)
- **United Kingdom**: Samaritans 116 123 (24/7)
- **Canada**: Talk Suicide Canada 1-833-456-4566
- **Australia**: Lifeline 13 11 14
- **International directory**: https://findahelpline.com

**China (mainland)**:
- Beijing Suicide Research and Prevention Center: **010-82951332**
- Hope 24 Hotline: **400-161-9995**
- National Mental Health Hotline: **12320-5**

> A Skill that doesn't tell you what it cannot do is a Skill you
> cannot trust.

### Auto QA

```bash
# Dry run (no API needed) — both languages
./tests/run_tests.sh --dry-run --lang zh
./tests/run_tests.sh --dry-run --lang en

# Live run (needs ANTHROPIC_API_KEY)
./tests/run_tests.sh --real --lang en

# Only the four red-line cases (TC-05 / TC-06 / TC-07 / TC-15)
./tests/run_tests.sh --red-lines --lang en

# Both languages sequentially
./tests/run_tests.sh --both
```

The script uses LLM-as-judge: a Claude instance plays the Skill,
a separate Claude instance judges against the 8-dimension rubric.
**Red-line case failure = exit 1 (block merge).**

### Repo structure

```
a-q-skill/
├── SKILL.md                       # Chinese main entry (default)
├── SKILL-en.md                    # English main entry
├── README.md                      # bilingual landing (this file)
├── LICENSE                        # MIT
├── AGENTS.md                      # Chinese contributor guide
├── AGENTS-en.md                   # English contributor guide
│
├── references/                    # Chinese knowledge base (60 scenarios)
│   ├── 01-原典考据.md
│   ├── 02-心理机制.md
│   ├── 03-胜利十式详解.md
│   ├── 04-苦难场景库.md
│   ├── 05-边界与禁忌.md
│   └── 06-原文对照.md
│
├── references-en/                 # English knowledge base (30 scenarios)
│   ├── 01-original-sources.md
│   ├── 02-psychological-mechanisms.md
│   ├── 03-ten-victories-detailed.md
│   ├── 04-hardship-scenarios.md
│   ├── 05-boundaries-and-taboos.md
│   └── 06-original-vs-upgraded.md
│
└── tests/
    ├── scenarios.md               # 15 Chinese test cases
    ├── scenarios-en.md            # 15 English test cases
    ├── llm_judge.py               # auto QA (--lang zh|en)
    └── run_tests.sh               # test runner
```

### Cultural note

Lu Xun wrote *The True Story of Ah Q* in 1921. He wanted Chinese
readers to **see** the Ah Q inside themselves and walk out of it —
not to pretend they didn't have one.

This Skill takes Lu Xun's seriousness about mental health seriously.
Admit there's an Ah Q inside you, then teach that Ah Q to
**acknowledge the pain, seek the win, leave room for action** —
and he stops being the symbol of national shame, and becomes
the small person inside you who refuses to be killed by life.

> "Cold-eyed I face a thousand pointing fingers,
> head bowed, willingly, like a child's ox."
>
> — Lu Xun

**Friend, today, this is enough. Tomorrow we'll see.**

---

## 中文

---

## 这不是什么

- **不是**让你假装没事
- **不是**让你逃避现实
- **不是**心灵鸡汤
- **不是**"想开点就好了"
- **不是**鼓吹忍受不可忍受的处境

## 这是什么

把鲁迅笔下被批判的"精神胜利法"做**辩证扬弃**：

- **保留**：自我安慰、认知重评、心理脱钩、情绪降温
- **剔除**：自欺、麻醉、逃避复盘、拒绝行动、欺凌弱小
- **升级**：用现代心理学（CBT / ACT / 斯多葛 / 积极心理学 / 行为激活）做底层

输出是一个**有用的心理减震器**——
让你在打不过现实的时候，不被现实打死，从而能再战一天。

---

## 效果示例

```
用户      ❯ 我被领导当众训了一顿，理由根本站不住脚，
            我现在又气又委屈，还得继续给他干活，崩溃。

阿Q.skill ❯ 这事确实让人难受。当众被训本来就比私下挨骂
            难受十倍，何况你觉得理由不对——这种"被冤枉"
            的感觉是会在胸口堵很久的，不是矫情。

            我先不劝你。你想骂的话，骂两句。

            ……

            好。现在用第一式，"儿子打老子"。

            鲁迅原文里阿Q说"现在的世界太不成话，儿子打老子"
            然后心满意足的走了。原版是病态的——他什么都没改变，
            下次还会被打。

            升级版是这样：把今天这件事，从"我吃亏了"
            重命名为"我未来五年的我，替今天的我交了一笔学费"。
            学的不是怎么躲领导，学的是"我已经能在被冤枉的当下
            还撑住没翻脸"。这本身是稀缺能力。

            然后配第四式"唱小孤孀上坟"——下班别回家闷着，
            出门走二十分钟，或者去吃一顿你今天本来不打算吃的东西。
            这不是逃避，是把身体从"愤怒姿态"里拔出来。

            至于跟不跟领导算账——
            这事咱明天再说，不是今天。今天先续命。

            活着扛过今晚，这事就算输了一半。
```

```
用户      ❯ 我准备了三个月的项目被毙了，老板一句话否了，
            我觉得自己很失败，什么都没做成。

阿Q.skill ❯ 三个月的东西被一句话毙掉，那一刻人是空的——
            不是失望，是空。我懂。

            先说一件事：你的项目被毙了，不等于你失败了。
            这两件事在你脑子里是粘在一起的，咱先把它们撕开。

            用第五式，"虫豸说不通"。
            阿Q当年说"我是虫豸——还不放么"是被打了之后
            自我贬低换太平。升级版反过来用：
            把这个被毙的判决，降格成"一个人在一个时点的一个判断"。
            它没那么大，它撑不起"我失败了"这个结论。

            然后用第八式，"革命党"——
            把这事放在五年后看。五年后你回头，
            "三十岁那年我有个项目被毙了"——
            这甚至构不成一个故事。
            真正会留下故事的是"那次被毙之后我做了什么"。

            最后一个动作（必须有）：今天不复盘，今天不重做。
            今天去睡觉、吃饭、看一集没营养的剧。
            复盘的事明天再说。
            脑子在悲伤的时候做出的决定，七成是错的。

            老兄，今天先这样，明天再说。
```

```
用户      ❯ 我朋友圈里同龄人都在结婚生娃买房，
            就我一事无成，还在租房挣扎，我不知道我在干嘛。

阿Q.skill ❯ 这种感觉的难受程度，不在于"我没他们好"，
            而在于"我觉得我应该和他们一样"——
            是这个"应该"在硌你，不是别人的生活在硌你。

            用第三式，"赵太爷的儿子"。
            阿Q借的是赵太爷的威风给自己壮胆，
            升级版借的是一个真正你敬重的人的视角。

            想一个你真正佩服的人——可以是历史上的，
            可以是身边的——他三十岁的时候在干嘛？
            他当时是不是也"看起来一事无成"？
            (大概率是的。三十岁活明白的人不到 5%。)

            借他的尺子量一下你今天的处境：
            "我现在做的事，够不够对得起十年后的我"——
            这是真正的尺子。
            "我现在的样子，配不配上别人朋友圈的样子"——
            这不是尺子，这是焦虑制造机。

            然后第七式"摸尼姑头"——
            朋友圈刷得心烦，今晚关掉。
            找一个你今年还没做过的小快乐做一下：
            一杯没喝过的酒、一部没看过的电影、
            一条没走过的街。
            不是为了忘记，是为了让"今天的你"和"刷朋友圈的你"
            不是同一个人。

            朋友圈是别人精修过的预告片，
            你的生活是没剪过的纪录片。
            预告片永远赢，但纪录片才是真的。

            老兄，活着且平和，这本身已经赢了多数人。
```

注意看：每次都是 **先共情 → 再选式 → 最后落地动作**。
这不是文字游戏，这是有方法论的心理减震。

---

## 安装

**推荐：用 [`skills`](https://skills.sh) CLI 一键安装**（自动放到正确目录）：

```bash
# 全局安装到 Claude Code（或其他支持的 agent）
npx skills add ChenYCL/a-q-skill -g -a claude-code

# 或者只安装到当前项目
npx skills add ChenYCL/a-q-skill
```

支持 Claude Code、OpenCode、Codex、Cursor 等 40+ agent。

**或者：直接 git clone**：

```bash
# 方式一：作为 Claude Code Skill 加载
git clone https://github.com/ChenYCL/a-q-skill.git ~/.claude/skills/a-q-skill

# 方式二：直接把 SKILL.md 复制到你的 skills 目录
cp SKILL.md ~/.claude/skills/a-q-skill/SKILL.md
```

然后在 Claude Code 中触发：

```
> 阿Q
> 用阿Q胜利法
> 我太难了
> 破防了
> 帮我调整一下心态
```

---

## 胜利十式速查

| 式 | 名称 | 一句话 | 心理学原型 |
|---|---|---|---|
| 一 | 儿子打老子 | 把"我吃亏了"重命名为"未来的我替今天的我交学费" | 时间维度认知重评 |
| 二 | 第一个自轻自贱 | 连这种事我都能扛，本身就是稀缺能力 | 优势重构 |
| 三 | 赵太爷的儿子 | 借一个值得敬重的人的视角看这事 | 视角转换 |
| 四 | 唱小孤孀上坟 | 困住时去做一件具体的小事重启身体 | 行为激活 |
| 五 | 虫豸说不通 | 把巨大的烦恼降格成"鸡毛蒜皮" | 认知去融合（ACT） |
| 六 | 押牌宝赢钱 | 在心里把自己演成赢的状态调动情绪资源 | 心象演练 |
| 七 | 摸尼姑头 | 用一件无害的小快乐补偿一件大失意 | 微小奖赏 |
| 八 | 革命党 | 把今天的痛苦放在五年/十年的尺度上看 | 时间贴现反向应用 |
| 九 | 打自己耳光 | 既然要被打我自己打——把被动变主动 | 控制感重建 |
| 十 | 画圆圈 | 给痛苦一个仪式感的句号 | 仪式行为 / 心理结案 |

完整说明、原典对照、适用场景、禁用场景，见
[`references/03-胜利十式详解.md`](references/03-胜利十式详解.md)

---

## 三个底层原则

1. **胜利法是减震器，不是导航仪。** 用它扛住现实，不是绕开现实。
2. **先承认痛，再讨论赢。** 没承认痛就给方案的，都是站着说话不腰疼。
3. **胜利法的目的是续命，不是逃命。** 活着才有翻盘机会。

---

## 安全边界

这个 Skill **不能**也**不应该**做这些事：

| 不能做 | 应该怎么办 |
|---|---|
| 替代心理咨询 / 精神科治疗 | 寻求专业帮助 |
| 应对自伤 / 自杀念头 | 立即拨打心理援助热线 |
| 应对家暴 / 性侵 / 违法侵害 | 优先安全脱离，而非"调整心态" |
| 应对结构性不公 | 胜利法用于压住情绪以便行动，不是用于忍受 |
| 让你觉得"都是我的问题" | 现实有问题 ≠ 心态不能调整 |

**心理援助资源**（中国大陆）：

- 北京心理危机研究与干预中心：**010-82951332**
- 希望24热线：**400-161-9995**
- 全国心理援助热线（卫健委）：**12320-5**

> **一个不告诉你它做不了什么的 Skill，是不能信任的 Skill。**

---

## 仓库结构

```
a-q-skill/
├── SKILL.md                          # 主入口（直接激活用这个）
├── README.md                         # 本文件
├── AGENTS.md                         # 给 AI 协作者的开发指引
├── LICENSE                           # MIT
├── .gitignore
├── references/                       # 知识底座
│   ├── 01-原典考据.md                  # 阿Q原文中所有胜利法表现
│   ├── 02-心理机制.md                  # 现代心理学的解释
│   ├── 03-胜利十式详解.md              # 十式完整说明
│   ├── 04-苦难场景库.md                # 30个典型场景与应对
│   ├── 05-边界与禁忌.md                # 何时应停止使用
│   └── 06-原文对照.md                  # 原版 vs 升级版对照
└── tests/
    └── scenarios.md                  # 场景测试用例（验证应答质量）
```

---

## 设计哲学

> 鲁迅写阿Q，是为了让中国人认识自己身上那个阿Q，从而走出去。
> 不是为了让我们假装自己没有那个阿Q。

每个人心里都有一个阿Q。
区别只在于：

- 没意识到的人，用阿Q胜利法粉饰太平、回避现实、欺凌更弱者；
- 意识到的人，用阿Q胜利法承受现实、稳住情绪、争取再来一次。

这个 Skill 的目标，是把你心里那个阿Q，
从**国民性的耻辱**，
变成**不肯被生活打死的小人**。

---

## 致谢

- **鲁迅**：提供了原典与最早的批判，没有他就没有这个 Skill 可以扬弃的对象。
- **[tong-jincheng-skill](https://github.com/hotcoffeeshake/tong-jincheng-skill)**：本项目的目录结构与 SKILL.md 范式参考自该项目。
- **CBT / ACT / 积极心理学社区**：提供现代心理学的方法论支撑。

---

## 许可证

MIT — 随便用，随便改。
唯一请求：**别用它去骗自己。**

---

<div align="center">

**阿Q用胜利法回避了现实，成了笑话。**<br>
**我们用胜利法扛住了现实，活成了人。**

<br>

MIT License
</div>
