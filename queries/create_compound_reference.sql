/*
Tables for compound mastering. Reference tables hold the full universe of known
compounds (ChEMBL clinical-stage molecules + WHO INNs not yet in ChEMBL); master
tables hold only the compounds that appear in our trials.
*/

CREATE SCHEMA IF NOT EXISTS reference;
CREATE SCHEMA IF NOT EXISTS master;

-- compound_key: parent ChEMBL ID ('CHEMBL3353410'), 'WHO:<inn>' or 'CODE:<code>'
CREATE TABLE IF NOT EXISTS reference.compound (
    compound_key   text primary key,
    source         text not null,
    canonical_name text not null,
    inn            text,
    chembl_id      text,
    molecule_type  text,
    max_phase      numeric
);

CREATE TABLE IF NOT EXISTS reference.compound_synonym (
    compound_key text not null references reference.compound(compound_key),
    synonym      text not null,
    synonym_key  text not null,
    syn_type     text not null,
    primary key (compound_key, synonym, syn_type)
);

CREATE INDEX IF NOT EXISTS idx_compound_synonym_synonym_key ON reference.compound_synonym (synonym_key);