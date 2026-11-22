# FreeLLMAPI + OpenBot auto-routing demo

A small demo of pointing OpenBot at a local [FreeLLMAPI](https://github.com/tashfeenahmed/freellmapi)
router so a single `auto` model routes across many free providers instead of pinning one model.

No API keys, passwords, mailbox addresses, or other credentials are stored in this repository.

## What is here

- `docs/setup.md` — the exact Windows steps used to wire the router into OpenBot
- `docs/providers.md` — providers checked, what worked, and why some sign-ups failed
- `scripts/probe.ps1` — a read-only probe of a local router; reads the key from an environment variable
- `examples/openbot-provider.example.json` — shape of the OpenBot custom-provider entry

## Result

Two custom providers in OpenBot:

| Provider | Models | Purpose |
| --- | --- | --- |
| `freellmapi` | 64 | Individual model ids |
| `freellmapi-auto` | 7 | `auto`, `auto:smart`, `auto:balanced`, `auto:reliable`, `auto:fast`, `auto:cheap`, `fusion` |

`auto` was verified to route across Google, OVH and Kilo in live calls, with failover observed.

## Safety

The probe never prints the key. Set `FREELLMAPI_KEY` in your shell before running it.
Never commit a real key or a copied OpenBot provider config — the latter stores an encrypted secret blob.
