# [Component Name]

**File**: `[path/to/file.ext]`
**Type**: [class | module | service | controller | job | etc.]

## Purpose

[One sentence describing what this component does]

## Complexity

| Metric | Value | Notes |
|--------|-------|-------|
| Lines of Code | [~N] | Approximate, excluding blanks/comments |
| Public Methods | [N] | Entry points into this component |
| Dependencies | [N] | Internal + external imports/requires |
| Branching | [Low/Medium/High] | Conditionals, loops, error paths |
| Cognitive Load | [Low/Medium/High] | How hard is this to understand? |

**Complexity Notes**: [Optional: explain why complexity is high/low, any particularly dense sections]

## Dependencies

### Internal
- `[path/to/dependency]` - [why]

### External
- `[gem/package]` - [why]

## Public Interface

### Methods/Functions

| Name | Arguments | Returns | Description |
|------|-----------|---------|-------------|
| `method_name` | `(arg: Type)` | `ReturnType` | [brief description] |

### Constants/Configuration
- `CONSTANT_NAME` - [purpose]

## Error Handling

**Errors Raised**:
- `ErrorType` - [when raised]

**Errors Caught**:
- `ErrorType` - [how handled]

**Error Propagation**:
[How errors flow through this component - bubbled up, logged, transformed, etc.]

## Retry Behavior

[Describe any retry logic, or "None" if no retry patterns]

- **Trigger**: [what causes retry]
- **Strategy**: [immediate, linear backoff, exponential backoff]
- **Max Attempts**: [number]
- **Idempotency**: [how handled]

## Execution Context

**Invoked By**:
- [ ] Web request (controller/resolver)
- [ ] Background job (Sidekiq/Resque/etc.)
- [ ] Scheduled task (cron/clockwork)
- [ ] CLI command
- [ ] Other service
- [ ] Event/callback

**Invocation Details**:
[How this component is typically called]

## Authorization

**Access Control**:
- [ ] No authorization required
- [ ] User must be authenticated
- [ ] User must have role: [role]
- [ ] Resource ownership check
- [ ] Custom permission: [description]

**Implementation**:
[How authorization is enforced - before_action, policy object, inline check, etc.]

## Data Flow

**Inputs**:
- [Parameter/data and source]

**Outputs**:
- [What is returned/produced]

**Side Effects**:
- [Database writes, API calls, file operations, etc.]

## Notes

[Any unusual patterns, technical debt, or important context]

## Related Components

- [Related component](related-component.md) - [relationship]