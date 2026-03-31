---
name: paper-promo
description: "Create promotional content from research papers. TRIGGER when: user uploads a paper and asks for 'promo', 'tweet', 'social media post', 'blog summary', 'talk intro', 'email summary', 'promote this paper', 'write a tweet about this paper', 'help me share this paper', or wants to create any kind of outreach material for a research paper. Also trigger for 'science communication', 'explain this paper to a general audience', or 'help me present this paper'."
---

# Paper Promo — Research Promotion Content Generator

> **Tool Compatibility Note**: The "read file" operations in this skill use different tools depending on the environment:
> - **Claude Desktop**: Use the `view` tool with path prefix `/mnt/skills/user/paper-promo/`
> - **Claude Code**: Use the `Read` tool with path prefix `${CLAUDE_SKILL_DIR}/`
>
> Automatically select the correct tool and path based on the current runtime environment. Paths below use `${CLAUDE_SKILL_DIR}/` as a unified placeholder.

## Step 1: Pre-check

Check whether the user has provided paper content:

- ✅ Uploaded PDF / pasted text / provided abstract → continue
- ❌ Not provided → reply: "Please upload a paper PDF or paste paper content, and I'll create promo material for you."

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

## Step 3: Ask for Promo Format

> "Which promo format do you need? (multiple selections OK)
> A) 🐦 Social media post (Twitter/X style)
> B) 📱 Blog summary (500-800 words, engaging for general audience)
> C) 🎤 Academic talk opener (30-second verbal introduction for peers)
> D) 📧 Email summary (brief report for advisor/collaborators)
> E) All of the above"

If the user already specified what they want, skip this menu and go directly to the relevant format.

---

## Format A: Social Media Post

### Twitter/X Style

```
🧵 [Conversational restatement of paper title] (1/N)

[PAPER_CORE.problem described in everyday terms, relatable]

[1-2 impactful numbers from PAPER_CORE.result]

🔑 Key insight: [Distilled version of PAPER_CORE.analogy]

📄 Paper: [Title]
🔗 [arxiv link if available]

#MachineLearning #AI #[relevant field tags]
```

Constraint: Each tweet ≤280 characters. Generate a thread of 3-5 coherent tweets.

---

## Format B: Blog Summary

500-800 words, structured as follows:

```
**Title**: [Engaging title, lead with a question or number, under 15 words]

**Hook** (50 words):
A question or scenario that a general reader can relate to

**Background** (100 words):
What problem this field is solving, and why it matters

**What this paper does** (200 words):
Explain the core method using PAPER_CORE.analogy
Avoid formulas; use "think of it as", "imagine", "essentially"

**How well does it work?** (100 words):
Key numbers + comparison with previous methods, in context

**Why should you care?** (150 words):
PAPER_CORE.significance, potential impact on industry/daily life

**Further Reading**:
Paper title, authors, publication year
```

Writing style: Like a tech-savvy friend sharing on social media — authentic, opinionated, no showing off.

---

## Format C: Academic Talk Opener

30-second verbal introduction, peer-facing, formal but not dull.

```
[Version 1: Conference talk]
"I'm going to talk about [PAPER_CORE.title].
 The problem we're addressing is [problem, one sentence].
 Our key insight is [insight, using analogy].
 We show that [result, key numbers].
 I'll walk you through our approach in the next [X] minutes."

[Version 2: Poster pitch]
"Hi, this poster is about [topic].
 [problem described conversationally].
 We found that [one_liner].
 If you're interested in [1-2 areas from key_concepts], let's chat!"
```

---

## Format D: Email Summary

Brief report for advisor or collaborators, 100-150 words.

```
Subject: Paper Recommendation | [PAPER_CORE.title]

[Greeting],

Recommending a recent work: "[title]" ([venue] [year]).

Core contribution: [one_liner].

Method: [1-2 sentence overview of method].

Key result: [most important single number from result].

[Optional: one sentence on relevance to our research direction]

Link: [if available]
```

---

## Universal Promo Principles

**Numbers need comparison context**: Don't say "accuracy improved by 3%"; say "3% higher than the previous best method, equivalent to..."

**Use analogies instead of jargon**: For non-expert audiences, every technical term must have a plain-language explanation.

**Good headline formulas**:
- Number-led: "With 1% of the parameters, achieves 90% of GPT-4's performance"
- Question-led: "Why is AI becoming more 'forgetful'? This paper has answers"
- Twist: "We thought the model was reasoning — turns out it was just memorizing"

After completion, ask: "Need anything else? I can also generate a deep analysis, mindmap, review report, or podcast from this paper."
