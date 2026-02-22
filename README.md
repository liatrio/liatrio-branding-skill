# liatrio-branding-skill

An [agent skill](https://github.com/vercel-labs/skills) that applies Liatrio's official brand guidelines — colors, typography, and logo usage — to any artifact created by an AI coding agent.

## What it does

Once installed, any AI agent with skill support (Claude Code, Cursor, GitHub Copilot, etc.) will automatically apply Liatrio's brand guidelines when creating or editing UI code, documents, presentations, or any visual content.

Key brand values encoded in the skill:
- **Primary Green**: `#24AE1D`
- **Typography**: DM Sans (Google Fonts), all weights
- **Dark mode backgrounds**: `#1a1f23` / `#1E2327`
- **Logo variants**: pre-bundled SVG + PNG for light and dark backgrounds

## Installation

### Via npx (GitHub)

```bash
npx skills add liatrio/liatrio-branding-skill
```

### Via Claude Code plugin (after npm publish)

```
/plugin install liatrio-branding-skill
```

### Manual

Copy the skill directory into your project's `.claude/skills/` folder:

```bash
cp -r skills/liatrio-brand/ .claude/skills/liatrio-brand/
```

## Updating bundled logo assets

Logo files are pre-bundled in `skills/liatrio-brand/assets/logos/`. To refresh them from the Liatrio website:

```bash
bash skills/liatrio-brand/scripts/download-brand-assets.sh
```

This reads `https://www.liatrio.com/brand-data.json`, parses all logo file paths, and downloads the latest SVG and PNG files.

## Fetching live brand data

Agents can fetch always-current brand JSON:

```bash
bash skills/liatrio-brand/scripts/fetch-brand-data.sh
```

## Structure

```
skills/liatrio-brand/
├── SKILL.md                  # Core skill — brand guidelines inline
├── assets/
│   └── logos/                # Pre-bundled logo files (SVG + PNG)
└── scripts/
    ├── fetch-brand-data.sh   # Agent: fetch live brand JSON from API
    └── download-brand-assets.sh  # Publisher: update bundled logos
```

## License

MIT
