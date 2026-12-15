# AI-PLAYGROUND

> PROJECT USED TO TEST AI AGENTS MODELS IN A CONTROLLED WORKSPACE.

Used to test AI Models' tool calling, mcp integrations, model add-ons, workflows, commands, scripts, etc.

# HOW TO USE AI-PLAYGROUND

Load the model you want to test as Tools, Chat, Embed, or whatever type you would like to use it as.
Create an agent. Give it simple instructions and start by testing llama-vscode tools calling.
Go from there.

> Create a folder per agent. Codector_v1 is my VS Code Assistant, here as an example.

Creating agents with llama-vscode: 
1. Ctrl+Shift+A -> Add Agent -> Set basic System Instructions (see codector-instructions.md)
2. Create the agent-context files: AGENTS.md, USER.md and SOUL.md (that will be the base context of your agent)
3. Create an `init command` (useful to setup the agent in new projects workspaces):
  3.1. Load the agent-context files to the root of the directory.
  3.2. Create a VS Code workspace file that also loads a folder where you share Agents data (inputs, outputs, reports, etc)
    This is useful so your agents have access to folders outside the main project directory (since they are limited to workspace's scope).
4. Make sure llama-vscode shared rules fit to the agent role, or change accordingly.

> You should be able to test your agent here first. Then I suggest you use an `init command` to load your agent into other workspaces effortlessly, along with useful directories that he can work on (with other agents too), outside of your main project.