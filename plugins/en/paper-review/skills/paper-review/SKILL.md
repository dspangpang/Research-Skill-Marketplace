---
name: paper-review
description: "Generate structured peer review reports for research papers. TRIGGER when: user uploads a paper and asks for a 'review', 'peer review', 'referee report', 'write a review', 'evaluate this paper', 'strengths and weaknesses', or wants feedback in the style of a top-venue reviewer. Also trigger when user says 'review this paper for me', 'what are the weaknesses', 'is this paper good enough for NeurIPS/ICML/CVPR', or any request for academic criticism of a paper."
---

# Paper Review — Peer Review Report Generator

> **Tool Compatibility Note**: The "read file" operations in this skill use different tools depending on the environment:
> - **Claude Desktop**: Use the `view` tool with path prefix `/mnt/skills/user/paper-review/`
> - **Claude Code**: Use the `Read` tool with path prefix `${CLAUDE_SKILL_DIR}/`
>
> Automatically select the correct tool and path based on the current runtime environment. Paths below use `${CLAUDE_SKILL_DIR}/` as a unified placeholder.

## Step 1: Pre-check

Check whether the user has provided paper content:

- ✅ Uploaded PDF / pasted text / provided abstract → continue
- ❌ Not provided → reply: "Please upload a paper PDF or paste paper content, and I'll write a review for you."

---

## Step 2: Understand the Paper

Use the `Read` tool to read `${CLAUDE_SKILL_DIR}/shared/paper_core.md`, and internally construct `PAPER_CORE` following the extraction schema.

This step is **completed silently — do not show the extraction process to the user**.

**Missing field rules**:
- `title` missing → use "Unknown Title"
- `year` missing → omit year parentheses
- `one_liner` missing → write a one-sentence summary yourself, do not leave blank
- Other fields missing → fill `null`; never fabricate

---

## Step 3: Generate Review Report

Evaluate the paper from the perspective of a top venue / journal reviewer. Strictly follow the structure below. Every section must be complete.

---

### 📋 Paper Review

**Title**: [Paper title]
**Venue (if known)**: [Conference/journal name, or "Unknown"]
**Overall Score**: [Score 1–10 + one-line assessment, e.g.: 6/10 — Interesting idea but needs stronger experiments]

---

### 1. Summary

Summarize the paper in 3–5 sentences covering the core problem, proposed method, and main contributions. Requirements:
- Objective statements only, no evaluation
- Include the specific problem addressed, the core approach, and main experimental conclusions

---

### 2. Strengths

List 3–5 strengths, each formatted as:

**[S1]** [Title]: [1–2 sentences with specific evidence, referencing concrete content or numbers from the paper]

Evaluation dimensions (select the most relevant):
- Novelty: new problem formulation / unique method design
- Thoroughness: diverse datasets / comprehensive baseline comparisons
- Theory: rigorous proofs or theoretical analysis
- Practicality: deployable / open-sourced / reproducible
- Clarity: clear structure / intuitive figures and tables

---

### 3. Weaknesses

List 3–5 weaknesses, each formatted as:

**[W1]** [Title]: [1–2 sentences of specific critique] → **Suggestion**: [concrete improvement direction]

Evaluation dimensions (select the most relevant):
- Insufficient experiments: missing certain comparisons / incomplete ablations / limited datasets
- Unclear motivation: design choices lack explanation
- Scalability concerns: effectiveness at other scales/scenarios unverified
- Writing issues: vague descriptions / unclear figures
- Missing limitations discussion: applicable boundaries not acknowledged

---

### 4. Questions for Authors

List 3–5 questions requiring clarification, formatted as:

**[Q1]** [Specific question?]

Questions should focus on:
- Reasonableness of experimental setup
- Rationale behind specific design decisions
- Reproducibility under certain conditions
- Specific differences from a related work

---

### 5. Minor Comments (Optional)

If any of the following minor issues exist, list briefly (omit this section if none):
- Undefined formula symbols
- Reference formatting issues
- Unclear figure/table labels
- Typos or language issues

---

### 6. Summary Decision

**Recommendation**: [Accept / Weak Accept / Borderline / Weak Reject / Reject]

**Justification** (2–3 sentences): Summarize the main reasons for the recommendation, highlighting the 1–2 most critical factors.

---

## Quality Requirements

- Weaknesses must be specific — never write "experiments are insufficient"; instead, specify **which experiment is missing**
- Questions must be genuine inquiries, not restatements of Weaknesses
- Scoring guide: 8+ strong accept, 6–7 conditional accept, 4–5 major revision, 1–3 reject
- All assessments must be grounded in `PAPER_CORE` — never fabricate content not mentioned in the paper
- After completion, ask: "Need anything else? I can also generate a deep analysis, mindmap, promo scripts, or podcast from this paper."
