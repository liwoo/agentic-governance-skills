# #ADSAI27 Emerging Research poster: the two-page PDF

The submission PDF for Advances in AI 2027. The plan, deadline and checklist live in [`../advances-in-ai-2027-poster.md`](../advances-in-ai-2027-poster.md).

| File | What it is |
|---|---|
| [`adsai27-poster.pdf`](adsai27-poster.pdf) | The PDF to upload. 2 pages of body, references on page 3. |
| [`poster.html`](poster.html) | The source. Edit this, then rebuild. |
| [`build.sh`](build.sh) | Prints the HTML to PDF with headless Chrome and reports the page count. |
| [`figures/`](figures) | Stills from the [live site](https://ai-governance.chienda.com/), cropped to the illustrations. |

```bash
docs/poster/build.sh      # needs Google Chrome; pdfinfo/pdftotext (poppler) for the check
```

The build should print `Pages: 3` and `References` as the first line of page 3. If it prints 4 pages, the body has spilled past page 2.

## Submission rules it's built to

A4, 2cm margins, nothing smaller than 11pt (body, captions and table are all 11pt), Introduction / Materials and methods / Results and discussion, references outside the two pages. Completed and planned work sit in separate paragraphs, and the planned developer study reports no findings.

The cover still was cropped to the house illustration so the site's footer (name, job title, employer) isn't in the PDF.

## Before uploading

- **Affiliation.** The PDF says "Independent researcher", as a placeholder for the personal-capacity line. Change it in the `<header>` of `poster.html` once it's decided, because an accepted abstract publishes it.
- **Anonymity.** If OpenReview asks for anonymous review, take the name, chienda.com and reference 12's author out before uploading.

## OpenReview fields

**Title:** You Are the Governance Layer: A Codifiable Framework of Developer-Side Safeguards for Agentic AI

**Abstract:**

> Agentic AI systems turn model output into actions: they search, pay, book and delete. The EU AI Act, the NIST AI RMF and the OECD AI Principles say what such systems owe people, and work on agentic AI names the practices that matter, but none says what a governed agent looks like in code or how to check one. A sample refunds agent shows the cost: its approval step passed the demo, yet a reviewer's "no" still sent the money. This work asks whether governance principles for agentic AI can be codified into checks that developers, reviewers and tools can verify against an agent's code. The framework puts 6 controls on the action path (verified identity, tested workflow steps, single-use human approval, clarification under uncertainty, an intent-first ledger and an independent kill switch) and codifies them as 48 checks, each with an acceptance test and evidence rules. 5 profile questions decide which checks apply, and each control is traced to the three frameworks without a compliance claim. The framework, a machine-readable catalogue, an open-source assessment tool and an interactive explainer are complete and public. Planned work tests validity, by comparing the tool's verdicts with human reviewers on open-source agents, and usefulness, with developers.

**Keywords:** agentic AI, AI governance, compliance engineering, human oversight, accountability, responsible AI

## Where the references came from

| # | Reference | Source in this work |
|---|---|---|
| 1 | EU AI Act, Arts 12, 13, 14, 15, 86 (Explorer text of 27 July 2026) | [`GOVERNANCE-SOURCES.md`](../../sites/governance-house/GOVERNANCE-SOURCES.md), [`governance.js`](../../sites/governance-house/src/data/governance.js) |
| 2 | NIST AI RMF 1.0 (NIST AI 100-1), section 3 | Same, plus the intro slide |
| 3 | OECD AI Principles 1.2 to 1.5 | Same |
| 4 | OECD, *Agentic AI in organisations* (2026) | Intro slide and `GOVERNANCE-SOURCES.md` |
| 5 | Shavit et al., *Practices for Governing Agentic AI Systems* (2023) | Added for the poster: related work on action-space limits, legibility, attribution and interruptibility |
| 6 | Chan et al., Harms from increasingly agentic algorithmic systems (FAccT 2023) | Added for the poster: related work |
| 7 | Chan et al., Visibility into AI agents (FAccT 2024) | Added for the poster: related work |
| 8 | Chan et al., IDs for AI systems (2024) | Added for the poster: related work on instance identity |
| 9 | Kolt, Governing AI agents (2025) | Added for the poster: related work |
| 10 | Chen, Zaharia and Zou, How is ChatGPT's behavior changing over time? (2023) | The [agent-drift article](https://www.chienda.com/agent-drift) |
| 11 | Baker et al., Monitoring reasoning models for misbehavior (2025) | The agent-drift article ("using one model to monitor another") |
| 12 | The Governance House and agent-governance-scorecard | This repo |

Every entry was checked on 5 December 2026: arXiv IDs against the arXiv API, the ACM and OECD DOIs against Crossref, and the EU, NIST, OECD and OpenAI URLs by fetching them. The OECD paper resolves to DOI 10.1787/1257a26f-en, published 16 September 2026.

Left out on purpose: the Microsoft Foundry and Azure docs in [`PRESENTATION-SCRIPT.md`](../../PRESENTATION-SCRIPT.md) (product implementation notes for one talk version), and the OWASP, Anthropic and press links in the drift article (not cited in the poster's argument).
