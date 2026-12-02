# Overview

A mart is built for use: a flattened, pre-joined table made for one kind of question with a predeclared grain. How each layer fits together:

raw --> staging --> master --> hub (normalized data) --> marts (flattened)

Marts exist so analysts don't have to repeat the same joins. Fan-out mistakes are made once, in one place.

# Marts in My Project

## Landscape mart

Answers: which modality and target, in which patient population and by which company. Grain is at the asset + indication (including line of therapy) level -- it's a snapshot of where every asset sits in the development lifecycle with some terminal nodes (not exhaustive): in development, failed, cancelled or launched. Company is the primary owner with a secondary column for a licensing partner.

## Probability Of Success

Built around base-rates and with grain at asset x indication x phase entered and captured as a snapshot at each major event (i.e. when an asset x indication enters a specific phase of development). I think ML is the best approach here (likely something like logistic regression). Each of the fields in the mart can be covariates and the predicted value is PoS.

## Revenue Mart

Based on historical and contemporaneous launches of similar drugs. Grain: asset x market x . Data will need to be scraped from company annual filings to determine the trajectory of sales for drugs based on when they were launched and which markets they entered.