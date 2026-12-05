-- Creates staging.interventions if doesn't exist and refreshes the data from raw
CREATE TABLE IF NOT EXISTS staging.interventions (
    nct_id            text not null,
    drug              text,
    type              text,
    drug_description  text,
    other_info.       jsonb
);

BEGIN;
TRUNCATE staging.interventions;
INSERT INTO staging.interventions (nct_id, drug, type, drug_description, other_info)
SELECT r.nct_id,
       d ->> 'name' as drug,
       d ->> 'type' as type,
       d ->> 'description' as drug_description,
       d -> 'otherNames' as other_info
FROM raw.latest_responses r,
     jsonb_array_elements(
       coalesce(r.raw_json #> '{protocolSection,armsInterventionsModule,interventions}', '[]'::jsonb)
     ) d;
COMMIT;