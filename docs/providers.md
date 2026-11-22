# Provider observations

These notes are from one Windows machine in November 2026. Free tiers change often;
check the router's model catalog before relying on any of this.

## Enabled without keys

FreeLLMAPI's **Keys** page offered seven no-key providers. Enabling them took one click and
required no account. The chat-relevant ones:

| Provider | Note |
| --- | --- |
| Kilo Gateway | Anonymous `:free` routes |
| OVH AI Endpoints | Anonymous tier, low per-IP rate limit |
| AI Horde | Community queue, slow but keyless |

After enabling, four `auto` probes routed to OVH, Kilo and Google, confirming real cross-provider routing.

## Sign-up outcomes

| Provider | Result | Reason |
| --- | --- | --- |
| Groq | Verification email received, sign-up rejected | `signup_blocked` for the disposable mailbox domain |
| Mistral | Registration HTTP 400 | Same domain rejection |
| Hugging Face | Reached profile step | hCaptcha image puzzle |
| Aion Labs | Blocked | Cloudflare Turnstile requires a person |
| Requesty | HTTP 403 | "Temporary email services are not supported" |
| Proton Mail | No account | Human-verification iframe blocked form input |
| Atomic Mail | No account | Sign-up HTTP 412; login then failed |

## Providers the upstream repo flags as not free-email friendly

From FreeLLMAPI's own provider documentation:

- Reka and AINative: no free tier for new accounts
- Sail: requires a payment method for recurring credit
- ModelScope, Qianfan and Volcengine: Chinese real-name verification required
- OpenCode Zen: free roster locked to the OpenCode client
- SambaNova: free tier permanently retired

## Takeaway

A disposable inbox is good enough to prove a router works and to read a verification message,
but mainstream AI providers reject it. For real accounts use a normal, established email domain,
and expect at least one human verification step on most sign-up flows.
