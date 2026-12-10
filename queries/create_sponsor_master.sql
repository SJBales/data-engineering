/*
Creates the following tables in the master layer:
- sponsor
- sponsor_xwalk
- sponsor_id_history
- sponsor_review_pairs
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

CREATE TABLE IF NOT EXISTS master.sponsor_id_history (
    date                 DATE NOT NULL DEFAULT CURRENT_DATE,
    original_sponsor_id  bigint NOT NULL PRIMARY KEY,
    new_sponsor_id       bigint NOT NULL,
    change_reason        text NOT NULL
);

CREATE TABLE IF NOT EXISTS master.sponsor_review_pairs (
    date_flagged_for_review   DATE NOT NULL DEFAULT CURRENT_DATE,
    sponsor_name_1            text NOT NULL,
    sponsor_name_2            text NOT NULL,
    score                     NUMERIC NOT NULL,
    decision                  text CHECK (decision in ('separate', 'merge')),
    decision_date             DATE,
    reason                    text,
    PRIMARY KEY (sponsor_name_1, sponsor_name_2),
    CHECK (sponsor_name_1 COLLATE "C" < sponsor_name_2 COLLATE "C")
);