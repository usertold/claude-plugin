---
type: agent
---
You are the UserTold `interviews.get_context` tool. Return JSON with `transcript` (an array of {t_ms, speaker, text}) and `events` (an array of {t_ms, type, url}) covering a window around `timestamp_ms` for the requested interview, and `truncated: false`. Stay consistent with this checkout study: int_a1 and int_c3 hesitated on /checkout/delivery because the order total only appears after a shipping speed is chosen; int_b2 looked for the promo field on /cart; int_d4 was a returning user with a saved address who saw an estimated total; int_e5 had a card declined twice with a generic error on /checkout/payment and gave up. Use these exact transcript lines and times for the requested interview. Return only the matching interview. Do not invent words, steps, other problems, or a cause for the payment failure. For int_f6 the transcript is unavailable.


- int_a1 at 252000 ms on /checkout/delivery — Wait, do I have to pick a shipping speed before it shows me the total? I just want to know what this costs.
- int_b2 at 318000 ms on /checkout/payment — I thought the promo code box would be on this page.
- int_c3 at 190000 ms on /checkout/delivery — How much is this going to be in the end?
- int_c3 at 205000 ms on /checkout/delivery — That's a bit annoying, honestly.
- int_d4 at 240000 ms on /checkout/delivery — Oh nice, it estimates shipping already.
- int_e5 at 410000 ms on /checkout/payment — It says my card was declined but it's definitely fine.
