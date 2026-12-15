# Agents Directory

> This folder is exclusive for files that are ready to be used by AI models in VS Code.

As I configure, develop and improve agents, I will "publish" them in this folders structure, under `/agents`.

> This directory contains sub-folders per agent, including all files related to its configuration.

> Each sub-folder should also contain a `readme.md` for the agent itself.

## agent-context directory

Store the files AGENTS.md, USER.md, SOUL.md here.

## base directory

Store llama-vs-code System Instructions for agent.
Store a command to initialize the agent and bring the 'AI-Shared-Directories' (inputs, outputs, ideas, etc..) to VS Code Workspace.

## llama-extra-rules directory

These rules are part of llama-vscode features.
These rules are not part of the agent itself, but the agent was created having them in mind.
Include these rules in your shared rules file, or in another one of the context files.

## model-launchers directory

My inference server is running in local virtualized Ubuntu. 
These files are used just to keep track of the scripts/arguments used to launch the agents.
A shortcut for their true location in Ubuntu is here aswell.
