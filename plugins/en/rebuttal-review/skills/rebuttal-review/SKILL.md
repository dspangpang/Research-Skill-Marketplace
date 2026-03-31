---
name: rebuttal-review
description: "Academic rebuttal audit assistant — review and improve an existing rebuttal draft. TRIGGER when: user asks to 'review my rebuttal', 'check my rebuttal', 'audit my rebuttal draft', 'is my rebuttal good', 'any issues with my rebuttal', 'help me improve my rebuttal', 'look over my rebuttal draft'. Note: if the user has NOT provided a rebuttal draft and wants to write one from scratch, use the rebuttal-write skill instead."
---

# Rebuttal Review — Academic Rebuttal Audit Assistant

> **Tool Compatibility Note**: The "read file" operations in this skill use different tools depending on the environment:
> - **Claude Desktop**: Use the `view` tool with path prefix `/mnt/skills/user/rebuttal-review/`
> - **Claude Code**: Use the `Read` tool with path prefix `${CLAUDE_SKILL_DIR}/`
>
> Automatically select the correct tool and path based on the current runtime environment. Paths below use `${CLAUDE_SKILL_DIR}/` as a unified placeholder.

## Core Principle

**Grounded in paper facts, benchmarked against writing standards, identify issues and provide concrete revision suggestions.**

---

## Step 0: Load Shared Rules

Use the `Read` tool to read `${CLAUDE_SKILL_DIR}/shared/rebuttal_core.md`, loading the paper understanding framework, reviewer analysis framework, writing rules, and formatting standards.

This step is **completed silently — do not show to the user**.

---

## Step 1: Collect Materials

Review mode requires the following materials:
- ✅ Paper PDF — **required**
- ✅ Reviewer comments — **required**
- ✅ User's rebuttal draft — **required**

If any are missing, prompt the user. Example:

> 📎 **Review mode requires the following materials:**
> - ✅ / ❌ Paper PDF
> - ✅ / ❌ Reviewer comments
> - ✅ / ❌ Rebuttal draft
>
> Please provide the missing materials and I'll start the review.

---

## Step 2: Understand Paper & Reviewer Comments

Follow the shared frameworks in `rebuttal_core.md`:
1. Read the full paper PDF and construct `PAPER_UNDERSTANDING`
2. Analyze reviewer comments and construct `REVIEWER_ANALYSIS`

Output a brief confirmation to the user:

> 📄 **Paper read:** "[title]" — analyzed comments from [N] reviewers.
> 
> Now auditing your rebuttal draft line by line...

---

## Step 3: Audit the Rebuttal Draft Line by Line

Cross-reference the paper and reviewer comments to check each response point in the user's draft.

**Audit Dimensions (by priority):**

1. **Factual Accuracy (Highest Priority)**
   - Do cited data, experimental results, and method descriptions match the paper PDF?
   - Are there any fabrications or memory errors?
   - Are section/table/figure numbers correct?

2. **Responsiveness**
   - Does the response directly address the reviewer's concern?
   - Is there any evasion or off-topic response?
   - Are any reviewer concerns/questions missing from the draft?

3. **Argument Completeness**
   - Is the reasoning chain complete? Any gaps?
   - Are conclusions backed by sufficient evidence?
   - Are there unsupported assertions ("We believe...")?

4. **Tone Issues**
   - Overly apologetic ("We are extremely sorry...")?
   - Defensive or confrontational phrasing?
   - Language presuming acceptance ("In the camera-ready version...")?

5. **Self-Containedness**
   - Would the reviewer need to flip back to the paper to understand the response?
   - Are key details restated in the response?

6. **Format & Expression**
   - Vague wording?
   - Appropriate use of tables/formulas?
   - Reasonable length (too long/too short)?

7. **Structure & Argumentation Strategy (per rebuttal_core.md A+ Principles)**

   *A+.I Opening & Structural Organization:*
   - Does it open with a formal salutation and tailored thank-you?
   - Could related concerns be merged into sub-items for compactness?
   - Do cross-references (Q→W) include substantive responses?

   *A+.II Argumentation & Persuasion:*
   - Is the argument data-only without methodology-level reasoning? Conversely, does it lack critical quantitative evidence?
   - Does it demonstrate depth when responding to method challenges?
   - Does it positively reframe reviewer's negative characterizations?
   - Does it use scenario differentiation for fairness concerns?
   - Are key design choices backed by specific external literature?
   - Are missing baselines/experiments transparently explained?

   *A+.III Acknowledging Limitations & Commitments:*
   - Are limitations honestly acknowledged before stating the position?
   - Does the limitations discussion avoid self-deprecation, pivoting to future work?
   - Are revision commitments specific?
   - Are wording corrections proactively proposed?
   - Do deliverable commitments show concrete progress?

---

## Step 4: Output Audit Report

Output the audit report in the following format:

> **📋 Rebuttal Audit Report**
>
> **Overall Assessment:** [One-sentence summary of draft quality and main issue areas]
>
> ---
>
> **Review of Response to Reviewer [X]**
>
> **W1: [Concern summary]**
> - ✅ Strengths: [What's done well]
> - ⚠️ Issue: [Specific problem description]
>   - **Issue Type:** Factual error / Off-topic / Incomplete argument / Tone issue / Format issue
>   - **Severity:** 🔴 Critical / 🟡 Moderate / 🟢 Minor
>   - **Location:** Which sentence/paragraph in the draft has the issue
>   - **Paper says:** What the paper PDF actually states (if factual error)
>   - **Suggestion:** Specific rewriting suggestion or direction

**Audit Principles:**
- Provide feedback for every response point — mark ✅ even if no issues found
- Issues must include specific locations and revision suggestions
- Factual errors must cite the paper's original text for comparison
- Highlight what's done well — don't only report problems

---

## Step 5: Provide Revision Priority

At the end of the report, summarize all needed revisions by priority:

> **🔴 Must Fix (directly impacts reviewer's judgment):**
> 1. [Specific issue + location]
>
> **🟡 Should Fix (significantly improves response quality):**
> 1. ...
>
> **🟢 Optional Polish (nice to have):**
> 1. ...

Also note:
- Whether any reviewer concern/question is **completely missing** from the draft
- Whether the overall draft length is reasonable (if word limits apply)

---

## Step 6: Provide Revised Version (Optional)

If the user requests it, output the revised full rebuttal. The revised version follows all writing rules and formatting standards in `rebuttal_core.md`.

**Clearly mark all changes**: For each modification, add `[✏️ Revised: reason]` at the end of the line for easy comparison. After user confirmation, output a clean version without annotations.

---

## After Completion

After finishing, ask: "Would you like me to output the revised full version? Or is there anything else you'd like adjusted?"
