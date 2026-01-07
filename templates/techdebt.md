# Technical Debt

This document consolidates technical debt, TODOs, and improvement opportunities discovered during the audit.

## Summary

| Category | Count | High Priority |
|----------|-------|---------------|
| TODOs/FIXMEs | [N] | [N] |
| Deprecated Patterns | [N] | [N] |
| Known Issues | [N] | [N] |
| Improvement Opportunities | [N] | [N] |

## TODOs and FIXMEs

Items found via code comments (TODO, FIXME, HACK, XXX, etc.)

### Critical

| Location | Type | Description | Age |
|----------|------|-------------|-----|
| `path/file.rb:123` | FIXME | [description] | [if known] |

### Standard

| Location | Type | Description |
|----------|------|-------------|
| `path/file.rb:45` | TODO | [description] |
| `path/file.rb:78` | HACK | [description] |

### Low Priority

| Location | Type | Description |
|----------|------|-------------|
| `path/file.rb:200` | TODO | [description] |

## Deprecated Patterns

Code patterns that should be migrated to newer approaches.

### Pattern: [Old Pattern Name]

**Current State**: [Where this pattern exists]
**Target State**: [What it should migrate to]
**Migration Difficulty**: [Easy/Medium/Hard]
**Affected Components**:
- [component.md](components/xxx.md)
- [component.md](components/yyy.md)

**Migration Notes**:
[Any specific guidance for migrating]

---

### Pattern: [Another Old Pattern]

[Same structure as above]

## Known Issues

Bugs or limitations documented in code or discovered during audit.

### Issue: [Issue Title]

**Severity**: [Critical/High/Medium/Low]
**Location**: `path/to/file.rb:123`
**Description**: [What the issue is]
**Impact**: [What breaks or degrades]
**Workaround**: [Current mitigation, if any]
**Root Cause**: [If known]
**Suggested Fix**: [If known]

---

### Issue: [Another Issue]

[Same structure as above]

## Improvement Opportunities

Refactoring candidates and enhancements identified during audit.

### Refactoring

| Component | Opportunity | Effort | Impact |
|-----------|-------------|--------|--------|
| [component](components/xxx.md) | [what could be improved] | Low/Med/High | Low/Med/High |

### Performance

| Area | Opportunity | Effort | Impact |
|------|-------------|--------|--------|
| [area] | [optimization] | Low/Med/High | Low/Med/High |

### Security Hardening

| Area | Opportunity | Effort | Impact |
|------|-------------|--------|--------|
| [area] | [hardening] | Low/Med/High | Low/Med/High |

### Code Quality

| Area | Opportunity | Effort | Impact |
|------|-------------|--------|--------|
| [area] | [quality improvement] | Low/Med/High | Low/Med/High |

## Priority Matrix

Prioritized list of all items for action planning.

### P1 - Address Immediately

| Item | Category | Effort | Rationale |
|------|----------|--------|-----------|
| [item] | [category] | [effort] | [why P1] |

### P2 - Address Soon

| Item | Category | Effort | Rationale |
|------|----------|--------|-----------|
| [item] | [category] | [effort] | [why P2] |

### P3 - Address When Convenient

| Item | Category | Effort | Rationale |
|------|----------|--------|-----------|
| [item] | [category] | [effort] | [why P3] |

### P4 - Nice to Have

| Item | Category | Effort | Rationale |
|------|----------|--------|-----------|
| [item] | [category] | [effort] | [why P4] |

## Debt Reduction Recommendations

### Quick Wins
Items that can be addressed with minimal effort:
1. [Quick win 1]
2. [Quick win 2]

### Strategic Investments
Larger efforts with significant payoff:
1. [Investment 1] - [expected benefit]
2. [Investment 2] - [expected benefit]

### Dependencies
Items that should be addressed in order:
```
[Item A] → [Item B] → [Item C]
```

## Metrics

If available, include debt metrics:

| Metric | Value | Trend |
|--------|-------|-------|
| Total TODO count | [N] | [up/down/stable] |
| Average file complexity | [N] | [up/down/stable] |
| Test coverage | [N%] | [up/down/stable] |