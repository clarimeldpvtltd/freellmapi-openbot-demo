# Setup (Windows)

## 1. Confirm the router

FreeLLMAPI's desktop app serves an OpenAI-compatible API on a local port:

- Base URL: `http://127.0.0.1:31415/v1`
- Chat path: `/v1/chat/completions`
- Unified key: from the dashboard's **Keys -> Unified API key** page

The dashboard also has a **Keys -> Unified API key** tab with ready-made `auto` and `auto:fast` curl examples.

## 2. Understand the routing model ids

From the FreeLLMAPI API reference:

| Model id | Behaviour |
| --- | --- |
| `auto` | Follows the active fallback chain |
| `auto:smart` | Favours the highest-intelligence models |
| `auto:balanced` | Default blend: reliability first, then speed and intelligence |
| `auto:reliable` | Favours recent success rate |
| `auto:fast` | Favours measured speed |
| `auto:cheap` | Budget-leaning (all models in the pool are already free) |
| `auto:<profile>` | Routes through a named fallback-chain profile |
| `fusion` | Fans out to several models and synthesises one answer |

These are router entries, not catalog models, so they are not returned in the normal model list.
Pick the strategy in the FreeLLMAPI dashboard's **Models** page (Manual / Balanced / Smartest /
Fastest / Most reliable / Custom), or override it per request with an `auto:*` suffix.

## 3. Add the provider to OpenBot

In OpenBot: **Settings -> Providers -> Custom provider -> OpenAI-compatible endpoint**.

- ID: `freellmapi-auto`
- Name: `FreeLLMAPI Auto`
- Base URL: `http://127.0.0.1:31415/v1`
- Models: the seven routing entries listed above
- Runs on: OpenCode

A second provider keeps the 64 individual model ids. OpenBot caps one provider at 64 models,
so the routing entries live in their own provider pointing at the same endpoint.

The model picker has a separate **Custom** tab — switch there to see these entries.
OpenBot re-reads providers when the running task ends or the app restarts, so a freshly saved
list may not appear in the current thread's picker.

## 4. Verify

`scripts/probe.ps1` lists the available models and sends a short chat request to each `auto:*`
variant, printing the `X-Routed-Via` header so you can see which provider actually answered.

Set the key in your shell first:

```powershell
$env:FREELLMAPI_KEY = "your-unified-key"
./scripts/probe.ps1
```

## 5. Widen the pool without sign-ups

FreeLLMAPI has keyless providers. On the **Keys** page, under **No-key providers available**,
click **Enable all**. This adds providers such as Kilo Gateway, OVH AI Endpoints and AI Horde
with no account, email, or card. After that, `auto` genuinely spreads across providers instead
of falling back to the one or two platforms you have keys for.
