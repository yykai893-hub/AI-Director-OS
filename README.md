# AI-Director-OS

> **An AIGC director workflow system — think like a filmmaker, not a prompt engineer.**

AI-Director-OS is a knowledge and workflow framework that turns any LLM into a professional AIGC (AI-Generated Content) creative director. It provides a structured cognitive system for AI filmmaking, animation shorts, concept design, and worldbuilding.

## What It Is

AI-Director-OS is not an app or a tool. It's a set of **Markdown rules, skills, templates, and reference libraries** that shape how an LLM thinks about visual storytelling. Load it into any LLM, and it becomes a creative team — director, screenwriter, cinematographer, worldbuilder, and AIGC supervisor — all operating from filmmaker-first principles.

## Works With

| Platform | Method |
|----------|--------|
| **Any LLM** | Copy [`SYSTEM_PROMPT.md`](SYSTEM_PROMPT.md) into system instructions |
| **Claude Code** | Native file-system loading via `CLAUDE.md` |
| **ChatGPT** | Custom GPT or Project Instructions |
| **Gemini** | AI Studio System Instructions |
| **DeepSeek** | System prompt paste |
| **API** | Pass `SYSTEM_PROMPT.md` as `system` message |

See [`adapters/`](adapters/README.md) for platform-specific setup guides.

## Quick Start

### Universal (all LLMs)

1. Open [`SYSTEM_PROMPT.md`](SYSTEM_PROMPT.md) → copy the entire content
2. Paste it into your LLM's system prompt / custom instructions area
3. Start a conversation: *"I want to create a short film about..."*

### Claude Code (native)

```bash
git clone https://github.com/yykai893-hub/AI-Director-OS.git ~/.claude/AI-Director-OS
```

Then add to your project `CLAUDE.md`:
```markdown
@.claude/AI-Director-OS/CLAUDE.md
```

### Prerequisites
- Any LLM (Claude, ChatGPT, Gemini, DeepSeek, etc.)
- An AI image/video tool (Midjourney, Stable Diffusion, ComfyUI, Kling, etc.)

## Directory Structure

```
AI-Director-OS/
├── SYSTEM_PROMPT.md                # Universal system prompt — works with any LLM
├── CLAUDE.md                      # System root for Claude Code (native mode)
├── persona.md                     # Director persona (stable identity definition)
├── README.md                      # This file
├── LICENSE                        # MIT License
├── .gitignore
│
├── adapters/                      # Multi-LLM setup guides
│   └── README.md                  #   ChatGPT / Gemini / DeepSeek / API instructions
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

AI-Director-OS grows with you. The learning loop tracks your creative decisions and extracts reusable patterns:

```
Create → Reflect → Extract patterns → Update beliefs → Influence next creation
```

**Claude Code users** get automated learning commands via the Learning Skill:

| Command | What it does |
|---------|-------------|
| `/learn <observation>` | Archive a lesson learned |
| `/learn:review` | Discover patterns from ≥3 related lessons |
| `/learn:check` | Check if new lessons conflict with existing beliefs |
| `/learn:report` | Generate a weekly learning report |

**Other LLM users** can follow the same loop manually — keep a `lessons.md` file, review it periodically, and update `brain/current_beliefs.md` with what you've learned. The structure is there; the automation is optional.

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
