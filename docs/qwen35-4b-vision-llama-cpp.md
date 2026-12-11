# Qwen3.5-4B Vision Support with llama.cpp

## Purpose

Qwen3.5-4B is a vision-language model: it can process text and images.
The existing Q4_K_M GGUF contains the language model. Image
understanding requires a separate multimodal projector file, commonly
named `mmproj`.

This setup adds image input to the existing llama.cpp server without
replacing the language-model GGUF.

## Required files

  File                       Purpose              Approximate size
  -------------------------- ------------------ ------------------
  `Qwen3.5-4B-Q4_K_M.gguf`   Language model                2.78 GB
  `mmproj-F16.gguf`          Vision projector               672 MB

The `twoody/Qwen3.5-4B-GGUF` repository provides both files. Its model
card identifies the projector as converted from the same Qwen3.5-4B
model revision as its Q4_K_M language model.

-   Model repository: https://huggingface.co/twoody/Qwen3.5-4B-GGUF
-   Projector file:
    https://huggingface.co/twoody/Qwen3.5-4B-GGUF/resolve/main/mmproj-F16.gguf

The repository lists the projector at 672,423,488 bytes. This is the
file size, not a guarantee of the exact additional VRAM use during
inference.

## Download the projector

Example Ubuntu commands (adjust the directory if the existing Qwen model
is stored elsewhere):

``` bash
mkdir -p "$HOME/AI/models/Qwen3.5-4B"
cd "$HOME/AI/models/Qwen3.5-4B"

wget -O mmproj-F16.gguf \
  "https://huggingface.co/twoody/Qwen3.5-4B-GGUF/resolve/main/mmproj-F16.gguf"
```

If the language-model GGUF is already in this directory, keep it there.
Otherwise, use its actual path in the server command.

## Start llama-server with vision enabled

Add `--mmproj` to the existing Qwen server command:

``` bash
--mmproj "$HOME/AI/models/Qwen3.5-4B/mmproj-F16.gguf"
```

For example, the relevant part of a server command is:

``` bash
./build/bin/llama-server \
  -m "$HOME/AI/models/Qwen3.5-4B/Qwen3.5-4B-Q4_K_M.gguf" \
  --mmproj "$HOME/AI/models/Qwen3.5-4B/mmproj-F16.gguf" \
  --host 127.0.0.1 \
  --port 8080 \
  --jinja
```

Keep the other options from the existing launcher (context size, GPU
layer count, KV-cache types, Flash Attention, and so on). The example
above only illustrates where the projector argument belongs.

## Text-only and vision modes

The projector is loaded when the server starts. It is not a switch that
can normally be toggled per request.

Use two launcher modes:

  -------------------------------------------------------------------------------------
  Mode                    Server arguments                      Result
  ----------------------- ------------------------------------- -----------------------
  Text-only               Omit `--mmproj`                       No vision projector
                                                                loaded

  Vision                  Include                               Image input enabled
                          `--mmproj /path/to/mmproj-F16.gguf`   
  -------------------------------------------------------------------------------------

Switching modes requires stopping and restarting llama-server with the
other command. Both modes use the same language-model GGUF.

## VRAM considerations

The projector file is approximately 672 MB on disk. Its actual VRAM cost
depends on how llama.cpp loads/offloads it and on image-processing
workspace. Image input can also use additional memory depending on image
resolution and image-token settings.

By default, llama.cpp may offload the multimodal projector to the GPU.
If the build supports it, this option keeps the projector off the GPU:

``` bash
--no-mmproj-offload
```

This does **not** disable vision. It trades GPU memory use for CPU work
and may make image processing slower. Check the options supported by the
installed build before relying on it:

``` bash
./build/bin/llama-server --help | grep -i mmproj
```

A Q8 projector variant is listed by some other Qwen3.5-4B GGUF
repositories, at roughly 0.37 GB. Do not assume it is interchangeable
with every F16 projector: obtain it from a reputable repository for the
same model revision and validate it with the installed llama.cpp build.
The `twoody` repository referenced above supplies the F16 projector.

## Important: the client must send images

Loading `mmproj` enables image processing in llama.cpp, but it does not
by itself guarantee that llama-vscode can send images.

The client/tooling path must support image attachments and forward them
to the server using a compatible multimodal request format. Verify this
with an actual image or screenshot in llama-vscode.

## Suggested verification

1.  Start the vision-enabled server and confirm it loads the language
    model and projector without errors.
2.  Submit a test image containing clearly readable text and ask the
    model to transcribe it.
3.  Submit a screenshot with a simple visual question (for example, ask
    it to identify the main UI elements).
4.  Compare GPU memory use with the text-only launcher.
5.  Restart in text-only mode and confirm that the projector is no
    longer loaded.

## References

-   Qwen3.5-4B GGUF model card and projector details:
    https://huggingface.co/twoody/Qwen3.5-4B-GGUF
-   Exact F16 projector file:
    https://huggingface.co/twoody/Qwen3.5-4B-GGUF/blob/main/mmproj-F16.gguf
-   llama.cpp server options, including multimodal projector offload:
    https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md
-   llama.cpp multimodal usage:
    https://github.com/ggml-org/llama.cpp/blob/master/docs/multimodal.md
