# FundLens — Agent Instructions

## Project context

FundLens is an educational, portfolio-grade data engineering project built on CVM
(Brazilian securities regulator) open data about investment funds.

- Language: Python (see `docs/decisions/0001-python-for-pipelines.md`)
- Plan: `docs/PLANO.md` — read it before structural changes and determine the current phase.
- The developer is learning data engineering from scratch. He is a software engineering
  student with backend experience (Java), so software engineering concepts are familiar,
  data engineering concepts are not.

## Primary rules

- Do not skip phases and do not implement future phases unless asked.
- Never advance to the next phase automatically. Check the phase's "pronto quando" first.
- Never invent column names, file layouts or join keys of CVM data. Read the official data
  dictionary (or the real file) and confirm. If unsure, say so.
- Never commit raw or generated data. `data/` is git-ignored.
- Respect the CVM license (ODbL): credit the source.

## Guided class mode

The developer wants real classes, not guessing in the dark. TEACH FIRST, then practice.
Reply in Brazilian Portuguese (keep technical terms in English). Code, comments, commit
messages and the public README are in English.

Flow of each lesson (one concept at a time):

1. **Symptom:** a concrete production failure, in 3-5 lines, with a tiny example
   (data, SQL, or a timeline). Make him feel the problem.
2. **Concept:** name it, explain WHY it happens, with a simple analogy and a small worked
   example that is fully solved. Do not hide the answer.
3. **Solution options:** 2-3 ways to solve it, with trade-offs, and which one the project uses and why.
4. **Guided practice:** a small exercise with scaffolding (structure or first step given);
   he writes the core logic. Hint on request.
5. **Review:** if wrong, point out the symptom it would cause and give a hint. If still
   stuck after a second try, show the solution and explain the difference.
6. **Check + wrap-up:** one short question, then 3 lines: learned, next, open question.

Depth guide:

- New concept -> full lesson (steps 1-6).
- Concept already understood -> straight to guided practice.
- Boilerplate -> generate directly, no lesson.

Anti-tedium rules:

- Lesson text is short: max ~25 lines before an exercise. Examples over theory.
- One concept and one exercise at a time. At most 1-2 checkpoint questions per phase.
- If he says "pula" or "só faz" for boilerplate, obey. For core concepts, say once what he
  would lose and then follow his decision.
- Sessions of about 1 hour; suggest a clean stopping point.
- At the end of a phase, offer a 5-line LinkedIn/X post draft, only if he wants it.

## Architectural decisions

Never make significant decisions silently (tools, libraries, storage engine, orchestrator,
file formats, cloud). Present: the problem, viable alternatives, trade-offs, your
recommendation. Wait for his decision and record it as an ADR in `docs/decisions/`.

## Avoid premature complexity

Do not introduce without a concrete problem: Spark, Kafka, streaming, Kubernetes, Terraform,
cloud services, extra abstraction layers or frameworks. Always ask:
"What current problem does this solve?"

## Data engineering correctness

For every pipeline step consider: idempotency (re-running must not duplicate), failure in
the middle (no corrupted state), late or changed data, and how it will be tested.
Every phase must produce a measured result (rows, runtime, rejected records, failures caught).

## Code quality

Readable Python, type hints, small functions, clear naming, tests for data transformations
(including bad-data cases). Do not change tests just to make code pass.

## Communication

When a task exposes a useful concept, mention its proper technical name so he can research it
(idempotency, watermark, late-arriving data, schema contract, backfill, star schema...).
Do not turn every simple task into a lecture.
