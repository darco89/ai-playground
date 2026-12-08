# Initialize Agent Context Files

Copy files from the pre-configured `Initialization Folder`, to the root of this workspace.
Create shortcuts in this current workspace root, for this:
- auto_memory.lnk - should redirect to the persistent `llama-vscode.auto_memories` directory path
- shared_rules.lnk - should redirect to the persistent `llama-vscode.agent_rules` directory path

## Safety

- Discover if files already exist before creating anything.
- Never overwrite existing files.
- If any target file already exists, preserve it and report that it was skipped.
- Do not modify source code or other project files.

## Completion

Report:
- Which files were created.
- Which files already existed and were preserved.
- Any information that could not be verified.
