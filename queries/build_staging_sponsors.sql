/* 
Builds and refreshes the sponsors table in the staging schema.

Input view: raw.latest_response
*/

-- create table if it doesn't exist
CREATE TABLE IF NOT EXISTS staging.sponsors (
  nct_id           text NOT NULL,
  role             text,
  raw_name         text,
  sponsor_class    text
);

-- truncate and fill from the latest response
BEGIN;
TRUNCATE staging.sponsors;
INSERT INTO staging.sponsors (nct_id, role, raw_name, sponsor_class)
SELECT nct_id, 
       'lead' as role,
       raw_json #>> '{protocolSection,sponsorCollaboratorsModule,leadSponsor,name}'  as raw_name,
       raw_json #>> '{protocolSection,sponsorCollaboratorsModule,leadSponsor,class}' as sponsor_class
FROM raw.latest_responses
UNION ALL
SELECT r.nct_id, 
       'collaborator' as role,
       c ->> 'name' as raw_name,
       c ->> 'class' as sponsor_class
FROM raw.latest_responses r,
     jsonb_array_elements(
       coalesce(r.raw_json #> '{protocolSection,sponsorCollaboratorsModule,collaborators}', '[]'::jsonb)
     ) c;
COMMIT;