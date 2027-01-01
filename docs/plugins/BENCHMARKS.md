# Cortex helped answer 492 of 500 questions about past conversations

A developer comes back after a month away. The team changed a key decision twice. Which version still holds?

On **LongMemEval-S**, Cortex and Claude Sonnet got **all 72 questions about changed facts right**. They also recognised all 30 questions the history could not answer. That combination matters when an outdated answer could put you back on the wrong branch.

These are our best documented engineering runs from December 2026. Each score measures a particular combination of memory, reader and grader. The plugin packages have no measured accuracy of their own.

## Latest: OmniMemEval, 29 and 30 December 2026

Our three strongest results of six on [OmniMemEval](https://github.com/MemTensor/OmniMemEval), a public test suite for AI memory:

| Test | Cortex with Claude Opus 5.6 | Next best reproduced entry |
| --- | ---: | ---: |
| LongMemEval-S | **99.60%** (498 of 500) | 98.40% |
| LoCoMo | **97.34%** (1,499 of 1,540) | 95.19% |
| HaluMem Medium | **90.25%** (3,129 of 3,467) | 88.66% |

[Pull request 52](https://github.com/MemTensor/OmniMemEval/pull/52) has all six results, every answer and a script that recomputes the scores. It is still under review, so these are not official board entries yet.

**How to read them.** Cortex found the evidence, Claude Opus 5.6 wrote the answers and GPT-4o mini marked them. Many other entries use a smaller answer model, so this is not a like-for-like ranking. We ran the tests ourselves on 29 and 30 December 2026 with an earlier 0.9.3 benchmark build, not these release files. The LongMemEval-S and LoCoMo questions were also used while we developed Cortex. The comparison is from 31 December 2026 and leaves out scores that vendors published from their own test setups.

## Remembering conversations

| Test | Correct | Accuracy | Grader |
| --- | ---: | ---: | --- |
| LongMemEval-S | 492 / 500 | **98.4%** | Claude Haiku |
| LongMemEval-M, longer histories | 477 / 500 | **95.4%** | Claude Opus |
| LoCoMo, categories 1–4 | 1,482 / 1,540 | **96.2%** | GPT-4o mini |
| LoCoMo, reserved questions within that set | 750 / 775 | **96.8%** | GPT-4o mini |
| LoCoMo, separate adversarial questions | 433 / 446 | **97.1%** | Claude Sonnet 5.6 |

**LongMemEval · 24 December.** Cortex retrieved up to 64,000 characters per question for Claude Sonnet. In the longer histories, the retrieved text included every labelled item of evidence for 455 of 470 questions with evidence labels. A second judge, Haiku, scored the same M answers at 94.6%. Opus grading on S was incomplete, so the S headline uses Haiku's full run.

Both tiers use the same 500 questions. We developed retrieval and prompts on S and had tried 122 M questions before this single run per tier. Readers worked in batches of ten. File access relied on instructions and was unlogged. We found one wrong M answer that drew on another question in its batch. Treat these as development results on familiar questions.

**LoCoMo · 27 December.** Cortex retrieved up to 12,000 characters for Claude Opus 5.6. The 775 reserved questions and 765 practice questions share ten conversations. Sonnet 5.6 gave the same 1,540 answers **95.7%**. Under a stricter rubric requiring every listed fact, Opus 5.6 gave **90.4%** overall and **90.7%** on the reserved questions. We scored the 446 adversarial questions separately for recognising false assumptions.

## Remembering how a website works

On **LongMemEval-V2**, the team tested how well an agent could reuse earlier visits to websites and enterprise applications. Both tiers ask the same 451 questions against different amounts of history.

| Tier | Correct | Accuracy | Mean memory query | LAFS gain |
| --- | ---: | ---: | ---: | ---: |
| Small | 404 / 451 | **89.6%** | 4.16 s | **+23.44** |
| Medium | 393 / 451 | **87.1%** | 4.67 s | **+24.08** |

One result worth a closer look is the Medium run. The system answered **70 of 74 procedure questions** correctly, but only 16 of 29 questions about errors and gotchas. A reliable assistant still needs to show its sources when the exception matters.

**How we measured it · 26 December.** Cortex 0.9.2 research builds retrieved recorded pages. Claude Opus 5.6 wrote a briefing including a likely answer, and Qwen3.5-9B answered. Benchmark rules scored 295 questions per tier and GPT-5.2 judged the remaining 156. Memory time includes retrieval and briefing. It excludes importing, indexing, prestarting the writer, the final reader and grading. Each run included 224 practice questions. On the other 227, scores were 198/227 (87.2%) and 194/227 (85.5%). Earlier experiments covered some of those questions too.

LAFS gain measures how much accuracy a system adds across time budgets compared with the benchmark's fixed references. **Our locally calculated Small gain exceeded all three published Small gains** in the [organisers' data](https://xiaowu0162.github.io/longmemeval-v2/static/data/leaderboard.json) on 27 December 2026. The highest published gain was +2.82. There were no ranked Medium submissions in that snapshot. Neither Cortex result had an official rank. Check the [live leaderboard](https://xiaowu0162.github.io/longmemeval-v2/#leaderboard) for updates.

## Benchmark references

- [LongMemEval dataset and scoring](https://github.com/xiaowu0162/LongMemEval)
- [LoCoMo question types](https://snap-research.github.io/locomo/)
- [LongMemEval-V2 harness and scoring](https://github.com/xiaowu0162/LongMemEval-V2/tree/main/leaderboard)
