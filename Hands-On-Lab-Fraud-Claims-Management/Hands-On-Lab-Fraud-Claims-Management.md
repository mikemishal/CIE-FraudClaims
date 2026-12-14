# Hands-On Lab: Fraud and Claims Management

## Duration
25 minutes

## Persona
Lead Business Execution Consultant, Cornerstone National Bank (CNB)

## How this lab works
This lab runs a single scenario end to end: extract, cross-reference, challenge, validate,
create, communicate - then document the result as a reusable skill. You will apply the exact
workflow from Demo 1 (Bulletin Impact Workflow) to a **new fictional advisory you have not seen
before**, to prove to yourself that the pattern generalizes beyond the specific bulletin a trainer
walked you through.

Creating or sketching a custom **agent** is an optional stretch step at the end - it is not
required to complete the lab. The core lab uses only standard Copilot surfaces (Chat, Word, Excel)
plus the built-in **Analyst** agent for the Excel cross-reference step.

> **Note for Lead Analytics Consultant and Lead Internal Fraud Program & QA Specialist
> participants:** this lab focuses on one persona's scenario, but the underlying pattern - run a
> fixed workflow, then optionally document it as a skill - is identical to what your own demo
> showed or would show. If you completed Demo 2 (Code and Data Migration Validation), you have
> already seen this same shape applied to your own job function. If your job function is Lead
> Internal Fraud Program & QA Specialist, the same Workflow -> optional Skill pattern applies
> directly to policy-to-procedure review, even though it is not covered as a separate demo in this
> package; use this lab to practice the pattern on unfamiliar material either way.

## Scenario
A new fictional card-network advisory lands on your desk: Solstice Payments Network Advisory
SPN-2027-0063, covering a dispute-filing-window reduction and a new fraud-liability shift for
card-not-present transactions. This is a **different bulletin from a different fictional network**
than the one used in the trainer demonstration - you are applying the same workflow to material
you have not seen before, to prove to yourself that it actually generalizes.

## Business objective
Run the same workflow you just watched - extract, cross-reference, challenge, validate, create,
communicate - against a new advisory, then document it as a reusable skill. Prove the pattern
holds on unfamiliar material, not just the bulletin you watched a trainer use.

## Learning objectives
- Apply a fixed, repeatable extraction schema to a bulletin you have not seen before.
- Use the built-in **Analyst** agent to cross-reference a text advisory against structured Excel
  data, rather than defaulting to plain Copilot Chat for a quantitative task.
- Find a buried scope exception on your own, without a trainer pointing it out.
- Validate findings against exact sources before creating an artifact.
- Reuse an existing template to prove a documented skill generalizes across source documents.
- Treat the agent sketch as optional - know what "good enough for today" looks like if you run
  out of time.

## Prerequisites
- Resource files staged in an approved Microsoft 365 file location.
- Access to Microsoft 365 Copilot Chat, Word, Excel, and the **Analyst** agent.

## Required files
- [Lab_Solstice_Network_Advisory_SPN-2027-0063.docx](Lab_Solstice_Network_Advisory_SPN-2027-0063.docx)
- [Lab_CNB_Dispute_Chargeback_Program_Tracker.xlsx](Lab_CNB_Dispute_Chargeback_Program_Tracker.xlsx)
- [Lab_Solstice_Distribution_Correspondence.docx](Lab_Solstice_Distribution_Correspondence.docx)
- [Bulletin_Impact_Brief_Template.docx](Bulletin_Impact_Brief_Template.docx) (the **same** template from the demo - reused on purpose)

## Approved applications and agents
Copilot Chat, Word, Excel, and the **Analyst** agent. Idea Coach is optional for the challenge
step if you want a second perspective. **Using or sketching a custom agent is optional and is not
required to complete this lab** - see the stretch section at the end.

## Step 1: Extract (6 minutes)
Open the advisory and apply the same fixed eight-field schema from the demo. Do not just
summarize - extract.

Focus on:
- Every date in the advisory, not only the headline dispute-window date.
- The exact wording of Section 8, not just its first sentence.
- Which column each requirement belongs in: date, product, dispute impact, liability impact,
  action, owner, dependency, open question.

## Step 2: Cross-reference with the Analyst agent (5 minutes)
Switch to the **Analyst** agent for this step - it is built for exactly this kind of quantitative,
Excel-grounded reasoning, rather than plain chat.

Focus on:
- Which CNB programs accept card-not-present transactions and therefore fall under Section 6.
- Which programs the tracker already flags "At Risk" in the Readiness_Flag column, and whether
  that matches your own read of the advisory.
- Whether any program with recurring or subscription billing was assumed excluded under Section
  8.1 - and whether that assumption survives a full read of Section 8.2.

## Step 3: Challenge and validate (6 minutes)
Ask Copilot Chat or Idea Coach to challenge your Step 1-2 conclusions specifically on the Section
8 exception. Then validate every remaining claim against its exact source.

Human-validation checkpoint: before drafting anything, confirm which programs are genuinely
excluded (no card-not-present channel at all) versus merely excluded from the dispute-window
change but still on the hook for the fraud-liability-shift requirement.

## Step 4: Create (4 minutes)
Carry only validated findings into Word. Use **Bulletin_Impact_Brief_Template.docx** - the same
template from the demo - and confirm it still works even though the source material is completely
different. Make sure Section 7 (Implementation Checklist) and Section 8 (Resource Intake
Requirements) stay distinct, not blended together.

## Step 5: Communicate (2 minutes)
Draft a short internal email to Sergio Alvarado summarizing dates, affected programs, owners, and
open questions, plus a brief readiness-confirmation note for your dispute processor.

## Step 6: Define the skill (2 minutes)
This is the step that matters most for today's goal. Ask Copilot to document what you just did as
a named, reusable skill: trigger, required inputs, steps, fixed output schema, and guardrails.
Compare it to the skill definition from the demo - are they close enough that one documented skill
could realistically handle both bulletins? If not, note what would need to change.

## Completion criteria
- One structured extraction using the fixed eight-field schema.
- One Analyst-agent cross-reference against the tracker.
- One challenge-and-validation pass that explicitly addresses the Section 8 exception.
- One brief drafted from the reused template, with a distinct checklist and intake request.
- One internal communication and one processor note.
- One documented skill definition, compared against the demo's.

## Expected business outcome
A preliminary, reviewable Bulletin Impact Brief for Advisory SPN-2027-0063, plus evidence that the
same documented workflow - not a brand-new set of prompts - produced it.

## What you should find
- CNB Streaming Rewards Co-Brand Credit (PRG-203) and CNB Subscription Box Co-Brand Debit
  (PRG-211) are the cases most likely to be missed: both have recurring billing (looks excluded
  under 8.1) but are "Not Ready" on 3DS authentication and accept card-not-present transactions, so
  Section 8.2 pulls their first-use charges back into scope, and the tracker's own Readiness_Flag
  already shows them "At Risk."
- CNB Private Label Retail Card - Timberline Outdoors, CNB Prepaid Gift Card, and CNB Government
  Benefits Prepaid are correctly fully excluded under Section 8.3 - no card-not-present channel at
  all. Confirm your brief does not flag these as action items.
- The ThirdPartyX Processing contract renewal on CNB Fleet Commercial Card (Open Items sheet)
  predates this advisory and should not be folded into advisory-driven actions.

## Troubleshooting
- If the Analyst agent does not pick up the tracker, confirm it is staged and referenced by its
  exact file and sheet name.
- If Copilot concludes a recurring-billing program is fully excluded, ask it to quote Section 8.2
  directly before accepting that conclusion.
- If the reused template feels like a forced fit for this advisory, note specifically where it
  strains - that is useful input for Step 6's skill definition, not a sign you did something wrong.

## Facilitator debrief questions
- Did the same workflow catch the new bulletin's hidden exception without being told where to
  look?
- Where did the Analyst agent add more value than plain Copilot Chat would have?
- Does your Step 6 skill definition genuinely cover both bulletins, or is it quietly still specific
  to one of them?
- What would have to be true before your team would trust this as a standing skill rather than
  something you personally re-run each time?

## Optional stretch (not required, not timed): sketch an agent
If you finish early, extend your Step 6 skill definition into a short agent sketch: a name, a
one-sentence description, instructions that encode the same trigger/steps/schema/guardrails, the
knowledge sources it would need, and two or three sample invocation prompts. Flag anything that
would need Compliance or IT sign-off before it could go further than a sketch.

This is explicitly optional. Completing Steps 1-6 is a full, successful lab. Do not feel behind if
you do not reach this section - it exists for people who finish early and want to keep going, not
as a required deliverable.

## Relative links to resource files
- [Lab_Solstice_Network_Advisory_SPN-2027-0063.docx](Lab_Solstice_Network_Advisory_SPN-2027-0063.docx)
- [Lab_CNB_Dispute_Chargeback_Program_Tracker.xlsx](Lab_CNB_Dispute_Chargeback_Program_Tracker.xlsx)
- [Lab_Solstice_Distribution_Correspondence.docx](Lab_Solstice_Distribution_Correspondence.docx)
- [Bulletin_Impact_Brief_Template.docx](Bulletin_Impact_Brief_Template.docx)
