# Lab 1: Fraud and Claims Management

**Duration:** 25 minutes

**Persona:** Lead Business Execution Consultant, Cornerstone National Bank (CNB)

## Scenario

CNB has received fictional Solstice Payments Network Advisory SPN-2027-0063. You need to assess its effect on dispute filing and fraud liability, identify impacted programs, and prepare a decision-ready brief.

You will use Copilot Chat and the built-in **Analyst** agent to extract requirements, cross-reference program data, challenge the findings, and draft communications.

## Before you start

Have access to Microsoft 365 Copilot Chat, Word, Excel, and the **Analyst** agent. Stage these fictional files in an approved Microsoft 365 location:

- [Lab_Solstice_Network_Advisory_SPN-2027-0063.docx](Lab_Solstice_Network_Advisory_SPN-2027-0063.docx)
- [Lab_CNB_Dispute_Chargeback_Program_Tracker.xlsx](Lab_CNB_Dispute_Chargeback_Program_Tracker.xlsx)
- [Lab_Solstice_Distribution_Correspondence.docx](Lab_Solstice_Distribution_Correspondence.docx)
- [Bulletin_Impact_Brief_Template.docx](Bulletin_Impact_Brief_Template.docx)

Attach or reference the named files in each step. If Copilot cannot access a file, resolve access before relying on its response. Use only the fictional lab data.

**Copying prompts:** On GitHub, hover over a prompt block and select the copy icon in its upper-right corner, then paste into Copilot. If the icon is unavailable, select and copy the prompt text.

**Important:** Copilot's output is a draft, not a policy or legal determination. Verify source references, dates, scope, owners, and communications before using or sending them.

## Step 1: Extract the advisory requirements - 5 minutes

In **Copilot Chat**, attach or reference:

- `Lab_Solstice_Network_Advisory_SPN-2027-0063.docx`

**Copy prompt:**

```text
Act as a Lead Business Execution Consultant at Cornerstone National Bank.

Read Lab_Solstice_Network_Advisory_SPN-2027-0063.docx and extract the implementation requirements into a table with these columns:

1. Effective date or deadline
2. Affected products or transactions
3. Dispute impact
4. Fraud-liability impact
5. Required action
6. Owner
7. Dependency
8. Open question

Include every relevant date and distinguish each deadline from its effective date. Identify the source section for each entry. Review all of Section 8, including Sections 8.1, 8.2, and 8.3, and explain any exceptions or limitations.

Quote the exact language needed to understand those exceptions. If an owner, action, date, or other detail is not stated, mark it "Not specified" rather than inventing it. Separate facts stated in the advisory from your interpretations.
```

Keep this chat open.

## Step 2: Cross-reference programs with Analyst - 6 minutes

Open the built-in **Analyst** agent. Attach or reference both files:

- `Lab_Solstice_Network_Advisory_SPN-2027-0063.docx`
- `Lab_CNB_Dispute_Chargeback_Program_Tracker.xlsx`

**Copy prompt:**

```text
Act as a Lead Business Execution Consultant assessing a card-network advisory.

Use Lab_Solstice_Network_Advisory_SPN-2027-0063.docx and Lab_CNB_Dispute_Chargeback_Program_Tracker.xlsx to identify potentially affected CNB programs.

For each program, show:
- Program name and ID
- Whether it accepts card-not-present transactions
- Whether recurring or subscription billing is indicated
- Potential dispute-window impact
- Potential fraud-liability impact
- Authentication readiness and the existing Readiness_Flag, where available
- Recommended follow-up and the evidence supporting it

Pay particular attention to the interaction between Sections 8.1, 8.2, and 8.3. Do not assume that an exception to one requirement excludes a program from every requirement.

Cite the advisory section and tracker sheet and row or other identifying details for each conclusion. Distinguish the tracker's existing risk flag from your own assessment. Identify missing or ambiguous data and any tracker items that appear unrelated to this advisory. Do not invent values.
```

Copy the Analyst response. Return to your original Copilot Chat and paste the response into that conversation so it is available for the next step.

## Step 3: Challenge and validate - 5 minutes

In the original **Copilot Chat** conversation, attach or reference:

- `Lab_Solstice_Network_Advisory_SPN-2027-0063.docx`
- `Lab_CNB_Dispute_Chargeback_Program_Tracker.xlsx`

Use the extraction and the Analyst response already in the conversation.

**Copy prompt:**

```text
Challenge the advisory extraction and the Analyst findings in this conversation.

1. Check whether any recurring or subscription program was treated as fully excluded when the advisory applies a requirement to some of its transactions.
2. Check whether programs with no card-not-present channel were incorrectly included.
3. Identify dates, scope decisions, readiness claims, owners, or actions that lack supporting evidence.
4. Identify any tracker item that was mistakenly treated as a new advisory-driven requirement.

For each issue, provide the original conclusion, the correction or open question, and the exact advisory section or tracker location supporting it. Quote the relevant wording from Sections 8.1, 8.2, and 8.3 where needed. Separate sourced facts from interpretation. Do not resolve missing information by guessing.
```

**Human checkpoint:** Compare the disputed findings with the source files. Correct any unsupported conclusion before continuing. Keep unresolved items marked as open questions.

## Step 4: Create the impact brief - 7 minutes

In the same chat, attach or reference:

- `Lab_Solstice_Network_Advisory_SPN-2027-0063.docx`
- `Lab_CNB_Dispute_Chargeback_Program_Tracker.xlsx`
- `Bulletin_Impact_Brief_Template.docx`

**Copy prompt:**

```text
Using the verified findings and corrections in this conversation, draft a Bulletin Impact Brief for Solstice Payments Network Advisory SPN-2027-0063.

Follow the structure in Bulletin_Impact_Brief_Template.docx. Include:
- An executive summary
- Effective dates and deadlines
- Affected and excluded programs, with the basis for each conclusion
- Dispute and fraud-liability impacts
- Risks, dependencies, and open questions
- An implementation checklist
- Resource intake requirements

Keep the implementation checklist separate from resource intake requirements. Cite the advisory sections and tracker locations for material claims. Clearly mark proposed actions as recommendations, and mark unknown owners, dates, or resource needs as "To be confirmed." Do not introduce unsupported facts.
```

Open **Bulletin_Impact_Brief_Template.docx** in Word. Save a working copy and place the draft in the appropriate sections. Review the most consequential dates, scope decisions, and open questions against the sources.

## Step 5: Draft communications - 2 minutes

In the same chat, attach or reference:

- `Lab_Solstice_Distribution_Correspondence.docx`

Use the verified findings already in the conversation.

**Copy prompt:**

```text
Using the verified findings in this conversation and Lab_Solstice_Distribution_Correspondence.docx, draft:

1. A concise internal update to Sergio Alvarado summarizing the relevant dates, potentially affected programs, key risks, proposed owners where supported, and open questions.
2. A short note to the dispute processor requesting confirmation of readiness and any dependencies.

Use the correspondence for context and tone. Do not invent commitments, owners, dates, or recipient details. Label both messages as drafts for human review; do not send them.
```

Review the drafts. **Do not send them as part of this lab.**

## Completion checklist

- Extracted the advisory requirements and exceptions.
- Used **Analyst** to assess the program tracker.
- Challenged and checked the scope conclusions against the sources.
- Prepared a draft impact brief and two draft communications.
- Clearly marked unknowns and items requiring human review.

## Optional stretch: Create a reusable skill

This is **not required** for the 25-minute lab. In the same Copilot Chat conversation, no additional file is needed; use the workflow already in the conversation.

**Copy prompt:**

```text
Turn the advisory-review workflow we just completed into a reusable skill definition for a future card-network advisory.

Include a name, purpose, trigger, required inputs, step-by-step instructions, output schema, source-validation checks, and human-review guardrails. Generalize the instructions so they do not depend on Solstice or this specific advisory. Clearly identify any configuration or approval needed before using the skill in a live banking environment.
```

If your organization supports skill creation, use the result as a draft for its approved creation process.

## Optional stretch: Design a custom agent

This is **not required** for the 25-minute lab. No file is needed for this conceptual exercise.

**Copy prompt:**

```text
Draft a design for a custom agent that helps a banking team assess card-network advisories.

Provide a name, description, instructions, suggested knowledge sources, three example prompts, and guardrails for citations, missing information, sensitive data, and human approval. The agent must not make final policy decisions or send communications automatically. Identify approvals needed before deployment.
```

Create or configure an agent only if your organization permits it; otherwise, keep the design as a draft.
