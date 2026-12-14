/* ============================================================
   CNB Fraud Claims Monthly Summary Report
   SYNTHETIC TRAINING DATA - NOT FOR BUSINESS DECISION MAKING
   Status: Partially migrated to the new data environment - NOT YET VALIDATED
   ============================================================ */

%let rpt_month = '01DEC2026'd;

proc sql;
  create table work.monthly_summary as
  select
    REGION_CODE,
    CLAIM_SEGMENT,
    count(*) as claim_count,
    sum(CLAIM_AMOUNT) as total_claim_amt,
    avg(datdif(CLAIM_OPEN_DATE, CLAIM_CLOSE_DATE, 'ACT/ACT')) as avg_days_to_process
  from CNB_RISK.FRAUD_CLAIMS
  where CLAIM_OPEN_DATE >= &rpt_month
    and CLAIM_OPEN_DATE < intnx('month', &rpt_month, 1)
    and STAT_CD not in ('D','W')
  group by REGION_CODE, CLAIM_SEGMENT;
quit;

proc print data=work.monthly_summary noobs;
  title "CNB Fraud Claims Monthly Summary";
run;
