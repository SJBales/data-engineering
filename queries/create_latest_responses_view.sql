/*
Creates a view in raw of the latest API response per NCT
*/

-- Latest fetched version of each trial
CREATE OR REPLACE VIEW raw.latest_responses AS

SELECT DISTINCT ON (nct_id) *
FROM raw.raw_responses
ORDER BY nct_id, fetched_at DESC;