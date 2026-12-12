# Attribution

Everything this repository publishes is in [LICENSE](./LICENSE) — MIT, my own work.
Everything it *installs* belongs to someone else, and this file says who.

**This file is generated.** Edit [`skills.json`](./skills.json) and run
`python3 scripts/attribution.py`. `python3 scripts/attribution.py --check` fails CI when
the two disagree, so a new source cannot land without its credit.

Third-party skills are not vendored in this repository. They are fetched from upstream into
the live skill store (`~/.agents/skills`) by
[`install-skills.sh`](./install-skills.sh).

## Skills installed from upstream

| Source | Author | Licence | Skills |
| --- | --- | --- | --- |
| [browser-use/browser-use](https://github.com/browser-use/browser-use) | Gregor Zunic | MIT | `browser-use` |
| [cursor/plugins](https://github.com/cursor/plugins) | Lauren Tan | MIT | `in-your-own-words` |
| [mattpocock/skills](https://github.com/mattpocock/skills) | Matt Pocock | MIT | 40 skills — `ask-matt`, `chief-of-staff`, `claude-handoff`, `code-review`, `codebase-design`, `diagnosing-bugs`, … |
| [sybil-solutions/inference-optimisation-skill](https://github.com/sybil-solutions/inference-optimisation-skill) | Sybil Solutions | MIT | `inference-optimisation` |
| [sybil-solutions/skill-distill](https://github.com/sybil-solutions/skill-distill) | Sybil Solutions | MIT | `skill-distill` |
| [vercel-labs/skills](https://github.com/vercel-labs/skills) | Vercel, Inc. | MIT | `find-skills` |

## Tools these skills depend on

| Tool | Author | Licence | Used by |
| --- | --- | --- | --- |
| [`ai-data-extraction`](https://github.com/sybil-solutions/ai-data-extraction) | Sybil Solutions | MIT (declared in the README; no LICENSE file upstream) | `ai-data-extraction` — the published wrapper skill, whose `scripts/install-toolkit.sh` clones it to `~/.local/share/ai-data-extraction` |
| [`codebase-memory-mcp`](https://github.com/DeusData/codebase-memory-mcp) | DeusData | MIT | `code-discovery` — the code graph it queries, and `scripts/cbm-here.sh` |
| [`skills`](https://github.com/vercel-labs/skills) | Vercel, Inc. | MIT | `install-skills.sh` (`npx skills@latest add`), and `skills-install` |

## Notes

**`cursor/plugins`** — One skill from the pstack plugin at pstack/skills/in-your-own-words (the installer's lock records the same file under harness/pstack/claude-code/skills/). A user-invoked (/in-your-own-words) prompt that restates the user's goals and problem; disable-model-invocation is true, so it never fires on its own. The pstack plugin manifests declare MIT and author Lauren Tan, though the repository root carries no LICENSE file. Installed locally only; never vendored or published.

**`mattpocock/skills`** — The main third-party source. All 40 upstream skills are installed, including prototype (its former name collision with emilkowalski/skills is gone now that source was removed). Six local names are outdated because upstream renamed or withdrew them: diagnose -> diagnosing-bugs, to-issues -> to-tickets, to-prd -> to-spec, write-a-skill -> writing-for-agents (via writing-great-skills). caveman and zoom-out were removed outright with no successor. Update with 'npx skills@latest update -g', then re-link the harnesses. See AGENTS.md.

**`vercel-labs/skills`** — The skills-ecosystem search skill. Installed project-scoped in this repo (~/home/.agents/skills) so omp's enableAgentsProject=false keeps it out of the prompt; use it by reading its SKILL.md, or install with -g if a global copy is wanted.

**`sybil-solutions/skill-distill`** — Manual install: `npx skills add` rejects upstream's SKILL.md because the unquoted description contains 'looping: write' (invalid YAML). Installed into ~/.agents/skills from the repo's skills/skill-distill with that one description rewritten as a YAML block scalar (`>-`); no other local change. On a fresh machine: clone the repo, copy skills/skill-distill into ~/.agents/skills/, apply that fix, then link harnesses. Not added to install-skills.sh SOURCES so a fresh ./install-skills.sh does not fail on it.

**`sybil-solutions/inference-optimisation-skill`** — Hill-climbs local LLM serving speed: theoretical ceiling, noise-controlled A/B against interleaved controls, ledger, long-context retrieval gate, acceptance gates. Installed globally into ~/.agents/skills with `npx skills@latest add sybil-solutions/inference-optimisation-skill -g -s inference-optimisation`, so it loads in every project including ~/models and its subdirectories. skills.sh audit flags it medium because the harness intentionally runs shell commands and a sudo memory probe.

**`browser-use/browser-use`** — Official Browser Use skill: drives Chrome over raw CDP for tabs, clicks, forms, screenshots, uploads, captchas and optional cloud browsers. Requires the `browser-use` CLI (`uv tool install browser-use`, v1.0.12); local Chrome needs no key, cloud browsers do. Snyk rates the published skill CRITICAL (4 issues): it drives the user's authenticated browser and runs page scripts, so restrict it to explicit browser tasks. Domain skills stay off unless BH_DOMAIN_SKILLS=1.


## What this file does not cover

A skill's licence governs the skill. Any dependency it pulls in carries its own terms, and
those come from the upstream repository — check there before redistributing anything.

Nothing under a source's licence may be copied into this repository's own skills. If a
snippet from someone else's skill is worth reusing, the source is cited and the licence is
checked first, or the idea is rewritten.
