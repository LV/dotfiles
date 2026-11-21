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
