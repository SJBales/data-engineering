/*
Create the sponsor and sponsor_xwalk tables in the master layer
*/

CREATE SCHEMA IF NOT EXISTS master;

CREATE TABLE IF NOT EXISTS master.sponsor (
    sponsor_id bigint generated always as identity primary key,
    canonical_name text not null,
    class text
);

CREATE TABLE IF NOT EXISTS master.sponsor_xwalk (
    raw_name text primary key,
    sponsor_id    bigint not null references master.sponsor(sponsor_id),
    match_method  text not null,
    score         numeric,
    reviewed      boolean default false
);