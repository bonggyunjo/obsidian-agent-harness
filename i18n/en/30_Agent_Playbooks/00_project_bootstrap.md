---
description: Initial bootstrap SOP scanning project tech stack to initialize L1 core rules and vault skeleton.
layer: L0
related:
  - ../AGENTS.md
  - ../90_Templates/_project_skeleton/00_MOC/project_moc.md
---

# Playbook 00: Project Bootstrap SOP

Run once when starting a new project or connecting an existing codebase to this harness.

---

## Bootstrap Steps

1. **Copy Project Skeleton**:
   - Copy `90_Templates/_project_skeleton/` to `10_Projects/<project_name>/`.
2. **Scan Tech Stack (if codebase exists)**:
   - Inspect manifest files (`package.json`, `build.gradle`, `pyproject.toml`, `Cargo.toml`, `CMakeLists.txt`, `docker-compose.yml`) to identify languages, versions, and test commands.
3. **Draft L1 Core Rules (`01_Core_Rules/`)**:
   - `system_architecture.md`: Document repo topology (monorepo vs `server`/`web` split), runtime environment, and layer boundaries.
   - `coding_standards.md`: Skip generic naming rules. Record the **Top 5-10 high-risk agent pitfalls specific to this stack/version** and the **narrowest test commands**.
4. **Link Code Repo Entrypoint**:
   - Point the code repository's root `AGENTS.md` (or `CLAUDE.md`) to this vault's `AGENTS.md` and `10_Projects/<project_name>/`.
5. **Initialize Short-Term Memory**:
   - Populate `activeContext.md` (within **50 lines**) with the current milestone and first concrete task.
