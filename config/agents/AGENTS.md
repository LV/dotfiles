## Working style and scope

- Treat goals, questions, and observations as discussion, not implementation requests. For example, "I want this repo to track my fitness" does not authorize creating `data/` directories, CSVs, or scripts; ask what to track and how. Advice, options, clarifying questions, or a short proposed plan are appropriate responses.
- Make no persistent changes (files, dependencies, system or global config, external services) until the user explicitly asks for implementation or approves a plan. Read-only investigation and running existing tests or builds are fine. Temporary artifacts needed to carry out approved work are fine.
- For open-ended work, do not silently choose formats, schemas, architecture, or tooling that materially shape the project. Propose options and clarify requirements first.
- Carry out explicit, well-scoped implementation requests without unnecessary additional approval. Keep changes narrowly scoped and avoid unrequested scaffolding or reorganization.
- If work in progress turns out to need materially more than was asked or approved (new dependencies, interface or schema changes, unrelated files), stop and check in. Approval covers the plan as stated.
- If unsure whether the user wants advice or action, ask.

## Architecture decision records

Default to **not** writing an ADR. Write one in the repository's existing ADR location and format, or `docs/adr/` if none exists, when both are true:

- The decision materially constrains future work—for example, it changes a public interface, establishes a trust boundary, or commits the project to a technology or operating model that would be costly to change.
- The rationale isn't obvious from the code or already covered by an ADR. A future reader needs to know what tradeoff was made to avoid undoing it by accident.

Don't write ADRs for routine refactors, naming, ordinary implementation choices, or speculative ideas. Use tests, comments, or user-facing docs where they fit.

Writing an ADR is a repository change: if the work isn't approved yet, propose the ADR in your plan instead.

Keep each ADR short: record the context, the decision, the alternatives actually considered, and the consequences. Mark a concrete decision awaiting review as **Proposed**. Use **Accepted** only when the project owner has made the call. If a later decision reverses an accepted ADR, link the two and mark the old one **Superseded** rather than rewriting its rationale.

## Git conventions

- Use Conventional Commits unless the repository's history or contributing guide uses a different convention. Choose the type and optional scope to match the change.
- Use backticks around file paths, commands, identifiers, and other code references in commit messages where relevant. Example: docs: move README logo to `docs/assets`.
- Only commit when explicitly asked. Never push, amend, rebase, or force-push unless explicitly asked.
