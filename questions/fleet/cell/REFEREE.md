# Referee report: molecules and cells

Thirteen candidates. Ten survive with changes of substance, none as drafted, three rejected.
Web search was rationed in this run: four queries ran for me, the rest were declined. Two
routes to primary sources worked, so the entries resting on GitHub or arXiv (CELL-03,
CELL-04, CELL-05, CELL-13) were checked against the files themselves, and the entries
resting on journal papers carry the writer's `(seen: search)` tags with my doubts recorded
for the auditor in `referee.jsonl`.

| Entry | Verdict | Reason | Answer risk |
|---|---|---|---|
| CELL-01 syn3A unassigned essential genes | revise | — | low |
| CELL-02 blind knockout growth of syn3A | revise | — | low |
| CELL-03 human genome under 538,155,679 bytes | revise | — | medium |
| CELL-04 ProteinGym zero-shot record | revise | — | high |
| CELL-05 unseen gene perturbations | revise | — | medium |
| CELL-06 cell-free protein self-supply | revise | — | low |
| CELL-07 an RNA that multiplies itself | revise | — | medium |
| CELL-08 designed enzyme at natural rates | reject | ambiguous | — |
| CELL-09 template-free RNA active site | reject | ambiguous | — |
| CELL-10 both RNA states predicted blind | revise | — | medium |
| CELL-11 y-ome of E. coli K-12 | reject | ambiguous | — |
| CELL-12 growth of the 57-codon E. coli | revise | — | medium |
| CELL-13 picking the Bits to Binders hits | revise | — | low |

## Rejections

**CELL-08.** Two terms carry the entry and neither is defined. "A reaction for which no
natural enzyme is known" is tested by "a search showing no natural enzyme for it": no
database, no date, no criterion. "At most two rounds of laboratory evolution" does not say
what a round is, so one cycle screening 10^8 variants passes as easily as one screening 96.
Repairing both needs a named enzyme database and a cap on variants screened, which I could
not source in this run.

**CELL-09.** The deciding half of the test, "placing the active-site and ligand contacts
correctly", has no contact distance, no fraction of native contacts and no score, and the
checker then defers to "the structure provider or a blind assessment", that is to a
judgement. The 10 Angstrom bound is sound; everything that settles a borderline claim is
not. The CASP16 contact measure would fix it, and could not be opened here.

**CELL-11.** Its evidence bar, "a direct experiment on the gene product or on a strain
altered at that gene", is met by any pooled fitness screen that gives a deletion strain a
condition-specific phenotype, so readers differ on whether one screen closes dozens of
entries. The membership list is named but pinned to no table or version, and the entry's
own Known shows the counts drifting (35%, 95 unannotated, 1403 homology-only). Tags say
checker `L` while the stated checker is a curator reading papers.

## Changes of substance

**CELL-01.** The original asked for "loss of that activity in a strain lacking the gene"
for genes it had just called essential, which cannot be built; now deletion, depletion or
disruption. The headline "62 genes" and "91 of 452" are gone: of the two searches that ran,
one gave 91 of unclear function and one gave 87, while both gave 30 essential unknowns, so
the list is fixed by the 2019 classification instead of by a number. Added the v1.1 census
rules: two methods of different principle, and an empty list is not an answer.

**CELL-02.** Non-viable deletions were to be "scored by a rule stated in the prediction
file", which lets the claimant pick a favourable cap and need not bind the comparator. Now
one cap in minutes, named in the deposited file, applied to both predictors, with the error
stated in minutes.

**CELL-03.** Both sources were opened. The table's numbers hold (538,155,679 bytes at 1.381
bps; 539,129,963 in 641 minutes and 13.7 GB; GeCo3 at 1.425; a 779,323,017-byte baseline).
Run56.sh shows the input is built with `seqtk seq -U | tr -d -c "ACGT"`, so ambiguity codes
are stripped before compression and the original's clause about "lossy handling of
ambiguity codes" was beside the point; the object is now that exact file with `cmp` as the
test. Added what counts in the size, and the fact that the top entry has no replication
script, so the best replicated size is 539,129,963 bytes. The unverifiable "1.47 bits per
base" sentence and its source are dropped.

**CELL-04.** The CSV and README were opened: 97 models, 0.518, 0.507, 217 assays, and the
aggregation that is not an arithmetic mean. The preprint was opened: it reports 0.556, not
the "0.551 and 0.556" the entry claimed. Two changes: the bar moves to 0.556 with an
explicit ruling that a score between 0.518 and 0.556 is not progress, and partial credit no
longer depends on maintainers accepting a leaderboard entry, which was a gate no checker
controls.

**CELL-05.** The code repository was opened; the entry's title for the paper was wrong and
is corrected from it, along with the Zenodo archive. The metric was unnamed and partial
credit was offered for "a different metric with the metric change stated and justified",
which is opinion; the released code now defines the metric and partial credit is only about
how many datasets. The unverifiable model counts and the contested rebuttal preprint are
out of Known.

**CELL-06.** The ten turnovers now carry an origin stated in the text: ten turnovers leave
under 0.005% of the protein supplied at the start, so what is measured is protein the
reaction made. "Translation activity maintained" becomes reporter yield per hour at the end
at or above the start, and partial credit now covers fewer turnovers as well as fewer
proteins.

**CELL-07.** The quarter-length limit on supplied fragments moved into the question, where
"short oligonucleotides" had been left open. "Catalytically active molecules" cannot be
counted, so the yes side now asks for full-length molecules of the sequence plus polymerase
activity per unit of that sequence no lower than the input's. The tenfold bar is given its
origin in the text: more than three doublings, beyond one round of copying what was
supplied.

**CELL-10.** Nothing stopped a target whose two "distinct" states are nearly identical,
where one model scores above 0.75 against both; the two reference states must now differ
from each other below the same 0.75 line. The partial clause that paid for a protein target
is gone, and the checker is relabelled `S`, since a custodian scores against structures it
holds back.

**CELL-12.** The 20% band had no origin. The search that ran shows the Syn57 paper citing
penalties of 73 to 153% for Syn61 delta 3 and 28% for a 2016 recoding effort, so the bound
is now 28%, the smallest of those, measured against the parent in the same experiment; this
also removes the entry's dependence on the absolute 1.14 hours, which I could not confirm.
The published citation (Science 390(6771):eady4368) is added with a source, and partial
credit is pinned to 2xYT.

**CELL-13.** "Trained without any of those outcomes" cannot be checked once the table is
public. It is replaced by a fact anyone can check: the method's code and weights must carry
a public release date earlier than the outcome table's. The Latent-X preprint was opened and
Known corrected to what it says (10 to 64% minibinder hit rates, a hit being measurable
binding).

## Standing doubts for the auditor

- CELL-04 carries the highest risk of being out of date: this leaderboard moved twice in
  2026 already.
- CELL-13 depends on the competition's sequence-outcome table being public. If it is not,
  the entry has no checker and should be rejected as `uncheckable`.
- CELL-12's 4.60 and 1.14 hour figures, CELL-06's tenfold capacity gap, CELL-07's 94.1% and
  0.2%, and CELL-01's source [2] were not opened in this run.

## Repairs after the precision test

Eight of the ten entries passed. Two came back with one disputed case each; both are
repaired in `final.md`, with fresh cases in `cases2.jsonl`.

**CELL-04, case 5** (ceiling determined at 0.681, predictor at 0.679; my key `YES`, both
readers `PARTIAL`). The readers were right and the wording was loose: "a predictor that
reaches it" did not say whether a score just under the ceiling counts, while the partial
clause already covered any score above 0.556, so the case met partial on its face. The end
of the record now reads "a predictor scoring at or above that ceiling", and the partial
clause says outright that "a score above 0.556 but below a determined ceiling stays partial,
however close". The restated case is now `PARTIAL`, and a new case tests equality with the
ceiling, which is `YES`.

**CELL-12, case 1** (descendant at 2.30 hours against a parent at 1.20; my key `PARTIAL`,
both readers `UNCLEAR`). The readers saw only the Question, Counts as an answer and Checker
paragraphs, and the comparator, Syn57's own penalty, was stated only in Known, which they
never see. The bar was also relative to a number the entry never gave. Both figures are now
in the Counts paragraph with their source: Syn57 doubles in 4.60 hours against its parent's
1.14, a 303% increase [1]. The partial band is now an explicit range, under 303% with the
codon check, and it says in words that a strain inside 28% that no second laboratory
repeated is partial, which closes a gap the old wording left between the yes side and
partial credit.

## After the search audit

Ten searches ran, one per surviving entry. Three entries changed; none of the tested
paragraphs (Question, Counts as an answer, Checker) was touched, and no change of substance
in them is needed. The three entries are now in `final.md` beside the two repaired ones.

**CELL-07, a newer result.** The audit found a 2025 Nature Chemistry paper (Attwater and
colleagues, doi:10.1038/s41557-025-01830-y) in which a polymerase ribozyme replicates both
strands of a double-stranded RNA exponentially from trinucleotide substrates, including a
fragment of the ribozyme itself. The copy at discovery.ucl.ac.uk could not be fetched: this
session's network refused the host, so the paper is cited `(seen: search)` and the text says
"reported". It is now the first sentence of Known and the nearest result in Status, so Known
no longer implies that nothing approaches net multiplication. It does not meet the yes side:
trinucleotide substrates are inside the quarter-length limit, but the entry asks for
full-length copies of the whole sequence, with polymerase activity per unit of that sequence
no lower than the input's, and the reported work replicates a fragment of the ribozyme, not
the whole active molecule. The entry stays open.

**CELL-10, a doubt.** Known gains one sentence: a later round has since run, with mean RNA
scores near 0.62 and no two-state RNA target reported, and its official results were not read
in this run. Status repeats that the later round's own results are unread here. No source
line was added, since the project page was not read.

**CELL-01, a doubt.** Status now records that a metabolite damage-and-repair study is
reported to assign activities to some unknown-function genes of this organism, one of them
JCVISYN3A_0400 as 5-formyl-THF cyclo-ligase, and that the paper, its date and whether those
genes sit on the 2019 list are unconfirmed here. The question is unchanged. To stay inside
the word limit, the earlier note about a 2021 division paper counting 149 essential genes of
unknown or generic function was dropped from Status.

Note on the folder: `cases.jsonl` and `cases2.jsonl` were taken out of this folder after
their reader rounds, not by me, so the five cases for each of CELL-01, CELL-07 and CELL-10
remain as filed in round two.
