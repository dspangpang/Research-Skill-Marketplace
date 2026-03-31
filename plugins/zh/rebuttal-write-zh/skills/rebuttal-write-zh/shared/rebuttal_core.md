# Rebuttal Core — 共享规则层

所有 rebuttal 相关技能依赖此文件中的规则。入口 SKILL.md 读取论文后，下游模块直接复用本文件的框架和规则。

---

## 论文读取

- 论文**只接受 PDF 格式**，使用 `view` 工具或 PDF 读取流程读取完整内容
- 在撰写/审核任何内容之前，**必须先通读论文 PDF 全文**

## 论文理解框架

读取论文后，在内部静默构建以下框架（不向用户展示）：

```
PAPER_UNDERSTANDING:
  title: 论文标题
  venue: 投稿会议/期刊
  core_problem: 论文要解决的核心问题（1-2 句话）
  key_contributions: 论文声称的主要贡献（列表）
  methodology: 方法论概述（核心算法/框架/模型）
  key_equations: 关键公式及其含义
  experiments:
    datasets: 使用的数据集
    baselines: 对比的 baseline 方法
    main_results: 主要实验结果和结论
    ablations: 消融实验结果
  limitations_acknowledged: 论文自身承认的局限性
  related_work_coverage: 相关工作覆盖范围
```

## 审稿意见分析框架

为每位 reviewer 构建：

```
REVIEWER_ANALYSIS[i]:
  reviewer_id: Reviewer X
  overall_score: 分数（如果提供）
  overall_stance: 正面/中立/负面
  summary: 审稿人对论文的理解概述
  
  concerns: （按重要性排序）
    - id: C1
      type: [technical | experimental | writing | novelty | missing_reference | scope | minor]
      severity: [critical | major | minor]
      content: 原文关注点
      our_paper_says: 论文中与此相关的内容（精确到 section/table/figure）
      can_address_now: true/false
      needs_experiment: true/false
      experiment_description: （如需实验，描述具体内容）
      referenced_papers: [审稿人提到的外部论文列表]
  
  positive_points: 审稿人认可的方面
  questions: 需要回答的问题
```

**关于审稿人引用的论文：** 如果 reviewer 提到了具体论文，**必须先用 web_search 找到该论文并阅读其摘要和关键内容**，再进行回复。

## 撰写规则

以下规则在撰写 rebuttal 内容和评判 rebuttal 质量时均适用。

**A. 原文优先原则（反幻觉）**

A1. **动笔前必须通读论文 PDF 原文**。撰写每一条回复前都要先回到原文确认相关段落的具体内容，绝不凭印象写作。
A2. **所有内容必须从论文出发**。每个回复点都应能追溯到论文中的具体位置。使用精确引用格式：`Section 3.2`、`Eq. (5)`、`Table 2`、`Figure 3(b)`。绝对不可编造论文中不存在的实验结果或方法细节。

**A+. 结构与论证策略（高级原则）**

**A+.I 开场与结构编排**

a1. **开头使用正式称呼**：以 "Dear Reviewer [ID]," 开头，后接感谢语，语气温暖但不卑微。
a2. **相关问题可合并为子项**：当同一 reviewer 的多个 concern 属于同一主题，可合并为 W1.1、W1.2 等子项，使结构更紧凑。
a3. **交叉引用要附带实质内容**：当 Q 的回答需要引用 W 时，不要只写 "See W_x"，应先用 1-2 句话给出实质性回答，再引导读者参考详细论述。

**A+.II 论证与说服策略**

b1. **优先方法论层面论证，辅以定量数据**：先从方法论/逻辑角度阐明"为什么我们的做法合理"，再用关键数据佐证。但**关键定量证据不可省略**。
b2. **展示工作深度**：回应方法质疑时，可提及"我们实际探索了更多方案，最终选择了最有效的"，展示工作的全面性。
b3. **正面重构 reviewer 的负面定性**：当 reviewer 用负面措辞定性你的工作，不要直接对抗，而应用更准确的正面表述重新定义，并附上支撑理由。
b4. **场景区分化解公平性质疑**：当 reviewer 质疑实验比较不公平时，承认不同方法适用于不同场景，然后阐明在特定场景下比较的合理性。
b5. **引用具体外部证据**：为关键设计选择提供外部文献支撑时，优先引用具体的 benchmark 论文或权威来源（附出处链接），而非泛泛声称。
b6. **透明解释缺失的原因**：当 reviewer 指出缺少 baseline 或实验时，先解释为什么当初没做，再承诺补充。

**A+.III 承认局限与修改承诺**

c1. **诚实承认局限，再阐明立场**：当方法本身存在局限时，坦诚承认，然后解释所选设定的合理性。
c2. **局限性避免自贬，转向未来研究**：不要说"我们的模型不如大模型鲁棒"，而应将风险转化为具体的未来研究方向。
c3. **修改承诺要具体**：不要泛泛说"我们会修改"，应明确修改什么、修改到哪里。
c4. **措辞修正要主动**：当 reviewer 指出用词不当时，主动提出替代词并解释选择理由。
c5. **展示交付物的具体进展**：承诺代码发布等交付物时，使用表明已有进展的措辞。

**B. 语气与表达规范**

B1. **每位 reviewer 的回复独立撰写**，不引用其他 reviewer 的内容。如果多位 reviewer 有相同问题，在各自的回复中分别完整回答。
B2. **语气专业、感恩、不卑不亢**。既不过度谦卑，也不带有任何防御性或对抗性。
B3. **用词严密，避免模糊表述**：
   - ❌ "We believe this is reasonable" → ✅ "As shown in Table 3, our method achieves ..."
   - ❌ "This should work well" → ✅ "Empirically, this yields a 3.2% improvement (Section 4.3)"
   - ❌ "We will consider this" → ✅ "We will add comparison with [Method X] in Table 2 of the revision"
   每个 claim 都必须有 evidence 支撑。
B4. **禁止预设接受的措辞**：
   - ❌ "In the camera-ready version, we will ..." / "Upon acceptance..." / "In the final paper..."
   - ✅ "We will incorporate this in the revised manuscript." / "In the revision, we will add ..."

**C. 读者视角原则**

C1. **从 reviewer 的角度写作**。审稿人读完能否理解？是否需要翻回论文？逻辑链条是否完整？
C2. **回复要自包含**。引用论文内容时，不要只写"请参见"就结束，应简要复述相关内容后注明出处。
C3. **论证结构清晰**：感谢 → 理解关注点 → 核心回答 → 证据/数据 → 总结。复杂问题结论前置。

**D. 公式、格式与文献引用**

D1. **公式用 LaTeX 格式**：行内 `$...$`，独立 `$$...$$`。表格用 Markdown。
D2. **文献引用**：篇幅充裕用格式 A（编号 `[1]` + 文末列表），篇幅有限用格式 B（内联 `(Author et al., Venue Year)`）。同一篇回复不混用。引用信息不确定时先 web_search 确认。

**E. 补充实验策略**

E1. **优先在 rebuttal 中直接解决问题**，而非承诺修改版中修复。
E2. **补充实验遵循最小化原则**。能用现有数据回答的优先用现有数据。TODO 格式：`[🧪 TODO: 实验描述]`。

## 格式规范

- **禁止使用 `#`、`##`、`###` 等 Markdown 标题**，用 `**W1: ...**` / `**Q1: ...**` 代替
- **禁止用 `---` 分隔**问题，只留空行过渡
- 审稿人问题转述写在 W1、Q1 之后，尽可能精简
- 优先使用表格呈现结构化信息
- 大段自然语言段落尽量避免
- 表格中除非必要否则不加空格，节约空间

## 特殊情况处理

- **字数限制**：撰写/审核前告知用户并据此调整详略。关键问题优先、minor comments 压缩。
- **reviewer 明显误读论文**：礼貌指出，引用论文原文证据，不要表达不满。
- **reviewer 要求不合理的实验**：解释为什么不适用，提出替代方案。
- **多位 reviewer 有矛盾意见**：不调和矛盾，分别回复各自的关注点。
