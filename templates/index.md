# [Project Name] Code Audit

**Audit Date**: [DATE]
**Scope**: [BRIEF SCOPE DESCRIPTION]

## Executive Summary

[2-3 sentences describing what was audited and key findings]

## System Overview

[Brief description of the system architecture and purpose]

```plantuml
@startuml
' Embed a simple architecture diagram here or reference diagrams/architecture.puml
@enduml
```

## Scope

See [boundaries.md](boundaries.md) for full scope definition.

**Included**:
- [Directory/file patterns]

**Excluded**:
- [Exclusion patterns]

## Components

| Component | Type | Purpose |
|-----------|------|---------|
| [name](components/xxx.md) | [class/service/module] | [one-line purpose] |

## Entry Points

See [entry-points.md](entry-points.md) for full details.

| Type | Count | Key Examples |
|------|-------|--------------|
| HTTP/API | [N] | [key endpoints] |
| Background Jobs | [N] | [key jobs] |
| Scheduled Tasks | [N] | [key tasks] |
| CLI Commands | [N] | [key commands] |

## Cross-Cutting Concerns

### [Error Handling](aspects/error-handling.md)
[One sentence summary of error handling patterns found]

### [Retry Patterns](aspects/retry-patterns.md)
[One sentence summary of retry patterns found]

### [Execution Contexts](aspects/execution-contexts.md)
[One sentence summary of how code is invoked]

### [Authorization](aspects/authorization.md)
[One sentence summary of access control patterns]

### [Testing Patterns](aspects/testing-patterns.md)
[One sentence summary of testing approach]

### [Database Patterns](aspects/database-patterns.md)
[One sentence summary of database usage]

### [Configuration & Secrets](aspects/configuration-secrets.md)
[One sentence summary of config/secrets management]

### [Logging & Observability](aspects/logging-observability.md)
[One sentence summary of logging/observability approach]

### [Concurrency & Thread Safety](aspects/concurrency-thread-safety.md)
[One sentence summary of concurrency patterns]

### [External Integrations](aspects/external-integrations.md)
[One sentence summary of external service integrations]

## Key Diagrams

- [Architecture Overview](diagrams/architecture.puml) - System component relationships
- [Data Flow](diagrams/data-flow.puml) - How data moves through the system
- [Additional diagrams as needed]

## Technical Debt

See [techdebt.md](techdebt.md) for full details.

| Category | Count | Top Priority |
|----------|-------|--------------|
| TODOs/FIXMEs | [N] | [most critical] |
| Deprecated Patterns | [N] | [most urgent to migrate] |
| Known Issues | [N] | [highest impact] |

## Key Findings

### Strengths
1. [Positive finding]
2. [Positive finding]

### Areas for Attention
1. [Area that could be improved]
2. [Area that could be improved]

### Recommendations
1. [Actionable recommendation]
2. [Actionable recommendation]

## How to Use This Audit

1. **New team members**: Start with this index, then review relevant component files
2. **Code reviewers**: Reference aspect files for expected patterns
3. **Architects**: Use diagrams for system understanding

## Appendix

### Glossary
| Term | Definition |
|------|------------|
| [term] | [definition] |

### External Dependencies
| Dependency | Purpose | Documentation |
|------------|---------|---------------|
| [name] | [why used] | [link] |