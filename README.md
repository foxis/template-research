# Research Template

A frictionless, ADHD-friendly Hugo-based research documentation template for single-project research with datetime-prefixed topics, logs, tangents, discoveries, and code snippets.

## Features

- **Datetime-Prefixed Content**: All content uses `YYYYMMDD` prefixes for chronological sorting
- **Nested Structure**: Logs and tangents live inside their topics for easy organization
- **Interactive Makefile**: Root-level commands - no need to `cd` into subdirectories
- **All Diagrams Enabled**: Mermaid, Chart.js, Graphviz, WaveDrom, P5.js ready to use
- **Code Snippets**: Organized by category (diagrams, git, python, shell, go)
- **Full-Text Search**: Find anything quickly across all content
- **Master Document**: Single source of truth on the index page

## Repository Structure

```
template-research/
├── docs/                           # Hugo site for documentation
│   ├── archetypes/                 # Content templates
│   │   ├── topic/                  # Topic with log/tangent templates
│   │   ├── discovery/              # Research questions
│   │   └── snippet.md              # Code snippets
│   ├── content/
│   │   ├── _index.md               # Master document
│   │   ├── topics/                 # Research topics
│   │   │   └── YYYYMMDD_name/
│   │   │       ├── index.md
│   │   │       ├── YYYYMMDD_log.md
│   │   │       └── YYYYMMDD_tangent.md
│   │   ├── discoveries/            # Initial research questions
│   │   │   └── YYYYMMDD_name/
│   │   └── snippets/               # Code snippets by category
│   │       ├── diagrams/
│   │       ├── git/
│   │       ├── python/
│   │       ├── shell/
│   │       └── go/
│   ├── layouts/                    # Diagram rendering
│   ├── themes/PaperMod/            # Git submodule
│   └── hugo.toml                   # Configuration
├── sandbox/
│   ├── experiments/                # Named experiments
│   └── quick-tests/                # Quick throwaway tests
├── poc/                            # Proof of concept deliverables
├── Makefile                        # Root-level commands
└── README.md                       # This file
```

## Quick Start

### Prerequisites

- **Hugo Extended** (v0.112.0+): https://gohugo.io/installation/
- **Git**: For theme submodule

### Installation

1. **Clone this template** (or use as template on GitHub):
```bash
git clone <your-repo-url> my-research
cd my-research
```

2. **Initialize the theme submodule**:
```bash
git submodule update --init --recursive
```

3. **Start the server**:
```bash
make serve
```

Visit http://localhost:1313

## Workflow

### 1. Start with a Discovery

Create initial research questions and hypotheses:

```bash
make discovery
# Enter title: Initial Research Questions
```

This creates: `docs/content/discoveries/YYYYMMDD_initial-questions/index.md`

### 2. Create Topics

Create main research areas:

```bash
make topic
# Enter topic title: Core Algorithm Analysis
```

This creates: `docs/content/topics/YYYYMMDD_core-algorithm-analysis/index.md`

### 3. Add Logs

Document your daily research progress:

```bash
make log
# Available topics:
#   20241212_core-algorithm-analysis
# Enter topic folder name: 20241212_core-algorithm-analysis
```

This creates: `docs/content/topics/20241212_core-algorithm-analysis/YYYYMMDD_log.md`

### 4. Follow Tangents

When you discover interesting side paths:

```bash
make tangent
# Available topics:
#   20241212_core-algorithm-analysis
# Enter topic folder name: 20241212_core-algorithm-analysis
```

This creates: `docs/content/topics/20241212_core-algorithm-analysis/YYYYMMDD_tangent.md`

### 5. Save Code Snippets

Document useful commands and code:

```bash
make snippet
# Available categories: git, python, shell, go, diagrams, other
# Enter category: python
# Enter snippet title: Performance Profiling Decorator
```

This creates: `docs/content/snippets/python/YYYYMMDD_performance-profiling-decorator.md`

### 6. Run Experiments

Use the sandbox for code experiments:

```bash
# Named experiments
mkdir sandbox/experiments/performance-test
cd sandbox/experiments/performance-test
# ... your code ...

# Quick throwaway tests
cd sandbox/quick-tests
# ... quick tests ...
```

### 7. Build POC

When ready for a deliverable:

```bash
mkdir poc/v1
cd poc/v1
# ... your implementation ...
```

### 8. Update Master Document

Keep `docs/content/_index.md` updated with:
- Summary of findings
- Links to key topics
- Current status
- Next steps

## Makefile Commands

All commands run from the repository root:

```bash
make help           # Show all commands
make serve          # Run Hugo server (http://localhost:1313)
make topic          # Create new topic (auto-adds datetime)
make log            # Create log in existing topic (interactive)
make tangent        # Create tangent in existing topic (interactive)
make discovery      # Create new discovery (auto-adds datetime)
make snippet        # Create code snippet (prompts for category)
make build          # Build static site (output: docs/public/)
make clean          # Clean build artifacts
```

## Content Types

### Master Document (`docs/content/_index.md`)
- Research overview and thesis
- Summary of all findings
- Links to key topics
- Current status and next steps

### Topics (`docs/content/topics/YYYYMMDD_name/`)
- Main research areas
- Contains logs and tangents
- Track findings and experiments
- Link to related discoveries

### Logs (inside topics: `YYYYMMDD_log.md`)
- Daily/periodic research notes
- What you did, insights gained
- Problems encountered and solutions
- Action items and tomorrow's plan

### Tangents (inside topics: `YYYYMMDD_tangent.md`)
- Side explorations and "rabbit holes"
- Why it's interesting
- Decision: pursue, merge back, or abandon
- Related but divergent research paths

### Discoveries (`docs/content/discoveries/YYYYMMDD_name/`)
- Initial research questions
- Hypotheses and problem definitions
- Scope and success criteria
- Background research

### Snippets (`docs/content/snippets/category/YYYYMMDD_name.md`)
- Code snippets and commands
- Organized by category
- Include examples and gotchas
- Quick reference material

## Diagrams

All diagram libraries are enabled by default. See `docs/content/snippets/diagrams/` for examples.

### Mermaid (Primary)

````markdown
```mermaid
graph TD
    A[Start] --> B{Decision}
    B -->|Yes| C[Action]
    B -->|No| D[End]
```
````

### Chart.js

````markdown
```chart
{
  "type": "bar",
  "data": {
    "labels": ["A", "B", "C"],
    "datasets": [{
      "label": "Results",
      "data": [12, 19, 3]
    }]
  }
}
```
````

### More Diagrams

- **Sequence Diagrams**: API flows and interactions
- **Gantt Charts**: Project timelines
- **Class Diagrams**: System architecture
- **State Diagrams**: Workflow states
- **Graphviz**: Complex graph layouts
- **WaveDrom**: Timing diagrams
- **P5.js**: Interactive visualizations

See snippet examples: `docs/content/snippets/diagrams/`

## Search

Full-text search is available at http://localhost:1313/search/

Searches across:
- Titles
- Content
- Summaries
- All topics, logs, tangents, discoveries, and snippets

## Git Submodule (Theme)

This template uses the PaperMod theme as a git submodule.

**Initial setup** (already done if you cloned):
```bash
git submodule add https://github.com/adityatelange/hugo-PaperMod.git docs/themes/PaperMod
```

**After cloning** this template:
```bash
git submodule update --init --recursive
```

**Update theme** to latest version:
```bash
cd docs/themes/PaperMod
git pull origin master
cd ../../..
git add docs/themes/PaperMod
git commit -m "Update PaperMod theme"
```

## ADHD-Friendly Features

1. **Root-Level Makefile**: No need to remember to `cd docs/` - all commands work from root
2. **Datetime Prefixes**: Clear chronology, easy sorting, no ambiguity
3. **Interactive Commands**: `make log` and `make tangent` list available topics
4. **Nested Structure**: Logs/tangents live with their topics - no hunting around
5. **Visual Diagrams**: All tools enabled by default - just start using them
6. **Master Document**: Single source of truth always at the index page
7. **Search**: Find anything quickly when you forget where you put it
8. **Snippets**: Save commands/code you want to remember for later

## Tips

### Naming Convention

All files/folders use `YYYYMMDD` prefix:
- **Topics**: `20241212_topic-name/`
- **Logs**: `20241212_log.md`
- **Tangents**: `20241212_tangent.md`
- **Discoveries**: `20241212_discovery-name/`
- **Snippets**: `20241212_snippet-name.md`

### Daily Workflow

1. Start with `make log` to document today's work
2. Follow tangents as they arise with `make tangent`
3. Save useful commands/code with `make snippet`
4. Update topic `index.md` with findings
5. Keep master document current

### When to Create a New Topic

Create a new topic when:
- A tangent deserves its own investigation
- You're exploring a distinct research area
- The scope is large enough for multiple logs
- It's a major subtopic of your research

### Sandbox vs POC

- **sandbox/experiments/**: Named experiments, keep them
- **sandbox/quick-tests/**: Throwaway tests, delete when done
- **poc/**: Deliverable implementations, production-ready code

## Building for Production

```bash
make build
```

Output in `docs/public/` - deploy to any static hosting:
- GitHub Pages
- Netlify
- Vercel
- Your own server

## Customization

### Change Theme Colors

Edit `docs/static/css/custom.css`

### Modify Menu

Edit `docs/hugo.toml` - `[menu.main]` section

### Add New Snippet Categories

1. Create directory: `mkdir docs/content/snippets/new-category`
2. Add index: `docs/content/snippets/new-category/_index.md`
3. Update Makefile `snippet` command to include new category

## License

This template is free to use for your research. Attribution appreciated but not required.

The PaperMod theme has its own license: https://github.com/adityatelange/hugo-PaperMod/blob/master/LICENSE

---

**Happy Researching!** 🔬

For questions or issues, refer to:
- Hugo documentation: https://gohugo.io/documentation/
- PaperMod theme: https://github.com/adityatelange/hugo-PaperMod
- Mermaid diagrams: https://mermaid.js.org/
