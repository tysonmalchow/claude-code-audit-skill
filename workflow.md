# Code Audit Workflow Details

This document provides detailed instructions for each phase of the audit process.

## Phase 0: Initialize or Resume

All audits are stored in `code-audits/` with naming: `<system-title>-YYMMDD/`

### Check for Existing Audits

1. Look for `code-audits/*/state.json` files
2. For each found, report:
   ```
   Found existing audits:

   1. redemption-service-250106/
      - Phase: discovery
      - Components: 5/12 complete
      - Last updated: 2025-01-06

   2. user-auth-250103/
      - Phase: complete
      - Last updated: 2025-01-03
   ```
3. Ask: "Resume an existing audit or start new?"

### Resuming an Existing Audit

1. Read and parse `state.json`
2. Report current progress
3. Jump to the current phase

### Starting Fresh

1. Ask for system title using `AskUserQuestion`:
   ```
   What should this audit be called? (kebab-case, e.g., "redemption-service")
   ```

2. Generate directory name with current date:
   ```
   code-audits/<title>-YYMMDD/
   ```
   Example: `code-audits/redemption-service-250106/`

3. Create directory structure:
   ```bash
   mkdir -p code-audits/<name>/components
   mkdir -p code-audits/<name>/aspects
   mkdir -p code-audits/<name>/diagrams
   mkdir -p code-audits/<name>/generated
   ```

4. Initialize `state.json`:
   ```json
   {
     "version": 1,
     "phase": "scoping",
     "title": "<system-title>",
     "boundaries": { "directories": [], "files": [], "excludes": [] },
     "aspects": ["error-handling", "retry-patterns", "execution-contexts", "authorization"],
     "components": {},
     "checkpoint_interval": 5,
     "created_at": "<now>",
     "updated_at": "<now>"
   }
   ```

5. Proceed to Phase 1 (Scoping)

## Phase 1: Scoping

### Goal
Define exactly what code will be audited and what aspects to focus on.

### Questions to Ask

Use `AskUserQuestion` to gather scope:

**Question 1: Directories/Files**
```
Which directories or files should this audit cover?
Examples:
- app/services/** (all files under services)
- app/models/user.rb (specific file)
- src/**/*.ts (all TypeScript files)
```

**Question 2: Excludes**
```
What should be excluded from the audit?
Common excludes:
- **/*_test.rb, **/*.spec.ts (tests)
- vendor/**, node_modules/** (dependencies)
- **/*.generated.* (generated files)
```

**Question 3: Additional Aspects**
```
Beyond the required aspects (error handling, retry patterns, execution contexts, authorization), what else should the audit focus on?
Examples:
- Performance/caching patterns
- External API integrations
- Data validation
- Logging patterns
- Database transaction handling
```

**Question 4: Checkpoint Interval**
```
How often should we pause for verification during component analysis?
Options:
- Every 3 files (frequent checkpoints)
- Every 5 files (balanced) [default]
- Every 10 files (less interruption)
- Never (continuous until complete)
```

### Actions

1. Write `boundaries.md`:
   ```markdown
   # Audit Boundaries

   ## Included

   ### Directories
   - `app/services/**`
   - `app/models/**`

   ### Files
   - (none specified)

   ## Excluded
   - `**/*_test.rb`
   - `**/*.spec.ts`

   ## Focus Aspects
   - Error handling (required)
   - Retry patterns (required)
   - Execution contexts (required)
   - Authorization (required)
   - [any additional aspects]

   ## Notes
   [Any relevant notes about the scope]
   ```

2. Update `state.json`:
   - Set `boundaries` with user's input
   - Add any additional aspects to `aspects` array
   - Set `checkpoint_interval`
   - Update `phase` to "discovery"
   - Update `updated_at`

## Phase 2: Discovery (Bottom-Up Analysis)

### Goal
Create individual summaries for each component (file/class/module) within scope.

### Process

1. **Enumerate Files**
   - Use `Glob` to find all files matching boundaries
   - Filter out excludes
   - Register each in `state.json` with status "pending"

2. **Set Up Progress Tracking**
   - Use `TodoWrite` to create a task list of files to analyze
   - Group by directory for organization

3. **Analyze Each Component**

   For each file:

   a. **Mark in progress**
      - Update `state.json`: set component status to "in_progress"
      - Update todo item

   b. **Read the file**
      - Use `Read` tool to get file contents

   c. **Analyze and document**
      - Identify the component type (class, module, service, etc.)
      - Document using the component template (see templates/component.md)
      - Focus on the required aspects:
        - Error handling: try/catch, raise, rescue, error types
        - Retry logic: loops, backoff, retry gems/libraries
        - Execution context: where/how this code runs
        - Authorization: permission checks, access control

   d. **Write component summary**
      - Create file in `components/` directory
      - Filename: convert path to safe name (e.g., `app-services-foo.md`)

   e. **Mark complete**
      - Update `state.json`: set component status to "complete"
      - Update todo item

   f. **Checkpoint (if interval reached)**
      - Every N files (per checkpoint_interval):
      - Pause and summarize recent components
      - Ask user: "Continue? Any corrections needed?"

4. **Completion**
   - When all components analyzed
   - Update `state.json` phase to "synthesis"

### Component Naming Convention

Convert file paths to safe markdown filenames:
- `app/services/user_service.rb` → `app-services-user_service.md`
- `src/utils/helpers.ts` → `src-utils-helpers.md`

## Phase 3: Synthesis

### Goal
Analyze patterns across all components and create unified documentation.

### Process

1. **Read All Component Summaries**
   - Load all files from `components/` directory
   - Build mental model of the system

2. **Identify Patterns**
   - Common error handling approaches
   - Shared retry mechanisms
   - Execution context patterns
   - Authorization strategies

3. **Create Aspect Documentation**

   For each aspect, create a file in `aspects/`:

   **error-handling.md**
   - Common error types used
   - Error propagation patterns
   - Logging practices
   - Recovery mechanisms

   **retry-patterns.md**
   - Retry implementations found
   - Backoff strategies
   - Idempotency handling
   - Circuit breaker patterns (if any)

   **execution-contexts.md**
   - Web request handling
   - Background job processing
   - Scheduled tasks
   - CLI invocations
   - Event-driven triggers

   **authorization.md**
   - Authentication mechanisms
   - Permission models
   - Access control patterns
   - Role-based restrictions

   **testing-patterns.md**
   - Test frameworks and tools used
   - Test types (unit, integration, e2e)
   - Mocking/stubbing strategies
   - Coverage gaps and untested areas
   - Test data management

   **database-patterns.md**
   - ORM/query patterns
   - Transaction boundaries
   - Migration approach
   - Connection pooling
   - N+1 query risks
   - Index usage

   **configuration-secrets.md**
   - Environment variable usage
   - Config file loading
   - Feature flags
   - Secrets management (vaults, env vars)
   - Environment-specific behavior

   **logging-observability.md**
   - Log levels and when used
   - Structured logging patterns
   - Tracing/correlation IDs
   - Metrics emission
   - Health check endpoints
   - Alerting hooks

   **concurrency-thread-safety.md**
   - Async/await patterns
   - Thread pool usage
   - Locking mechanisms
   - Race condition risks
   - Shared state management
   - Background worker patterns

   **external-integrations.md**
   - Third-party API clients
   - Webhook handlers
   - External service dependencies
   - Failure handling and fallbacks
   - Rate limiting
   - Timeout configurations

   Plus any user-specified additional aspects.

4. **Create Entry Points Documentation**

   Create `entry-points.md` documenting how external actors interact with the system:

   **HTTP/API Entry Points**
   - Routes, controllers, resolvers
   - Authentication requirements per endpoint
   - Request/response formats

   **Background Job Entry Points**
   - Job classes and their triggers
   - Queue configurations
   - Retry policies

   **Scheduled Tasks**
   - Cron jobs, rake tasks
   - Frequency and timing
   - What they process

   **Event Handlers**
   - Webhook receivers
   - Message queue consumers
   - Callback handlers

   **CLI Commands**
   - Available commands
   - Arguments and options
   - Typical use cases

   **Learning Path**
   - Recommended order for reading code
   - Key files to understand first
   - Dependency order (read A before B)

5. **Create Technical Debt Documentation**

   Create `techdebt.md` consolidating issues found during analysis:

   **TODOs and FIXMEs**
   - Grep for TODO, FIXME, HACK, XXX comments
   - Categorize by severity/urgency
   - Link to source locations

   **Deprecated Patterns**
   - Old approaches still in use
   - What they should migrate to
   - Migration difficulty

   **Known Issues**
   - Bugs or limitations documented in code
   - Workarounds in place
   - Impact assessment

   **Improvement Opportunities**
   - Refactoring candidates
   - Performance optimizations
   - Security hardening

   **Priority Matrix**
   | Item | Effort | Impact | Priority |
   |------|--------|--------|----------|
   | ... | Low/Med/High | Low/Med/High | P1/P2/P3 |

6. **Design Diagrams**

   Create PlantUML diagrams in `diagrams/`:

   **architecture.puml** (required)
   - Component/class relationships
   - Service dependencies
   - External system integrations

   **data-flow.puml** (if relevant)
   - How data moves through the system
   - Input/output points
   - Transformation steps

   **sequence diagrams** (for key flows)
   - Important user journeys
   - Critical business processes
   - Error handling flows

   **state diagrams** (where relevant)
   - State machines
   - Lifecycle management

7. **Write Index**

   Create `index.md` using template:
   - Executive summary
   - System overview
   - Links to all components
   - Links to all aspects
   - Diagram references
   - Key findings/recommendations

8. **Update State**
   - Set phase to "review"
   - Update `updated_at`

## Phase 4: Review

### Goal
Verify the audit with the human auditor and finalize.

### Process

1. **Present Summary**
   ```
   Audit Complete!

   Components analyzed: [X]
   Aspects documented: [Y]
   Diagrams created: [Z]

   Key findings:
   - [Finding 1]
   - [Finding 2]
   - [Finding 3]
   ```

2. **Walk Through Each Section**
   - For each aspect file, summarize key points
   - For each diagram, describe what it shows
   - Ask for corrections or additions

3. **Handle Corrections**
   - If user identifies issues, update relevant files
   - Re-verify changes

4. **Generate SVGs**
   - Run the render script automatically using Bash:
     ```bash
     ~/.claude/skills/audit/scripts/render-puml.sh <audit-dir>
     ```
   - This creates `generated/` with SVG versions
   - Report any rendering errors to the user

5. **Finalize**
   - Update `state.json` phase to "complete"
   - Confirm audit is ready for use
   - Point user to `generated/index.md` for the final rendered output

### Post-Audit

The audit directory is now complete and can be:
- Checked into version control
- Shared with team members
- Used as onboarding documentation
- Referenced during code reviews

## Tips for Effective Auditing

### Keep Summaries Concise
- Component summaries should be scannable
- Use bullet points over paragraphs
- Link to code rather than reproducing it

### Diagram Complexity
- Prefer multiple simple diagrams over one complex one
- Use consistent notation
- Include legends when needed

### Progressive Detail
- index.md provides overview
- Aspect files provide patterns
- Component files provide specifics

### Human Collaboration
- Don't assume, ask
- Verify understanding at checkpoints
- Allow corrections throughout
