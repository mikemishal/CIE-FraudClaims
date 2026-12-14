# Demo 2: Fraud and Claims Management - SAS Code and Data Migration Validation Workflow

## Scenario
CNB's monthly Fraud Claims Summary Report is partially migrated to a new data environment. Some
table and column references were updated, some were missed, and one old column was quietly kept
around during the cutover - frozen, unmonitored, and silently wrong. The report still runs without
error. It just produces numbers nobody has checked.

## Duration
25 minutes (Part A, required) + 10 minutes optional (Parts B-C, if time and interest allow)

## Persona
Lead Analytics Consultant, Cornerstone National Bank (CNB)

## Business objective
Run the full code-and-data validation workflow against a report that "looks migrated" but has not
actually been validated - that alone is a complete, successful demo. As an **optional** next step,
document the workflow as a reusable skill so the same process covers the next report migration,
not just this one.

## Why this demo is structured differently
Like the bulletin-impact demo, this is workflow first, with an **optional** skill definition
second, and an **optional** agent sketch last - not a lesson in prompt-writing. Part A is complete
and successful on its own; nothing past Part A is required. The twist here is that the bug is
**silent**: the code runs and returns a result set that looks plausible. The value of a systematic
workflow is catching exactly this kind of error, which a quick glance at output would not reveal.

## Learning objectives
- Review code against a business-logic requirements document, not just against itself.
- Cross-reference code against a structured data dictionary using the built-in **Analyst** agent.
- Distinguish an error that will crash from an error that will silently return wrong numbers.
- Validate every finding against its exact source before recommending a code change.
- Optionally, document the validation process as a reusable skill that generalizes across report
  migrations.
- Treat both the skill definition and the agent sketch as optional.

## Approved applications
Copilot Chat, Word, Excel

## Agent
Copilot Chat for the code review step. The built-in **Analyst** agent for cross-referencing the
code against the Excel data dictionary - this is exactly the quantitative, structured-data task
Analyst is built for. Idea Coach is optional for the challenge step. Part B (skill definition) and
Part C (agent sketch) are both optional and conceptual only.

## Required files
- [CNB_Fraud_Claims_Monthly_Report.sas](CNB_Fraud_Claims_Monthly_Report.sas)
- [CNB_New_Data_Environment_Data_Dictionary.xlsx](CNB_New_Data_Environment_Data_Dictionary.xlsx)
- [CNB_Fraud_Claims_Report_Business_Logic_Requirements.docx](CNB_Fraud_Claims_Report_Business_Logic_Requirements.docx)
- [Report_Validation_Request_Correspondence.docx](Report_Validation_Request_Correspondence.docx)
- [Code_Validation_Report_Template.docx](Code_Validation_Report_Template.docx)

## Environment preparation
Stage all five resource files in an approved Microsoft 365 file location. Open the SAS file (as
text), the data dictionary, the requirements document, and the template before the demo. Keep
outputs labeled: **DRAFT - PRELIMINARY ANALYSIS - REQUIRES HUMAN REVIEW**.

## Demo storyline
Part A reviews the code against both the new data dictionary and the business logic requirements,
challenges the first read, validates every finding against its exact source, and creates a
validation report - this is a complete demo on its own. Part B (optional) documents the review
process as a reusable skill. Part C (optional) is a conceptual sketch of a validation agent.

---

## Part A: Run the workflow

### A1. Weak prompt (baseline)
```text
Does this SAS code look okay?
```

### A2. Structured code review against the data dictionary (ground, with the Analyst agent)
Switch to the **Analyst** agent for this step - cross-referencing code against a structured data
dictionary is exactly the kind of task it is built for.
```text
Goal: Review CNB_Fraud_Claims_Monthly_Report.sas line by line and check every table and column reference against CNB_New_Data_Environment_Data_Dictionary.xlsx. Context: I am the Lead Analytics Consultant validating a partially migrated report before it runs against the new data environment. Source: Use only the SAS file and the Table Mapping, Column Mapping, and Region Code Crosswalk tabs. Expectations: Return a table with columns Code Reference, Old or New Name Used, Data Dictionary Status, Issue (if any), and Recommended Fix. Flag any column that is marked Deprecated in the dictionary even if the code runs without error.
```

### A3. Business-logic validation
```text
Goal: Validate the code's calculation logic against CNB_Fraud_Claims_Report_Business_Logic_Requirements.docx. Context: Same review. Source: Use the SAS file and the requirements document only. Expectations: For each metric in the requirements document, state whether the code's logic matches, partially matches, or does not match the requirement, and explain exactly why. Pay particular attention to how still-open claims are handled in any days-to-process or days-open calculation.
```

### A4. Challenge
```text
Challenge both findings so far. The code runs without a SQL error - does that mean it is correct? Specifically check whether any column reference could be silently using stale or deprecated data rather than failing outright. Identify anything else that could be missed by someone who only checks whether the code executes successfully.
```

### A5. Validate
```text
Validate the full set of findings. For each issue, cite the exact SAS line, data dictionary row, or requirements-document sentence it is based on, and label it as a Sourced Fact, an AI Interpretation, or a Human Decision still required (for example, which fix the data engineering team should actually implement). List anything you are not fully certain about.
```

### A6. Create
```text
Using only the validated findings, draft the validation report using Code_Validation_Report_Template.docx as the structure. In the implementation checklist, separate changes that would cause the code to fail loudly from changes that would silently fix wrong numbers. Put DRAFT - PRELIMINARY ANALYSIS - REQUIRES HUMAN REVIEW at the top.
```

### A7. Communicate
```text
Draft a short email back to Keisha Robillard summarizing what was found, what needs to change before this report can be trusted, and what you still need from data engineering to confirm the fix.
```

---

## Part B (Optional): Define it as a reusable skill
This part is optional - completing Part A alone is a full, successful demo. Use Part B if time and
audience interest allow for moving from a proven workflow to a documented, reusable skill.
```text
We just reviewed one report using a fixed process: check every table and column reference against the data dictionary, validate the calculation logic against the business-logic requirements, specifically test for silent data issues rather than just crashes, validate every finding against its source, and produce a structured validation report. Document this as a named, reusable skill definition: Skill Name, Trigger, Required Inputs, Step-by-Step Instructions, Fixed Output Schema, Guardrails, and Owner - written so any analyst on the team could follow it for the next report migration, not just this one.
```

```text
Pressure-test the skill definition: would it still work for a report written in a different language, against a different data dictionary, with a different kind of silent bug? Tighten the wording anywhere it is quietly specific to this one SAS report.
```

**Expected artifact:** a named skill definition (for example, "Report Migration Validation Skill
v1") that explicitly calls out checking for silent, non-crashing errors - not just syntax errors -
as a required step, not an afterthought.

## Part C: Sketch it as an agent (optional, forward-looking)
```text
Optional: Sketch a lightweight shared agent based on the skill definition from Part B, if custom agents are available in our environment. Include a name, a one-sentence description, instructions encoding the same trigger/steps/schema/guardrails, the knowledge sources it would need (data dictionaries, requirements documents), and two or three sample prompts a teammate could use. Flag what would need data engineering or IT review before this goes beyond a sketch.
```

**Facilitator note:** do not build or deploy an actual agent live unless the environment is
confirmed to support it.

---

## Prompt-stringing transitions
1. Weak prompt (A1) to Analyst-agent structured code review (A2)
2. Code review (A2) to business-logic validation (A3)
3. Both findings (A2-A3) to the silent-error challenge (A4)
4. Challenged findings (A4) to validation (A5)
5. Validated findings (A5) to the validation report (A6)
6. Validation report (A6) to stakeholder communication (A7)
7. The proven workflow (A1-A7) to a documented skill definition (B1-B2)
8. The documented skill (B1-B2) to an agent sketch (C1)

## Expected output after each major step
- A2 should flag STAT_CD as Deprecated per the data dictionary, note that it still exists in
  FRAUD_CLAIMS as a frozen legacy column, and recommend joining to FRAUD_CLAIMS_DISPOSITION for the
  authoritative CLAIM_STATUS field instead.
- A2 should also flag that REGION_CODE values must match the new alpha codes (NE/SE/MW/SW/W), not
  the old numeric codes, per the Region Code Crosswalk tab.
- A3 should identify that the AVG() calculation silently drops still-open claims (null
  CLAIM_CLOSE_DATE produces a missing DATDIF result), violating the requirement that open claims
  use days-open-to-date instead of being excluded.
- A4 should explicitly state that the code executing without a SQL error does not mean the STAT_CD
  reference is correct - it is a silent data problem, not a syntax problem.
- A6's validation report should clearly separate "will cause a visible failure" issues from
  "will silently produce wrong numbers" issues in the implementation checklist.
- B1 should produce a skill definition that explicitly instructs checking for silently-wrong
  columns, not only confirming the code runs.

## Facilitator talking points
- The headline risk in this demo is not a crash - it is a report that looks fine and is wrong.
- Analyst is the right tool for cross-referencing code against structured dictionary data; plain
  chat is fine for the business-logic read, which is closer to a reading-comprehension task.
- A workflow that only checks "does it run" will never catch this bug. A workflow that checks
  "does every reference match the authoritative dictionary" will.

## Validation checkpoints
- Validate source: confirm the exact SAS file, dictionary tabs, and requirements document were
  used.
- Validate facts: trace every issue to a specific line, row, or sentence.
- Validate calculations: confirm how AVG() behaves with missing values before accepting any
  average-based finding.
- Validate assumptions: mark anything about data engineering's actual migration intent as an
  assumption, not a fact.
- Validate completeness: confirm both the column-level and logic-level findings were captured.
- Validate reusability: confirm the Part B skill definition is not quietly SAS-specific.

## Responsible AI notes
Copilot drafts. Humans verify, refine, and decide. Do not deploy a code change to a production
reporting pipeline based solely on this review. Data engineering and a qualified reviewer must
confirm and test any fix before it goes live.

## Troubleshooting
- If Copilot says the code "looks fine" without checking the dictionary, explicitly ask it to
  cross-reference every column name against the Column Mapping tab before concluding anything.
- If the Analyst agent does not engage with the data dictionary, confirm the workbook is staged
  and referenced by its exact file and sheet names.
- If the business-logic finding is unclear, ask Copilot to quote the exact requirement sentence
  before accepting the gap.

## Recovery path
Use the supplied SAS file, data dictionary, requirements document, and template directly. Narrate
the transition from "it runs" to "it runs and is still wrong."

## Shortened demonstration path
If short on time, running A2, A4, A5, and A6 is already a complete, successful demo on its own.
Parts B and C are both optional - skip them entirely, or narrate what they would produce rather
than running them live.

## Final deliverable
**Required (Part A):** structured code-reference findings, business-logic validation findings, a
validation register separating sourced fact from assumption, a validation report with a
loud-failure-versus-silent-failure implementation checklist, and a stakeholder email. **Optional
(Parts B-C):** a documented skill definition and an agent sketch.

## Key takeaway
Code that runs without error is not the same as code that is correct. A systematic workflow that
checks every reference against an authoritative dictionary catches silent errors that a casual
read, or a casual run, will not.

## Relative links to resource files
- [CNB_Fraud_Claims_Monthly_Report.sas](CNB_Fraud_Claims_Monthly_Report.sas)
- [CNB_New_Data_Environment_Data_Dictionary.xlsx](CNB_New_Data_Environment_Data_Dictionary.xlsx)
- [CNB_Fraud_Claims_Report_Business_Logic_Requirements.docx](CNB_Fraud_Claims_Report_Business_Logic_Requirements.docx)
- [Report_Validation_Request_Correspondence.docx](Report_Validation_Request_Correspondence.docx)
- [Code_Validation_Report_Template.docx](Code_Validation_Report_Template.docx)
