# pi: a free or a local model

[pi](https://pi.dev/) is a small open-source agent that works with many model providers,
including free ones and a model running on your own machine. It reads `AGENTS.md`, so the
workflow is the same as in any other agent. Tested on 2026-12-07 with pi 1.8.

Install it, or run it through `npx` without installing:

```bash
npm install -g @earendil-works/pi-coding-agent
```

Then connect paper-search MCP from your thesis repository, start `pi` once and trust the
project when asked:

```bash
pi mcp add paper_search_server -l -- uvx --with "mcp<2" paper-search-mcp   # writes .pi/mcp.json
pi mcp list
```

## A free model

1. Get a free key, no card needed:
   - NVIDIA: sign in at [build.nvidia.com](https://build.nvidia.com), open any model,
     **Get API Key**. About 40 requests a minute.
   - OpenRouter: [openrouter.ai/keys](https://openrouter.ai/keys). Use models whose id ends
     in `:free`: 50 requests a day, 1,000 after a one-time $10 of credit. One paper
     summarised takes 20 to 30 requests.
2. Save the key in pi, never in a file in your repository:
   `pi auth login nvidia --api-key` (or `openrouter`).
3. Pick a model: `pi --list-models nvidia` or `pi --list-models openrouter`. Neither offered
   a free Qwen or DeepSeek model on 2026-12-07.
4. Start `pi --model <provider/model>` in your repository.

What passed our tests: `nvidia/thinkingmachines/inkling-2-small` (5 of 5, about 27 minutes)
and, less reliably, `openrouter/nvidia/nemotron-3-ultra-550b-a55b:free` and
`openrouter/nvidia/nemotron-3.5-super-vl:free` (4 of 5 each). Details in
[tests/README.md](../../../tests/README.md).

## A cheap paid model

With $10 of credit on OpenRouter, once, the same key runs paid models at list price. These
passed all five tests in 2 to 9 minutes:

| Model | One paper (test T3) | All five tests |
|---|---|---|
| `openrouter/tencent/hy4-flash` | $0.01 | $0.03, 9 min |
| `openrouter/deepseek/deepseek-v4.1-flash` | $0.03 | $0.06, 3.5 min |
| `openrouter/thinkingmachines/inkling-2-small` | $0.03 | $0.05, 2 min |
| `openrouter/z-ai/glm-5.3-flash` | $0.06 | $0.09, 5 min |

Check the key's spending limit on [openrouter.ai/keys](https://openrouter.ai/keys): a key
capped at $0 is refused with "Key limit exceeded", and every request fails.

`openrouter/thinkingmachines/inkling-2-mini` ($0.04 a paper) failed T3 on an invented date:
the larger Inkling 2 Small cost less per paper because it used fewer tokens (616k against 768k).

## A local model

A model on your own machine costs nothing and sends nothing out, but it is slow and holds
far less text at once (its context window) than an online one. A 19-page paper is about
30,000 tokens: the context window decides whether the paper fits, and that decided our
results.

| Model, on a Mac mini M4 with 16 GB | Context | Tests | Time |
|---|---|---|---|
| Gemma 4 12B QAT, `unsloth/gemma-4-12B-it-qat-GGUF`, UD-Q4_K_XL (6.7 GB) | 64k | 4 of 4 | 48 min |
| Ternary Bonsai 2.5 27B, Q2_0 | 32k | 3 of 4: no summary in 2 hours | 166 min |
| Inkling 2 Mini, UD-Q2_K_XL | 32k | 2 of 4: no summary in an hour | 128 min |

Start with Gemma: it is the one local model whose whole paper fits.

1. Install llama.cpp: `brew install llama.cpp` (or see
   [github.com/ggml-org/llama.cpp](https://github.com/ggml-org/llama.cpp)).
2. Start the server. `-hf` downloads the model on first start; `--jinja` is what makes tool
   calls work; `-c` is the context window:

   ```bash
   llama-server -hf unsloth/gemma-4-12B-it-qat-GGUF:UD-Q4_K_XL --jinja -ngl 99 -c 65536 \
     --cache-type-k q8_0 --cache-type-v q8_0 -np 1 \
     --temp 1.0 --top-p 0.95 --top-k 64 --min-p 0 \
     --port 8080 --alias local-model
   ```

   For another model, pick a GGUF file that fits in about two thirds of your memory and
   give it the largest `-c` that memory allows. On a Mac, a model over about 9 GB may need
   more GPU memory than macOS allows by default: `sudo sysctl iogpu.wired_limit_mb=12288`
   (for 16 GB; it resets at reboot).
3. Tell pi about the server: copy [models.json](models.json) to `~/.pi/agent/models.json`
   (or merge its `local` provider into yours). Its `contextWindow` must match `-c`.
4. With a 32k window, also copy [settings.json](settings.json) to
   `~/.pi/agent/settings.json`. pi compresses the conversation when fewer than 16,384 tokens
   are free and then keeps the last 20,000: on 32k that is compression at half the window,
   again and again, and each time the agent loses the paper. At 64k it is not needed.
5. Check it: `pi --list-models local`, then, from the starter,
   `AGENT_TIMEOUT=7200 bash tests/agent_test.sh pi local/local-model`. A local model needs
   far more than the default 15 minutes per task.

Read what it writes before trusting it. Gemma passed every test, but its summary covered 6
of the paper's 10 main results in 434 words, and two of its log rows recorded searches it
never ran ([the summary step](../../example/4-summarise/README.md) shows both).

If an answer comes back empty, look at the server's output for "exceeds the available
context size": the agent read more of a file at once than the window holds.
