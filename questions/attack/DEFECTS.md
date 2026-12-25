# Defects found by attacking the list (running tally)

Each was found by trying to run a checker, not by reading it. All of these entries
passed all five admission conditions and the blind reading.

## A. The checker cannot be started by anyone

- **CODE-12** — the deciding route is closed. The entry's own pinned documentation says
  "Submissions for ARC Prize 2026 closed on November 2, 2026", and only the organisers
  can score the hidden set. The competition shut **six weeks before this list was
  published**, and the entry was nevertheless admitted as open and counted among the 52
  ready for computation today. The audit stage searched for whether the question had
  been *answered*; nothing in the five conditions asks whether the checker's service is
  still *open*.
- **LAW-03** — pins Catala 1.3.2, but that release contains no concolic engine: it
  offers `interpret` and `typecheck` only. The CUTECat tool the checker needs exists
  only on unpinned branches (`cutecat-rebase`, `cutecat-refacto`). The pinned version
  cannot do what the checker asks of it.
- **MIND-05** — the pinned library no longer supports the checker's route. "EvalAI"
  appears nowhere in `pnpl` at HEAD; `pnpl.competition` now addresses a 2026 competition
  on a different platform, and the 2025 submission writer present in 0.0.8 is gone from
  0.2.0. A runner would have to pin an old version that the entry never names.
- **EARTH-08** — the checker says to "rerun the reconstructions' public code with the
  priors exchanged". The pinned repository contains no code at all: every tracked file is
  data, a figure, a licence or a PDF. For the second reconstruction the entry pins only a
  journal article with no repository.

- **LAW-01** — pins `policyengine-us==2.235.2`. In the project's CHANGELOG, dated
  2026-12-17; never published to PyPI, which has 2.235.0, 2.235.1 and 2.235.4 from that
  same day and nothing between. The install command fails for everyone, permanently.
- **LAW-12** — mlang's second submodule points at `forge.dgfip.finances.rie.gouv.fr`,
  the French State's internal network, unreachable by anyone outside the tax
  administration. It builds only because the Makefile `-include`s it.
- **LAW-04** — the checker asks for two traces under two rounding modes. In Catala the
  rounding mode is not a run-time option: it is a per-scope source declaration, and
  `aides_logement` declares none in any of its scopes, so as published the tool aborts
  on ambiguous rounding instead of yielding the two traces the checker wants.

## B. The checker's target is not located, or is not shipped

- **CELL-05** — there is no standalone scoring script. The metric lives in notebook
  chunks that read `benchmark/output/*.RDS`, which the repository's own `.gitignore`
  excludes and which it does not ship. The "data splits from the paper's repository" are
  not files at all: they are regenerated from a seed. What rescues the entry is a
  published spreadsheet of per-perturbation scores, which was not the artifact the
  checker named; aggregating it recovered both baselines.
- **EARTH-07** — the published fold assignments are likewise not shipped; a script
  regenerates them from a seed. Two runners get the same folds only if seed *and*
  library version agree, and the entry pins neither.

- **CELL-13** — the hit count is scored "against the competition's released
  sequence-outcome table". No source gives a URL, DOI or accession for that table. A
  reader with unrestricted network access must still go and find it.
- **MATTER-11** — no URL, DOI, hash, atom count or filename anywhere for the C2C2PD
  geometry the energy is computed on. All four sources are preprints reporting energies.
- **MIND-10** — no competition identifier or URL for the scoring service the checker
  depends on, so whether it still accepts submissions cannot be established.
- **SOCIETY-01** — does not pin the nine data series it uses, so two re-runners could
  pick different series for the same currency.
- **BODY-09** — the four database versions the question names appear nowhere in the
  pipeline the checker points to; the pipeline does not enforce them. Two credentialed
  parties running identical scripts would work on different cohorts.

## C. The verdict turns on a choice the entry never makes

- **PAST-07** — the model emits a 160-bin year distribution, not a year, and the entry
  does not pin the point estimate. On the one inscription scored here, argmax and
  expectation differ by 10 years, against a threshold of 13. Two honest claimants can
  get opposite verdicts from the same output. This is the failure the standard predicted
  would need a sixth condition.
- **MIND-13** — the pinned toolbox fixes the agreement formula but not the aggregation,
  so running it does not reproduce the entry's own 0.43 bar. Pooling trials per
  experiment and averaging over the 17 gives 0.5176 here; the entry's audit cites 0.39
  and 0.32 elsewhere. A reviewer must be told which subset and aggregation gives 0.43.

## C2. The data contains the answers, and the checker cannot tell

- **PAST-09** — the task's test files emit one row per cognate set per language, masking a
  different language each time and printing all the others, so the row that withholds a
  form sits beside a row that prints it. All 92 cognate sets of the dataset checked appear
  in all eight rows; a system reading sibling rows scores a perfect zero. The entry's rule
  against using the withheld forms therefore carries the whole question, and the pinned
  scoring package cannot check it: it consumes a finished predictions file and has no
  notion of what produced it. A checker must read the claimant's code. An entry whose score
  a program computes can still need a person to return the verdict.

## D. The deciding party is a person, in an entry labelled for a program

Eleven of the 52 compute-ready checkers name a human party. In these the human decides:

- **CODE-01, CODE-02, CODE-03** (`checker: P`) — "two members of the review committee
  must approve", plus a reader's judgement on an added condition.
- **CODE-08** (`checker: P`) — "the prize committee decides whether an entry kept the
  limits and is a record". A third party can establish a size and a byte-identical
  restore; "is a record" is defined against the committee's own confirmed history.
- **LAW-06, LAW-07, LAW-13** (`checker: T`) — a reader with legal training opening the
  cited units. LAW-07's completeness criterion needs two independent teams publishing a
  reconciliation, which one party cannot exercise at all.
- **PAST-01** (`checker: T`) — a human decides.

The label set allows `T` for a public text, so these are not mislabelled against the
standard's own definitions. What is wrong is the summary built on top of them: the list
says 52 entries are "ready for computation today", counting `P`, `T` and `S`. For these
eight, computation does not decide.

## E. The citation does not resolve, because the repository moved under it

- **CODE-12** — two of five sources cited `(seen: page)`, "branch main, read
  2026-12-17", return 404 today. The content moved in a "docs-remake" commit dated **one
  day after the entry's read date**: `arc-prize-2026.mdx` now sits at
  `tools/ARC-AGI-3-Kaggle-Starter/`, and `methodology.mdx` became `theory/scoring.mdx`
  and `community/changelog.mdx`.

  So the `(seen: page)` tag was truthful when it was written, and the citation rotted
  within a day. The defect is not dishonesty; it is citing a branch rather than a commit.
  Eight days was enough. Every one of the 79 raw.githubusercontent citations in the list
  names a branch, so every one of them is exposed to this.

## E2. The repository moved in another way

- **MIND-01** — the pinned repository was renamed from `Creamer_LDS_2024` to
  `Creamer_LDS_2026`. The entry's URL still works, but only through GitHub's redirect.
  A rename that dropped the redirect would break it silently.

## F. Practical traps that are not defects in the entry, but would mislead a re-runner

- **PAST-09** — a non-editable install of the pinned scorer silently mis-resolves its
  data paths and then reports zeros rather than failing. A careless claimant could
  mistake that for a result.
- **MATTER-13** — `matbench 0.6` installs only on Python 3.9 or older; the entry's
  "rescore in minutes" presumes an environment of that era.
- **LAW-10** — the whole checker ran in about a second on the pinned seed, and the
  census shapefile it names is not even needed: the pinned repository already carries the
  population counts and the adjacency. One ambiguity, found independently of the reader
  who objected to this entry in December: the column is named `BVAP` and the repository
  never says whether that is non-Hispanic or any-part Black.
- **CODE-05** — a straight `cargo build` on the shipped layout fails until the
  repository's own `check_build.py` step is applied, which the Checker never mentions.
- **CODE-08** — the entry's own audit records that the rules page defining the
  question's limits was never retrieved.
- **BODY-10** — the data source is the list's single `(seen: memory)` citation, and the
  host gates downloads behind registration.
- **MIND-01** — the entry's cost line says "Minutes". The denominator alone takes 2.8
  seconds per draw across 154 neurons and three models, so about 22 minutes at best, and
  the unmodified script had not finished when a 40-minute cap stopped it. The script
  also only draws figures: it prints no number for a scorer to read.

## What reproduced exactly, when the checker was actually run

- **CELL-03** — the pinned filter produced 3,117,292,120 symbols, the count the question
  states, to the byte.
- **PAST-09** — the published surprise-0.10 table reproduced line for line, including
  the 0.2431 the entry's bar sits one step below.
- **PAST-08** — 919 Linear B words and 455 with one or more Greek partners, both exactly
  as the entry quotes.
- **CODE-06** — the 14 unsolved formulas re-derived exactly from the competition's own
  result files, each with the MD5 the entry says fixes it.
- **MATTER-10** — the 76-orbital, 113-electron model parses from the pinned FCIDUMP in
  the exact spin sector the entry names.
- **MIND-09** — the 2025 pipeline is frozen at a commit and its scorer ran.
- **BUILT-02** — the pinned circuit file's SHA-256 matched the entry exactly; ABC built
  from source in about fifteen minutes; mapping gave 1464 six-input tables and the
  equivalence check returned "Networks are equivalent" in 9.26 seconds. The whole
  checker, end to end, in minutes, as the entry claims.
- **EARTH-07** — the basin list is exactly the 531 the entry states, and the median step
  gave 0.6931 for the published model, matching the roughly 0.69 the entry quotes.
- **CODE-03** — the two tables hold exactly 12 and 58 rows, so the entry's "at least 44",
  being 75 per cent of 58, is arithmetically right.
- **CODE-11** — the record history shows record 92 at 0.665, as the entry says.
- **LAW-01** — the *procedure* is sound. On the nearest released version the whole thing
  runs in seconds a household, with only the three inputs the entry allows. Only the
  version pin is broken.
