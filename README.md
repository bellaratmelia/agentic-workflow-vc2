# Agentic Workflow: Vibe Coding and Version Control

Materials for the SMU Libraries workshop on vibe coding with Claude Code or Codex, and keeping the results safe with Git.

**Next session:** Wednesday, 17 February 2027, 4:00 to 5:30 PM (90 minutes)

You're a researcher who has been tasked to check every survey file your project receives, and to document it so that others can use it. In five steps, you build a `data-profiler` skill that does this for you, then save, undo and share it.

## What's here

| File | What it is |
|---|---|
| `index.qmd` | The slides, with speaker notes |
| `smu.scss` | Colours, fonts and layouts |
| `smu-header.lua` | Adds the SMU logo and the step tracker to each slide |
| `images/` | Logo, cover photo and QR code |

## Build the slides

Install [Quarto](https://quarto.org/docs/get-started/), then:

```bash
quarto preview index.qmd   # live preview while you edit
quarto render index.qmd    # writes index.html, one self-contained file
```

While presenting, press `S` for speaker notes and `F` for full screen. To make a PDF, open the slides in Chrome, press `E`, then print and save as PDF.
