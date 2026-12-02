# Learning Notes

One note per unit of work, written in my own words after it's done. Numbered in the order they were written.

Each note answers:

- **What**: what we built or reviewed
- **Why**: the problem it solves and the alternatives considered
- **How**: how it works, with links to the code
- **Concept**: the general data engineering idea, and where else it applies
- **Open questions**: anything still unclear

## Notes

- [01: Raw Layer](01-raw.md)
- [02: Staging Layer](02-staging.md)
- [03: Master Layer](03-master.md)
- [04: Data Modeling](04-data-modeling.md)
- [05: Marts](05-marts.md)
- [06: Orchestration](06-orchestration.md)

# Decisions

For the main measures table:
- Decision: One table, with projected revenue and PTRS in the same row
- Why: queries stay simple, and it's easy to follow how PTRS change across as-of dates
- Cost: PTRS repeats on every forecast-quarter row, so someone could sum it by mistake
