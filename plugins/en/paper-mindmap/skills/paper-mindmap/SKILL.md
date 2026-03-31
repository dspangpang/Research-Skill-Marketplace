---
name: paper-mindmap
description: "Generate Mermaid mindmaps and flowcharts from research papers. TRIGGER when: user uploads a paper and asks for a 'mindmap', 'mind map', 'visual summary', 'paper structure diagram', 'flowchart of the method', or wants to visualize a paper's key ideas. Also trigger when user says 'visualize this paper', 'draw a diagram of this paper', or 'show me the structure'. Works with any academic paper, PDF, or pasted text."
---

# Paper Mindmap — Visual Paper Structure Generator

> **Tool Compatibility Note**: The "read file" operations in this skill use different tools depending on the environment:
> - **Claude Desktop**: Use the `view` tool with path prefix `/mnt/skills/user/paper-mindmap/`
> - **Claude Code**: Use the `Read` tool with path prefix `${CLAUDE_SKILL_DIR}/`
>
> Automatically select the correct tool and path based on the current runtime environment. Paths below use `${CLAUDE_SKILL_DIR}/` as a unified placeholder.

## Step 1: Pre-check

Check whether the user has provided paper content:

- ✅ Uploaded PDF / pasted text / provided abstract → continue
- ❌ Not provided → reply: "Please upload a paper PDF or paste paper content, and I'll create a mindmap for you."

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

## Step 3: Generate Mindmap

**Generate a mindmap first** unless the user explicitly requests a flowchart.

Output a Mermaid mindmap code block directly:

````mermaid
mindmap
  root((**[Paper Short Name]**))
    **Problem**
      [Pain point 1 of existing methods]
      [Pain point 2 of existing methods]
    **Method**
      [Core module 1]
        [Sub-component]
      [Core module 2]
    **Experiments**
      [Dataset name]
      [Key finding + specific number]
    **Contributions**
      [Innovation 1]
      [Innovation 2]
    **Limitations**
      [Limitation 1]
````

After generation, ask: "Would you also like a **method pipeline flowchart**?"

---

## Step 4 (Optional): Method Pipeline Flowchart

If the user requests it, output an additional Mermaid flowchart code block:

````mermaid
flowchart TD
    Input["📥 Input\n[Input data type]"]

    subgraph Method["[Paper Method Name]"]
        Step1["[Step 1 name]\n[One-line description]"]
        Step2["[Step 2 name]\n[One-line description]"]
        Step3["[Step 3 name]\n[One-line description]"]
    end

    Output["📤 Output\n[Output result]"]
    Result["📊 Key Result\n[Key number from PAPER_CORE.result]"]

    Input --> Step1 --> Step2 --> Step3 --> Output --> Result

    style Method fill:#e8f4f8,stroke:#2196F3
    style Result fill:#e8f5e9,stroke:#4CAF50
````

Adjust the number of nodes based on actual steps in `PAPER_CORE.method`. Use real module names from the paper.

---

## Quality Requirements

- All node text must come from the original paper — do not invent modules
- Numbers come from `PAPER_CORE.result` — do not estimate
- Keep mindmap leaf nodes under 10 words
- Output standard Mermaid code blocks — users can also copy to mermaid.live for further editing
- After completion, ask: "Need anything else? I can also generate a deep analysis, review report, promo scripts, or podcast from this paper."
