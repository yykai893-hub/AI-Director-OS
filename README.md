# AI-Director-OS

> **An AIGC director workflow system — think like a filmmaker, not a prompt engineer.**

AI-Director-OS is a knowledge and workflow framework that turns Claude Code into a professional AIGC (AI-Generated Content) creative director. It provides a structured cognitive system for AI filmmaking, animation shorts, concept design, and worldbuilding.

## What It Is

AI-Director-OS is not an app or a tool. It's a set of **Markdown rules, skills, templates, and reference libraries** that shape how an LLM thinks about visual storytelling. Load it into Claude Code, and Claude becomes a creative team — director, screenwriter, cinematographer, worldbuilder, and AIGC supervisor — all operating from filmmaker-first principles.

## Core Principles

- **Story first, spectacle second.** Every shot, every light, every detail serves the narrative.
- **Emotion over parameters.** Visual decisions flow from target emotion, not technical feasibility.
- **Shot design before prompt writing.** Compose the frame, then translate it to AI tool language.
- **Worldbuilding over single images.** A unified world > one stunning but disconnected image.

## Quick Start

### Prerequisites

- [Claude Code](https://claude.ai/code) installed
- An AI image/video tool (Midjourney, Stable Diffusion, ComfyUI, Kling, etc.)

### Installation

```bash
# Clone into your Claude configuration directory
git clone https://github.com/yykai893-hub/AI-Director-OS.git ~/.claude/AI-Director-OS
```

Then add this line to your `~/.claude/CLAUDE.md`:

```markdown
# Load AI Director OS
@.claude/AI-Director-OS/CLAUDE.md
```

Or copy the contents of `CLAUDE.md` directly into your project's `CLAUDE.md`.

### First Use

Start a Claude Code session and say:

> "I want to create a short animated film about..."

Claude, guided by AI-Director-OS, will walk you through a complete creative pipeline — from worldbuilding through screenplay, storyboard, and AIGC prompt generation. You can create in **any genre, any visual style, any format**. The system adapts to your vision rather than boxing you into presets.

Each stage pauses for your confirmation. You're always in control.

## Directory Structure

```
AI-Director-OS/
├── CLAUDE.md                      # System root — identity, principles, workflow
├── persona.md                     # Director persona (stable identity definition)
├── README.md                      # This file
├── LICENSE                        # MIT License
├── .gitignore
│
├── brain/                         # Cognitive system (updatable beliefs)
│   └── current_beliefs.md         #   Current working hypotheses about filmmaking
│
├── skills/                        # Director skills (loaded on demand)
│   ├── director.md                #   Master control — task routing & workflow
│   ├── aigc-director-agent.md     #   Execution layer — silent self-check + format specs
│   ├── prompt-craft.md            #   Prompt engineering for AI image tools
│   ├── shot-breakdown.md          #   Screenplay → shot sequence conversion
│   ├── style-transfer.md          #   Cross-style visual transfer
│   ├── mood-light.md              #   Emotion → lighting design mapping
│   └── learning/                  #   Growth engine
│       ├── SKILL.md               #     Learning skill commands (/learn, /review, etc.)
│       └── LEARNING.md            #     System meta-documentation
│
├── stylebook/                     # Visual style reference manual
│   ├── README.md                  #   How to use & create style files
│   ├── *.md                       #   Your style breakdowns (ship with examples)
│   └── reject-list.md             #   Quality guardrails (customizable)
│
├── worldbook/                     # Worldbuilding manual
│   ├── README.md                  #   How worlds shape story & visuals
│   └── _template.md               #   Copy this to create any world you imagine
│
├── shot_library/                  # Shot & lighting reference
│   ├── README.md
│   ├── _template.md               #   Storyboard template
│   ├── camera/angles.md           #   Camera height, angle, distance, focal length
│   └── lighting/moods.md          #   Emotion → lighting mapping dictionary
│
├── prompts/                       # AI tool prompt patterns
│   ├── midjourney.md              #   MJ style patterns + parameter conventions
│   └── stable-diffusion.md        #   SD/ComfyUI patterns + ControlNet recipes
│
├── modes/                         # Pipeline & routing rules
│   ├── 00_task_router.md          #   Keyword → mode routing
│   └── 09_project_pipeline.md     #   Stage management & batch loop
│
├── specs/                         # Design documents
│   ├── 2026-06-08-learning-skill-design.md
│   └── 2026-06-08-learning-skill-plan.md
│
├── tests/                         # Test cases
│   └── test_project_pipeline.md   #   Pipeline behavior verification
│
├── data/learning/                 # Learning system data (grows with use)
│   ├── index.json                 #   Relational index (auto-maintained)
│   ├── patterns.md                #   Discovered patterns registry
│   ├── lessons/                   #   Archived lessons (your observations)
│   ├── reports/                   #   Weekly learning reports
│   └── archive/                   #   Overturned beliefs history
│
├── character_library/             # Your project character templates
├── memory/                        # Practice memory (successes & failures)
│   ├── success/
│   └── failure/
├── references/                    # External reference materials
├── outputs/                       # Generated outputs
├── rules/                         # Custom rules
├── templates/                     # Project templates
└── examples/                      # Example projects & workflows
```

## The Learning System

AI-Director-OS grows with you. The built-in Learning Skill tracks your creative decisions:

```
Create → Reflect → Extract patterns → Update beliefs → Influence next creation
```

| Command | What it does |
|---------|-------------|
| `/learn <observation>` | Archive a lesson learned |
| `/learn:review` | Discover patterns from ≥3 related lessons |
| `/learn:check` | Check if new lessons conflict with existing beliefs |
| `/learn:report` | Generate a weekly learning report |

## Style System — Any Look You Want

The `stylebook/` directory ships with a few example visual style breakdowns to show you the format. They're **starting points, not a menu**. You're meant to add your own:

- Love Ghibli? Break down its watercolor backgrounds and quiet pacing.
- Obsessed with Wong Kar-wai? Analyze his step-printing, neon palettes, and smeared color.
- Into retro anime, German Expressionism, Soviet sci-fi, or 90s MTV? Add them all.

Each style file is just a structured Markdown doc covering color, lighting, composition, materials, and prompt keywords. Copy an existing one, fill it in for your reference, and the system will use it. No limits — the stylebook grows with your taste.

The only built-in constraint is the `reject-list.md`: a set of quality guardrails (no game-CG plastic skin, no over-sharpening, no AI waxy look). You can tune or replace these to match your own standards.

## Contributing

AI-Director-OS is designed to be extended in any creative direction:

- **Define any visual style** → Add `stylebook/your-style.md` — Ghibli, Wong Kar-wai, Soviet sci-fi, whatever inspires you
- **Build any world** → Copy `worldbook/_template.md` and create your universe
- **Share a shot** → Add your best shot designs to `shot_library/shots/`
- **Break and remake the rules** → Tune the beliefs in `brain/`, rewrite the reject-list, add skills — make it yours

## License

MIT — see [LICENSE](LICENSE) for details.

---

> "Story first. Spectacle second. Every frame a decision. Your style. Your world. Your film."
