# Code Audit Skill

A Claude Code skill for systematically auditing and documenting codebases. Produces comprehensive technical documentation with architecture diagrams.

## Usage

In Claude Code, run:

```
/code-audit
```

The skill will guide you through a 4-phase workflow:

1. **Initialize** - Start a new audit or resume an existing one
2. **Scoping** - Define what to audit (directories, exclusions, focus areas)
3. **Discovery** - Analyze each file bottom-up with periodic checkpoints
4. **Synthesis** - Document patterns, entry points, and technical debt

## Output

Audits are saved to `code-audits/<audit-name>/` with:

- `index.md` - Overview and navigation
- `components/` - Per-file analysis
- `aspects/` - Cross-cutting concerns (error handling, auth, testing, etc.)
- `entry-points.md` - System entry points
- `techdebt.md` - Consolidated technical debt
- PlantUML diagrams rendered to SVG

## Rendering

To render diagrams and generate HTML (requires Docker):

```bash
./scripts/render-puml.sh code-audits/<audit-name>
```

## Requirements

- Claude Code CLI
- Docker (for diagram rendering)
