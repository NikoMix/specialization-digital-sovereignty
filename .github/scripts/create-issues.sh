#!/usr/bin/env bash
# create-issues.sh
# Creates all audit engagement issues for the Microsoft Digital & Data Sovereignty
# (Microsoft Cloud for Sovereignty) Advanced Specialization. Module A is a
# prerequisite and is NOT re-audited in this specialization, so this script only
# creates issues for Module B controls + the Pre-Qualification Gate.
#
# Skips any issue whose title already exists (open or closed) to avoid duplicates
# across re-runs.
#
# Environment variables expected:
#   GH_TOKEN     - GitHub token with issues:write permission
#   CYCLE_LABEL  - e.g. "audit-2026"
#   MILESTONE    - milestone title (e.g. "Audit 2026") — passed by title for safety
#   REPO         - owner/repo

set -euo pipefail

# ─── helpers ──────────────────────────────────────────────────────────────────

create_issue() {
  local title="$1"
  local labels="$2"
  local body="$3"

  local existing
  existing=$(gh issue list \
    --repo "$REPO" \
    --state all \
    --label "$CYCLE_LABEL" \
    --limit 200 \
    --json title \
    --jq "[.[] | select(.title == \"$title\")] | length")

  if [ "${existing:-0}" -gt 0 ]; then
    echo "⏭  Skipping (exists): $title"
    return
  fi

  gh issue create \
    --repo "$REPO" \
    --title "$title" \
    --label "$labels" \
    --milestone "$MILESTONE" \
    --body "$body"

  echo "✅ Created: $title"
}

# ─── Pre-Qualification Gate ───────────────────────────────────────────────────

create_issue \
  "🎯 Pre-Qualification Gate (Module A prerequisite + program enrollment)" \
  "pre-qualification,$CYCLE_LABEL" \
  "## Pre-Qualification Gate

Confirm all pre-qualification requirements are met **before** requesting the
Digital & Data Sovereignty audit. Once every checkbox is ticked, close this issue
and proceed to request the audit.

📖 [Full requirements guide](../../src/content/docs/requirements.mdx)

---

### 1 – Module A prerequisite (NOT re-audited)

- [ ] Active Module A pass on file from another A+B audit within the **last 2 years**
- [ ] OR Module A pass from AEMSP 3.A audit within the **last calendar year**
- [ ] Module A pass certificate / artefact archived in the engagement repository
- [ ] If neither is available, route this engagement to a combined A+B audit (USD 6,000) instead

### 2 – Solutions Partner designation

- [ ] Active Solutions Partner designation confirmed in Partner Center (Infrastructure / Modern Work / Security — as relevant to the customer's Digital Sovereignty workloads)
- [ ] Screenshot of designation exported

### 3 – Program enrollment (Q2 FY26)

- [ ] Microsoft has contacted this partner about Digital Sovereignty enrollment (V1.2 is outside Partner Center until further notice)
- [ ] Enrollment confirmation email on file

### 4 – Customer evidence pool

- [ ] At least **2 unique customers** with completed Digital Sovereignty engagements in the **last 24 months**
- [ ] At least **one** of those customers runs workloads on **Microsoft public cloud** (hybrid-only / disconnected-only / national-partner-cloud is insufficient)
- [ ] Customer DPO / CISO consent obtained for evidence sharing under the audit NDA
- [ ] Customer engagements span the four Module B audit categories (Assess / Design & PoC / Delivery / Review & Release)

### 5 – Audit request

- [ ] All Module B issues in this milestone are closed ✅
- [ ] Evidence package indexed (see issue B.4.2)
- [ ] Audit requested with ISSI (USD 3,600 for Module B; USD 6,000 if bundled with Module A)
- [ ] Kickoff call with ISSI auditor scheduled (8h audit)

---

**Close this issue** once the audit has been successfully passed. A Pass is
valid for **2 years** as the audit-cycle anchor (the program guide separately
references a 1-calendar-year program status term — track both). The scheduled
workflow will automatically reopen a fresh set of issues 9 months later to prepare
for the next audit cycle."

# ─── Module B – Category 1: Assess ────────────────────────────────────────────

create_issue \
  "B.1.1 – Governance and Compliance Assessment" \
  "module-b,category-assess,$CYCLE_LABEL" \
  "## B.1.1 – Governance and Compliance Assessment

Structured assessment of the customer's governance framework, compliance
obligations, and operational oversight aligned to digital sovereignty.

📖 [Evidence guide](../../src/content/docs/module-b/1-assess/1-1-governance-compliance-assessment.mdx)

> **Customer rule:** 2 unique customers, last 24 months. Microsoft public cloud
> required for at least one. Same customer may be reused across Module B controls.

---

### Governance & Policy Portfolio
- [ ] Governance model documented (operating model, decision rights, accountability)
- [ ] Policy portfolio reviewed (corporate, security, data, sovereignty)
- [ ] Control frameworks mapped (ISO 27001, ISO 27018, SOC 2, NIST, MCSB)
- [ ] Sovereignty principles aligned (data / operational / software sovereignty posture)

### Legal & Regulatory Mapping
- [ ] Applicable regulations identified (GDPR, NIS2, DORA, Cloud Act, Schrems II, country-specific)
- [ ] Jurisdiction-of-data + jurisdiction-of-processing matrix produced
- [ ] Transfer mechanisms documented (SCCs, supplementary measures, EU Data Boundary)

### Transparency & Access Controls
- [ ] Operator access governance assessed (who can access what, under which law)
- [ ] Approval workflow assessed (Customer Lockbox or equivalent)
- [ ] Microsoft transparency logs / attestation reviewed for in-scope services

### Per-customer evidence (×2 customers)
- [ ] **Customer A** assessment report / questionnaire / presentation / plan
- [ ] **Customer A** anonymised, version-stamped, dated within last 24 months
- [ ] **Customer B** assessment report / questionnaire / presentation / plan
- [ ] **Customer B** anonymised, version-stamped, dated within last 24 months

### Submission Readiness
- [ ] Files named per convention: \`B1.1_[DocumentType]_v[N]_[Cust].pdf\`
- [ ] Documents added to evidence package folder \`Module B / B1.1\`

---
**Close this issue** when all evidence is collected for both customers and ready for ISSI submission."

create_issue \
  "B.1.2 – Security and Access Control Assessment" \
  "module-b,category-assess,$CYCLE_LABEL" \
  "## B.1.2 – Security and Access Control Assessment

Current-state security posture and access control aligned with Digital
Sovereignty + Confidentiality + Zero Trust.

📖 [Evidence guide](../../src/content/docs/module-b/1-assess/1-2-security-access-control-assessment.mdx)

> **Customer rule:** same 2 customers as B.1.1, last 24 months.

---

### Encryption Practices
- [ ] At-rest encryption assessed (CMK, BYOK, HYOK, Managed HSM)
- [ ] In-transit encryption assessed (TLS baseline, Private Link, VPN over ER)
- [ ] In-use / confidential compute readiness assessed (Confidential VMs, Confidential Containers, attestation)
- [ ] Key rotation policy reviewed

### Security Baseline Alignment
- [ ] Zero Trust segmentation reviewed
- [ ] Endpoint protection coverage assessed
- [ ] Monitoring (Defender for Cloud, Sentinel) coverage assessed
- [ ] Microsoft Cloud Security Benchmark (MCSB) alignment assessed

### Identity & Access Governance
- [ ] RBAC baseline reviewed (least privilege, role design)
- [ ] PIM (Privileged Identity Management) reviewed (JIT, approval, MFA, scope)
- [ ] Segregation of duties reviewed
- [ ] Break-glass account model reviewed

### Per-customer evidence (×2 customers — may be same as B.1.1)
- [ ] **Customer A** security assessment report / architecture diagrams / policy docs
- [ ] **Customer B** security assessment report / architecture diagrams / policy docs

### Submission Readiness
- [ ] Files named per convention: \`B1.2_[DocumentType]_v[N]_[Cust].pdf\`
- [ ] Documents added to \`Module B / B1.2\`

---
**Close this issue** when both customer assessments are ready for submission."

create_issue \
  "B.1.3 – Sovereign Architecture and Infrastructure Readiness" \
  "module-b,category-assess,$CYCLE_LABEL" \
  "## B.1.3 – Sovereign Architecture and Infrastructure Readiness

Infrastructure, data residency, and resiliency assessment.

📖 [Evidence guide](../../src/content/docs/module-b/1-assess/1-3-sovereign-architecture-infrastructure-readiness.mdx)

> **Evidence rule:** verifiable documentation of the assessment (customer
> attribution preferred where possible).

---

### Data Residency & SLZ Readiness
- [ ] Data classification matrix produced
- [ ] Workload placement decisions documented per data class
- [ ] Management group / landing zone alignment with residency constraints

### Hybrid & Disconnected Scenarios
- [ ] Azure Arc footprint assessed
- [ ] Azure Local (formerly Azure Stack HCI) inventory assessed
- [ ] Air-gapped dependencies identified
- [ ] Connectivity model documented (ExpressRoute / VPN / private peering)

### Resiliency & BCDR
- [ ] RTO / RPO targets captured per workload
- [ ] Multi-region replication constraints documented (in-jurisdiction only?)
- [ ] Sovereign-compliant backup and recovery plan reviewed

### Evidence Artefacts
- [ ] Data residency & classification matrix
- [ ] Landing-zone / management-group design diagrams
- [ ] BCDR assessment or resiliency plan
- [ ] Hybrid / disconnected inventory (if applicable)

### Submission Readiness
- [ ] Files named per convention: \`B1.3_[DocumentType]_v[N].pdf\`
- [ ] Documents added to \`Module B / B1.3\`

---
**Close this issue** when assessment artefacts are ready for submission."

# ─── Module B – Category 2: Design & PoC / Pilot ──────────────────────────────

create_issue \
  "B.2.1 – Solution Design" \
  "module-b,category-design,$CYCLE_LABEL" \
  "## B.2.1 – Solution Design

End-to-end sovereign solution design covering residency, security, hybrid /
resiliency, governance, and operational excellence.

📖 [Evidence guide](../../src/content/docs/module-b/2-design-poc-pilot/2-1-solution-design.mdx)

> **Customer rule:** 2 unique customers, last 24 months, **≥ 2 design artefacts each**.

---

### Sovereign & Residency Alignment
- [ ] MG / landing-zone structure justified per data classification
- [ ] Global / shared services justified or scoped out
- [ ] Region selection rationale documented

### Security & Access Controls
- [ ] Encryption design: at rest / in transit / in use (mHSM, vTPM, Private Endpoints, SKR)
- [ ] Zero Trust applied (network, identity, device)
- [ ] RBAC + PIM + break-glass + segregation of duties

### Hybrid & Resiliency
- [ ] Azure Arc + Azure Local design (if hybrid in scope)
- [ ] DR + restore runbooks
- [ ] Attestation model
- [ ] BCDR coverage tied to RTO/RPO

### Governance & Compliance Integration
- [ ] Architectural decisions tied to regulatory frameworks (decision log)
- [ ] Auditability + transparency + policy enforcement designed in

### Operational Excellence & Repeatability
- [ ] SLZ variant chosen and justified
- [ ] mHSM, ACC, EKM patterns selected per data class
- [ ] Region / data-class-approved service catalog applied
- [ ] Workforce alignment documented

### Per-customer evidence (×2 customers, ≥ 2 artefacts each)
- [ ] **Customer A** — artefact 1 (project plan / spec / diagram / runbook / BCDR doc)
- [ ] **Customer A** — artefact 2
- [ ] **Customer B** — artefact 1
- [ ] **Customer B** — artefact 2

### Submission Readiness
- [ ] Files named per convention: \`B2.1_[DocumentType]_v[N]_[Cust].pdf\`
- [ ] Documents added to \`Module B / B2.1\`

---
**Close this issue** when 2 × 2 design artefacts are ready for submission."

create_issue \
  "B.2.2 – Well-Architected Review for Workloads" \
  "module-b,category-design,$CYCLE_LABEL" \
  "## B.2.2 – Well-Architected Review for Workloads

Azure Well-Architected Review (or WAF Assessment for Information Protection
and Governance) executed on workloads using Digital Sovereignty services.

📖 [Evidence guide](../../src/content/docs/module-b/2-design-poc-pilot/2-2-well-architected-review.mdx)

> **Customer rule:** **2 workloads** using Digital Sovereignty services, last 24
> months, customer name included on the export.

---

- [ ] Workload 1 — customer identified, sovereign services in scope listed
- [ ] Workload 1 — WAF assessment executed (Microsoft WAF tool or WAF Assessment for Information Protection & Governance)
- [ ] Workload 1 — **2 pillars exported** (Security is mandatory; pick one more: Operational Excellence recommended)
- [ ] Workload 1 — export saved with date in filename
- [ ] Workload 2 — customer identified, sovereign services in scope listed
- [ ] Workload 2 — WAF assessment executed
- [ ] Workload 2 — **2 pillars exported**
- [ ] Workload 2 — export saved with date in filename

### Submission Readiness
- [ ] Files named per convention: \`B2.2_WAF_[Workload]_[Cust]_v[N].pdf\`
- [ ] Documents added to \`Module B / B2.2\`

---
**Close this issue** when both workload WAF exports are ready for submission."

create_issue \
  "B.2.3 – Proof of Concept (PoC) or Pilot" \
  "module-b,category-design,$CYCLE_LABEL" \
  "## B.2.3 – Proof of Concept (PoC) or Pilot

Completed PoC or pilot applying governance, compliance, and digital sovereignty
controls — including hybrid / disconnected scenarios where relevant.

📖 [Evidence guide](../../src/content/docs/module-b/2-design-poc-pilot/2-3-proof-of-concept-pilot.mdx)

> **Customer rule:** 2 unique customers, last 24 months, **2 artefacts per customer**.

---

### Scope (each PoC must show)
- [ ] Customer or internal environment used for testing governance & compliance controls before rollout
- [ ] Migration / adaptation plan to the sovereign cloud solution
- [ ] For brownfield: sovereign controls integrated into existing architecture without service disruption
- [ ] Outcomes summary: gaps, corrective actions, benefits, results

### Per-customer evidence (×2 customers, 2 artefacts each)
- [ ] **Customer A** — artefact 1 (PoC architecture diagram + scope OR blueprint OR test plan + audit results OR post-pilot review)
- [ ] **Customer A** — artefact 2
- [ ] **Customer B** — artefact 1
- [ ] **Customer B** — artefact 2

### Submission Readiness
- [ ] Files named per convention: \`B2.3_[DocumentType]_v[N]_[Cust].pdf\`
- [ ] Documents added to \`Module B / B2.3\`

---
**Close this issue** when 2 × 2 PoC artefacts are ready for submission."

# ─── Module B – Category 3: Delivery ──────────────────────────────────────────

create_issue \
  "B.3.1 – Deployment" \
  "module-b,category-delivery,$CYCLE_LABEL" \
  "## B.3.1 – Deployment

Production deployment evidence covering SLZ enforcement, keys & confidential
compute, M365 sovereign config, PIM, Customer Lockbox, IaC + Policy gates,
pipeline policy enforcement, hybrid + DR + segmentation.

📖 [Evidence guide](../../src/content/docs/module-b/3-delivery/3-1-deployment.mdx)

> **Customer rule:** 2 unique customers, last 24 months, **Microsoft public cloud
> required**. For each customer, **≥ 2 artefacts** covering design → production.

---

### Sovereign Landing Zone Enforcement
- [ ] Data + processing restricted to approved sovereign regions (policy assignments evidenced)
- [ ] Management-group hierarchy aligned to SLZ

### Keys, SKR & ACC
- [ ] CMK (Customer-Managed Keys) configured where applicable
- [ ] Secure Key Release configured for confidential-compute workloads where applicable
- [ ] Azure Confidential Computing (Confidential VMs / Confidential Containers) used where data class requires it
- [ ] Managed HSM deployed where applicable

### M365 Sovereign Configuration (if in scope)
- [ ] Multi-Geo configured
- [ ] Customer Lockbox enabled for M365
- [ ] Customer Keys configured

### PIM & Scoped Privilege
- [ ] PIM enabled for sovereign admin roles
- [ ] JIT activation configured (approval + MFA)
- [ ] Activation logs sampled for evidence

### Customer Lockbox (Azure)
- [ ] Customer Lockbox enabled
- [ ] Approval + audit workflow tested / sampled

### IaC & Policy Gates
- [ ] Policy-as-Code in repo (Bicep / Terraform / ARM + Azure Policy initiatives)
- [ ] CI/CD gates block non-compliant deploys (evidenced via pipeline run + failure case)

### Pipeline Policy Enforcement
- [ ] Build / deploy compliance checks automated
- [ ] Sample pipeline run logs collected

### Hybrid & Disconnected (if in scope)
- [ ] Azure Arc enrolled resources visible
- [ ] Azure Local nodes managed under sovereign control plane

### Backups & DR Runbooks
- [ ] Backups stay within sovereign boundary (region + key custody)
- [ ] DR runbook executed (or tabletop) within 24 months

### Hardening & Segmentation
- [ ] Sovereign vs non-sovereign environment segmentation evidenced (network, identity, policy)

### Per-customer evidence (×2 public-cloud customers, ≥ 2 artefacts each)
- [ ] **Customer A** — artefact 1 (SOW / design doc / migration plan / High-Level + Low-Level Design / as-built / deployment demo)
- [ ] **Customer A** — artefact 2
- [ ] **Customer B** — artefact 1
- [ ] **Customer B** — artefact 2

### Submission Readiness
- [ ] Files named per convention: \`B3.1_[DocumentType]_v[N]_[Cust].pdf\`
- [ ] Documents added to \`Module B / B3.1\`

---
**Close this issue** when 2 × 2 public-cloud deployment artefacts are ready for submission."

create_issue \
  "B.3.2 – Sovereign Skills & Clearances" \
  "module-b,category-delivery,$CYCLE_LABEL" \
  "## B.3.2 – Sovereign Skills & Clearances

Personnel skills, regulatory awareness, legal clearances for the applicable
jurisdiction.

📖 [Evidence guide](../../src/content/docs/module-b/3-delivery/3-2-sovereign-skills-clearances.mdx)

> **Evidence rule:** at least one of the artefact families below is required.

---

### Role Matrix / Org Chart
- [ ] Sovereign delivery role matrix or org chart identifying teams / roles supporting sovereign engagements
- [ ] Responsibilities documented (regulatory competencies, access boundaries)

### Training & Certifications
- [ ] Microsoft, ISO, or government-recognized certifications evidencing team readiness
- [ ] Data protection / cloud sovereignty / security compliance training records

### In-Country / In-Region Validation
- [ ] In-country / in-region residency or clearance evidence (where the customer's regulation requires it)

### Submission Readiness
- [ ] Files named per convention: \`B3.2_[DocumentType]_v[N].pdf\`
- [ ] Documents added to \`Module B / B3.2\`

---
**Close this issue** when role matrix and/or certification evidence is ready for submission."

create_issue \
  "B.3.3 – Service Catalog Vetting" \
  "module-b,category-delivery,$CYCLE_LABEL" \
  "## B.3.3 – Service Catalog Vetting

Defined process to review, approve, and manage cloud services for digital
sovereignty / security / residency compliance.

📖 [Evidence guide](../../src/content/docs/module-b/3-delivery/3-3-service-catalog-vetting.mdx)

---

- [ ] Approved service catalog exists with compliance metadata (residency, data class, CMK support, attestation availability)
- [ ] Documented review & approval workflow (who approves, on what criteria, how often)
- [ ] Quarterly service-catalog review report on file
- [ ] Policy documentation restricting non-compliant services (Azure Policy 'allowed services' + region restriction)
- [ ] CMK enforcement evidenced (Policy initiative reference)
- [ ] Documented exceptions / approvals via governance workflow (sample exception ticket)
- [ ] Audit logs or exception approval records collected

### Submission Readiness
- [ ] Files named per convention: \`B3.3_[DocumentType]_v[N].pdf\`
- [ ] Documents added to \`Module B / B3.3\`

---
**Close this issue** when service catalog + governance docs + sample logs are ready for submission."

create_issue \
  "B.3.4 – Compliance Monitoring and Continuous Assurance" \
  "module-b,category-delivery,$CYCLE_LABEL" \
  "## B.3.4 – Compliance Monitoring and Continuous Assurance

Continuous visibility, tracking, and enforcement of compliance across sovereign
workloads using Azure-native governance + security.

📖 [Evidence guide](../../src/content/docs/module-b/3-delivery/3-4-compliance-monitoring-continuous-assurance.mdx)

> **Customer rule:** 2 sovereign customer deployments, last 24 months, **≥ 2** of
> the artefact families below.

---

### Monitoring Stack (≥ 1 must be in use)
- [ ] Azure Policy + initiatives configured (sovereign controls baseline + framework initiative — GDPR / NIS2 / ISO 27001 / etc.)
- [ ] Microsoft Defender for Cloud — Regulatory Compliance dashboard active
- [ ] Microsoft Purview Compliance Manager mapped (ISO 27001 / NIST / GDPR controls)
- [ ] Custom dashboards via Log Analytics / Power BI
- [ ] 3rd-party assurance tool integrated

### Per-customer evidence (×2 sovereign customers, ≥ 2 artefacts each)
- [ ] **Customer A** — artefact 1 (compliance dashboard / audit report / snapshot)
- [ ] **Customer A** — artefact 2 (Azure Policy + Purview + Defender config OR 3rd-party report OR live monitoring demo OR internal governance procedure)
- [ ] **Customer B** — artefact 1
- [ ] **Customer B** — artefact 2

### Submission Readiness
- [ ] Files named per convention: \`B3.4_[DocumentType]_v[N]_[Cust].pdf\`
- [ ] Documents added to \`Module B / B3.4\`

---
**Close this issue** when monitoring evidence for both customers is ready for submission."

# ─── Module B – Category 4: Review & Release for Operations ───────────────────

create_issue \
  "B.4.1 – Service Validation and Testing" \
  "module-b,category-release,$CYCLE_LABEL" \
  "## B.4.1 – Service Validation and Testing

Validation & testing of data handling, residency, access, and protection
controls before release to operations.

📖 [Evidence guide](../../src/content/docs/module-b/4-review-release/4-1-service-validation-testing.mdx)

> **Evidence rule:** at least one representative element from **each** of the
> four areas below must be demonstrated.

---

### Data Residency, Encryption, Access Governance Controls
- [ ] Region enforcement validated (e.g., deploy outside allowed region → blocked)
- [ ] CMK / SKR validated (rotate key, verify workload behaviour)
- [ ] PIM workflow validated (request → approve → activate → audit)

### Sovereign Configurations Under Operations & Failover
- [ ] Region locks tested
- [ ] Network isolation tested (Private Link / NSG / firewall)
- [ ] Key management tested under failover scenario

### Monitoring & Audit Mechanisms
- [ ] Compliance events captured (Defender for Cloud / Sentinel)
- [ ] Access attempts captured (Entra logs / Customer Lockbox logs)
- [ ] Anomalies captured (Sentinel analytics rules or equivalent)

### Test Documentation & Outcomes
- [ ] Test plan & validation matrix on file
- [ ] Test execution reports on file
- [ ] Screenshots / logs proving Azure Policy / Defender / Purview behaved as intended
- [ ] Sign-off / acceptance record confirming readiness for operational release

### Submission Readiness
- [ ] Files named per convention: \`B4.1_[DocumentType]_v[N].pdf\`
- [ ] Documents added to \`Module B / B4.1\`

---
**Close this issue** when validation artefacts and sign-off are ready for submission."

create_issue \
  "B.4.2 – Post-deployment Documentation" \
  "module-b,category-release,$CYCLE_LABEL" \
  "## B.4.2 – Post-deployment Documentation

Post-deployment documentation enabling BAU operations.

📖 [Evidence guide](../../src/content/docs/module-b/4-review-release/4-2-post-deployment-documentation.mdx)

> **Customer rule:** 2 unique customers with Azure Digital Sovereignty projects
> in the last 24 months.

---

### Standard Operating Procedures (SOPs)
- [ ] SOPs available for the BAU operations team
- [ ] Cover how to manage / monitor / maintain sovereign workloads
- [ ] Include incident response, Customer Lockbox approval, regulatory notification (GDPR 72h, NIS2 24h/72h, DORA major-incident)

### Implementation Artefacts
- [ ] Design decisions captured (architecture decision records)
- [ ] Architecture docs (High-Level Design + Low-Level Design)
- [ ] Procedures (deployment, key rotation, DR test)
- [ ] All artefacts version-controlled (git repo or document management system)
- [ ] Stakeholder approval recorded (customer DPO / CISO sign-off)

### Per-customer evidence (×2 customers)
- [ ] **Customer A** — SOPs + implementation artefacts
- [ ] **Customer B** — SOPs + implementation artefacts

### Submission Readiness
- [ ] Files named per convention: \`B4.2_[DocumentType]_v[N]_[Cust].pdf\`
- [ ] Documents added to \`Module B / B4.2\`
- [ ] **Evidence Index spreadsheet** updated for all Module B controls

---
**Close this issue** when post-deployment documentation for both customers is ready for ISSI submission. This is typically the last Module B issue closed before the audit."

echo ""
echo "🎉 Issue creation complete."
