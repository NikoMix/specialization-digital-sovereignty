# MDX content authoring rules

**Scope:** `src/content/docs/**/*.mdx`

This repository's documentation pages follow a **strict template** for control pages so that the Engagement Agent and the auto-generated GitHub Issues stay synchronised. Follow these rules whenever editing or creating MDX files.

## ⚠️ MDX syntax gotchas

MDX 3 (Astro 6 / Starlight 0.39) parses `<` followed by a letter, digit, or space as the start of a JSX tag. This breaks the build with `Unexpected character '...' before name`.

**Always escape these patterns:**

| ❌ Wrong | ✅ Right |
|---|---|
| `target <2 business days` | `target &lt; 2 business days` |
| `latency <100ms` | `latency &lt; 100ms` |
| `<6 months coverage` | `&lt; 6 months coverage` |
| `if x < 5 then` (in prose) | `if x &lt; 5 then` |
| `&` standalone in prose | `&amp;` |

Inside fenced code blocks (` ``` `) characters are NOT parsed as MDX — so you don't need to escape there.

## Control page template (Module A / Module B)

Every file in `src/content/docs/module-a/` and `src/content/docs/module-b/**/` must follow this exact structure:

```mdx
---
title: "<MODULE>.<SECTION>.<ITEM> – <Short Title>"
description: <One-sentence summary used by Starlight + search engines>
sidebar:
  label: "<SECTION>.<ITEM> <Short Title>"
  order: <integer>
---

import { Aside } from '@astrojs/starlight/components';

## What the Auditor Checks

<Short prose paragraph>

**Typical questions:**
- <Q1>
- <Q2>
- <Q3>

---

## Required Evidence Checklist

| # | Evidence Item | Accepted Formats | Status |
|---|---|---|---|
| 1 | **<Item name>** | PDF, Word, Excel | ⬜ |
| ... |

<Aside type="tip">
  <Optional shortcut or pro tip>
</Aside>

---

## Evidence Guidance

### <Item 1 name>
<How to produce / collect it>

### <Item 2 name>
...

---

## Evidence Status

| Item | Owner | Status | Last Updated | Notes |
|---|---|---|---|---|
| <Item 1> | | ⬜ Not started | | |

---

## Common Gaps

- **<Gap>:** <Why it fails the audit and how to prevent it>
```

## Sovereignty-specific additions

For Module B pages, every page must additionally include:

- **Jurisdictional callout** (`<Aside type="caution">`) reminding the consultant
  that evidence must be produced for the customer's specific jurisdiction(s).
- **Cross-link to the matching engagement playbook page** under `../../../engagement/`
  (a Module B control page is three URL segments deep — see the relative-link rule
  in "Cross-references" below).

For Module A, there is now a **single consolidated** page
(`src/content/docs/module-a/prerequisite-checklist.mdx`) rather than one page per
control. It must include an `<Aside type="note">` at the top stating: **"Reference
only — Module A is a prerequisite for the Digital Sovereignty Specialization and
is not re-audited at the Module B audit moment."** It does not follow the strict
control-page template; it is a simplified checklist plus a Module A → Module B
mapping. Do not re-split it into per-control pages.

## Status icons (mandatory)

Use only these three icons in the `Status` column:

| Icon | Meaning |
|---|---|
| `⬜` | Not started |
| `🟡` | In progress |
| `✅` | Complete |

## Cross-references

- Control numbers in prose always use dots: `A.2.1`, `B.3.1`. Never `A2.1` or just `2.1`.
- Cross-link pages with **relative** paths (Astro doesn't auto-prefix the base
  path on absolute markdown links like `/engagement/...`).
- **Relative-link depth rule (critical).** The site builds as directory-format
  URLs with a trailing slash (e.g. `/module-b/1-assess/1-1-foo/`), so a relative
  link resolves from the current page's own slug directory — **not** from its
  source folder. Count the path segments in the current page's slug; that is how
  many `../` you need to climb back to the site root, then append the target's
  full path from root (with a trailing slash):
  - Root page — `docs/audit-process.mdx` → slug `/audit-process/` (1 segment) →
    `[B.1.1](../module-b/1-assess/1-1-governance-compliance-assessment/)`.
  - One folder deep — `docs/engagement/waf-assessment.mdx` or
    `docs/module-a/prerequisite-checklist.mdx` (2 segments) →
    `[B.2.2](../../module-b/2-design-poc-pilot/2-2-well-architected-review/)`.
  - Two folders deep — `docs/module-b/1-assess/1-1-foo.mdx` or
    `docs/engagement/deliverables/hld-template.mdx` (3 segments) →
    `[WAF assessment](../../../engagement/waf-assessment/)`.
  - Sibling in the same folder: link via the parent, e.g. from
    `docs/engagement/discovery-workshop.mdx` to its sibling use
    `../qualification-questionnaire/` (NOT `./qualification-questionnaire/`).
  After adding or moving cross-links, run `npm run check:links` against a fresh
  `dist/` build (rebuild first) and confirm zero broken in-content links.
- **Filenames must NOT contain dots** — Starlight strips them from URL slugs. Use `1-1-foo.mdx` (slug `/module-b/1-assess/1-1-foo/`) not `1.1-foo.mdx` (which becomes `/module-b/1-assess/11-foo/`).
- Module B subdirectories are part of the slug: `module-b/1-assess/1-1-...`.
- Never link to GitHub Issues by hard-coded number — they vary per fork.

## When evidence requirements change

If you add, remove, or reword an evidence item in a Module B control page, you
**must** make the matching edit to `.github/scripts/create-issues.sh` so the
auto-created issue checkboxes stay aligned. The doc and the issue are a single
source of truth in two forms.

## Starlight components allowed

Currently in use and safe to import:

```mdx
import { Aside, Steps, Card, CardGrid, Tabs, TabItem } from '@astrojs/starlight/components';
```

Do not introduce React components, MDX expressions that fetch data at build time,
or third-party widgets without explicit need — partners may build this on
locked-down CI runners.
