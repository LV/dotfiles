---
name: "writing-adrs"
description: "Write, update, or supersede Architecture Decision Records (ADRs). Use when the user asks for an ADR or approves writing, updating, or superseding one. Do not use for routine refactors, naming, ordinary implementation choices, or speculative ideas."
---

# Writing ADRs

Default to **not** writing an ADR. Write one only when **both** are true:

- The decision materially constrains future work (for example, changing a public interface, establishing a trust boundary, or committing to a technology or operating model that would be costly to change) and could reasonably have gone another way.
- The rationale isn't obvious from the code or already covered by an existing ADR—a future reader needs to know the tradeoff to avoid undoing it by accident.

Do not write ADRs for routine refactors, naming, ordinary implementation choices, or speculative ideas. Use tests, comments, or user-facing docs instead.

## Approval and repository conventions

- Writing an ADR is a repository change: if the work isn't approved yet, propose the ADR in your plan rather than creating files.
- Before drafting, scan the repository's ADR index (`README.md`, or the ADR directory if there is none) for numbering and related decisions, then read in full any ADRs that may already cover, constrain, or be superseded by this one (plus a recent ADR to match local format if the repository already has its own).
- If the repository already has an ADR directory and format, follow them.
- Otherwise, create `docs/adr/` with a `README.md` index table and individual files named `NNNN-slug.md`.

## Bootstrapping `docs/adr/README.md`

When creating `docs/adr/` for the first time, add a short `README.md` with an index table so future readers can scan all decisions without opening every file:

```markdown
# Architecture decision records

These records cover decisions that constrain future work: what was decided, why, and which alternatives were rejected.

| ADR | Status | Summary |
| --- | --- | --- |
| [0001 — <Decision title>](0001-slug.md) | Proposed | <One sentence: the decision and its key constraints.> |
```

Add each new ADR to the table with a one-sentence summary of the decision and its main constraints. Update a row whenever its status changes or a `Proposed` decision changes.

## Structure

Use the title `# ADR NNNN: <decision as an instruction>` (for example, `# ADR 0001: Use a command-line interface`). A draft may use a placeholder title until the decision is settled.

Use these sections, in this order:

- **Status:** A bold line directly under the title: `**Status:** Proposed`, `**Status:** Accepted`, or `**Status:** Superseded by ADR NNNN`.
- **Context:** The problem and its constraints. Include product or domain facts this decision depends on. Do not state or presuppose the decision, and do not repeat the repository's root `README.md`.
- **Decision:** What is decided, in plain sentences. A brief reason may appear in the same sentence as the point it explains; fuller reasoning belongs in **Why**.
- **Why:** The reasons, and for each viable alternative considered, what it does well and the main reason it still lost. Only count an alternative as considered if the user weighed it; if you think of a viable one yourself, raise it with them first. If a viable alternative wasn't considered, say so and why; if you don't know why, ask the user rather than guess. Leave out alternatives nobody would seriously choose, and don't invent any to fill the section. End with the **cost** (something definitely given up) or the **risk** (something that might happen).
- **Open questions:** Details of this decision that can wait because the decision stands whichever way they go. Omit this section if there are none.

## Drafting and lifecycle

- **Drafting:** Write the settled parts first. List unresolved points the decision depends on under `To be decided` inside **Decision**, and resolve them all before accepting. Points that can wait go in **Open questions**.
- **Status:** Mark a concrete decision awaiting review as **Proposed**. Use **Accepted** only after the project owner has made the call.
- **Immutability:** An accepted ADR records what was decided at the time. Fix typos and wording in place only if the edit doesn't change what was decided or why. When an item in **Open questions** is later settled, remove it (and omit the section if none remain); if the answer warrants an ADR, write a new one rather than expanding the accepted ADR. To reverse or change a decision, write a new ADR and update the old one's status to `Superseded by ADR NNNN` (and link the two).

## Style

ADRs are mainly context for coding agents, but must be easy for a person to read.

- Keep them short (~250–500 words when possible; see [references/examples.md](references/examples.md)).
- Use plain language and explain any jargon.
- Cite only earlier ADRs that constrain this one, and only the parts that do, without changing what they say.
- Cut any sentence the reader wouldn't miss.
