## Demo 2: SAS Report Migration Validation

**Duration:** 25 minutes

**Persona:** Lead Analytics Consultant, Cornerstone National Bank (CNB)

### Scenario

A fictional fraud and claims report has been partially migrated to a new data environment. The SAS program runs, but some references or calculations may still produce incorrect results. Your task is to identify and document the issues before the report is trusted.

### Before you start

Upload these files to an approved Microsoft 365 location. Before each prompt, attach or reference the files listed for that step.

- [SAS report program](CNB_Fraud_Claims_Monthly_Report.sas)
- [New data environment dictionary](CNB_New_Data_Environment_Data_Dictionary.xlsx)
- [Business logic requirements](CNB_Fraud_Claims_Report_Business_Logic_Requirements.docx)
- [Validation request correspondence](Report_Validation_Request_Correspondence.docx)
- [Code validation report template](Code_Validation_Report_Template.docx)

Use **Copilot Chat** and the built-in **Analyst** agent. If Copilot cannot access the SAS file, open it as text and paste its contents into the conversation. Confirm that Copilot can access the other referenced files before relying on its response.

All materials are fictional. Outputs and proposed code changes require human review and testing.

### Step 1: Get a baseline review - 3 minutes

In **Copilot Chat**, reference or paste the contents of:

- `CNB_Fraud_Claims_Monthly_Report.sas`

Then enter:

```text
Review CNB_Fraud_Claims_Monthly_Report.sas. Does the code look correct?
```

Keep this conversation open. The next steps will check the code against its source requirements rather than relying on this first impression.

### Step 2: Cross-reference the data dictionary - 5 minutes

Open the built-in **Analyst** agent. Reference or paste the SAS program and attach:

- `CNB_Fraud_Claims_Monthly_Report.sas`
- `CNB_New_Data_Environment_Data_Dictionary.xlsx`

```text
Act as a Lead Analytics Consultant reviewing a partially migrated SAS report.

Check every table and column reference in CNB_Fraud_Claims_Monthly_Report.sas against CNB_New_Data_Environment_Data_Dictionary.xlsx. Use the Table Mapping, Column Mapping, and Region Code Crosswalk sheets.

Return a table with:
- SAS code reference
- Table or column name used
- Data dictionary status and supporting sheet and row
- Potential issue
- Proposed follow-up or correction

Flag deprecated or legacy columns even if they still exist and the code runs. Check whether region-code values match the new environment.

Distinguish source facts from your interpretations. Identify missing or ambiguous mappings rather than guessing.
```

Copy the Analyst response. Return to the original **Copilot Chat** conversation and paste it there for the remaining steps.

### Step 3: Check business logic - 5 minutes

In the original chat, reference:

- `CNB_Fraud_Claims_Monthly_Report.sas`
- `CNB_Fraud_Claims_Report_Business_Logic_Requirements.docx`

```text
Compare CNB_Fraud_Claims_Monthly_Report.sas with CNB_Fraud_Claims_Report_Business_Logic_Requirements.docx.

For each required metric, show:
- The business requirement
- The relevant SAS code
- Whether the logic appears to match, partially match, or not match
- The reason for your assessment
- Any open question or proposed follow-up

Pay particular attention to how still-open claims are handled in days-to-process or days-open calculations.

Cite the relevant code and requirement for each finding. Do not claim that a proposed fix has been tested or deployed.
```

### Step 4: Challenge and validate - 4 minutes

**Reference all three files:**

- `CNB_Fraud_Claims_Monthly_Report.sas`
- `CNB_New_Data_Environment_Data_Dictionary.xlsx`
- `CNB_Fraud_Claims_Report_Business_Logic_Requirements.docx`

```text
Challenge the code-review and business-logic findings in this conversation.

Check specifically:
- Whether code that runs successfully could still use a stale or deprecated column
- Whether old region codes could produce incorrect results in the new environment
- Whether calculations omit open claims when the requirements say they should be included
- Whether any proposed correction lacks supporting evidence

For each material finding, cite the relevant SAS code, dictionary sheet and row, or requirements text. Label it as a sourced fact, AI interpretation, or human decision. Separate potential visible failures from issues that could silently produce incorrect numbers.

Identify uncertainties and testing needed. Do not claim you executed the program unless you actually did.
```

**Human checkpoint:** Check the findings against the three source files. Treat suggested fixes as proposals for data engineering to review and test.

### Step 5: Create the validation report - 5 minutes

**Reference:**

- `Code_Validation_Report_Template.docx`
- The SAS program, data dictionary, and business logic requirements

```text
Using the verified findings and corrections in this conversation, draft a report using Code_Validation_Report_Template.docx.

Include:
- A concise executive summary
- Table and column mapping findings
- Business-logic findings
- Risks and open questions
- An implementation checklist
- Recommended validation and testing

In the checklist, separate potential visible failures from issues that could silently produce incorrect numbers. Cite the source code, dictionary, or requirements for material claims. Mark uncertain conclusions and proposed fixes clearly.

Label the report: DRAFT - PRELIMINARY ANALYSIS - REQUIRES HUMAN REVIEW.
```

Open the template in Word, save a working copy, and place the draft in its appropriate sections.

### Step 6: Draft a status update - 3 minutes

**Reference:**

- `Report_Validation_Request_Correspondence.docx`
- The reviewed validation report created in Step 5, or the SAS program, dictionary, and requirements

```text
Using the verified findings in this conversation and Report_Validation_Request_Correspondence.docx for context, draft a concise email to Keisha Robillard.

Summarize:
- The most important issues found
- What needs review or correction before the report can be trusted
- What data engineering needs to confirm and test
- Any open questions

Do not invent commitments, test results, dates, or recipient details. Label the email as a draft for human review and do not send it.
```

### What to check

- Deprecated references are identified even if the program runs.
- Region-code mappings are checked against the new environment.
- Open-claim calculations are checked against the business requirements.
- Findings cite the code, dictionary, or requirements.
- Proposed fixes are reviewed and tested before production use.

### Optional: Define a reusable skill

Use the same conversation and reference the reviewed validation report if needed.

```text
Turn the report-migration validation workflow we just completed into a reusable skill definition.

Include a name, purpose, trigger, required inputs, steps, output schema, source-validation checks, and human-review guardrails. Generalize it so it can be used for other programming languages, reports, and data dictionaries.

Identify approvals and testing needed before using the skill in a live banking environment.
```

### Optional: Sketch a custom agent

Use the same conversation and reference the reviewed validation report if needed. This exercise does not require the optional skill step.

```text
Draft a design for a custom agent that helps an analytics team validate report migrations.

Provide a name, description, instructions, suggested knowledge sources, three example prompts, and guardrails for citations, missing information, sensitive data, code execution, and human approval. The agent must not deploy code or claim a fix is tested without evidence.

Identify approvals needed before deployment.
```

**Guardrail:** Copilot assists with review; data engineering and a qualified reviewer must validate and test changes before deployment.
