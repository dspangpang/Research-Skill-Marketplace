---
name: paper-podcast
description: "Transform research papers into podcast scripts with optional MP3 audio generation. TRIGGER when: user uploads a paper and asks for a 'podcast', 'audio summary', 'podcast script', 'make a podcast about this paper', 'turn this paper into audio', or wants to create listenable content from a research paper. Also trigger when user says 'narrate this paper', 'explain this paper as a podcast', 'generate audio from this paper', or any request involving spoken/audio content from academic papers."
---

# Paper Podcast — Podcast Script & Audio Generator

> **Tool Compatibility Note**: The "read file" operations in this skill use different tools depending on the environment:
> - **Claude Desktop**: Use the `view` tool with path prefix `/mnt/skills/user/paper-podcast/`
> - **Claude Code**: Use the `Read` tool with path prefix `${CLAUDE_SKILL_DIR}/`
>
> Automatically select the correct tool and path based on the current runtime environment. Paths below use `${CLAUDE_SKILL_DIR}/` as a unified placeholder.

## Step 1: Pre-check

Check whether the user has provided paper content:

- ✅ Uploaded PDF / pasted text / provided abstract → continue
- ❌ Not provided → reply: "Please upload a paper PDF or paste paper content, and I'll create a podcast from it."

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

## Step 3: Detect edge-tts MCP Availability

**This detection must be completed before asking about any podcast format.**

### 3a. Load MCP Tool Definition

edge-tts is a deferred tool — **you must call `tool_search` to load the tool definition before using it**.

```
tool_search(query="edge-tts list voices")
```

> ⚠️ Skipping this step and calling `edge-tts:list_voices` directly will fail because the tool is not loaded.

### 3b. Detect MCP Connection Status

After loading, attempt to call `edge-tts:list_voices` (no parameters):

- ✅ **Call succeeds** → MCP is connected. Proceed to Step 4, inform user: "🎙️ edge-tts is ready — audio generation is available."
- ❌ **Call fails / tool not found** → MCP is not connected. Output the installation guide below, then **continue anyway** (fall back to text-only script mode):

---

### MCP Not Connected — Prompt Content

> ⚠️ **edge-tts MCP not detected. Only text scripts will be generated this time.**
>
> To enable MP3 audio generation, follow these steps:
>
> **Step 1: Confirm `uvx` is installed**
> ```bash
> which uvx
> ```
> No output? Install it:
> ```bash
> curl -LsSf https://astral.sh/uv/install.sh | sh
> ```
>
> **Step 2: Add the following to your Claude Desktop config file**
>
> Config file path:
> - macOS: `~/Library/Application Support/Claude/claude_desktop_config.json`
> - Windows: `%APPDATA%\Claude\claude_desktop_config.json`
>
> Add under `mcpServers`:
> ```json
> "edge-tts": {
>   "command": "/replace-with-full-uvx-path/uvx",
>   "args": ["better-tts-mcp"]
> }
> ```
> > 💡 Replace the path above with the output of `which uvx`, e.g., `/Users/yourname/.local/bin/uvx`
>
> **Step 3: Restart Claude Desktop and reopen the conversation.**
>
> ---
> Continuing with text script generation. Once installed, re-run to generate audio directly 👇

---

## Step 4: Ask for Podcast Format and Output Directory

> "Which podcast format would you like?
> A) 🎤 Solo narration (single host, science explainer style, good for personal podcasts)
> B) 🎭 Dual-host dialog (Host × Expert, Q&A style, more engaging)
>
> Length preference?
> - Short (approx. 5 min, 800-1000 word script)
> - Long (approx. 12 min, 2000-2500 word script)
>
> Where should the audio be saved? Please provide the full absolute path, e.g., `/Users/yourname/Desktop`. Default is `/tmp` if not specified."

If unspecified, default to: dual-host dialog + short version.
If no directory given, default to `/tmp` (provide a `cp` command after generation for easy relocation).

---

## Step 5: Build Podcast Content Skeleton

The podcast must cover the following dimensions, **prioritized by importance**, sourced from PAPER_CORE:

| Podcast Segment | Source Fields | Priority |
|----------------|--------------|----------|
| Opening hook | `fun_fact` / `one_liner` | ⭐⭐⭐ Must be impactful |
| Problem background | `problem` + `prior_work` | ⭐⭐⭐ Listener must understand the pain point first |
| Core insight | `insight` + `hypothesis` + `analogy` | ⭐⭐⭐ The soul of the podcast |
| Method walkthrough | `method` + `key_modules` | ⭐⭐ Conversational, no formulas |
| Key results | `result` + `ablation` | ⭐⭐⭐ Numbers need comparison context |
| Significance & outlook | `significance` + `future_work` | ⭐⭐ Leave the listener thinking |
| Limitations | `limitation` + `failure_case` | ⭐ Adds credibility, don't shy away |

> ⚠️ Podcast writing rules:
> - **No formulas** — convert all math into spoken analogies
> - **No list-reading** — use natural transitions instead
> - Every number needs comparison context: "3% higher than the previous best, equivalent to..."
> - The `analogy` field is your key weapon — use it
> - `fun_fact` goes in the opening; if empty, find the most counter-intuitive result
> - Never use enumeration-style connectors like "First, second, third"

---

## Step 6A: Solo Narration Script Format

```
[Intro music cue: 3 seconds]

[Opening - 30 sec]
Hey everyone, welcome back. Today we're diving into a paper that really caught my eye —
[PAPER_CORE.one_liner, conversational version]
[PAPER_CORE.fun_fact or most counter-intuitive finding, build suspense]

[Problem Background - 60 sec]
Before we get into the paper, let's set the stage.
[PAPER_CORE.problem, conversational expansion]
[PAPER_CORE.prior_work, limitations of existing methods, 1-2 sentences]
So, is there a better way? This paper offers a really interesting answer.

[Core Method - 90 sec]
Here's the key idea —
[PAPER_CORE.analogy fully expanded, analogy first then technical details]
More specifically, [PAPER_CORE.method in conversational steps, 3-4 steps, one sentence each]
The most critical design choice is [most important item from PAPER_CORE.key_modules, explained conversationally]

[Results - 60 sec]
So how well does it work?
[Top 1-2 items from PAPER_CORE.result, numbers + comparison context]
They also ran an interesting experiment: [PAPER_CORE.ablation, conversational description]

[Significance & Limitations - 40 sec]
The value of this work is — [PAPER_CORE.significance]
Of course, it has limitations: [PAPER_CORE.limitation, 1 sentence, objective]

[Closing - 20 sec]
Alright, that's a wrap. To sum it up in one line:
[PAPER_CORE.one_liner]
If you're curious, look up the original paper: [PAPER_CORE.title]. See you next time.

[Outro music cue: 3 seconds]
```

**Length control**: Short version covers opening + problem + method + results + closing; long version expands all segments.

---

## Step 6B: Dual-Host Dialog Script Format

Character setup:
- **Host (H)**: Curious tech enthusiast, asks on behalf of the audience, marked with [H]
- **Expert (E)**: Domain specialist, provides in-depth explanations, marked with [E]

```
[H] Opening + introduce the topic (use fun_fact or counter-intuitive question to build suspense)

[E] Riff on it, briefly confirm what makes this research direction interesting

[H] "So before this paper came along, how were people tackling this problem?"

[E] Introduce prior_work, point out the core pain points (conversational, specific)

[H] "So what's this paper's approach? Can you explain it in plain terms?"

[E] Explain using analogy, then gradually introduce method (analogy first, then technical)

[H] Ask a question that a listener would have (from PAPER_CORE.hypothesis or the hardest part of key_modules)

[E] Answer, may add key_modules details as needed

[H] "So what about the results? Does it actually outperform previous methods?"

[E] Report result (top 1-2 numbers), provide comparison context, cite interesting ablation findings

[H] "Sounds impressive. But are there things it can't do? Any limitations?"

[E] Honestly state limitation and failure_case, demonstrating academic integrity

[H] "Last question — what's the single most noteworthy thing about this work?"

[E] Summarize significance + future_work, close with one_liner

[H] Thanks + outro
```

**Dual-host dialog principles**:
- [H]'s questions must be genuine listener questions, not canned prompts like "please describe the method"
- Each [E] response should be under 100 words to maintain conversational rhythm
- Never use enumeration-style transitions like "firstly, secondly, lastly"
- The dialog should have back-and-forth — [H] can follow up, express surprise, interject

---

## Step 7: Generate Audio (When MCP Is Available)

> ⚠️ If Step 3 detected MCP is unavailable, skip this step. Output text script only with installation instructions.

### ⚠️ Critical Note on output_dir

The edge-tts MCP runs on the **user's local machine**. File paths must be local filesystem paths,
**not** Claude cloud container paths (e.g., `/mnt/user-data/outputs` or `/home/claude`).

**You must ask the user for the output directory before generating.** Example:

> "Where should I save the audio? Please provide a **full absolute path**, e.g.:
> - macOS: `/Users/yourname/Desktop`
> - Windows: `C:\Users\yourname\Desktop`
>
> If unsure, I'll default to `/tmp` and you can move it afterward."

**Path rules:**
1. **User provides path** → use directly (must be absolute)
2. **User says "default" or doesn't specify** → use `/tmp`, provide `cp` command afterward

**❌ Never use these paths** (will cause Read-only filesystem or Permission denied):
- `.` (current directory — MCP process cwd may be read-only)
- `~/Desktop`, `~/Downloads` (`~` is not expanded by MCP; use full path like `/Users/xxx/Desktop`)
- `/mnt/...`, `/home/claude/...` (cloud container paths, inaccessible to MCP)
- `/Users` (root-level, no write permission; must go to a specific user subdirectory)

### Solo Audio (call edge-tts:text_to_speech)

```
voice: en-US-GuyNeural (male, science explainer) or en-US-JennyNeural (female)
rate: +5% (slightly faster, podcast pacing)
output_dir: /tmp (default), or user-specified local path
```

Suggested filename: `podcast_[paper_short_name]_[date].mp3`

### Dual-Host Audio (call edge-tts:text_to_speech_multi_voice)

Marker format:
```
[en-US-GuyNeural](Host lines)
[en-US-JennyNeural](Expert lines)
```

Recommended voice pairing:
- Host [H]: `en-US-GuyNeural` (male, natural and lively)
- Expert [E]: `en-US-JennyNeural` (female, composed and professional)
- Or swap based on user preference

### Pre-generation Confirmation

Show the user:
> "Ready to generate audio:
> - Format: [Solo / Dual-host]
> - Estimated length: [X] minutes
> - Save location: [user-specified path or /tmp]
> Confirm?"

---

## Step 8: After Generation

Prompt the user:
> "🎙️ Podcast generated: [file path]
> Need any of these extras?
> - 📝 Transcript (for podcast platform publishing)
> - 📢 Promo post (use the paper-promo skill)
> - 🧠 Companion mindmap (use the paper-mindmap skill, usable as cover art)"

---

## Quality Checklist

Self-check before generating the script:
- [ ] `analogy` is used (podcast soul)
- [ ] `fun_fact` or counter-intuitive finding in the opening (hook the listener)
- [ ] All numbers have comparison context
- [ ] No formulas, no list-style reading
- [ ] `limitation` is honestly mentioned (adds credibility)
- [ ] No "firstly, secondly, lastly" enumeration throughout
- [ ] In dual-host mode, [H]'s questions are genuine listener questions
