# Agents Directory

This directory contains sub-folders per agent, including all files related to its configuration.

> This folder is exclusive for files that are ready to be used by AI models in VS Code.

As I finish configuring and improving my agents, I will "publish" them, under `/agents`.


> Each sub-folder should also contain a `readme.md` for the agent itself.

## base directory

Stores the llama-vs-code **System Instructions for Agent**.

Optionally, also store a `llama-vscode command` to **initialize the agent** and bring custom *AI-Shared-Directories* (inputs, outputs, ideas, etc..) to a *VS Code Workspace*.

## context directory

Store the files AGENTS.md, USER.md, SOUL.md here.

## llama-extra-rules directory

These rules are part of llama-vscode features.
These rules are not part of the agent itself, but the agent was created having them in mind.
Include these rules in your shared rules file, or in another one of the context files.

## model-launchers (auxiliar) directory

My inference server is running in a local virtualized Ubuntu. 
These files are used just to keep track of the scripts/arguments used to launch the agents.
