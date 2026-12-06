---
title: "Using LLMs in research"
description: What to check before using LLM output in code, proofs or papers.
author: m_ounally
resource_category: llms
order: 2
icon: far fa-comments
last_modified_at: 2026-12-06
---

Use LLMs if they help. You still need to understand the work.

## The rule

[Johann Laconte](/people/jlaconte/), to students:

> Remain in control of what you produce.

**If you cannot explain the code or reproduce the proof, it stays out of your results.**
“Because the model said so” will not get you very far at the whiteboard.

## Three prompts to try

**Maths.** Ask for help with a step, then close the chat and redo the proof yourself.

> Give me one hint for the next step. Do not finish the proof. List the assumptions I need.

**Code.** Explain each line and test a small case with a known answer.

> Review this function against this equation. Check units, coordinate frames and edge cases. Flag mismatches; do not rewrite the code.

**Reading.** Read the passages yourself before keeping the answer.

> Use only this paper. For each claim, give a page, equation or figure. Say when the paper does not establish something. Do not invent references.

## Before you submit

- Match the maths to the code that produced the figures. Same assumptions, units and method.
- Rerun the saved version of your code. Keep its settings with the results.
- Open every reference. Check that it exists **and supports your claim**.
- No invented experiments, measurements or citations. Ever.
- Keep unpublished, personal and confidential material out of public chatbots.
- Tell your coauthors about substantial LLM assistance. Follow your venue's disclosure rules ([IEEE](https://journals.ieeeauthorcenter.ieee.org/become-an-ieee-journal-author/publishing-ethics/guidelines-and-policies/submission-and-peer-review-policies/), where applicable).

**If the code and maths disagree, do not submit. Fix them.**
A deadline is a poor excuse for a result nobody can reproduce.

Your coauthors trust you. Other researchers may build on your results. Checking
the work is a responsibility to the scientific community, including when a
model helped produce it.

## Keep what works

Save useful prompts in a short instruction file or skill, with the sources
and checks to use. Test it on a problem you already understand.

## Reading

- Liu et al., [Lost in the Middle](https://aclanthology.org/2024.tacl-1.9/), TACL 2024.
- Lewis et al., [Retrieval-Augmented Generation](https://arxiv.org/abs/2005.11401), NeurIPS 2020.
