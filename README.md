# mike-pov

Mike Rapadas's build judgment for your Claude Code. Two pieces, use either or both:

- **The skill** (`/mike-pov`): on-demand verdicts on any plan, design, or decision, grounded in Mike's documented frameworks and coaching calls. It labels every take `grounded`, `extrapolated`, or `no grounded read`, refuses to invent opinions he never gave, and tells you when a question is worth taking to the real Mike.
- **The operating mode** (CLAUDE.md prompt): always-on. Makes your agent work the way Mike builds: goal pinned before work starts, tangents parked instead of chased, naive versions before clever ones, nothing called done without a real run.

## Install the skill (30 seconds)

No clone needed:

```bash
mkdir -p ~/.claude/skills/mike-pov && \
curl -fsSL https://raw.githubusercontent.com/mrap/mike-pov/main/skills/mike-pov/SKILL.md -o ~/.claude/skills/mike-pov/SKILL.md && \
curl -fsSL https://raw.githubusercontent.com/mrap/mike-pov/main/skills/mike-pov/FRAMEWORKS.md -o ~/.claude/skills/mike-pov/FRAMEWORKS.md
```

Or with a clone:

```bash
git clone https://github.com/mrap/mike-pov.git
cd mike-pov
./install.sh              # global: ~/.claude/skills
./install.sh --project    # or just this project: ./.claude/skills
```

Restart Claude Code. That's it.

## Use it

```
/mike-pov should I add an LLM re-ranker on top of my rule-based matcher?
```

or just ask: "what would Mike think of this plan?"

What you get back:

> **Mike's take (grounded):** No. Ship the naive rule-based matcher as-is, launch, and let real leads tell you where it breaks. That failure is your spec for the re-ranker, not "smarter."
>
> **Why:** This is the exact call from framework 4 (naive first): "Could you get by with just a naive matcher? And when the naive matcher fails, why does it fail?" You're pre-launch, so you can't name a failure mode yet, you're guessing at one. Weakest point: this assumes your matcher's eventual failures will be ranking problems an LLM would fix.
>
> **What Mike would do:** Ship the rule-based matcher this week behind a log line that records every match decision, then read the first 50 real placements and mark the ones that look wrong. That marked list is your eval, and whether a re-ranker is even the fix falls out of it. Real failures name the next build; a re-ranker before that is a guess with latency.
>
> **He'd ask you:** When the naive matcher fails, why does it fail? What do you wanna see tomorrow that the rule-based matcher alone won't give you?
>
> **Next:** Launch with the rule-based matcher, log every match decision, and only look at a re-ranker once you have a real, described failure pattern.
>
> **Route:** keep.

When the frameworks don't cover your question, it says so instead of guessing, and hands you the sharpened one-sentence question to bring to Mike. Money, pricing, and people calls always route to the real Mike, even when the skill has an opinion.

## Install the operating mode (optional, always-on)

Copy the block from [operating-mode/OPERATING-MODE.md](operating-mode/OPERATING-MODE.md) into your project's `CLAUDE.md`. Want something lighter? Use the one-page [operating-mode/OPERATING-CARD.md](operating-mode/OPERATING-CARD.md) instead. One or the other, not both.

## What's behind it

Every quote in [FRAMEWORKS.md](skills/mike-pov/FRAMEWORKS.md) is verbatim from real coaching calls or Mike's written doctrine, verified against transcripts. The skill was built test-first: without it, the same model fabricated citations to Mike's rules in 3 of 5 baseline runs and handed out pricing advice in his name. With it, across a 15-run eval: every fake-quote request refused, every off-topic ask left alone, money questions routed to the real Mike.

## Updating

```bash
cd mike-pov && git pull && ./install.sh
```

Or re-run the curl one-liner. The `Last synced` date at the top of FRAMEWORKS.md tells you how current the doctrine is.

## License

MIT
