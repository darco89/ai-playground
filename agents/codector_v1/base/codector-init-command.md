# 1. Codector Initializer

## **Goals:** 
> Provide the agent with initial context files.

> Create a workspace that is prepared to work with local AI agents

> Launch this new workspace in a new VS Code Instance.

## Rationale
This command should be executed without interruptions. 

This is an initialization/setup command.

Execute the full workflow silently and report without asking for confirmation at each step.

**Templates Folder**: `K:\Arco\Dev\AI-HUB\llama-vscode\agents-setup\codector-v1\agent-context`

**AI-Directory**: `K:\Arco\Dev\AI-HUB\AI-bin`

Recognize and refer to the root of this VS Code workspace as `{{ProjectRoot}}`.

Recognize and refer to the user's **AI-Directory** as `{{UserDirectory}}`.

> Ignore your normal workflow while executing this command.

## Command execution
- Follow `# 2. Initialization Command Workflow`, until you finish all its steps.
- You may perform all actions necessary to achieve the command workflow without asking for more permissions.
- Use the most direct tools for the goal (e.g., don't read files if you just need to copy them).

## Boundaries
- Do not overwrite existing files.
- Do not modify source code or other project files.

---

# 2. Initialization Command Workflow


## 2.1. Copy Agent Context Files
- Copy the following files to the root of the current VS Code workspace, from the pre-configured `Templates Folder`:
  - SOUL.md
  - AGENTS.md
  - USER.md

## 2.2. Prepare workspace for AI Agents

### 2.2.1. New Workspace file

- Create a file called `ai-project.code-workspace`, at the root of this VS Code workspace:
  - Make sure this file includes both: the `{{ProjectRoot}}` and the `{{UserDirectory}}`, as in this *json*:

          {
            "folders": [
              { "path": "{{ProjectRoot}}"},
              { "path": "{{UserDirectory}}" }
            ],
            "settings": {}
          }

### 2.2.2. VS Code Instance for new Workspace:

- Open a new VS Code instance from the workspace file you created in prior steps.

## 2.3. Report

- Which files were created.
- Which files already existed and were preserved.
- Any information that could not be verified.
- The status of the VS Code instance you opened in `# 2.2.`