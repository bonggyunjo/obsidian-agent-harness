---
description: One-time bootstrap SOP to scan a new project's tech stack and initialize L1 rules and skeleton docs.
layer: L0
---

# Playbook 00: Project Bootstrap SOP

Execute once when starting a new project or attaching an existing code repository to this harness.

---

## Procedure

1. **Clone the Skeleton**:
   - Copy `90_Templates/_project_skeleton/` to `10_Projects/<project_name>/` (use lowercase `snake_case` and preserve the 2-level depth `10_Projects/<project_name>/`).
2. **Lightweight Stack Scan (for Existing Repos)**:
   - Inspect only top-level manifests (`package.json`, `build.gradle`, `pyproject.toml`, `Cargo.toml`, `CMakeLists.txt`, `docker-compose.yml`) to identify language, frameworks, versions, linters, and test commands.
3. **Draft L1 Core Rules (`01_Core_Rules/`)**:
   - `system_architecture.md`: Document repo topology (monorepo vs `server`/`web`), runtime environment, and layer boundaries.
   - `coding_standards.md`: Skip generic naming styleguides; capture only the **Top 5–10 stack-specific agent pitfalls** and exact **Narrowest test / lint / type-check commands**.
4. **Connect Code Repo Entrypoints**:
   - Add the vault reference snippet to each code repo's root `AGENTS.md` (or `CLAUDE.md`, `.cursor/rules/`).
5. **Initialize Session State (`active_context.md`)**:
   - Record `git_branch`, `last_commit`, `phase: BOOTSTRAP`, and initial objectives in `active_context.md` within **50 lines**.
6. **Proceed to Spec & Plan Authoring**:
   - Transition to [00b_spec_and_plan_authoring.md](./00b_spec_and_plan_authoring.md) to define requirements and plans before writing code.

---

## Related
- [AGENTS.md](../AGENTS.md)
- [00b_spec_and_plan_authoring.md](./00b_spec_and_plan_authoring.md)
- [project_moc.md](../90_Templates/_project_skeleton/00_MOC/project_moc.md)
