## Demo 1: Card-Network Bulletin Impact Analysis

**Duration:** 25 minutes

**Persona:** Lead Business Execution Consultant, Cornerstone National Bank (CNB)

### Scenario

A fictional Meridian Card Network bulletin introduces changes to authorization messages and token provisioning. Your task is to identify affected CNB programs and prepare a reviewable implementation brief.

### Before you start

Upload these files to an approved Microsoft 365 location. Before each prompt, attach or reference the files listed for that step.

- [Meridian network bulletin](Meridian_Network_Bulletin_MCN-2027-0148.docx)
- [Authorization and token-provisioning program tracker](Authorization_Token_Provisioning_Program_Tracker.xlsx)
- [Bulletin distribution correspondence](Bulletin_Distribution_Correspondence.docx)
- [Bulletin impact brief template](Bulletin_Impact_Brief_Template.docx)

Use **Copilot Chat** for the core workflow. Keep the conversation open so each step can build on the preceding output. If Copilot cannot access a file, resolve access before relying on its response.

All materials are fictional. Outputs are drafts and require human review.

### Step 1: Summarize and check completeness - 3 minutes

**Reference:** `Meridian_Network_Bulletin_MCN-2027-0148.docx`

Start with a basic prompt:

```text
Summarize Meridian_Network_Bulletin_MCN-2027-0148.docx.
```

Then check the summary against the source:

```text
Compare your summary with the full text of Meridian_Network_Bulletin_MCN-2027-0148.docx.

Identify anything omitted, oversimplified, or incorrect, including dates, conditions, exceptions, footnotes, sub-bullets, and appendix items.

For each issue, provide:
- Missed or incorrect item
- Bulletin section
- Why it matters

Do not add details that are not in the bulletin.
```

### Step 2: Extract requirements - 5 minutes

**Reference:** `Meridian_Network_Bulletin_MCN-2027-0148.docx`

```text
Act as a Lead Business Execution Consultant at Cornerstone National Bank.

Read Meridian_Network_Bulletin_MCN-2027-0148.docx and create one row per requirement with these columns:

- Bulletin section
- Effective date or deadline
- Affected product or program
- Authorization impact
- Token-provisioning impact
- Required action
- Owner
- Dependency
- Open question

Include all relevant dates, conditions, exceptions, footnotes, sub-bullets, and appendix items. Distinguish deadlines from effective dates.

Cite the source section for each entry. If the bulletin does not state a detail, write "Not stated." Separate facts from your interpretation.
```

### Step 3: Identify affected programs - 5 minutes

**Reference both files:**

- `Meridian_Network_Bulletin_MCN-2027-0148.docx`
- `Authorization_Token_Provisioning_Program_Tracker.xlsx`

```text
Using the bulletin and the structured requirements in this conversation, assess the CNB programs in Authorization_Token_Provisioning_Program_Tracker.xlsx.

For each program, show:
- Program name and ID
- Whether Section 5, Section 6, both, or neither may apply
- The tracker fields and bulletin sections supporting that assessment
- Its existing Consent_Refresh_Flag
- Potential actions, dependencies, and open questions

Review the Program Inventory and Open Items sheets. Separate the tracker's existing risk flag from your own assessment, and distinguish bulletin-driven work from unrelated, pre-existing open items.

Pay particular attention to the full scope and exceptions in Section 8, including Section 8.2. Do not assume that an exception to one requirement excludes a program from every requirement. Mark missing information rather than guessing.
```

### Step 4: Challenge and validate - 4 minutes

**Keep both files referenced:** the bulletin and program tracker.

```text
Challenge the impact analysis in this conversation.

Check whether any prepaid or private-label program was treated as fully excluded when it may still be subject to a requirement. Review all of Section 8, including Section 8.2.

For each material finding, provide:
- The conclusion
- The exact bulletin section or tracker row supporting it
- Whether it is a sourced fact, calculation, assumption, AI interpretation, or human decision
- Any correction or open question

Quote the relevant exception language. Identify any missing dates, affected programs, dependencies, or owners. Do not resolve uncertainty by guessing.
```

**Human checkpoint:** Compare the scope conclusions and dates with the source files. Correct unsupported findings before creating the brief.

### Step 5: Create the impact brief - 5 minutes

**Reference all three files:**

- `Meridian_Network_Bulletin_MCN-2027-0148.docx`
- `Authorization_Token_Provisioning_Program_Tracker.xlsx`
- `Bulletin_Impact_Brief_Template.docx`

```text
Using the verified findings and corrections in this conversation, draft a Bulletin Impact Brief for Meridian Network Bulletin MCN-2027-0148.

Follow Bulletin_Impact_Brief_Template.docx. Include:
- A one-paragraph executive summary
- Effective dates and deadlines
- Affected programs and the basis for each assessment
- Authorization and token-provisioning impacts
- Risks, dependencies, and open questions
- An implementation checklist with actions, proposed owners, dependencies, and due dates
- A separate resource-intake request for authorization-systems and token-services work

Cite the bulletin sections and tracker locations for material claims. Clearly distinguish source requirements from recommendations. Mark unknown owners, dates, and resource needs "To be confirmed."

Label the brief: DRAFT - PRELIMINARY ANALYSIS - REQUIRES HUMAN REVIEW.
```

Open the template in Word, save a working copy, and place the draft in its appropriate sections.

### Step 6: Draft communications - 3 minutes

**Reference:**

- `Bulletin_Distribution_Correspondence.docx`
- The bulletin and tracker, or the reviewed brief created in Step 5

```text
Using the verified findings in this conversation and Bulletin_Distribution_Correspondence.docx for context, draft:

1. A concise internal email to Renee Castillo summarizing the key dates, affected programs, proposed owners where supported, and open questions.
2. A short note to the processor partners asking them to confirm readiness for the Field 61 and token-consent requirements.

Do not invent commitments, owners, dates, or recipient details. Label both messages as drafts requiring human review. Do not send them.
```

### What to check

- The analysis distinguishes the authorization and token-provisioning requirements.
- The Section 8 exception is checked in full, not just its first paragraph.
- The implementation checklist and resource-intake request are separate.
- Dates, scope, and recommended actions are traced to the source files.
- Communications remain drafts until reviewed.

### Optional: Define a reusable skill

Use the same conversation and reference the reviewed brief if needed.

```text
Turn the bulletin-impact workflow we just completed into a reusable skill definition.

Include a name, purpose, trigger, required inputs, steps, output schema, source-validation checks, and human-review guardrails. Generalize the instructions so they do not depend on Meridian or this specific bulletin.

Identify what would need approval before using the skill in a live banking environment.
```

### Optional: Sketch a custom agent

Use the same conversation and reference the reviewed brief if needed. This exercise does not require the optional skill step.

```text
Draft a design for a custom agent that helps a banking team assess card-network bulletins.

Provide a name, description, instructions, suggested knowledge sources, three example prompts, and guardrails for citations, missing information, sensitive data, and human approval. The agent must not make final legal or compliance decisions or send communications automatically.

Identify approvals needed before deployment.
```

**Guardrail:** Copilot drafts; qualified people verify the analysis and make decisions. Do not treat this exercise as a final legal or compliance determination.
