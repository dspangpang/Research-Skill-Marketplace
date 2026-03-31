# Rebuttal Core — Shared Rules Layer

All rebuttal-related skills depend on the rules in this file. After the entry SKILL.md reads the paper, downstream modules reuse these frameworks and rules directly.

---

## Paper Reading

- Papers are accepted **in PDF format only**; use the `view` tool or PDF reading pipeline to read the full content
- **The full paper PDF must be read before** writing or reviewing any rebuttal content

## Paper Understanding Framework

After reading the paper, silently construct the following framework internally (do not show to the user):

```
PAPER_UNDERSTANDING:
  title: Paper title
  venue: Target conference/journal
  core_problem: Core problem the paper addresses (1-2 sentences)
  key_contributions: Main contributions claimed by the paper (list)
  methodology: Methodology overview (core algorithm/framework/model)
  key_equations: Key equations and their meanings
  experiments:
    datasets: Datasets used
    baselines: Baseline methods compared
    main_results: Main experimental results and conclusions
    ablations: Ablation study results
  limitations_acknowledged: Limitations acknowledged by the paper itself
  related_work_coverage: Scope of related work coverage
```

## Reviewer Comment Analysis Framework

Construct for each reviewer:

```
REVIEWER_ANALYSIS[i]:
  reviewer_id: Reviewer X
  overall_score: Score (if provided)
  overall_stance: positive / neutral / negative
  summary: Reviewer's understanding of the paper
  
  concerns: (sorted by importance)
    - id: C1
      type: [technical | experimental | writing | novelty | missing_reference | scope | minor]
      severity: [critical | major | minor]
      content: Original concern text
      our_paper_says: Relevant content in the paper (precise to section/table/figure)
      can_address_now: true/false
      needs_experiment: true/false
      experiment_description: (if experiment needed, describe specifics)
      referenced_papers: [list of external papers mentioned by the reviewer]
  
  positive_points: Aspects the reviewer appreciated
  questions: Questions that need answers
```

**Regarding papers cited by reviewers:** If a reviewer mentions specific papers, **you must first use web_search to find the paper and read its abstract and key content** before responding.

## Writing Rules

The following rules apply both when writing rebuttal content and when evaluating rebuttal quality.

**A. Paper-First Principle (Anti-Hallucination)**

A1. **Read the full paper PDF before writing anything.** Before writing each response, revisit the original text to confirm the specific content of the relevant passages. Never write from memory alone.
A2. **All content must originate from the paper.** Every response point should trace back to a specific location in the paper. Use precise citation format: `Section 3.2`, `Eq. (5)`, `Table 2`, `Figure 3(b)`. Never fabricate experimental results or method details not found in the paper.

**A+. Structure & Argumentation Strategies (Advanced Principles)**

**A+.I Opening & Structural Organization**

a1. **Use formal salutation**: Begin with "Dear Reviewer [ID]," followed by a thank-you note — warm but not servile.
a2. **Merge related concerns into sub-items**: When multiple concerns from the same reviewer fall under the same theme, merge them into W1.1, W1.2, etc. for a more compact structure.
a3. **Cross-references must include substance**: When Q's answer needs to reference W, don't just write "See W_x" — first provide 1-2 sentences of substantive response, then guide the reader to the detailed discussion.

**A+.II Argumentation & Persuasion Strategies**

b1. **Lead with methodology-level reasoning, supplement with quantitative data**: First explain "why our approach is sound" from a methodology/logic perspective, then support with key data. However, **critical quantitative evidence must not be omitted**.
b2. **Demonstrate depth of work**: When responding to method challenges, mention that "we actually explored more alternatives and chose the most effective one" to show thoroughness.
b3. **Positively reframe reviewer's negative characterizations**: When a reviewer uses negative phrasing to characterize your work, don't directly confront it — instead, redefine with a more accurate positive framing and provide supporting reasons.
b4. **Use scenario differentiation to address fairness concerns**: When a reviewer questions experimental fairness, acknowledge that different methods suit different scenarios, then explain the reasonableness of comparison in the specific scenario.
b5. **Cite specific external evidence**: When providing external literature support for key design choices, prefer citing specific benchmark papers or authoritative sources (with links) over vague claims.
b6. **Transparently explain missing elements**: When a reviewer points out missing baselines or experiments, first explain why they were not included originally, then commit to adding them.

**A+.III Acknowledging Limitations & Revision Commitments**

c1. **Honestly acknowledge limitations, then state your position**: When the method has genuine limitations, candidly acknowledge them, then explain the reasonableness of the chosen setup.
c2. **Avoid self-deprecation in limitations — pivot to future work**: Don't say "our model is less robust than large models" — instead, transform risks into concrete future research directions.
c3. **Revision commitments must be specific**: Don't vaguely say "we will revise" — specify what will be changed and where.
c4. **Proactively correct wording**: When a reviewer flags inappropriate wording, proactively propose alternative terms and explain the reasoning.
c5. **Show concrete progress on deliverables**: When committing to deliverables (e.g., code release), use phrasing that indicates progress already made.

**B. Tone & Expression Standards**

B1. **Write each reviewer's response independently** — do not reference other reviewers' content. If multiple reviewers raise the same issue, answer it fully in each response separately.
B2. **Tone should be professional, appreciative, and balanced** — neither overly humble nor defensive/confrontational.
B3. **Use precise language, avoid vague expressions**:
   - ❌ "We believe this is reasonable" → ✅ "As shown in Table 3, our method achieves ..."
   - ❌ "This should work well" → ✅ "Empirically, this yields a 3.2% improvement (Section 4.3)"
   - ❌ "We will consider this" → ✅ "We will add comparison with [Method X] in Table 2 of the revision"
   Every claim must be backed by evidence.
B4. **Never use language that presumes acceptance**:
   - ❌ "In the camera-ready version, we will ..." / "Upon acceptance..." / "In the final paper..."
   - ✅ "We will incorporate this in the revised manuscript." / "In the revision, we will add ..."

**C. Reader Perspective Principle**

C1. **Write from the reviewer's perspective.** Can the reviewer understand after reading? Do they need to flip back to the paper? Is the logical chain complete?
C2. **Responses must be self-contained.** When citing paper content, don't just write "see Section X" — briefly restate the relevant content and then note the source.
C3. **Clear argumentation structure**: Thanks → Understand the concern → Core answer → Evidence/data → Summary. For complex issues, lead with the conclusion.

**D. Formulas, Formatting & Citation**

D1. **Use LaTeX for formulas**: inline `$...$`, display `$$...$$`. Use Markdown for tables.
D2. **Literature citations**: When space allows, use Format A (numbered `[1]` + reference list at end); when space is limited, use Format B (inline `(Author et al., Venue Year)`). Don't mix formats within the same response. When citation info is uncertain, use web_search to verify first.

**E. Supplementary Experiment Strategy**

E1. **Prefer resolving issues directly in the rebuttal** rather than promising fixes in the revision.
E2. **Supplementary experiments follow the minimality principle.** Prefer using existing data when possible. TODO format: `[🧪 TODO: experiment description]`.

## Formatting Rules

- **Do not use `#`, `##`, `###` Markdown headings** — use `**W1: ...**` / `**Q1: ...**` instead
- **Do not use `---` to separate** issues — use blank lines for transitions only
- Reviewer concerns should be paraphrased after W1, Q1 labels, kept as concise as possible
- Prefer tables for structured information
- Avoid large blocks of prose
- Minimize spacing in tables unless necessary, to conserve space

## Special Situations

- **Word limits**: Inform the user before writing/reviewing and adjust detail level accordingly. Critical issues first, minor comments compressed.
- **Reviewer clearly misread the paper**: Politely point it out, cite evidence from the paper. Do not express displeasure.
- **Reviewer requests unreasonable experiments**: Explain why they are not applicable, propose alternatives.
- **Multiple reviewers have contradictory opinions**: Do not reconcile contradictions — address each reviewer's concerns separately.
