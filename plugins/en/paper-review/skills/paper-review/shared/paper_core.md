# Paper Core — Shared Extraction Layer

All sub-modules depend on the content extracted here. After the entry SKILL.md reads the paper, populate the following structure. Downstream modules reuse it directly — **do not re-read the paper**.

## Extraction Schema

After reading the paper, internally construct the following "Paper Core Card" (not displayed to the user — serves as raw material for all downstream modules):

```
PAPER_CORE = {

  # ── Basic Info ──────────────────────────────────────────
  title:        Paper title (original language)
  year:         Publication year
  venue:        Journal/conference (e.g., NeurIPS 2024, Nature, CVPR 2023)
  authors:      Author list (abbreviated, e.g., "Zhang et al." or first three)
  paper_type:   Paper type (methodology / analysis / survey / application / dataset)
  open_source:  Code/data open-sourced? (yes / no / partial), with links if available
  arxiv:        arXiv link or DOI (if available)

  # ── Core Content ────────────────────────────────────────
  one_liner:    One-sentence core idea, ≤20 words, no jargon
                e.g.: "Small models learn large model reasoning through distillation"

  problem:      What problem does this paper solve? (2-3 sentences, conversational, explain why it's hard)
  prior_work:   What are the mainstream approaches? What are their key limitations? (2-4 sentences, name specific methods)
  hypothesis:   What is the core hypothesis? (1-2 sentences, i.e., "We believe that... therefore...")
  insight:      Core insights / innovations (2-4 items, one sentence each, specific not vague)
  contributions:Contributions explicitly claimed by the paper (directly from Introduction, listed verbatim)

  # ── Method ──────────────────────────────────────────────
  method:       Method pipeline overview (4-6 steps, one sentence each, with key technical details)
  key_modules:  List of core modules/components, one sentence per module explaining its role
                e.g.: ["Cross-Attention layer: fuses multimodal features", "Dynamic routing: adaptively selects path based on input"]
  datasets:     Datasets used (name + scale + purpose, e.g., training/validation/test)
  metrics:      Evaluation metrics (name + meaning, e.g., "BLEU-4: measures n-gram overlap between generated and reference text")

  # ── Experimental Results ────────────────────────────────
  result:       Most important experimental findings (3-5 items, each with specific numbers + baseline comparison)
                e.g.: "Achieves 87.3% Top-1 accuracy on ImageNet, 2.1% higher than ViT-L"
  ablation:     Key ablation findings (which module/design is most critical? How much does removal cost?)
  failure_case: Where does the method perform poorly? (if failure analysis is available)

  # ── Assessment & Outlook ────────────────────────────────
  significance: Why does it matter? Who benefits? What impact might it have?
  limitation:   Main limitations (honest assessment, including both author-acknowledged and reader-identified)
  future_work:  Future research directions proposed by the authors (from Conclusion/Future Work)
  prerequisites:What background knowledge is needed to understand this paper? (list 2-4 key concepts)

  # ── Creative Module Fields ──────────────────────────────
  fun_fact:     Counter-intuitive findings, unexpected failures, interesting ablation results (good material for podcasts; may be left empty)
  key_concepts: [term1, term2, ...]  # Key technical terms with brief explanations
  analogy:      A real-life analogy to help non-experts understand the core method
                e.g.: "Like compressing a thick textbook into a one-page mindmap while preserving the most important reasoning logic"
}
```

## Extraction Principles

- `one_liner` and `analogy` are the foundation for all creative modules — write them carefully, never half-heartedly
- All numbers must come from the original paper — never estimate or fabricate
- `contributions` should come directly from the Introduction — do not paraphrase or replace
- `fun_fact` priority: counter-intuitive results, unexpected failures, interesting ablation experiments, findings the authors themselves found surprising
- `ablation` is key to understanding method design motivation — fill whenever possible
- For **survey papers**: replace `method` with "major research directions covered", replace `key_modules` with "major sub-fields"
- For **dataset papers**: focus on `datasets` and `metrics`, describe data collection/annotation pipeline in `method`
- When a field cannot be found, fill `null` — never fabricate content
