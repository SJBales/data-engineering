/*
Build the compound masters and compound_xwalks if the don't exist; update them if they do.

Inputs: staging.compound_candidates, staging.compound_xwalk_candidates
*/

CREATE TABLE IF NOT EXISTS master.compound (
    compound_id    bigint generated always as identity primary key,
    compound_key   text not null unique,
    canonical_name text not null,
    inn            text,
    chembl_id      text,
    molecule_type  text,
    max_phase      numeric,
    source         text not null
);

-- One raw intervention string can map to several compounds (combinations)
CREATE TABLE IF NOT EXISTS master.compound_xwalk (
    raw_name     text not null,
    compound_id  bigint not null references master.compound(compound_id),
    match_method text not null,
    matched_text text,
    score        numeric,
    reviewed     boolean not null default false,
    primary key (raw_name, compound_id)
);

-- Update compound master
BEGIN;
INSERT INTO master.compound (compound_key, canonical_name, inn, chembl_id, molecule_type, max_phase, source)
SELECT compound_key, canonical_name, inn, chembl_id, molecule_type, max_phase, source
FROM staging.compound_candidates
ON conflict (compound_key) do UPDATE
    SET canonical_name = excluded.canonical_name,
        inn            = excluded.inn,
        chembl_id      = excluded.chembl_id,
        molecule_type  = excluded.molecule_type,
        max_phase      = excluded.max_phase,
        source         = excluded.source;

-- re-derive automatic mappings; anything a person has reviewed is kept
DELETE FROM master.compound_xwalk WHERE NOT reviewed;

INSERT INTO master.compound_xwalk (raw_name, compound_id, match_method, matched_text, score)
SELECT c.raw_name, m.compound_id, c.match_method, c.matched_text, c.score
FROM staging.compound_xwalk_candidates c
JOIN master.compound m USING (compound_key)
ON conflict (raw_name, compound_id) do nothing;

COMMIT;