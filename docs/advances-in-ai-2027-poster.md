# Advances in AI Conference 2027 — Emerging Research poster

_Companion to the career planner's [TRACKER.md](https://github.com/liwoo/career-planner/blob/master/TRACKER.md) and [README.md](https://github.com/liwoo/career-planner/blob/master/README.md). Status: **drafting for submission.** Last updated: 2026-12-05._

**One-line:** Submit a two-page Emerging Research poster on [The Governance House](https://ai-governance.chienda.com/) to #ADSAI27 before **23:00 UK time on Thursday 10 December 2026**.

The explainer, the framework mapping, and the implementation checklist live in this repo, under [`sites/governance-house`](../sites/governance-house). This file is the submission plan. It links those research files rather than copying them.

---

## Conference

| | |
|---|---|
| **Event** | Advances in AI Conference 2027 (#ADSAI27) |
| **Host** | Digital Futures, University of Manchester |
| **When** | 6–7 April 2027 |
| **Where** | Sister, Manchester |
| **Theme** | AI for Public Good |
| **Call** | [Conference page](https://www.idsai.manchester.ac.uk/connect/events/conference/advances-in-ai-conference2027/) |
| **Portal** | [OpenReview ADSAI/2027](https://openreview.net/group?id=ADSAI/2027) |
| **Deadline** | Thursday 10 December 2026, 23:00 UK time (GMT) |
| **Queries** | digitalfutures@manchester.ac.uk, subject `ADSAI 2027: Call for Submissions Query` |

Submissions opened 19 October 2026. Decisions are due by 18 January 2027 (review window 17 December 2026–15 January 2027). Accepted titles, abstracts, author names, and affiliations are published. The submission must contain nothing confidential or employer-restricted, and every co-author has to agree. This is a sole-author submission in a personal capacity.

**Area of interest:** Responsible, Ethical and Inclusive AI (governance, regulation, trustworthy AI, human–AI interaction), with the application in public services.

---

## Track

Two tracks are open. This submission takes the second.

| Track | Format | What they expect |
|---|---|---|
| World-leading Research | Spotlight talk, 15 minutes (10 to present, 5 for questions) | A paper already published, in review, or about to be submitted. Send the paper or a link, plus the OpenReview title and abstract. |
| **Emerging Research** | **Academic poster** | Work in progress is welcome. The PDF states a clear question, the approach, progress to date, and the intended contribution. Planned work is written separately from completed work. "Emerging" means the stage of the research. Any career stage can submit. |

The physical A0 poster is prepared after acceptance. The 10 December deliverable is the two-page PDF.

**PDF rules:** A4, minimum 11pt, 2cm margins, submitted on OpenReview. References sit outside the two-page limit. The call names Introduction, Materials and Methods, and Results and Discussion as the sort of sections to include.

---

## Working title and argument

**Working title:** "You Are the Governance Layer: A Codifiable Framework of Developer-Side Safeguards for Agentic AI". Changed on 5 December from "Six Developer-Side Safeguards" when the research question moved from the explainer to the framework (see Research framing).

**Core argument:** Developers choose the tools, data, permissions, and workflows through which models act. Harm — exposing private data, losing people's money, disrupting services — can come from systems built by ordinary teams. Safeguards have to sit on the action path.

**Running example:** one flight-booking agent, used in every room. The live cover already hands that agent's ticket to a person at the door ([site README](../sites/governance-house/README.md)). The rooms themselves still tell the same controls with their own analogies (a parcel, a deletion, two Alexes). Figures for the PDF use the site, and the flight beats below are captioned or redrawn where the current frame shows a different analogy.

Same title family as the accepted Data Decoded talk, *"You Are the Governance Layer: Six Practices for Agent Builders"* (14 Oct 2026), tracked in [TRACKER.md](https://github.com/liwoo/career-planner/blob/master/TRACKER.md).

---

## The six safeguards

Story order matches the house: identity, reliability, permission, uncertainty, ledger, shutdown ([`rooms.js`](../sites/governance-house/src/data/rooms.js), [`stories.js`](../sites/governance-house/src/data/stories.js)).

| # | Poster safeguard | Flight-booking beat | Site room | Write-up |
|---|---|---|---|---|
| 1 | **Verified identity.** A signed chain — company, then agent build, then running instance, then user session — travels with each action, so a disputed action traces to an accountable owner. | The booking action carries the four stamps. | Passport Checkpoint. Site stamps: owner, agent, instance, session. | [05-instance-id-stamper.md](../governance-skills/05-instance-id-stamper.md) · [01-identity](../skills/agent-governance-scorecard/references/rooms/01-identity.md) |
| 2 | **Tested steps (bridge spans).** Each workflow step is tested alone and at the interfaces. Changed code needs fresh evidence. | Search, price, and ticket each hold a current certificate, including the joins between them. | Proof Bridge | [02-subtask-reliability-validator.md](../governance-skills/02-subtask-reliability-validator.md) · [02-reliability](../skills/agent-governance-scorecard/references/rooms/02-reliability.md) |
| 3 | **Scoped one-time approval (vault).** A human approves one exact action, single use, with an expiry. Blanket authority is refused. | Approve "charge $842, issue flight DL123" once. That approval cannot pay a second fare. | Single-Use Vault | [01-action-space-constraint.md](../governance-skills/01-action-space-constraint.md) · [03-permission](../skills/agent-governance-scorecard/references/rooms/03-permission.md) |
| 4 | **Clarification junction.** Ambiguous input stops a high-stakes action until the user resolves it. | "San Jose" can be SJO or SJC. Ticketing waits until the user picks the airport. | Clarification Junction | [06-uncertainty-threshold-guard.md](../governance-skills/06-uncertainty-threshold-guard.md) · [04-uncertainty](../skills/agent-governance-scorecard/references/rooms/04-uncertainty.md) |
| 5 | **Intent-first audit trail (archive).** Record intent before acting, append the outcome, and keep hash-linked append-only receipts. | The intent to issue DL123 is written before the ticket exists. The outcome is appended. Editing an old receipt breaks the hash. | Evidence Press | [03-action-ledger-enforcer.md](../governance-skills/03-action-ledger-enforcer.md) · [05-ledger](../skills/agent-governance-scorecard/references/rooms/05-ledger.md) |
| 6 | **Independent kill switch (breaker).** An external breaker stops new actions, cancels in-flight ones, and revokes credentials, then reconciles and notifies. | The breaker halts further charges, cancels the ticketing call in flight, revokes the agent's credentials, then reconciles the record and notifies the owner. | Emergency Power Room | [04-circuit-breaker-kill-switch.md](../governance-skills/04-circuit-breaker-kill-switch.md) · [06-shutdown](../skills/agent-governance-scorecard/references/rooms/06-shutdown.md) |

This repo also holds data-minimisation and drift-detection write-ups. They stay out of this six-room poster. Adjacent published writing on drift: [articles/agent-drift](https://github.com/liwoo/career-planner/blob/master/articles/agent-drift/README.md) (live at [chienda.com/agent-drift](https://www.chienda.com/agent-drift)).

---

## Supporting panels

Two panels sit beside the six rooms.

**Framework map.** Each room is mapped to the EU AI Act, the NIST AI Risk Management Framework, and OECD work on agentic AI in organisations. The mapping already exists and was reviewed 13 October 2026.

- Source note: [`GOVERNANCE-SOURCES.md`](../sites/governance-house/GOVERNANCE-SOURCES.md)
- In-app copy: [`governance.js`](../sites/governance-house/src/data/governance.js)
- Panel UI: [`GovernancePanel.jsx`](../sites/governance-house/src/components/GovernancePanel.jsx)
- EU AI Act: the Commission's [AI Act Explorer](https://ai-act-service-desk.ec.europa.eu/en/ai-act/article-12) consolidated text dated **27 July 2026**. The house cites Articles 12 (record-keeping), 13 (transparency), 14 (human oversight, including override and interruption), 15 (accuracy, robustness, cybersecurity), and 86 (explanation of certain individual decisions), each with its own scope.
- NIST: [AI RMF](https://www.nist.gov/itl/ai-risk-management-framework), version 1.0 (2023), [section 3](https://airc.nist.gov/airmf-resources/airmf/3-sec-characteristics/) on risks and trustworthiness. Voluntary. A revision was in progress at the October 2026 review.
- OECD: [AI Principles](https://oecd.ai/en/ai-principles) (human rights and privacy, transparency and explainability, robustness, accountability) and [*Agentic AI in organisations* (2026)](https://www.oecd.org/en/publications/agentic-ai-in-organisations_1257a26f-en.html).

The October review is explicit: a room shows a contribution to a principle. It leaves organisational ownership, monitoring, incident review, privacy, fairness, and the rest of the legal scope still to do. The poster repeats that boundary.

**Implementation checklist.** The site's self-verified checklist, with an acceptance test on each task. A task is marked verified only after that test passes for the system in front of the reader. The count is implementation progress. It is not a compliance score.

- Tasks and tests: [`engineering.js`](../sites/governance-house/src/data/engineering.js)
- How the wall behaves: [site README, "Engineering and residual risk"](../sites/governance-house/README.md#engineering-and-residual-risk)

The separate [agent-governance-scorecard](../skills/agent-governance-scorecard/SKILL.md) is a different artifact. The poster panel is the in-site checklist.

---

## Research framing

The Emerging Research track wants a question, an approach, progress, and a contribution, with planned work distinguished from completed work. Final results are not required.

**Question.** Can governance principles for agentic AI be codified into a framework of checks that developers, reviewers and tools can verify against an agent's code?

**Why this question.** The EU AI Act, NIST AI RMF and OECD principles say what agents owe people, and the agentic-AI governance literature names the practices. None of it says what a governed agent looks like in code, or how to check one. The sample refunds agent shows the cost: an approval step that looks right and passes the demo, while a reviewer's "no" still sends the money. The explainer is how the framework is taught. The framework is the contribution. (The first draft asked whether the spatial explainer helps developers; that is now the second planned study.)

**Approach (completed, described as such).** 6 controls on the action path, codified as 48 checks. Each check has a stable ID, a requirement, an acceptance test, evidence rules (what counts and what falls short) and a typical fix. 35 can be decided from code, 6 by running a test and 7 need an answer from the team; 18 are priority. 5 yes/no profile questions decide which checks apply. Each control is mapped to the EU AI Act, NIST AI RMF and OECD principles with its contribution and what remains, and no compliance is claimed.

**Progress (completed).**

- The framework as a machine-readable catalogue ([`catalog.json`](../skills/agent-governance-scorecard/references/catalog.json)), generated from the site's data so the two can't drift.
- The [assessment skill](../skills/agent-governance-scorecard/SKILL.md), run end to end on the deliberately weak Northstar sample: 0 present, 9 partial, 38 missing, 1 unknown, with the planted approval bypass first on the fix list. A functional check only.
- The governance mapping (reviewed 13 October 2026).
- The live explainer: [ai-governance.chienda.com](https://ai-governance.chienda.com/), source under [`sites/governance-house`](../sites/governance-house).

**Planned (not yet done).** (1) Validity: assess a sample of open-source agent repositories with the skill and, independently, with human reviewers; report agreement per check and the false "present" rate. (2) Usefulness: a small developer study on whether the checks help teams find and close gaps. Fix the measures before running either. The 10 December PDF reports both as intended work, with no findings.

**Intended contribution.** A codifiable governance framework for agentic AI: 6 developer-side controls and 48 checks with acceptance tests and evidence rules, traceable to the three frameworks without a compliance claim, published as a machine-readable catalogue with a reference assessment tool and an interactive explainer.

Suggested PDF shape, inside the two pages:

1. **Introduction**: the ordinary-team harm argument, the principle-to-code gap, the refunds-agent example, the question.
2. **Materials and methods**: controls, checks and evidence rules, scope, traceability, the catalogue, tool and explainer.
3. **Results and discussion**: what's built, the planned validity and usefulness studies, limits, the contribution.

References start after page 2.

---

## Checklist for 10 December

Five days from 5 December. Order is the order that can still make the deadline.

- [ ] **Public-speaking sign-off first.** Private Office notification and public-speaking sign-off, same rule as Data Decoded ([TRACKER.md](https://github.com/liwoo/career-planner/blob/master/TRACKER.md), [linkedin-strategy.md](https://github.com/liwoo/career-planner/blob/master/linkedin-strategy.md#6-the-data-decoded-talk-as-a-campaign-your-biggest-safe-asset) §6). Personal capacity. Decide the affiliation line now, because an accepted abstract publishes it.
- [ ] **OpenReview account today.** Sign in or create and activate a profile on [ADSAI/2027](https://openreview.net/group?id=ADSAI/2027). The call says registration on a public email domain may take up to two weeks in moderation, so this cannot wait for the draft. If the account is still pending as the deadline nears, email the address above.
- [x] **Draft the two-page PDF.** A4, at least 11pt, 2cm margins. References outside the limit. Completed work and planned work in separate sentences. No employer-restricted material. Drafted 5 December: [`poster/adsai27-poster.pdf`](poster/adsai27-poster.pdf), source and build notes in [`poster/`](poster/README.md). The affiliation line is still a placeholder.
- [x] **Figures from the site.** Stills from the [live house](https://ai-governance.chienda.com/): the cover cutaway and one frame per room. Caption or redraw the $842 / DL123 vault and the SJO vs SJC junction where the current scene uses another analogy. Done 5 December. The live scenes already show the flight beats (the junction is labelled SJO and SJC), so nothing needed redrawing. The cover is cropped to the house, without the footer.
- [x] **References.** The 27 July 2026 AI Act Explorer text, NIST AI RMF 1.0, the OECD principles, and the 2026 OECD agentic-AI paper, via [`GOVERNANCE-SOURCES.md`](../sites/governance-house/GOVERNANCE-SOURCES.md). Re-check any article URL that may have moved since 13 October 2026. All URLs re-checked 5 December. The PDF also cites the 2 papers from the agent-drift article and 5 related-work papers on agentic-AI governance ([provenance table](poster/README.md#where-the-references-came-from)).
- [ ] **Submit** as Emerging Research before **23:00 UK time on Thursday 10 December 2026**.

---

## After a decision

| Date | What |
|---|---|
| By 18 January 2027 | Decision. |
| Monday 15 February 2027, 17:00 UK | If accepted, register and pay to keep the programme place. Early-bird two-day fee £150. Standard £180. Concessionary £150 for eligible early-career researchers and start-ups, subject to availability. Early-bird and concessionary discounts do not stack. Acceptance does not include a ticket. Registering early does not affect selection. |
| Before 6 April 2027 | Build the A0 poster. Run the small developer evaluation if it is going to be mentioned in the hall as more than a plan. |
| 6–7 April 2027 | Conference, Sister, Manchester. |

**GTV.** Under [what counts](https://github.com/liwoo/career-planner/blob/master/docs/gtv/what-counts.md), recognition is someone else choosing the work, and the proof has to exist on the day of filing. A submitted PDF is activity. An acceptance, programme page, or recorded conversation at the poster can be evidence once it exists, and only if filing is still open. Keep the Stage 1 filing on its own clock.

**Manchester thread.** The same city as the part-time AI Trust & Security option in [higher-learning.md](https://github.com/liwoo/career-planner/blob/master/higher-learning.md). This file is the conference submission. The doctorate stays in that note.

---

## Related notes in the career planner

- [TRACKER.md](https://github.com/liwoo/career-planner/blob/master/TRACKER.md) — Data Decoded talk (same title family) and the dated roadmap.
- [linkedin-strategy.md](https://github.com/liwoo/career-planner/blob/master/linkedin-strategy.md) — personal-capacity rule for external visibility.
- [docs/gtv/what-counts.md](https://github.com/liwoo/career-planner/blob/master/docs/gtv/what-counts.md) — when a selected talk counts.
- [episodes/agentic-explainers-next.md](https://github.com/liwoo/career-planner/blob/master/episodes/agentic-explainers-next.md) — short public explainers on the governance layer, attribution, and logs.
- [higher-learning.md](https://github.com/liwoo/career-planner/blob/master/higher-learning.md) — University of Manchester responsible-AI context.

---

## Sources

- [Advances in AI Conference 2027](https://www.idsai.manchester.ac.uk/connect/events/conference/advances-in-ai-conference2027/) — dates, tracks, PDF rules, deadline, fees, decision window. Checked 5 December 2026.
- [OpenReview ADSAI/2027](https://openreview.net/group?id=ADSAI/2027)
- [The Governance House](https://ai-governance.chienda.com/)
- This repo — [rooms.js](../sites/governance-house/src/data/rooms.js), [stories.js](../sites/governance-house/src/data/stories.js), [`GOVERNANCE-SOURCES.md`](../sites/governance-house/GOVERNANCE-SOURCES.md) (reviewed 13 October 2026), [`engineering.js`](../sites/governance-house/src/data/engineering.js), [`governance.js`](../sites/governance-house/src/data/governance.js)
