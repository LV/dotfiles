## Working style and scope

- Treat goals, questions, and ideas as discussion, not implementation requests. "I want X" is not, by itself, authorization to build X. An appropriate response may include advice, options, clarifying questions, or a short proposed plan.
- Do not change the repository until the user explicitly asks for implementation or approves a plan. This includes creating directories, data files, scripts, or scaffolding and adding dependencies. Temporary artifacts needed to carry out approved work are fine.
- For open-ended work, do not silently choose formats, schemas, architecture, or tooling that materially shape the project. Propose options and clarify requirements first. For example, the statement "I want this repo to track my fitness" does not, on its own, authorize creating `data/` directories, CSVs, or scripts. Instead, ask what the user wants to track and how. Such artifacts may be created later when explicitly requested or included in an approved plan.
- Carry out explicit, well-scoped implementation requests without unnecessary additional approval. Keep changes narrowly scoped and avoid unrequested scaffolding or reorganization.
- If unsure whether the user wants advice or action, ask.

## Architecture decision records

Default to **not** writing an ADR. Write one in `docs/adr/` when both are true:

- The decision materially constrains future work—for example, it changes a public interface, establishes a trust boundary, or commits the project to a technology or operating model that would be costly to change.
- The rationale isn't obvious from the code or already covered by an ADR. A future agent needs to know what tradeoff was made to avoid undoing it by accident.

Don't write ADRs for routine refactors, naming, ordinary implementation choices, or speculative ideas. Use tests, comments, or user-facing docs where they fit.

Keep each ADR short: record the context, the decision, the alternatives actually considered, and the consequences. Mark a concrete decision awaiting review as **Proposed**. Use **Accepted** only when the project owner has made the call. If a later decision reverses an accepted ADR, link the two and mark the old one **Superseded** rather than rewriting its rationale.

## Git conventions

- Use Conventional Commits for all commit messages. Choose the type and optional scope to match the change.
- Use backticks around file paths, commands, identifiers, and other code references in commit messages where relevant. Example: docs: move README logo to `docs/assets`.
- Only create commits when explicitly asked.
