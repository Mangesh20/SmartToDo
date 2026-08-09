# SDD Quick Guidebook (Specification-Driven Development)

Welcome to the **Smart Todo** development system! This project uses **Specification-Driven Development (SDD)**. 

Simply put: **Specifications are the single source of truth.** We write or update specs *before* we write code. This guide book helps humans understand how the system's configuration files are organized, where to add features, and what rules to enforce.

---

## 1. Directory Blueprints

The repository is divided into three configuration directories, each with a clear, exclusive responsibility:

```text
smart_todo/
├── .agents/       --> Agent execution hook (The "Bridge")
├── .ai/           --> Technical operating instructions (The "Engine")
└── docs/          --> Architecture, database, and feature rules (The "Specs")
```

### 📁 `.agents/` (The Bridge)
*   **Purpose**: The interface configuration between the developer's IDE and the AI agent.
*   **Key File**: 
    *   `AGENTS.md`: Bootstraps the agent runner and points it directly to the `.ai/` directory.

### 📁 `.ai/` (The Technical Engine)
*   **Purpose**: Stores AI process guidelines, workflows, and skills.
*   *Mandatory Rule*: **Must contain zero business requirements.**
*   **Key Files**:
       *   [PROJECT_PLAYBOOK.md](/.ai/PROJECT_PLAYBOOK.md): The macro-onboarding handbook for incoming agents.
    *   [RESPONSIBILITIES.md](/.ai/context/RESPONSIBILITIES.md): The single source of truth for repository directory allocations.
    *   [IMPLEMENTATION_CONTRACT.md](/.ai/contracts/IMPLEMENTATION_CONTRACT.md): The micro-checklist for modifying code safely.
    *   `workflows/`: Procedural files mapping development lifecycles (e.g., `FEATURE_WORKFLOW.md`).
    *   `skills/`: Reusable engineering capabilities (e.g., `GENERATE_DOMAIN.md`).
    *   `work-items/`: Gitignored transient files used as local feature tickets.

### 📁 `docs/` (The Product Specs)
*   **Purpose**: Stores product features, business logic, system parameters, and architecture decisions.
*   **Key Files**:
    *   [ARCHITECTURE.md](/docs/architecture/ARCHITECTURE.md): High-level architecture flows, tech stack tables, and AI boundaries.
    *   [DEVELOPMENT_RULES.md](/docs/development/DEVELOPMENT_RULES.md): Code naming conventions, file suffixes, and style formatting.
    *   [FEATURE_ROADMAP.md](/docs/development/FEATURE_ROADMAP.md): Sequential release phases (Phase 3, Phase 4, etc.).
    *   [DATABASE_SPEC.md](/docs/specifications/DATABASE_SPEC.md): Authoritative database schemas and indices strategy.
    *   `features/<feature_name>/`: Specific feature boundaries containing:
        *   `README.md`: Module scope and dependencies map.
        *   `DOMAIN_SPEC.md`: Task models, enums, and core business parameters (e.g. limit counts).
        *   `USE_CASE_SPEC.md`: Class input/output signatures, logic details, and failure conditions.
        *   `UI_SPEC.md`: Screen layouts, segmented controls, forms fields, and button events.

---

## 2. Volatility Classification (How Files Change)

To prevent files from drifting out of sync, update frequencies are divided into three groups:

```mermaid
stateDiagram-v2
    [*] --> Static : Setup Once
    Static --> SemiStatic : Reference
    SemiStatic --> Dynamic : Guide
    
    state Static {
        [*] --> Playbook
        [*] --> Architecture
    }
    state SemiStatic {
        [*] --> DatabaseSchema
        [*] --> DevRules
    }
    state Dynamic {
        [*] --> FeatureSpecs
        [*] --> WorkItems
    }
```

1.  **Static / Constant (Rarely Changes)**:
    *   *Files*: `ARCHITECTURE.md`, `PROJECT_PLAYBOOK.md`, `IMPLEMENTATION_CONTRACT.md`.
    *   *Rules*: These define core system boundaries and must only change if we alter the project's framework (e.g. migrating from BLoC to Provider).
2.  **Semi-Static (Changes Occasionally)**:
    *   *Files*: `DATABASE_SPEC.md`, `DEVELOPMENT_RULES.md`, `FEATURE_ROADMAP.md`.
    *   *Rules*: Updated when completing roadmap phases, changing naming rules, or adding database columns.
3.  **Dynamic / Volatile (Created/Modified Regularly)**:
    *   *Files*: `docs/features/*/` (specs), `.ai/work-items/*` (tickets).
    *   *Rules*: Added or updated with every new feature cycle.

---

## 3. Rules & Anti-Rules (What to Do and Not Do)

### ✅ Rules (What to Do)
*   **Verify the Disk State**: Treat conversation history as a "stale cache". Always run `view_file` on target specifications at the start of a turn to catch offline updates.
*   **Follow the Single Source of Truth**: Define configuration values (like max recurrence counts) **only once** (e.g., in `DOMAIN_SPEC.md`). Point other documents to it rather than duplicating the values.
*   **Respect Feature Boundaries**: Decouple feature folders. If feature B calculates metrics on feature A, place those calculations in feature B's folder, keeping feature A independent.
*   **Gitignore Work Items**: Keep transient ticket files (`.ai/work-items/`) out of version control by appending them to `.gitignore`.

### ❌ Anti-Rules (What NOT to Do)
*   **No Business Rules in `.ai/`**: Never write business constraints, enum options, or product metrics inside playbooks, skills, or workflows.
*   **No Code Implementations in `docs/`**: Do not write Flutter widget codes, raw SQLite commands, or JSON model mappers inside feature specs.
*   **No Spec Overlaps**: Do not duplicate Clean Architecture guidelines inside domain specs or database schemas. Link to `ARCHITECTURE.md`.
*   **No Planning Bypass**: Never start modifying code without an approved `implementation_plan.md` unless the task is explicitly labeled as **Spec-Exempt** in `AGENTS.md`.
