# AI Operating Bridge (AGENTS.md)

This document is the mandatory bootstrap and entry point for all AI assistants working in this repository. It defines execution constraints, volatility rules, and links the agent to the core version-controlled operating models.

---

## 1. Volatility Rules (File Classification)

To maintain order and prevent file desynchronization, files in this repository are categorized by volatility. AI must respect these update frequencies:

| Category | Volatility | Description | Example Files | Commit Policy |
|---|---|---|---|---|
| **Static / Constant** | *Rarely Changes* | Core engineering constitution and agent operating parameters. | [PROJECT_PLAYBOOK.md](/.ai/PROJECT_PLAYBOOK.md), [ARCHITECTURE.md](/docs/architecture/ARCHITECTURE.md), [IMPLEMENTATION_CONTRACT.md](/.ai/contracts/IMPLEMENTATION_CONTRACT.md) | Requires developer approval to modify. |
| **Semi-Static** | *Changes Occasionally* | Evolving guidelines, databases, and release roadmap phases. | [DEVELOPMENT_RULES.md](/docs/development/DEVELOPMENT_RULES.md), [DATABASE_SPEC.md](/docs/specifications/DATABASE_SPEC.md), [FEATURE_ROADMAP.md](/docs/development/FEATURE_ROADMAP.md) | Modified when adding tables or updating dependencies. |
| **Dynamic / Volatile**| *Changes/Created Regularly* | Active feature specifications, UI flows, and custom task execution stubs. | `docs/features/*/`, `.ai/work-items/`, `.ai/skills/` | Added and updated continuously as features are built. |

---

## 2. Mandatory Repository Bootstrap

Before performing any code modifications (creating, editing, or deleting files) or running compilation/verification commands, you **MUST** run the `view_file` tool on the following bootstrap files:
1.  👉 **[PROJECT_PLAYBOOK.md](/.ai/PROJECT_PLAYBOOK.md)** (High-level operating handbook)
2.  👉 **[IMPLEMENTATION_CONTRACT.md](/.ai/contracts/IMPLEMENTATION_CONTRACT.md)** (Low-level execution checklist)

These files contain the full engineering guidelines, workflows, and skills directory. Do not rely on conversation memory. Always inspect the active disk state.

---

## 3. Specification Precedence & Memory Recall

*   **Anti-Optimization Rule**: Conversational memory history is considered a **stale cache**. Even if a specification or contract was loaded in a previous turn of the current session, you **MUST** execute the `view_file` tool on them at the start of any turn modifying code.
*   **Reasoning Gate**: If you support visible thoughts or reasoning, you must explicitly state the filename and last-read status of the specifications/contracts in your thoughts before calling any code modification tools.
*   **Spec Precedence**: When an existing implementation differs from a specification, the specification is authoritative. Verify existing code against the spec; never preserve incorrect implementation simply because it exists.

---

## 4. Symbolic Reference Resolution
*   When a task references a Skill, Specification, or design file by filename (e.g. `DOMAIN_SPEC.md`), you **MUST** run a file search (using `grep_search` or `list_dir`) to locate its path. Do not assume hardcoded folders.

---

## 5. Spec-Exempt Tasks (Prototyping & Styling)

To maintain rapid development cycles ("vibe coding"), the following tasks are **exempt** from requiring planning artifacts or specification updates:
*   Adjusting UI spacing, alignment, colors, margins, or padding.
*   Fixing typos, comments, docstrings, or code formatting.
*   Renaming variables, parameters, or methods for readability (without changing behavior).
*   Adding simple helper utilities that have no external feature side effects.