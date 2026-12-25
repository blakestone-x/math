# PAST-09 — the bar is cleared, and the checker cannot enforce its own rule

**Claim.** **0.2369** in the ED (NORM) column for the surprise partition at proportion
0.10, as computed by version 1.4 of the task's own `st2022` package, against the 0.2431 the
entry sets as its partial bar.

```
SYSTEM                            ED    ED (NORM)    B-Cubed FS    BLEU
----------------------------  ------  -----------  ------------  ------
Mockingbird-I1                0.9201       0.2431        0.7673  0.6633
ThisRun-CorPaR-LR-ctx         0.8979       0.2369        0.7779  0.6735
ThisRun-CorPaR-LR-ctx-medoid  0.8876       0.2371        0.7785  0.6743
```

It also beats the 2022 winner on plain edit distance, on B-Cubed F-score and on BLEU, and
on eight of the ten datasets individually.

## The baseline reproduced exactly first

Before anything was claimed, the package's own `--compare-systems` was run on the published
submissions and reproduced **every value of the published table to all four printed
decimals**, for all ten systems and all four measures. So the checker is runnable and
reproduces its own published figures without argument. That is what a checker should do.

## What the system is

The shared task's own CorPaR architecture with a better per-column classifier. The attested
forms of a cognate set are multiple-sequence-aligned with the same aligner call the official
baseline makes, and the withheld language's segment is predicted independently per alignment
column, then concatenated with gaps dropped. The classifier is a one-vs-rest L2 logistic
regression per target language over one-hot features. The one real departure from the
baseline: besides the current column's sound in every other language, it sees the
**preceding and following column's sound in every other language**, plus start and end
markers, absolute and relative position, alignment length, and the prosodic class of the
column and its two neighbours.

Trained only on `training-0.10.tsv` for the same dataset, plus the attested cells printed on
the single test row being answered. No pretrained model, no other dataset, no source
wordlist, no solutions file.

Two honesty notes. The first configuration tried, untuned, already scored 0.2374, so the
claim does not rest on tuning. The only swept hyperparameter was the regularisation
constant — 0.2436, 0.2374, **0.2369**, 0.2399 for C in 0.5, 1, 3, 10 — selected against the
official score, which is post-hoc selection in the ordinary shared-task sense. The sweep is
flat: any C in [1, 10] clears the bar.

## The finding that matters more than the score

**The task's own test files contain every answer.** The splitter emits one row per cognate
set per language, masking a different language each time and printing all the others. So in
`bodtkhobwa`, cognate set 1 appears as eight rows:

```
COGID   Duhumbi  Jerigaon  Khispi  Khoina  Khoitam  Rahung  Rupa   Shergaon
1-1     ?        g uː      g a     g uː    g uː     g uː    g uː   g uː
1-2     g a      ?         g a     g uː    g uː     g uː    g uː   g uː
1-3     g a      g uː      ?       g uː    g uː     g uː    g uː   g uː
...
```

Row `1-1` withholds Duhumbi. Row `1-2` prints `Duhumbi = g a`, which is exactly the gold
answer to row `1-1`. All 92 cognate sets in that dataset appear in all eight rows. A system
that reads sibling rows scores a perfect 0.0000.

This was verified directly against the data files, not taken on report.

So the entry's clause "without use of the withheld forms, whether directly or through a
model pretrained on the source wordlists" is carrying the whole question — and **nothing in
`st2022` can check it.** The package consumes a finished predictions file and has no notion
of what produced it. A checker must read the claimant's code.

That makes PAST-09, labelled `checker: P`, a question whose score is computed by a program
but whose **verdict requires a person**. It is a fifth way for an entry to pass all five
original conditions and still not be what its labels say.

Two empirical audits were run against this trap, and are the reason the score above can be
offered at all:

- Re-run on a data directory where the solutions and the source wordlists were **physically
  absent** for three datasets: **byte-identical predictions**.
- Re-run with 36 individual test rows each as a one-row file: all 36 predictions identical
  to the full-file run, so no information crosses rows.

## Other wording problems the run exposed

- **"Normalized edit distance" is not what the package computes.** It aligns prediction and
  gold with a similarity-maximising Needleman–Wunsch, counts differing columns, and divides
  by the alignment length — not by the gold length or the maximum of the two. Pinning the
  version resolves it, but anyone reimplementing Levenshtein over max length gets different
  numbers.
- **The column name differs between code paths of the same package**: `--compare-systems`
  prints `ED (NORM)`, `--compare` prints `ED (Normalized)`, and `--evaluate` gives no macro
  mean at all. Only the first produces the pinned figure.
- **The averaging is three-level and unweighted at every level** — words within a language,
  then languages, then the ten datasets — so a dataset of 80 test items counts as much as one
  with 988. The entry's "averaged as in the official results" is doing real work.
- **A missing prediction scores 1.0 rather than being skipped**, so full coverage is
  mandatory.

## Files

- [predict.py](predict.py) — the system.
- [predictions/](predictions/) — the ten `result-0.10.tsv` files the scorer read.
- [scorer-output-official-table.txt](scorer-output-official-table.txt) — the table as the
  official scorer printed it.
