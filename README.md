# **AI-Playground:**  Agents with *llama-vscode* and *llama.cpp*

> Project used to test AI agents models in a "controlled" workspace.

This is the first project I do to learn about agentic programming.

> **Stack:** AI-Model with inferece by `llama.cpp` (*localhost:8080*) <-> `llama-vscode` Custom Model (in ***VS Code***).

I use it to test AI Models' context, tool calling, mcp integrations, model add-ons, workflows, commands, scripts and collaborative planning and tasks execution.

`Ctrl+Shift+A` -> open *llama-vscode Pane*

`Ctrl+Shift+M` -> open *llama-vscode Menu*

# How to use AI-Playground

Make sure you have your **model** already **running** with `llama.cpp`.

Create a **new Tools Model** (or whatever type you would like to use) with `llama-vscode` - pointing to your own model running on `llama.cpp`. 

Create an **Agent**. Give it **Tools** and simple **System Instructions** (via *llama-vscode* pane) and start by testing *llama-vscode* tools calling compatibility.

**Ready to start!**

> Add a folder under **playground** directory, for the new agent: 

- Play around with the configurations available (instructions, context, etc). Use tools, create commands, try MCPs.

- When happy with the agent behavior, separate good files from the playground dump. 

> **Codector_v1** is my first final result of this playground - a VS Code Assistant, available here as an example. Use it as your own assistant, or build one yourself based on its files.

## Creating Agents with *llama-vscode*: 
1. `Ctrl+Shift+A` -> **Add Agent** -> **Set basic System Instructions** (see codector-instructions.md)

2. Create/update the agent-context files **in the root of this project:** `AGENTS.md`, `USER.md` and `SOUL.md` (that will be the starting context of your agents sessions).

### When happy with the agent behavior:
I suggest the creation of an `init command` to load the agent context into other workspaces effortlessly, along with useful directories that he can (collaboratively) work on, outside of this project.

3. Create an `init command` that achieves:
  - 3.1. Load the agent-context files to the root of the directory.

  - 3.2. Create a VS Code workspace file that also loads a folder where you share Agents data (inputs, outputs, reports, etc)
    This is useful so your agents have access to folders outside the main project directory (since they are limited to workspace's scope).

4. Make sure llama-vscode shared rules fit to the agent role, or change accordingly.

> by: [darco89](https://github.com)