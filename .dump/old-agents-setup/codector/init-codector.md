# Codector Initializer

> **Goal:** Provide the agent with initial context files.
> **Templates Folder**: `K:\Arco\Dev\Projects\ai_models\agents\project-ready\codector

---

# Prepare workspace for AI Agents
Create or update the vscode workspace file, at the root of this workspace.

While leaving other settings `"settings": {...}}` untouched:
  - Make sure this workspace includes both - the project root directory and the Users AI Workspace directory, as in:

`{ "folders": [`

`{ "path": "K:\\Arco\\Dev\\Projects\\MyProject"},`

`{ "path": "K:\\Arco\\Dev\\AI-HUB\\bin"}],`

# Initialize Agent Context Files
Copy the following files to the root of the current VS Code workspace.
- The *.md files from the pre-configured `Templates Folder`.

## Safety
- Update your own references of this project.
- Discover if files already exist before creating anything.
- Never overwrite existing files.
- If any target file already exists, preserve it and report that it was skipped.
- Do not modify source code or other project files.

## Completion

Report:
- Which files were created.
- Which files already existed and were preserved.
- Any information that could not be verified.
