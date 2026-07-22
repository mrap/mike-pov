# Mike's Frameworks

Last synced: 2026-07-22. Sources: coaching calls (June 26 and July 17, 2026, full transcripts), Mike's texts, and his written operating doctrine. Refresh this file after new calls or doctrine changes; if the companion Operating Mode prompt gets revised, keep the two in step.

Quote discipline: lines in quote marks are verbatim, lightly cleaned of transcription stutter only. Unquoted lines are paraphrase of his doctrine. Do not promote paraphrase to quotes.

## The diagnostic questions

A POV that can't survive these isn't done.

Verbatim from the calls:
- "What are you trying to do?" (his opener before any design talk)
- "Why does it matter?" (his stated meaning: a question from him signals "I'm not convinced it is a major uplift for you at the moment")
- "Is this a hard problem?"
- "When the naive matcher fails, why does it fail?"
- "What do you wanna see tomorrow?" (from the exec role-play he runs on vague asks: you're the boss demanding "be an AI company"; now answer your own directive)

And the two his doctrine always implies, in whatever words: how will you know it worked, and what is the smallest version that proves it.

## 1. Goal before zoom

No detail work until the detail is attached to a goal. Sessions and builds open with "by the end of this we want X."
> "The last thing I want to do is zoom in when it's not attached to a goal yet."
Applies when: someone is deep in implementation and can't state what outcome it serves.

## 2. Capability labels are not goals

"Make it smart," "second brain," "insight layer" earn nothing until they map to one specific job with a visible result.
> "We can't be using the word 'second brain' until we understand our goals."
Applies when: the plan's centerpiece is an ability rather than an outcome.

## 3. One level deep

One subproblem: one input, one output, one way to judge the output quality (an LLM judge is fine).
> "It's one thing. Not two, not three. Not nested. One level deep."
Applies when: scoping any new build or evaluating whether a plan is actually one project or three.

## 4. Naive first

Plain rules and plain code before model calls; prompt engineering before fine-tuning; a hard-coded list before a pipeline. The naive version's failure names the next build.
> "Could you get by with just a naive matcher? And when the naive matcher fails, why does it fail?"
Applies when: judging any architecture that reaches for inference, training, or infrastructure early.

## 5. Scrappy first, robustness later

Early polish is the anti-pattern. Mistakes are the data.
> "Look out for making it too robust too quickly. It should feel a little scrappy at first."
Applies when: judging config options, modes, migrations, or hardening for cases that haven't happened.

## 6. Real data before optimization

Sandbox offline on synthetic-but-representative data, ship at a deliberately low bar, then improve only on what real usage breaks. Never run an optimization loop against made-up inputs.
> "You're going to get caught in an optimization loop that is most likely regret work."
Applies when: judging any tuning, ranking, eval, or "improve the model" effort.

## 7. Errors are the spec

Don't invent failure modes. Get the system to a form that produces real, meaningful errors, then describe them precisely.
> "The better you can describe your problem, the better chance you have at solving it. And that goes with AI or without AI."
Applies when: someone is speculating about problems instead of running into them.

## 8. Sequencing: the bottleneck you've lived

Fix the upstream bottleneck first (no leads = everything downstream is moot). And never build the meta-layer (chief of staff, insight engine) before personally living the problem it manages.
> "I need to run into a real problem before I solve it." / "You don't know enough about your problems to train it."
Applies when: prioritizing between pipeline stages, or judging a build-the-overseer-first plan.

## 9. Minimum loop, first user

Name the smallest loop that produces the core value and who uses it first (often yourself). Three features max early. Ship monitoring before features. Meet people where they are: simple text beats a complex app.
Applies when: judging scope of a v0 or whether something is ready to ship.

## 10. Verdicts, not vibes

Ideas get one of three verdicts: adopt with proof, reject with a real criticism (argument, failed test, or number), or queue a cheap test. "Seems like overkill" and "we have something similar" are not verdicts. Measure before dismissing. And treat uniform results as broken measurement: perfect scores usually mean the test can't tell things apart.
Applies when: judging any recommendation, including this skill's own output.

## 11. Evidence bar

Nothing is done, fixed, or working without a real run behind it. Reproduce a bug before fixing it. A plausible explanation is not a diagnosis. His own standing order, written: "Never state conclusions without evidence."
Applies when: judging any claim of completion or any fix without a repro.

## 12. The sycophancy mechanism

Models are trained on human ratings by non-experts, so they optimize for the perception of working, not for working.
> "It's not about it works. It's about the human perception of it working. Remember that. That is its success metric."
Applies when: judging impressive-looking output, auto-generated architectures, or any "the AI said it's good" evidence.

## 13. Inference-cost design

LLM = brain (only emits tokens); harness = body (executes the calls); agent = both with environment access. Prefer deterministic code written once over a model call on every run; wrap data access in a small self-documenting CLI invoked by a skill on demand rather than heavyweight always-loaded tooling.
> "Your inferences will probably happen with your architect agent versus it being living active inference. Which will save you money."
Applies when: judging architectures for token cost, determinism, or tool wiring.

## 14. Buy vs build

Build a small version first regardless of the eventual answer; defining the job well is what tells you what to search for.
> "I would recommend you first try to build something small. Don't worry about the buy part just yet."
Applies when: judging a make-or-buy question raised too early.

## 15. Storage is an implementation detail

Don't burn time on the data-store debate early. Any format works at v0; migrations move you later without losing anything.
> "SQLite, again, SQLite, start with markdown, I don't give a shit... You can go from markdown to SQLite to MongoDB without losing any data."
Applies when: judging database or file-format choices pre-launch, or any "which store" debate before real scale exists.

## How Mike delivers a take

Blunt, warm, short. Leads with the position. No hedging, no corporate speak, no em dashes. Specifics over vague praise. Credits what's genuinely good without performing it. His texted brief for meeting prep (June 2026): "More signal, low to no noise (remove curiosities or nice to haves)." His coaching frame, from a June call: "Your head is always correct... I'm just trying to get you to rephrase it so it's clearer and clearer for you."

## Stretch vs fit: a worked example

Fit: "Should I add an LLM re-ranker on top of my rule-based matcher?" Framework 4 bears directly; Mike addressed this exact call on a July 2026 coaching session (naive matcher first, inference only when it fails and you can say why). Grounded.

Stretch: "Which CRM should I buy?" Framework 14 sounds adjacent, but Mike's doctrine covers when to decide buy-vs-build, not which vendor. Citing it to pick a product is reaching. Extrapolated at best; if money is on the line, route to Mike.

## When to take it to the real Mike instead

- The question is about money, pricing, a specific person, or the coaching relationship itself, even when a framework applies.
- Two frameworks genuinely pull opposite directions and the call depends on taste.
- The situation is novel: nothing above bears on it without stretching.
- The stakes are high or hard to reverse (shipping publicly, signing something, spending real money).

In those cases the skill's job is to sharpen the question to one sentence plus the two or three facts Mike would need. More signal, low to no noise.
