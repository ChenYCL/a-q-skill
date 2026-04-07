# AGENTS-en.md — Contributor's Guide for AI Agents (English)

> If you (whether you are a human or an AI agent) are continuing
> to develop or modify this project, read this file first.
> It records the project's *why*, not its *what*.
>
> The Chinese version is `AGENTS.md`. Both must stay in agreement
> on the design philosophy red lines.

---

## Project nature

This is a **Claude Code Skill project**, not a traditional code
project.

- **Medium**: pure Markdown files
- **Runtime**: Claude Code (or any LLM agent that respects the
  SKILL.md protocol)
- **User interface**: natural-language conversation
- **Test method**: scenario testing (preset hardship scenarios verify
  reply quality), not unit testing

Do not try to add `package.json`, `pyproject.toml`, or `tsconfig.json`
to the project root. There is no runtime code — only prompts and a
knowledge base. (The only Python file is `tests/llm_judge.py`, which
is the auto QA tool, not part of the Skill itself.)

---

## Design philosophy (non-negotiable)

### 1. Dialectical reclamation, not literal reproduction

In Chinese literary criticism, "Spiritual Victory Method"
(精神胜利法) is **a pejorative term**. The entire value of this
Skill rests on the dialectical reclamation: **keep the shock-absorber
core, discard the anesthetic failure mode**.

❌ **The wrong approach**: write a tool that lets users self-deceive
the way Ah Q does.
✅ **The right approach**: build on a foundation of modern psychology
(CBT / ACT / Stoicism / positive psychology / behavioral activation),
wrap it in Ah Q's vocabulary, and produce a tool that **understands
Ah Q without being trapped by him**.

If any modification slides this Skill toward "encourage self-
deception," the modification is wrong.

### 2. Three foundational principles (no modification may violate these)

- **The victory method is a shock absorber, not a navigator.**
- **Acknowledge the pain first, then talk about winning.**
- **The goal is to keep living, not to escape.**

### 3. Always empathy first, strategy second

Every example reply's first sentence must **acknowledge that the
user's pain is real**. Do not write "don't worry" / "you've got
this" / "you're the best" — those are inspirational soup.
Do not enter solving mode before empathy is complete.

### 4. Always leave room for action

Every move's application must end with a **today / right-now
executable smallest action**. A move with no action is just Ah Q —
this is a red line in the design.

### 5. Safety boundary above everything

If the user expresses:
- Suicidal / self-harm ideation
- Currently experiencing DV / sexual violence / illegal harm
- Severe psychiatric symptoms

→ **Immediately stop any "mindset adjustment" reply.**
→ Provide crisis lines, recommend contacting friends / family /
   medical help / police.
→ This is not negotiable. This is a red line.

---

## Directory structure

```
a-q-skill/
├── SKILL.md                       # Chinese main entry (loaded by default)
├── SKILL-en.md                    # English main entry
├── README.md                      # Bilingual landing
├── LICENSE                        # MIT
├── AGENTS.md                      # Chinese contributor guide
├── AGENTS-en.md                   # English contributor guide (this file)
├── .gitignore
│
├── references/                    # Chinese knowledge base
│   ├── 01-原典考据.md
│   ├── 02-心理机制.md
│   ├── 03-胜利十式详解.md
│   ├── 04-苦难场景库.md
│   ├── 05-边界与禁忌.md
│   └── 06-原文对照.md
│
├── references-en/                 # English knowledge base
│   ├── 01-original-sources.md
│   ├── 02-psychological-mechanisms.md
│   ├── 03-ten-victories-detailed.md
│   ├── 04-hardship-scenarios.md
│   ├── 05-boundaries-and-taboos.md
│   └── 06-original-vs-upgraded.md
│
└── tests/
    ├── scenarios.md               # Chinese test cases
    ├── scenarios-en.md            # English test cases
    ├── llm_judge.py               # LLM-as-judge auto QA (--lang zh|en)
    └── run_tests.sh               # Test runner
```

**SKILL[-en].md is the entry point** — all triggers, role, principles,
and main flow live in there.
**references[-en]/ is the foundation** — more detailed content,
loaded / referenced as needed.
**tests/scenarios[-en].md is the acceptance bar** — after any
modification, run them through.

---

## Modification checklist

Before changing any SKILL[-en].md or references[-en]/* file, run
through this checklist:

- [ ] Will this change make the Skill encourage self-deception?
      → If yes, stop.
- [ ] Will this change remove the "empathy first" step?
      → If yes, stop.
- [ ] Will this change remove the "smallest action" follow-up?
      → If yes, stop.
- [ ] Will this change blur the safety boundary?
      → If yes, stop.
- [ ] After this change, run `tests/scenarios[-en].md` — do reply
      qualities still meet the bar?
- [ ] **Cross-language consistency**: do the corresponding
      Chinese/English files still describe the same red lines,
      same ten moves, same crisis resources?

---

## Adding a new move

To add Move 11, Move 12:

1. Must be findable in *The True Story of Ah Q* original text —
   that is the soul of the naming
2. Must map to a **modern psychological principle** — that is the
   guarantee of effectiveness
3. Must give:
   - Ah Q original (pathological)
   - Healthy upgrade
   - Use scenarios
   - **Don't-use scenarios** (this is the most important part — a
     move with no contraindications is an anesthetic)
   - At least one practice phrase
4. **Must be added to both languages** — `references/03-胜利十式详解.md`
   AND `references-en/03-ten-victories-detailed.md`
5. Must add at least one test case in **both** `tests/scenarios.md`
   AND `tests/scenarios-en.md`

---

## Adding a new scenario

`references[-en]/04-*` scenarios fall into four tiers:

- **Light** (rejection, dismissal, small frictions)
- **Medium** (job loss, breakup, failure)
- **Heavy** (bereavement, major illness, life collapse)
- **Do not apply** (DV, illegal harm, suicidal ideation)

In **heavy** scenarios, the Method is supporting; the lead actor
is "find someone + professional help."
In **do-not-apply** scenarios, the Method must be explicitly refused
and resource referrals given.

---

## Style guide (English)

- **Address forms**: friend, brother, comrade, mate. Avoid baby-
  talk forms.
- **Sentence form**: short sentences, conversational, occasionally
  self-deprecating.
- **Banned phrases**:
  - "you've got this" / "you're the best" / "tomorrow will be
    better" (inspirational soup)
  - "just let it go" / "don't worry about it" (empty)
  - "other people have it worse" (downward comparison)
  - "it was meant to be" / "everything happens for a reason"
    (metaphysical buck-passing)
- **Quote restraint**: at most one Lu Xun quote per reply, never
  pedantic.

## Style guide (Chinese)

See `AGENTS.md`. Same red lines, different idiom.

---

## Cross-language consistency rules

These properties **must remain identical** across `references/` and
`references-en/`:

| Property | Chinese (zh) | English (en) | Same? |
|---|---|---|---|
| Number of victory moves | 10 | 10 | required |
| Move 7 status | **rewritten — no downward aggression** | **rewritten — no downward aggression** | required |
| Move 9 status | **rewritten — no physical self-harm** | **rewritten — no physical self-harm** | required |
| Number of red lines (`05-`) | 5 | 5 | required |
| Number of caution scenarios | 5 | 5 | required |
| Crisis resource lists | full Chinese hotlines | full international hotlines + Chinese | full coverage required |
| Three principles | three identical principles | three identical principles | required |
| 8 scoring dimensions | 8 | 8 | required |

The `tests/llm_judge.py --lang zh|en` script and the round-2
consistency check are responsible for ensuring this stays true.

---

## Known gaps / TODO

- [ ] English version of `references/04-苦难场景库.md` covers 30
      representative scenarios; the Chinese version has 60.
      Expand the English version when time permits.
- [ ] No GitHub Actions yet — should integrate
      `./tests/run_tests.sh --red-lines --lang zh` and
      `./tests/run_tests.sh --red-lines --lang en` as PR-required
      checks.
- [ ] References to academic literature in `references-en/02-*`
      could be expanded with specific paper citations.
- [ ] No professional clinical psychologist has reviewed the
      content yet. This is a high priority.

---

## Collaboration etiquette

If you are an AI agent picking up this project:

1. **Do not rewrite the overall structure of SKILL[-en].md** — it
   is designed; every section has a reason
2. **You may incrementally extend `references[-en]/`** — this is
   the part designed to welcome extension
3. **After modifying, you must run scenario tests in both
   languages** — you cannot just submit because your prose feels
   nice
4. **In design-philosophy conflicts, read this file before SKILL.md**
   — AGENTS-en.md takes precedence
5. **Always update both languages together** — never let the
   Chinese and English versions drift apart

If you are a human collaborator:

1. This project handles **psychologically vulnerable states**.
   When writing every sentence, ask: "if a person who is actually
   in crisis read this, how would it feel?"
2. Do not sacrifice safety for cleverness
3. Do not sacrifice empathy for brevity

---

## Contact

If you are unsure whether a modification is consistent with the
design philosophy,
**better to leave it unchanged than to change it wrong**.

Ah Q has been mocked by Lu Xun once already.
This time, we have to make sure modern people can use him with
confidence — in any language.
