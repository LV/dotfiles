# Example ADRs

An index table and three real ADRs from the same project, illustrating the target voice, length, and structure across different situations.

---

> **Illustrates:** A `docs/adr/README.md` index table—each `Summary` is one short sentence capturing the decision and its main constraints so readers can tell which ADRs to open in full.

# Architecture decision records

These records cover decisions that constrain future work: what was decided, why, and which alternatives were rejected.

| ADR | Status | Summary |
| --- | --- | --- |
| [0001 — Use a command-line interface](0001-command-line-interface.md) | Accepted | Local CLI with machine-readable output; keep core logic separate from CLI plumbing for reuse. |
| [0002 — Combine answers with an aggregator model](0002-aggregate-answers.md) | Accepted | Fresh-session aggregator merges anonymized, shuffled answers; fail if fewer than two models answer. |
| [0003 — Define the result format](0003-result-format.md) | Proposed | Combined answer on stdout by default, `--json` for full output, warnings/failures on stderr, exit codes 0/1/2. |

---

> **Illustrates:** A short (~280 words) `Accepted` baseline—neutral Context, concise Decision, multiple steelmanned alternatives in Why, ending with a definite **cost**, and omitting Open questions when there are none.

# ADR 0001: Use a command-line interface

**Status:** Accepted

## Context

Conclave is mainly for coding agents and for developers building on it, such as someone making a web app for non-technical users. Both need to send Conclave a prompt and get the combined answer back in a form a program can read. It could be a CLI, an MCP server, a plugin for a coding agent (such as Pi or Claude Code), a library, or a hosted API.

## Decision

Build Conclave as a CLI with machine-readable output. Keep the core logic (which runs the models and builds the result) separate from the CLI (which handles flags, output, and exit codes). That way an MCP server, library, or hosted API can reuse the core later.

## Why

Coding agents can already run shell commands, and any program can run the CLI and read its output, regardless of the language it's written in. The CLI runs on the user's machine, so it uses their own API keys and can reach models they host themselves, such as Llama through Ollama. A hosted API would need to hold their keys and couldn't reach models on their own machine or network. An MCP server would suit agents, but other programs would need an MCP client to use it. A plugin would tie Conclave to one coding agent, though it could later wrap the CLI. A library would only serve programs written in the same language as Conclave.

The cost is that agents without shell access can't use the CLI, and a busy application would have to start a new process for every request. If either becomes a problem, consider adding an MCP server, library, or hosted API.

---

> **Illustrates:** A multi-paragraph `Accepted` Decision specifying invariants and failure rules, ending Why with a **risk**, and using **Open questions** for a detail that can wait. Why also shows how to say that no alternatives were considered.

# ADR 0002: Combine answers with an aggregator model

**Status:** Accepted

## Context

Conclave sends one prompt to several LLMs in parallel and returns one result. That result must use the same format every time, and say which models answered, even when some fail, time out, or return nothing useful.

## Decision

Another LLM, the aggregator, combines the answers into a single response that represents each perspective faithfully, including where the models disagree.

The aggregator only combines. It doesn't add its own recommendation or pick a winner, since recommending is the job of the models on the panel. It runs in a fresh session and receives the answers. It may be the same model as one on the panel, but it shares nothing with that model's session.

Conclave hides where each answer came from. It labels the answers "Answer A", "Answer B", and so on, shuffles their order, and doesn't tell the aggregator which models were on the panel. The model names are restored in the result.

The aggregator's role comes from its system prompt, which tells it to preserve the signal from every answer, including agreements and disagreements. Conclave includes a default prompt, and the user can replace it with their own.

If fewer than two models answer, or the aggregator fails, there is no combined answer. The run then fails and returns whatever answers arrived. A panel with fewer than two models is rejected before the run starts.

## Why

Combining answers was the project's premise, so no alternatives to an aggregator were considered.

If the aggregator is also on the panel, a fresh session means it doesn't remember which answer it wrote. Without model names, it can't favor a model by reputation, and a random order doesn't suggest a ranking. Code, not a model, removes the names and shuffles the answers, so they reach the aggregator unchanged.

With fewer than two answers there's nothing to combine, so the run fails rather than returning one model's answer as a combined result.

The remaining risk is that the aggregator, being a model, may smooth over disagreements or favor answers it agrees with. Hiding model names also doesn't hide clues in the text itself, such as a model naming itself or a recognizable style.

## Open questions

- Whether the aggregator also receives the original prompt, which tells it what the answers respond to but may tempt it to answer the question itself

---

> **Illustrates:** A `Proposed` ADR that cites only the constraining parts of earlier ADRs in Context, explains several coupled design choices with paired alternatives in Why, closes with both a **risk** and a **cost**, and lists multiple **Open questions**.

# ADR 0003: Define the result format

**Status:** Proposed

## Context

[ADR 0001](0001-command-line-interface.md) requires machine-readable output, and [ADR 0002](0002-aggregate-answers.md) requires the result to keep the same format and say which models answered, even when some fail or time out. A run can succeed even if some models fail or time out. It can also fail and still return the answers that arrived. Programs need to tell these cases apart without parsing the answer text.

## Decision

By default, Conclave prints only the combined answer to stdout. If some models failed or timed out, it also prints a one-line warning to stderr naming them, so no warning means every model answered. With `--json`, it prints the full result instead: the combined answer, the aggregator, and each model on the panel with its status and answer. It still prints the warning to stderr.

If the run fails, there's no combined answer. In both modes, stderr then says why the run failed instead of giving the warning, naming each model that didn't answer and why. In text mode, stdout is empty, and the answers that arrived follow on stderr, each headed by its model's name.

In the JSON, each model has a status (answered, failed, or timed out) and either its answer or the reason it didn't answer. The run has a status too: failed if fewer than two models answered or the aggregator failed, and otherwise complete if every model answered or partial if not. A failed run also gives the reason.

Conclave exits with 0 when there's a combined answer, even a partial one, 1 when the run fails, and 2 when the run never starts (such as with bad flags or a panel of fewer than two models).

## Why

Text by default gives coding agents and people the combined answer directly, without JSON to dig through. JSON by default would give programs every detail without a flag, but they can still get it by passing `--json`. Warnings go to stderr so they never mix with the answer. The warning also appears with `--json`, so the rule is the same in both modes.

When a run fails, text mode leaves stdout empty, so a program that ignores the exit code gets nothing rather than raw answers it could mistake for a combined one. Printing the answers that arrived to stdout would be more convenient, but it invites that mistake. They still appear on stderr, because they've already been paid for.

The run's status separates complete from partial because many programs check only that one field. Two statuses would be simpler, but a partial run would look complete. The exit code follows the convention that 0 means the command did its job. A separate code for partial runs would be harder to miss, but scripts that stop on any non-zero code would stop on a usable answer.

The risk is that a script that checks only the exit code won't notice a partial run. The cost is that stderr gets long when a run fails in text mode.

## Open questions

- The exact format of errors in the JSON
- Whether a flag should make a partial run exit with a failure code
