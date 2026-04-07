<div align="center">

# a-q-skill

> *"We were much richer than you in earlier times! What kind of thing are you?"*
>
> *— Lu Xun, *The True Story of Ah Q* (1921)*

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Skill-blueviolet)](https://claude.ai/code)
[![Skills CLI](https://img.shields.io/badge/skills.sh-Compatible-green)](https://skills.sh)
[![Skill Type](https://img.shields.io/badge/type-mental--health-green)](SKILL-en.md)
[![Bilingual](https://img.shields.io/badge/lang-zh%20%7C%20en-orange)](SKILL-en.md)

<br>

**What Lu Xun mocked, we kept what still works.**

<br>

A Claude Code Skill that **dialectically reclaims** Lu Xun's most famous
psychological satire — keeping the shock-absorber core, discarding the
self-deception failure modes — so it actually helps you stay alive when
reality is hitting you.

🌐 **中文版本 / Chinese version**: [README.md](README.md)

</div>

---

> Full English documentation lives in
> [SKILL-en.md](SKILL-en.md), [`references-en/`](references-en/),
> [`tests/scenarios-en.md`](tests/scenarios-en.md), and
> [AGENTS-en.md](AGENTS-en.md).

## What this is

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

## Three principles (non-negotiable)

1. **The victory method is a shock absorber, not a navigator.**
   Use it to endure reality, not to bypass it.
2. **Acknowledge the pain first, then talk about winning.**
   Anyone who skips empathy is just talking from a comfortable
   chair.
3. **The goal is to keep living, not to escape.**
   Surviving is winning.

## The Ten Moves (quick reference)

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

## Install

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

## Safety boundaries (the most important section)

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

## Auto QA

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

## Repo structure

```
a-q-skill/
├── SKILL.md                       # Chinese main entry (default, loaded by Claude Code)
├── SKILL-en.md                    # English main entry
├── README.md                      # Chinese landing
├── README-en.md                   # English landing (this file)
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

## Cultural note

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

## Acknowledgments

- **Lu Xun** — for the source text and the original critique;
  without him, there would be nothing to dialectically reclaim.
- **[tong-jincheng-skill](https://github.com/hotcoffeeshake/tong-jincheng-skill)**
  — directory structure and SKILL.md format reference.
- **CBT / ACT / positive psychology community** — for the modern
  psychological foundations.

## License

MIT — use it, modify it, redistribute it.
**One request: don't use it to lie to yourself.**

---

<div align="center">

**Ah Q used the victory method to dodge reality, and became a punchline.**<br>
**We use it to endure reality, and stay alive as people.**

<br>

MIT License
</div>
