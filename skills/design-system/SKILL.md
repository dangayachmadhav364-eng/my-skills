---
name: design-system
description: "Manage your design system to audit for consistency, document UI components, or design new patterns and tokens. Use when the user invokes /design-system or asks to audit a design system, document a UI component, or extend a design system with new patterns or components."
---

# Design System

Manage your design system: audit for consistency, document components, or design new patterns. If you see unfamiliar placeholders or need to check which tools are connected, see `CONNECTORS.md`.

## When to Use

  - The user runs `/design-system audit`, `/design-system document [component]`, or `/design-system extend [pattern]`
  - Auditing UI components and design tokens for naming consistency, token coverage, and completeness
  - Writing comprehensive component documentation (variants, props, states, accessibility, code examples)
  - Designing or proposing a new UI component or pattern that fits into an existing design system

## Usage

```text
/design-system audit                    # Full system audit
/design-system document [component]     # Document a component
/design-system extend [pattern]         # Design a new component or pattern
```

## Components of a Design System

### Design Tokens
  - **Colors**: Brand, semantic, neutral
  - **Typography**: Scale, weights, line heights
  - **Spacing**: Scale, component padding
  - **Borders**: Radius, width
  - **Shadows**: Elevation levels
  - **Motion**: Durations, easings

### Components
  - **Variants**: Primary, secondary, ghost
  - **States**: Default, hover, active, disabled, loading, error
  - **Sizes**: sm, md, lg
  - **Behavior**: Interactions, animations
  - **Accessibility**: ARIA, keyboard

### Patterns
  - **Forms**: Input groups, validation, submission
  - **Navigation**: Sidebar, tabs, breadcrumbs
  - **Data display**: Tables, cards, lists
  - **Feedback**: Toasts, modals, inline messages

## Core Principles

  - **Consistency over creativity**: The system exists so teams do not reinvent the wheel.
  - **Flexibility within constraints**: Components should be composable, not rigid.
  - **Document everything**: If it is not documented, it does not exist.
  - **Version and migrate**: Breaking changes need migration paths.

## Workflows

### 1. Audit (`/design-system audit`)
Evaluate naming consistency, token coverage (defined vs. hardcoded hex/spacing/font values), and component completeness (states, variants, docs, score out of 10), then list Priority Actions.

### 2. Document (`/design-system document [component]`)
Document Description, Variants, Props/Properties, States (Default, Hover, Active, Disabled, Loading), Accessibility (ARIA role, Keyboard, Screen reader), Do's and Don'ts, and a framework-appropriate Code Example.

### 3. Extend (`/design-system extend [pattern]`)
Define Problem, Existing Patterns comparison, Proposed Design (API/Props, Variants, States, Tokens Used), Accessibility, and Open Questions.

## Gotchas and Best Practices

  - **Start with an audit**: Know where you are before deciding where to go.
  - **Document as you build**: It is easier to document a component while designing it.
  - **Prioritize coverage over perfection**: 80% of components documented beats 100% of 10 components.
