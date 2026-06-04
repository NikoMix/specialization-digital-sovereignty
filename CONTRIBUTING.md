# Contributing

Thank you for helping improve the Digital & Data Sovereignty specialization
engagement toolkit. This repo is **innersource** — contributions are welcome
from anyone in the partner organisation.

## Branch & PR conventions

- **Branch naming**: `<type>/<short-slug>` where `<type>` is one of
  `content`, `template`, `lesson-learned`, `arch`, `fix`, `infra`.
  Examples: `content/b-1-2-cmk-evidence`, `template/hld-sovereignty-section`.
- **PR template**: every PR uses [`.github/PULL_REQUEST_TEMPLATE.md`](.github/PULL_REQUEST_TEMPLATE.md)
  and must link the engagement phase **and** Module B control number it improves.
- **Review SLA**: 2 business days for content changes, 1 business day for
  blocking fixes during an active audit window.

## Content rules

All MDX content must follow [`.github/memories/mdx-content.md`](.github/memories/mdx-content.md)
— in particular:

- Filenames have **no dots** (use `1-1-foo.mdx`, not `1.1-foo.mdx`).
- Control numbers in prose always use dots (`B.1.1`, `A.2.1`).
- Status icons are `⬜ 🟡 ✅` only.
- `<` followed by a letter/digit in prose must be escaped as `&lt;`.

## Regulator-facing content

Any change to a page that is intended to be shared with a regulator, supervisory
authority, or external auditor requires:

1. Sovereignty practice lead approval, **and**
2. Legal / compliance reviewer approval

See [`src/content/docs/innersource/content-governance.mdx`](src/content/docs/innersource/content-governance.mdx)
for the full Draft → Reviewed → Endorsed → Deprecated lifecycle.

## Evidence — never commit

Real customer evidence, partner-confidential financials, and regulator
correspondence must **never** be committed. The repo `.gitignore` blocks the
common patterns (`evidence/`, `*.evidence.*`, `customer-evidence/`,
`regulator-correspondence/`) — verify before pushing.

## Code of conduct

Treat customer data, jurisdictional sensitivities, and individual clearances
with the same care as you would a regulator submission. When in doubt, ask the
sovereignty practice lead before opening a PR.
