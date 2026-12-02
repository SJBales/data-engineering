# Overview

Orchestration runs the entire pipeline reliably, on a schedule without human intervention. 

# Setting up the Orchestration

Dependencies between steps should be carefully considered, and subsequent steps should only be run when the preceding step has succeeded. The series of steps and depedencies can be represented as a directed acyclic graph (DAG). 

# The Role of Schedulers

Schedulers (e.g. Airflow, Dagster, cron) trigger runs, retry failures and record what ran.

# Required Attributes

- Idempotent: running a step twice gives the same result as once. A retry after a failure can't duplicate data
- Incremental: process only what changed since the last run, not everything
- Backfill: rerun history when logic changes or a new source is added

# Maintaining Trust

- Data quality tests: checks for unique keys, orphan foreign keys, and row counts staying within expected ranges
- Monitoring and alerts: the data engineer finds out about a failure or a suspicious change before downstream users do
- Lineage: all numbers are traceable back to the original sources

# Core Design Choices

- How to handle mastering decisions in the DAG (manual review can stall the process while decisions are pending while proceeding provisionally can cause changes to the conclusions later if entities are merged or separated)
- Retraining of the model to predict PoS (and updates to forecasts for revenue) also happen on a schedule. Models should be versioned, and results should include the model used and data used as inputs to generate a prediction. Simplest fix: each output records the model and data versions.