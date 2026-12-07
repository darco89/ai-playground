
# Build Shared Rules

Read all Markdown files in the directory `codeknittle-shared-rules`, excluding:
- `llama-vscode-rules.md`

Combine their complete contents into a file called `llama-vscode-rules.md` at the root of the workspace.
Do not include any part of this file content in the final markdown.

Requirements:
- Preserve the original content of every source file.
- Separate each file into its own section using its filename (but properly enumerated) as the heading.
- Preserve the order of the source files consistently.
- Do not summarize, rewrite, or omit any instructions.
- Do not modify the individual source files.
- Verify that the consolidated file contains all source content.
- Finally, reenumerate all points apropriately given their order in the file.

The resulting `llama-vscode-rules.md` must be ready to use with the llama-vscode `agent_rules` setting.