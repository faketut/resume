#import "../../../template.typ": project

// TODO(metrics): replace the TODO placeholders with real numbers from the repo —
// e.g. call volume tested, booking rate, p95 turn latency, retry success rate.
#project("VoxFlow | Twilio, Ultravox, n8n", url: "https://github.com/faketut/VoxFlow")
- Built a bidirectional Twilio–Ultravox WebSocket bridge with a call-state machine covering greeting, verification, and appointment scheduling, so a caller is verified and booked end to end without a human agent.
// - Hardened booking delivery with timezone-aware calendar writes, HMAC-SHA256-signed webhooks, and exponential-backoff retries; *TODO: XX%* of test calls reached a confirmed slot with no dropped callbacks.
