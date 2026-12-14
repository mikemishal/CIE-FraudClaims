# Demo 1: Fraud and Claims Management - Bulletin Impact Workflow: From Manual Steps to a Reusable Skill

## Scenario
Meridian Card Network (fictional) publishes a dense, multi-section bulletin announcing Phase 2
authorization-message and token-provisioning changes. Bulletins like this land on the Lead
Business Execution Consultant's desk dozens of times a year, and the same six-step process has to
happen every time: extract, cross-reference against CNB's own program data, challenge, validate,
package, and communicate. The bulletin itself buries a critical nuance - a Section 8 exception
that looks like a full exemption for prepaid and private-label programs but is narrowed back into
scope two paragraphs later. Cornerstone National Bank's (CNB) SVP of Card Programs needs a
decision-ready package by Friday.

## Duration
25 minutes (Part A, required) + 10 minutes optional (Parts B-C, if time and interest allow)

## Persona
Lead Business Execution Consultant, Cornerstone National Bank (CNB)

## Business objective
Run the full bulletin-impact workflow end to end on this bulletin - that alone is a complete,
successful demo. As an **optional** next step, step back and package that same workflow as a
reusable skill so the next analyst does not have to reinvent it, and optionally sketch how it
could grow into a shared agent once the team is comfortable with the skill.

## Why this demo is structured differently
Level 300 training was about writing a better single prompt. This demo intentionally shifts the
center of gravity from **prompting** to **workflow**: the goal is not a clever prompt, it is a
repeatable business process with a fixed input, a fixed output schema, and fixed guardrails -
something that can be named, documented, handed to a teammate, and eventually packaged. Part A
runs that workflow manually and, on its own, is a complete and successful demo - nothing past Part
A is required. Part B (**optional**) names the workflow and turns it into a reusable skill
definition. Part C (**optional**, forward-looking) sketches what a shared agent built on that
skill could look like. Parts B and C are conceptual and design-level in this session - they are
about **thinking in skills and agents**, not about deploying a working Copilot Studio skill or
Agent Builder agent today, and neither is required to complete this demo.

## Learning objectives
- Recognize a repeatable business process and define it as a workflow with a fixed output schema,
  not a one-off prompt.
- Ground every workflow step in the full source document and an internal structured data source.
- Build in a dedicated completeness check and a dedicated business-impact challenge as two
  distinct workflow stages.
- Validate findings against exact sources before creating any artifact.
- Convert a proven workflow into a documented, reusable skill definition: trigger, inputs, steps,
  output schema, and guardrails.
- Sketch how a documented skill could become a lightweight shared agent, while keeping a human
  decision point at every stage regardless of packaging.

## Approved applications
Outlook, Copilot Chat, Word, Excel

## Agent
Copilot Chat for all workflow steps in Part A; Idea Coach is optional for the dedicated challenge
step. Parts B and C use Copilot Chat to help design and document a skill definition and an agent
sketch - these are planning artifacts, not a requirement to build or deploy a working Copilot
Studio skill or Agent Builder agent during this session.

## Required files
- [Meridian_Network_Bulletin_MCN-2027-0148.docx](Meridian_Network_Bulletin_MCN-2027-0148.docx)
- [Authorization_Token_Provisioning_Program_Tracker.xlsx](Authorization_Token_Provisioning_Program_Tracker.xlsx)
- [Bulletin_Distribution_Correspondence.docx](Bulletin_Distribution_Correspondence.docx)
- [Bulletin_Impact_Brief_Template.docx](Bulletin_Impact_Brief_Template.docx)

## Environment preparation
Stage all four resource files in an approved Microsoft 365 file location (OneDrive or SharePoint).
Open the bulletin, the tracker, and the template before the demo. Keep outputs labeled:
**DRAFT - PRELIMINARY ANALYSIS - REQUIRES HUMAN REVIEW**.

## Demo storyline
Part A proves the workflow manually against this specific bulletin and is, by itself, a complete
demo. Part B (optional) steps back from the specific bulletin and documents the workflow itself as
a named, reusable skill. Part C (optional) imagines that documented skill running as a lightweight
shared agent for the whole team.

---

## Part A: Run the workflow

### A1. Weak prompt (baseline)
```text
Summarize this bulletin.
```

### A2. Check the basic summary against the source
This step is its own, named part of the workflow - do not fold it into the later business-impact
challenge. The goal here is purely completeness of the summary against the source text.
```text
Compare the summary you just gave me against the full text of Meridian_Network_Bulletin_MCN-2027-0148.docx. Identify anything the summary omitted, oversimplified, or got wrong - especially dates, conditions, exceptions, and anything in a footnote, sub-bullet, or appendix. List each gap as Missed Item, Where It Appears in the Bulletin, and Why It Matters.
```

### A3. Structured extraction (the workflow's fixed output schema)
This is the workflow's defined, repeatable schema - the same eight fields every time, regardless
of which bulletin comes in next.
```text
Goal: Extract a complete, structured requirement inventory from this bulletin using a fixed schema. Context: I am the Lead Business Execution Consultant at Cornerstone National Bank; this is the same extraction schema I use for every Meridian bulletin. Source: Use Meridian_Network_Bulletin_MCN-2027-0148.docx only. Expectations: Return one row per requirement with exactly these columns: Bulletin Section, Effective Date or Deadline, Affected Product or Program, Authorization Impact, Token-Provisioning Impact, Required Action, Owner, Dependency, Open Question. Use "None stated" where the bulletin does not address a column for that row. Include every date in the bulletin, not only the primary technical cutover date, and do not omit footnotes, sub-bullets, or appendix items.
```

### A4. Cross-reference against CNB's own data
```text
Goal: Translate the structured requirement inventory into CNB-specific business impact. Context: Same bulletin review. Source: Use the structured inventory from the previous step and Authorization_Token_Provisioning_Program_Tracker.xlsx, specifically the Program Inventory and Open Items sheets. Expectations: For each CNB program, state whether Section 5 (authorization message), Section 6 (token consent), both, or neither apply, based on the program's Revolving_Credit, Network_Token_Provisioning_Enabled, and Product_Type fields. Identify which programs are already flagged At Risk in the Consent_Refresh_Flag column. Separate bulletin-driven actions from pre-existing Open Items that are unrelated to this bulletin.
```

### A5. Challenge the business-impact analysis
This is a second, distinct challenge step, separate from A2. A2 tested the summary against the
source text; this step tests the *impact conclusions* against the full scope language.
```text
Challenge this impact analysis. Specifically test whether any program was assumed excluded from the bulletin because it is prepaid or private-label, and verify that assumption against Section 8 in full, including Section 8.2. Identify any program where a partial exception could be mistaken for a full exclusion. List any other impacts, dates, or owners that may have been missed.
```

### A6. Validate
```text
Validate the analysis. For each major finding, show the exact bulletin section or tracker row used as evidence, and state whether it is a Sourced Fact, a Calculated Value (show the calculation), a Synthetic Assumption, an AI Interpretation, or a Human Decision still required. List missing information CNB would need from Meridian, the processor, or internal compliance before this is final.
```

### A7. Create the package: brief, implementation checklist, and intake request
```text
Using only the validated findings, draft the Bulletin Impact Brief using Bulletin_Impact_Brief_Template.docx as the structure. In Section 7, produce the implementation checklist as a numbered, assignable list (action, owner, dependency, due date). In Section 8, draft the resource-intake request wording needed to get the authorization-systems and token-services work prioritized. Preserve the evidence labels from the validation step. Put DRAFT - PRELIMINARY ANALYSIS - REQUIRES HUMAN REVIEW at the top. Keep the executive summary to one paragraph.
```

### A8. Communicate
```text
Using the validated brief, draft two short items: (1) an internal email to Renee Castillo summarizing the key dates, affected programs, owners, and open questions, and (2) a brief note we could send to our processor partners asking them to confirm readiness for the Field 61 and token consent requirements. Label both as drafts requiring review before sending.
```

---

## Part B (Optional): Define it as a reusable skill
This part is optional - completing Part A alone is a full, successful demo. Use Part B if time and
audience interest allow for moving from a proven workflow to a documented, reusable skill. Step
back from this specific bulletin. The goal now is to document the workflow itself so it does not
live only in one person's prompt history.

### B1. Name and document the workflow
```text
We just completed a six-step process for this bulletin: check a basic summary for completeness, extract a fixed eight-field schema, cross-reference it against our program tracker, challenge the scope conclusions, validate the findings, and package the result into a brief with an implementation checklist and an intake request. Document this as a named, reusable skill definition with these sections: Skill Name, Trigger (when to use this), Required Inputs (what files or data it needs), Step-by-Step Instructions, Fixed Output Schema, Guardrails (what it must never do without human review), and Owner. Write it so any analyst on the team could follow it without me explaining it live.
```

### B2. Pressure-test the skill definition
```text
Review the skill definition you just wrote. Where would it break if a future bulletin used a different structure, a different number of effective dates, or referenced a product type not in our current tracker? Suggest how the instructions should be worded to stay robust across different bulletins, not just this one.
```

**Expected artifact:** a short, named skill definition document (for example, "Bulletin Impact
Skill v1") covering trigger, inputs, steps, schema, guardrails, and owner - this is the concrete
deliverable of Part B, and the thing that would actually get reused, not a one-off prompt.

## Part C: Sketch it as an agent (optional, forward-looking)
This part is conceptual. The goal is to leave the room thinking about what it would take to turn a
proven, documented skill into something a whole team can invoke, not to finish building or
deploying it today.

### C1. Sketch the agent
```text
Optional: Imagine the skill definition from Part B as a lightweight shared agent in our environment, if custom agents are available to us. Draft: a short agent name, a one-sentence description, instructions that encode the same trigger, steps, schema, and guardrails, the knowledge sources it would need access to, and two or three sample prompts a teammate could use to invoke it. Flag anything that would need Compliance or IT approval before this could go further than a sketch.
```

**Facilitator note:** do not build or deploy an actual agent live unless the environment is
confirmed to support it. The purpose of C1 is to make the workflow-to-skill-to-agent progression
concrete and visible, and to surface approval/governance questions early.

---

## Prompt-stringing transitions
1. Weak summary (A1) to completeness check (A2)
2. Completeness gaps (A2) to full structured extraction (A3)
3. Structured extraction (A3) to tracker cross-reference (A4)
4. Cross-referenced impact (A4) to scope challenge (A5)
5. Challenged findings (A5) to validation (A6)
6. Validated findings (A6) to brief, checklist, and intake request (A7)
7. Packaged brief (A7) to internal and processor communications (A8)
8. The proven workflow (A1-A8) to a documented, reusable skill definition (B1-B2)
9. The documented skill (B1-B2) to an agent sketch and governance flags (C1)

## Expected output after each major step
- A2 should surface that the basic summary missed at least the March 1, 2027 compliance
  attestation date and likely glossed over the Section 8.2 nuance.
- A3's structured inventory should have exactly eight populated columns per row, covering all four
  dates in the bulletin.
- A4/A5 should surface that CNB Prepaid Payroll Card (PRG-104), CNB Private Label Retail Card -
  Fieldstone Hardware (PRG-107), and CNB Government Benefits Prepaid (PRG-112) are excluded from
  Section 5 but remain fully in scope for Section 6.
- A4 should match the tracker's own Consent_Refresh_Flag column: PRG-104, PRG-106, PRG-107, and
  PRG-112 flagged "At Risk."
- A4 should separate the bulletin-driven work from unrelated pre-existing Open Items (for example,
  the ThirdPartyX Processing contract renewal on PRG-110).
- A7 should produce a brief with a distinct, numbered Implementation Checklist (Section 7) and a
  distinct Resource Intake Request draft (Section 8), not one blended section.
- B1 should produce a skill definition with all six named parts (Name, Trigger, Inputs, Steps,
  Schema, Guardrails, Owner) that reads as reusable, not bulletin-specific.
- C1 should produce an agent sketch plus at least one explicit governance/approval flag.

## Facilitator talking points
- The message of this demo is workflow first, then skill, then agent - not "a better prompt."
- A2 and A5 are deliberately two different challenge moments: one tests the *summary* against the
  source, the other tests the *business-impact conclusions* against the full scope language.
- A shallow read of Section 8 looks like a full exemption for prepaid and private-label programs;
  Section 8.2 narrows it back. This is exactly the kind of nuance a fixed, repeatable workflow
  catches consistently, where ad hoc prompting might not.
- Naming and documenting the workflow in Part B is what makes it a skill - something a teammate
  can run without live coaching, not a prompt that lives only in one person's chat history.
- Part C is intentionally a sketch, not a build. The point is to surface governance questions (who
  owns it, what needs Compliance/IT sign-off) before anyone invests in building it.

## Validation checkpoints
- Validate source: confirm the exact bulletin file and tracker sheet were used.
- Validate facts: trace every important claim to a bulletin section or tracker row.
- Validate calculations: reconcile the Months_Since_Last_Consent and Consent_Refresh_Flag columns
  against their source dates.
- Validate assumptions: mark assumptions explicitly, especially about processor readiness.
- Validate completeness: confirm all four dates and the Section 8.2 nuance were captured.
- Validate reusability: confirm the Part B skill definition does not silently assume this exact
  bulletin's structure.

## Responsible AI notes
Copilot drafts. Humans verify, refine, and decide. Do not use this demo to make final legal or
compliance determinations, binding commitments to the card network, customer notifications, or
final interchange or fee decisions. All bulletin interpretations require compliance and legal
review before action. A documented skill or sketched agent does not remove the human-review
checkpoint - it should restate it explicitly as a guardrail.

## Troubleshooting
- If Copilot concludes a program is fully excluded based on Section 8.1 alone, ask it to quote the
  exact sentence in Section 8.2 before finalizing that conclusion.
- If the eight-column extraction in A3 leaves columns blank instead of "None stated," ask it to
  re-run the row and explicitly state why a column does not apply.
- If the skill definition in B1 reads as specific to this one bulletin, use B2 to force it to
  generalize.

## Recovery path
Use the supplied bulletin, tracker, correspondence, and template directly. Narrate the
prompt-stringing transition and show the expected structured inventory, impact table, and skill
definition shape.

## Shortened demonstration path
If short on time, running A1, A3, A5, A6, and A7 from Part A is already a complete, successful
demo on its own. Parts B and C are both optional - skip them entirely, or narrate what they would
produce rather than running them live, depending on time and audience interest.

## Final deliverable
**Required (Part A):** structured requirement inventory, CNB-specific impact table, assumption and
validation register, Bulletin Impact Brief with a distinct implementation checklist and intake
request, and internal and processor communications. **Optional (Parts B-C):** a documented
reusable skill definition and an agent sketch with governance flags.

## Key takeaway
A repeatable business process is worth more than a clever prompt. Once a workflow is proven and
validated, naming and documenting it as a skill is what makes it reusable by a team - and that
documented skill, not the original prompt, is the real starting point for an agent.

## Relative links to resource files
- [Meridian_Network_Bulletin_MCN-2027-0148.docx](Meridian_Network_Bulletin_MCN-2027-0148.docx)
- [Authorization_Token_Provisioning_Program_Tracker.xlsx](Authorization_Token_Provisioning_Program_Tracker.xlsx)
- [Bulletin_Distribution_Correspondence.docx](Bulletin_Distribution_Correspondence.docx)
- [Bulletin_Impact_Brief_Template.docx](Bulletin_Impact_Brief_Template.docx)
