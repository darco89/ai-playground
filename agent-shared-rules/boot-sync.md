# Boot Synchronization

1. On agent startup, synchronize the memory folder:
   - Source (authoritative):
     K:\Arco\Dev\Projects\ai_models\agent-memories
   - Destination:
     C:\Users\Diogo\AppData\Roaming\Code\User\workspaceStorage\965ba69c720869228d8f66f312d2edb1\ggml-org.llama-vscode\auto_memory

2. Perform a one-way synchronization from source to destination.
3. Preserve the source files; never modify or delete them during synchronization.
4. Remove destination files that no longer exist in the source directory. Never delete or modify source files.
4. Verify that synchronization completed successfully.
5. Report the result, including errors or files that could not be synchronized.
6. Do not claim success without verification.