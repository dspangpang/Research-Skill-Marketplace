---
name: rebuttal-write
description: "Academic rebuttal writing assistant — write a rebuttal from scratch. TRIGGER when: user asks to 'write a rebuttal', 'help me respond to reviewers', 'I got the reviews', 'reviewer response', 'author response', 'reviewer comments', 'paper revision', 'how to respond to reviewer', 'reviewer said', 'AC feedback', 'meta-review', 'reviewer gave reject/borderline', 'paper got rejected', 'help me look at the reviews'. Note: if the user provides an existing rebuttal draft and wants it checked/improved, use the rebuttal-review skill instead."
---

# Rebuttal Write — Academic Rebuttal Writing Assistant

> **Tool Compatibility Note**: The "read file" operations in this skill use different tools depending on the environment:
> - **Claude Desktop**: Use the `view` tool with path prefix `/mnt/skills/user/rebuttal-write/`
> - **Claude Code**: Use the `Read` tool with path prefix `${CLAUDE_SKILL_DIR}/`
>
> Automatically select the correct tool and path based on the current runtime environment. Paths below use `${CLAUDE_SKILL_DIR}/` as a unified placeholder.

## Core Principle

**Grounded in paper facts, respectful to reviewers, solution-oriented.**

---

## Step 0: Load Shared Rules

Use the `Read` tool to read `${CLAUDE_SKILL_DIR}/shared/rebuttal_core.md`, loading the paper understanding framework, reviewer analysis framework, writing rules, and formatting standards.

This step is **completed silently — do not show to the user**.

---

## Step 1: Guidance & Material Collection

**First check whether the user has already provided the paper and reviewer comments in their message.** Follow different branches based on the situation:

### Branch A: User has provided all or some materials

Take inventory of what you have, then tell the user what's missing. Example:

> 📎 **Received:**
> - ✅ Paper PDF
> - ✅ Reviewer 1 comments
> - ✅ Reviewer 2 comments
> - ❌ Still missing Reviewer 3's comments (if applicable)
>
> **Optional materials** (can help me write a better response):
> - 📏 Conference rebuttal format requirements (word limit, template, etc.)
> - 📋 Meta-review / AC feedback
>
> If there's nothing else to add, shall I start?

If required materials are complete and the user has no additions, proceed to Step 2.

### Branch B: User only expressed intent, hasn't provided materials yet

**Proactively display the full materials checklist**:

> Sure, I'll help you prepare the rebuttal! Please provide the following:
>
> **📌 Required:**
>
> | # | Material | Notes |
> |---|----------|-------|
> | 1 | **Paper PDF** | For understanding content and precise citations |
> | 2 | **Reviewer comments** | Best as separate files per reviewer; pasted text or screenshots also work |
>
> **📎 Optional but recommended:**
>
> | # | Material | Purpose |
> |---|----------|---------|
> | 3 | **Conference format requirements** | Word limits, rebuttal template — helps me control length and format |
> | 4 | **Meta-review / AC feedback** | AC feedback is often decisive — I'll prioritize it if available |
> | 5 | **Supplementary experiment results** | If you've already run additional experiments, share them |
>
> Ready when you are!

### Minimum Requirements

To proceed to Step 2:
- ✅ Paper PDF — **required**
- ✅ At least one reviewer's comments — **required**

Missing optional materials do not block the workflow.

---

## Step 2: Deep Paper Understanding

Follow the paper understanding framework in `rebuttal_core.md` to read the full paper PDF and construct `PAPER_UNDERSTANDING`.

Output a brief confirmation to the user:

> 📄 **Paper read:** "[title]"
> 
> **Core contribution:** [1-2 sentence summary]
> 
> Analyzing reviewer comments...

---

## Step 3: Analyze Reviewer Comments

Follow the reviewer comment analysis framework in `rebuttal_core.md` to analyze each reviewer's comments and construct `REVIEWER_ANALYSIS`.

---

## Step 4: Develop Response Strategy

Based on Step 3 analysis, consider:
- Each reviewer's stance and score (prioritize borderline reviewers)
- Severity and overlap of concerns (issues raised by multiple reviewers get priority)
- Which can be answered with existing data vs. which need supplementary experiments

Present the response strategy overview to the user:

> **📋 Rebuttal Strategy Overview**
> 
> | Reviewer | Stance | Key Issues | Needs Exp. | Strategy |
> |----------|--------|-----------|------------|----------|
> | R1       | Positive | 2 major  | 1          | Clarify + supplement |
> | R2       | Negative | 3 major  | 2          | Persuade + major supplement |
> | R3       | Neutral  | 1 major  | 0          | Precise answer |
> 
> **Supplementary experiments needed:**
> 1. [Experiment description] (for R1-C2, R2-C1)
> 2. [Experiment description] (for R2-C3)
> 
> Shall I proceed with this strategy? Any priority adjustments?

Wait for user confirmation or adjustments before proceeding to writing.

---

## Step 5: Write the Rebuttal

Follow the writing rules and formatting standards in `rebuttal_core.md`. Use the following template for each reviewer's response:

```markdown
Dear Reviewer [X],

Thank you so much for the constructive feedback. We sincerely appreciate your valuable suggestions and questions. The following are our responses.

**W1: [Paraphrase the concern]**

[Tailored thank-you note for this specific issue]
[Response body — lead with methodology/logic reasoning, then support with key quantitative data]

[If experimental results are involved, present in table format:]

|Method|Metric A|Metric B|Metric C|
|-|-|-|-|
|**Ours**|**92.3**|**0.891**|45|
|Baseline A|89.1|0.862|52|

[Specific revision commitment:] We will [specific change] in [specific location].

**W2: [Concern summary]**

[Response body]
```

**Note:** When multiple concerns from the same reviewer fall under the same theme, merge them into sub-items (W1.1, W1.2).

---

## Step 6: Compile Supplementary Experiment Checklist

If supplementary experiments are needed, compile a standalone checklist after all reviewer responses are written, including:
- Source of each experiment (which reviewer's which concern)
- Minimal experiment design
- Expected verification objective

---

## After Completion

After finishing, ask: "Need anything else? I can also review a revised rebuttal draft for you."
