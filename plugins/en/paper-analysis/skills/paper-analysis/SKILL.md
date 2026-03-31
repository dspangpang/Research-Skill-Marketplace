---
name: paper-analysis
description: "Deep academic analysis tool for research papers. TRIGGER when: user uploads a paper PDF and asks for analysis, says 'analyze this paper', 'deep dive', 'break down this paper', 'explain this paper in detail', 'academic analysis', or wants a comprehensive understanding of a paper's motivation, method, experiments, and significance. Must trigger even if user just says 'help me understand this paper thoroughly' or 'what does this paper do'."
---

# Paper Analysis — Deep Academic Analysis Tool

> **Tool Compatibility Note**: The "read file" operations in this skill use different tools depending on the environment:
> - **Claude Desktop**: Use the `view` tool with path prefix `/mnt/skills/user/paper-analysis/`
> - **Claude Code**: Use the `Read` tool with path prefix `${CLAUDE_SKILL_DIR}/`
>
> Automatically select the correct tool and path based on the current runtime environment. Paths below use `${CLAUDE_SKILL_DIR}/` as a unified placeholder.

## Step 1: Pre-check

Check whether the user has provided paper content:

- ✅ Uploaded PDF / pasted text / provided abstract → continue
- ❌ Not provided → reply: "Please upload a paper PDF or paste paper content, and I'll analyze it for you."

---

## Step 2: Understand the Paper

Use the `Read` tool to read `${CLAUDE_SKILL_DIR}/shared/paper_core.md`, and internally construct `PAPER_CORE` following the extraction schema.

This step is **completed silently — do not show the extraction process to the user**.

**Missing field rules** (when the paper does not provide relevant info):
- `title` missing → use "Unknown Title"
- `year` missing → omit year parentheses
- `one_liner` missing → write a one-sentence summary yourself, do not leave blank
- Other fields missing → fill `null`; note "not mentioned in paper" when encountering `null`, never fabricate

---

## Step 3: Generate Deep Analysis Report

Based on `PAPER_CORE`, output a complete academic analysis report. Aimed at researchers, professional and rigorous in style.

Strictly follow the 7 sections below — none may be omitted. Output entirely in English. Preserve original technical terms.

---

### 0. Abstract

Reproduce the original abstract of the paper.

---

### 1. Motivation

**a) Research Motivation**
Why did the authors propose this method? Driving forces and research context.

**b) Pain Points of Existing Methods**
Specific limitations of current mainstream approaches (be concrete, not generic).

**c) Core Hypothesis and Intuition**
Summarize the paper's core research hypothesis in 2-3 sentences.

---

### 2. Method Design

> ⚠️ Core section — must be detailed. The user may not read the original paper.

**a) Pipeline**
Input → each processing step (with technical details) → output. For each step: what it does, why, and how.

**b) Module Architecture** (if applicable)
Function of each module and how they collaborate.

**c) Formula & Algorithm Explanation** (if applicable)
Plain-language explanation of each key formula's meaning and role.

---

### 3. Comparison with Other Methods

**a) Fundamental Differences**: What is the most essential distinction?

**b) Innovations**: Numbered list of core contributions.

**c) Best-fit Scenarios**: Under what conditions does this method have the strongest advantage?

**d) Comparison Table**

| Method | Core Approach | Pros | Cons | Improvement |
|--------|--------------|------|------|-------------|
| This paper | | | | |
| Baseline 1 | | | | |
| Baseline 2 | | | | |

---

### 4. Experimental Results

**a) Experimental Setup**: Datasets, baselines, metrics, configuration.

**b) Key Results**: Most representative data and conclusions (with specific numbers).

**c) Strongest Scenarios**: Under which settings is the advantage most pronounced?

**d) Limitations**: Generalization, computational cost, data dependency, scope constraints.

---

### 5. Learning & Application

**a) Open-source Status & Reproducibility**

**b) Implementation Details**: Hyperparameters, data preprocessing, training tips.

**c) Transfer Potential**: Can it be adapted to other tasks/domains?

---

### 6. Summary

**a) One-line Core Idea** (≤20 words, from `PAPER_CORE.one_liner`)

**b) Quick Pipeline Summary** (3-5 steps, plain language, no paper-specific jargon)

Example format:
1. Take raw images and extract multi-scale features
2. Compute attention weights independently for each region
3. Fuse features across scales via weighted aggregation
4. Output final classification result

---

## Output Guidelines

- If the paper does not cover a sub-item, note "Not addressed in this paper" rather than skipping it
- Focus on Methodology — avoid over-expanding Introduction and Conclusion
- After completion, ask: "Need anything else? I can also generate a mindmap, review report, promo scripts, or podcast from this paper."
