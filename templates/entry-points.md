# Entry Points

This document maps all the ways external actors can invoke code in the system.

## HTTP/API Endpoints

### REST/GraphQL Routes

| Method | Path/Operation | Handler | Auth Required | Description |
|--------|----------------|---------|---------------|-------------|
| `GET` | `/api/v1/example` | `ExampleController#index` | Yes | [description] |
| `POST` | `createExample` | `ExampleResolver` | Yes | [description] |

### Webhook Receivers

| Endpoint | Source | Handler | Description |
|----------|--------|---------|-------------|
| `/webhooks/stripe` | Stripe | `StripeWebhookHandler` | [description] |

## Background Jobs

| Job Class | Queue | Triggered By | Description |
|-----------|-------|--------------|-------------|
| `ExampleJob` | `default` | [controller/service/scheduler] | [description] |

### Job Dependencies

```plantuml
@startuml
' Show job chains/dependencies if any exist
@enduml
```

## Scheduled Tasks

| Task | Schedule | Handler | Description |
|------|----------|---------|-------------|
| `rake example:cleanup` | Daily 2am | `ExampleCleanupTask` | [description] |

### Cron Configuration

```
# Reference to where schedules are defined
# e.g., config/schedule.rb, Procfile, kubernetes CronJob
```

## CLI Commands

| Command | Arguments | Description |
|---------|-----------|-------------|
| `bin/example_script` | `--flag VALUE` | [description] |
| `rake example:task` | `ARG=value` | [description] |

## Event Handlers

### Internal Events

| Event | Publisher | Subscriber(s) | Description |
|-------|-----------|---------------|-------------|
| `user.created` | `UserService` | `WelcomeEmailJob`, `AnalyticsService` | [description] |

### Message Queue Consumers

| Queue/Topic | Consumer | Description |
|-------------|----------|-------------|
| `notifications` | `NotificationConsumer` | [description] |

## Learning Path

For developers new to this codebase, we recommend reading in this order:

### 1. Start Here
- **[component.md](components/xxx.md)** - [why start here]
- **[component.md](components/yyy.md)** - [foundational understanding]

### 2. Core Business Logic
- **[component.md](components/xxx.md)** - [core domain]
- **[component.md](components/yyy.md)** - [key workflows]

### 3. Supporting Infrastructure
- **[component.md](components/xxx.md)** - [infrastructure]
- **[component.md](components/yyy.md)** - [utilities]

### Dependency Order

Read these components in order (each depends on understanding the previous):

```
A → B → C
     ↘ D
```

1. **A** - [foundational concept]
2. **B** - [builds on A]
3. **C** - [extends B for X use case]
4. **D** - [extends B for Y use case]

## Request Flow Diagram

```plantuml
@startuml
actor User
participant "Load Balancer" as LB
participant "Web Server" as Web
participant "App" as App
database "DB" as DB
queue "Queue" as Q

User -> LB: Request
LB -> Web: Forward
Web -> App: Process
App -> DB: Query
App -> Q: Enqueue job
App --> Web: Response
Web --> User: Response
@enduml
```