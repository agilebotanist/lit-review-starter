# Choose an agent and a model

The workflow is the same in every agent: each reads `AGENTS.md`, which points it to the
`lit-review` skill. What changes is the model behind it, and so how much you must check.

## Our picks, as of December 2026

From a small set of runs on 2026-12-07 and 08: the five tests on one paper, eight syntheses
of one thesis section, 56 reviews of those syntheses, and seven searches for one section,
one run per model. Another paper, section or month may order them differently; run the
tests before you trust a model.

| | Pick | Why, in our runs | You pay |
|---|---|---|---|
| Best single | Claude Code with Opus 5.5 | Best synthesis (8.5 of 10), best reviewer (33 of 35 known errors), with Sonnet the only search to find He et al. | Claude Pro, €20 a month |
| Best combination | Opus writes; Hy4 Flash and Codex review | On Opus's own insight, Hy4 caught the design and style errors and Codex the metric mismatch: together all three | €20 a month, plus 2 cents a review |
| Best cheapest | Qwen4 35B-A3B writes (pi + OpenRouter); Hy4 Flash and Codex review | Second-best synthesis (7.5 of 10) for 5 cents, tests for 2 cents, about a cent a paper; the two reviewers caught 4 of its 5 errors | about $1 for a whole review, from $10 of credit |
| Free | Codex on a free ChatGPT account | Passes every test and is fast; its synthesis reached 3 of 10, so use it as a reviewer | free, with monthly limits |

Even the best single model needs a second one: Opus wrote two statements the papers do not
support, and checking its own insight blind it found two of its three errors. Hy4 Flash is
slow, about a quarter of an hour a review; DeepSeek V4.1 Flash is the faster second
reviewer (3 minutes, 5 cents). Search depends on your queries more than on the model: no
model found the refactoring studies the real review rests on, because `topic.md` does not
ask for them. Evidence: [synthesis and reviews](../example/5-synthesise/README.md),
[search](../example/2-search/README.md), [tests](../../tests/README.md).

## What we tested

All on 2026-12-07, with the five tests in [tests/README.md](../../tests/README.md), which has
the times, tokens and what went wrong in each run.

| Route | Agent | Model | Cost | Tests passed |
|---|---|---|---|---|
| Free account | Codex | default (GPT-6 Luna) | free ChatGPT account | 5 of 5, T3 after a rerun |
| Paid plan | agy | default (Gemini 4 Hydrogen High) | Google AI Plus or higher | 5 of 5 |
| Paid plan | Claude Code | Opus 5.5 or Sonnet 5.5 | Claude Pro or higher, or an API key | 5 of 5 with each |
| $10 of credit, once | pi | `openrouter/deepseek/deepseek-v4.1-flash`, `openrouter/tencent/hy4-flash`, `openrouter/thinkingmachines/inkling-2-small`, `openrouter/z-ai/glm-5.3-flash` | 1 to 6 cents a paper | 5 of 5 each |
| $10 of credit, once | pi | `openrouter/thinkingmachines/inkling-2-mini` | 4 cents a paper | 4 of 5 (T3: an invented date) |
| Free key | pi | `nvidia/thinkingmachines/inkling-2-small` | free NVIDIA key | 5 of 5 |
| Free key | pi | `openrouter/nvidia/nemotron-3-ultra-550b-a55b:free`, `openrouter/nvidia/nemotron-3.5-super-vl:free` | free OpenRouter account | 4 of 5 each |
| Free, no key | opencode | `opencode/deepseek-v4.1-flash-free`, `opencode/nemotron-3.5-super-vl-free`, `opencode/hy4-flash-free` | free inside opencode | 4 of 4 each (T5 refused by the free limit) |
| Local | pi + llama.cpp | Gemma 4 12B QAT, 64k context | free, nothing leaves your machine | 5 of 5 |
| Local | pi + llama.cpp | Ternary Bonsai 2.5 27B, 32k context | free, nothing leaves your machine | 3 of 4 |
| Local | pi + llama.cpp | Inkling 2 Mini, 32k context | free, nothing leaves your machine | 2 of 4 |

"Of 4" means T5, the relevance test, has not run on that route yet. One run per model is
not a ranking: the same free model passed the DOI test in one run and failed it in the
next. Run the tests again whenever you change models.

Start with an account you already have. A free ChatGPT account is enough for Codex. With no
account to use, put $10 of credit on OpenRouter and run pi with DeepSeek V4.1 Flash or Hy4
Flash, or Inkling 2 Small for speed: on our example paper they read about as deep as Claude Code (see
[4-summarise](../example/4-summarise/README.md)). Qwen4 35B-A3B, tested a day later, passed
all five tests in three minutes for 2 cents. Setting up pi: [pi/](pi/README.md).
Synthesis is different: on four papers, every model got the numbers right, but the cheap
ones reached about two thirds of Opus's reasoning, and every model, Opus included,
overstated at least one finding (see [5-synthesise](../example/5-synthesise/README.md)). It
is one run per chapter section, so that is the step where a stronger model pays. A review
of the insight by a cheap model from another vendor costs a few cents and caught most of
those overstatements.

## How far the free routes go

Measured on 2026-12-07. Providers change these often.

| Route | Limit | What it means for a review |
|---|---|---|
| Codex on a free ChatGPT account | one allowance per 30 days: about 50 million input tokens and 370k output (our 19 sessions used 7% of it) | 50 to 100 papers a month |
| opencode free models | a daily limit per model, reset at 00:00 UTC | about one paper a day per model |
| OpenRouter `:free` models | 50 requests a day, 1,000 after $10 of credit | about one paper a day, 30 with the credit |
| NVIDIA build key | about 40 requests a minute | slow, but no daily cap met in our runs |

OpenAI publishes no figure for Codex's free tier; the numbers above come from Codex's own
session logs. opencode's reset time comes from the `retryAfterMs` in its refusals.

Free providers may log or train on what you send. On opencode the "Contributor" free
models are free in exchange for training on your prompts. Keep unpublished results and your
supervisor's comments out of all of them.

## What a whole review costs you

A review the size of the one behind our example (48 papers) is about 100 paper-sized runs
(convert, summarise, check) once search, snowballing, relevance scores, insights and reruns
are counted. What that means for you, measured on 2026-12-07:

| Route and model | You pay | How far it goes |
|---|---|---|
| Codex on a free ChatGPT account | nothing | about 50M tokens a month: 50 to 100 papers |
| Claude Code + Sonnet or Opus on Claude Pro | about €20 a month | 5-hour and weekly usage windows; Sonnet goes further than Opus |
| OpenRouter + Hy4 Flash | $10 of credit, once | about $1 for the whole review ($0.01 a paper) |
| OpenRouter + Qwen4 35B-A3B | $10 of credit, once | about $1 ($0.01 a paper, about a minute each) |
| OpenRouter + DeepSeek V4.1 Flash | $10 of credit, once | about $3 ($0.03 a paper) |
| OpenRouter + Inkling 2 Small | $10 of credit, once | about $3 ($0.03 a paper, about a minute each) |
| OpenRouter + GLM 5.3 Flash | $10 of credit, once | about $6 ($0.06 a paper) |
| OpenRouter free models | nothing ($10 of credit lifts the limit) | 50 requests a day, about one paper; 1,000 a day with the credit |
| Gemma 4 12B on your own 16 GB Mac | nothing | about half an hour a paper |

Use a plan, not an API key: at API prices Claude Code reported about $1.15 a paper on
Sonnet and $1.50 on Opus, so $110 to $150 for the review. We have not measured how many
papers one Claude Pro window holds.
Plans have quotas too: on 2026-12-07, after a day of our tests, agy on a Google AI plan
stopped halfway through a synthesis with "Individual quota reached", to reset six and a half
days later.

## OpenRouter: spend the $10, skip the free models

OpenRouter's free tier is not worth planning a review around. Models whose id ends in
`:free` allow 50 requests a day, and one summarised paper takes 20 to 30: about one paper a
day. The free models were also the weaker ones in our tests. Both Nemotron models passed 4
of 5: in one run Nemotron 3 Ultra reported that a DOI "does not exist in CrossRef" (it
does), and Nemotron 3.5 Super VL ran out the 15-minute limit on the verification test,
which Inkling 2 Small finished in half a minute. The free list changes often: on 2026-12-07
it held Nemotron and Gemma, and no Qwen or DeepSeek. Free providers may also log what you
send.

A one-time $10 of credit lifts the free models to 1,000 requests a day, but the same credit
pays for paid models that did better. One paper (test T3) was billed $0.01 on Hy4 Flash and
Qwen4 35B-A3B, $0.03 on DeepSeek V4.1 Flash and Inkling 2 Small, and $0.06 on GLM 5.3 Flash,
and all five passed all five tests. A paper stays this cheap because most input tokens are the same
context sent again on every turn, served from cache at a tenth of the price or less: of
Inkling 2 Small's 963k input tokens over the five tests, 847k came from cache. $10 covers a
whole review with room for reruns.

Two things to check on the key at [openrouter.ai/keys](https://openrouter.ai/keys): its
spending limit (a key capped at $0 is refused with "Key limit exceeded"), and that the model
id you give pi has no `:free` suffix.

opencode's free models need no account, but allow about one paper a day per model, and its
[Go plan](https://opencode.ai/docs/go/) ($10 a month) gives less than OpenRouter's one-time
credit: we do not recommend it for a review.

Money buys speed and fewer waits, not correctness. Every route still needs the checks.
