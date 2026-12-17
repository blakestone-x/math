# The nuclear mass table in 20,197 bits

Checkpoint of the compress-physics run, 17 December 2026.

**Status.** AI-assisted research draft for independent review. Everything here is
computational evidence under a stated convention. There is no theorem and no external
review. Prior results, this run's measurements and open questions are kept apart.

## 1. Statement

Under [rules v2.1](nuclear-masses/RULES.md), the shortest description found for the 2,549
measured ground-state mass excesses of NUBASE2020 is

**20,197.3 bits = 1,888 bits of program + 18,309.3 bits of data given the program**

(7.18 data bits per nuclide; median error of the predictions 87 keV). The program is
[`fleet/fuse/model.py`](nuclear-masses/fleet/fuse/model.py).

The description is sequential. The masses are decoded one at a time; before each one the
program states a probability distribution for it, using only the masses already decoded,
and pays `-log2` of the probability it gave to the measured value, at the resolution of
that value's own uncertainty. The program's length is charged from its syntax tree. So
every piece of knowledge is paid for exactly once, either as program or as surprise.

For scale, under the same rules:

| Description | Total bits |
|---|---|
| One wide Gaussian for every mass | 40,985 |
| Textbook liquid-drop formula, fixed coefficients | 32,560 |
| The same formula, refitted as masses arrive | 32,351 |
| Round-one leader | 21,033 |
| **Best found** | **20,197** |
| If every prediction were exact | 3,379 |

A model that knew every true mass would still pay about 5,200 bits, because measured
values scatter by their uncertainties. The figure 20,197 is an upper bound on the
description length under this convention. Nothing here shows it is close to the minimum.

## 2. The winning program

```python
from numpy import abs
from numpy.linalg import lstsq
R = []
P = []


def predict(Z, N, s, K):
    global R, P
    x = [Z, N, Z * Z, N * N, Z * N, abs(N - Z), Z % 2, N % 2, Z * N % 2] + [abs(k - j) for k in (Z, N) for j in (50, 82, 126)]
    m = 0
    s = 1e4
    if P[1:]:
        X = abs(R)
        a, b = (X - x).T[:2]
        u = (a * a + b * b - a * b / 2 + 5) ** -2.2
        y = u * [K[k] for k in K]
        m = lstsq(X * u[:, None], y)[0] @ x
        k = y - u * P
        s = (k @ k / (u @ u)) ** .5
    R += [x]
    P += [m]
    return m, [(.9, s), (.1, 3 * s), (.003, 3e4)]
```

In words: around each target nuclide, fit by least squares a surface that is quadratic
in Z and N, with a cusp at N = Z, three odd-even terms, and kinks at 50, 82 and 126.
Nuclides count less the farther they are from the target in the (Z, N) plane. The
error bar is a weighted root mean square of the errors this procedure actually made
on the nuclides nearby (the same weights, squared). No coefficient is stored: the
fifteen numbers of the surface are relearned at every step from the masses already
decoded. The program is 20 lines; its comment, which is free, is not shown.

The physical content it is charged for is short: masses vary smoothly; odd and even
nucleon numbers differ; N = Z is special; 50, 82 and 126 are special.

## 3. What each idea is worth

Measured by removing one idea at a time from a model and scoring again
([full ledger](nuclear-masses/fleet/ledger/LEDGER.md), about 50 rows). Net = data bits saved
minus program bits spent.

| Idea | Net bits |
|---|---|
| Refit the surface around each target instead of once for the whole table | 11,121 |
| Predict from a plane through three decoded neighbours, not from one neighbour | 7,473 |
| Odd-even (pairing) terms, inside a local fit | 6,957 |
| Curvature terms, inside a local fit | 5,970 |
| Coulomb, volume, surface, asymmetry terms of a global formula | 4,300 to 5,900 each |
| Eight-point neighbour relations (Garvey-Kelson type) on top of planes | 2,646 |
| Error bar proportional to 1/A | 2,588 |
| One error bar per context | 1,732 |
| Heavy tails on the error bar | 580 to 770 |
| Kinks at magic numbers | 308 |
| Cusp at N = Z (Wigner term) | 132 to 290 |
| Pairing term in a global formula | -21 |
| Fourth-order neighbour relations | -97 |
| Decoding by Z then N instead of by A | -385 to -475 |
| Refitting a global formula online instead of storing six coefficients | -1,205 |

Three readings.

- **Locality is the big idea, and it is nearly free.** A 471-bit program that only draws
  a plane through three neighbours scores 24,466. The textbook liquid drop, at 1,059
  bits, scores 32,560. Along the front of best total against program size, the first
  223 bits buy 16,700 bits of data; after 2,000 bits of program, one more program bit
  buys about one data bit.
- **What a term is worth depends on what surrounds it.** In a global formula each bulk
  term of the liquid drop is worth 4,300 to 5,900 bits. In a local fit their specific
  forms are worth nothing: a plain quadratic in Z and N does the same job. (Dropping
  any one liquid-drop term from a local fit cost at most 33 bits, and replacing them
  all by the quadratic gained about 350; these two are round-one figures and were not
  re-measured.) Pairing goes the other way: 114 data bits under a formula that misses
  by 3 MeV, 7,000 once the smooth part is predicted to 0.1 MeV.
- **The error bar matters as much as the mean.** Ideas that change only the stated
  uncertainty (scaling it as 1/A, one error bar per context, heavy tails, using the
  errors made nearby) are worth 250 to 2,600 bits each for 3 to 120 bits of code.
  That is more than magic-number kinks and the N = Z cusp together.

## 4. Where the bits go (winning program)

| Group | Nuclides | Bits each | Median error (keV) |
|---|---|---|---|
| A below 16 | 65 | 14.5 | 1,079 |
| A from 16 to 39 | 183 | 10.4 | 417 |
| A from 40 to 99 | 593 | 8.7 | 149 |
| A from 100 to 199 | 1,240 | 6.2 | 66 |
| A of 200 and more | 468 | 5.7 | 63 |
| Z or N magic | 226 | 9.0 | 129 |
| Best-measured fifth (uncertainty up to 1.2 keV) | 479 | 12.4 | 121 |
| Worst-measured fifth (above 24 keV) | 528 | 3.8 | 91 |

The best-measured fifth of the table takes a third of all data bits. On geometric
average the program's effective error bar is 58 times the experimental one. Produced
by `tools/where_bits.py`.

## 5. Error bars, and predictions outside the table

One step ahead the winner's error bars are honest and slightly safe. Its 68, 95 and
99.7% intervals contain 73.7, 97.7 and 100.0% of the 2,549 measured values, alike for
light, medium and heavy nuclei. With few decoded neighbours (212 nuclides) the figures
are 69.8, 92.5 and 99.5%. It predicts slightly too bound: 53.3% of measured values lie
above its median.

Further out it is not reliable, and its error bar does not say so. A hold-out test
peels three layers off the measured table, decodes the remaining 1,399 nuclides and
asks for the removed ones, whose masses are known:

| Steps beyond the decoded region | Nuclides | Median error (keV) | Inside the 68% interval |
|---|---|---|---|
| 1 | 308 | 111 | 78% |
| 2 | 312 | 207 | 59% |
| 3 | 316 | 419 | 40% |

The error doubles with each step while the stated spread grows by about a tenth.

Predictions with error bars for the 1,008 ground states that NUBASE2020 lists as
estimated are in
[`predictions_fuse.csv`](nuclear-masses/fleet/frontier/predictions_fuse.csv). The
evaluators' estimates are not measurements. One step out (388 nuclides) the winner
agrees with them within the combined error bars for all but five. None of the five is
a robust prediction. Two (93Ag, 91Pd, 5.0 and 3.3 MeV less bound) come from the N = Z
cusp having been fitted on one side only. 51Ar and 52Ar (2.4 and 2.3 MeV more bound)
lie where the winner has few neighbours to fit. 104Y (0.53 MeV less bound) is the only
one with full support, and there the stencil model sides with the evaluators.
Details, and the same analysis for two other models:
[report](nuclear-masses/fleet/frontier/REPORT.md).

## 6. What was known, and what this run adds

Known before, and used or rediscovered here:

- Local mass relations predict a mass from its neighbours far better than global
  formulas do (Garvey and Kelson 1966; Garvey et al. 1969). Barea, Frank, Hirsch and
  Van Isacker (2005) compare the two: global models deviate by several hundred keV,
  Garvey-Kelson estimates by 100 to 200 keV, less when many relations are combined.
  The stencil models of this run are online, one-sided versions of that idea, so their
  errors are not directly comparable.
- Machine-learning corrections with error bars on top of a mass model (Shelley and
  Pastore 2021).
- Scoring a model by program length plus the code length of the data (Rissanen 1978),
  and scoring forecasts one step ahead (Dawid 1984).

Measured in this run:

- A description-length score for the mass table, with every idea priced in bits,
  program included. One literature search found no earlier one; that is not evidence
  that none exists.
- The ledger of section 3 and the front of best total against program size.
- Negative results: the dead ends of section 9.

## 7. Verification

- **Two checkers.** A second scorer was written from the rules text alone, without
  reading the first ([report](nuclear-masses/fleet/cleanroom/REPORT.md)). Under v1
  they agreed on nine models: program bits exactly, data bits to 11 decimal places.
  Under v2 they agree on all 33 scored files and on 308 of 311 small test files.
  Under v2.1 they agree on all 33 again (largest difference in data bits 7.3e-12)
  and on 842 of 844 test files; the two exceptions are nondeterministic on purpose.
  The 33-file comparison was repeated at the end with the final version of both
  programs: every printed digit agrees.
- **The second checker caught what two red teams missed.** One of the three
  disagreements was a serious fault of the first checker: a submission could overwrite
  `math.pi` in the module the checker itself computes with, and score minus 1.2
  million bits. No model had done so. Rules v2.1 hand submissions a private copy.
- **Red team, twice.** Round one: nine attacks, none gained bits. It missed a hole
  that four searchers and the second checker's author found independently while doing
  their own work (numpy submodules exposed `open` and `inspect`), and a free channel
  found by a fifth (identifier spellings readable at run time). A third channel, line
  numbers readable through a generator's code object, turned up while v2 was written.
  No model used any of them. Round two, against v2: no working exploit after 112,000
  method calls on everything a submission can reach
  ([report](nuclear-masses/fleet/redteam2/REPORT.md)), and it did not see the `math`
  fault. A walk over every attribute a submission may name, from everything it is
  handed (153,000 objects, six steps deep), reaches no module, file, frame or code
  object. The sandbox is a best effort; the published source of every model is the
  real safeguard.
- **Time limit.** The second checker's report lists the first checker's 600-second
  limit as untested. It was then tested with the limit set to 3 seconds: files that
  loop for ever in `predict`, in `order`, at load, or while catching every exception
  are refused at 3.0 s, and a single call that never yields is ended by the system
  at 13 s.
- **Three versions of the rules, no score moved by a fix.** Every model keeps its data
  bits exactly from v1 to v2 and its whole score from v2 to v2.1.
- **No model depends on its spelling.** Renaming every identifier a model defines
  leaves its data bits unchanged, for all six round-one entries and the baseline.
- **Determinism.** The leaderboard scores each file twice in fresh processes with
  different hash seeds and refuses a file whose totals differ.
- **Data.** The table was rebuilt byte for byte from the NUBASE2020 file in a public
  package, and re-parsed independently (3,558 ground states: 2,549 measured, 1,008
  estimated, and 12C).
- **Claims re-measured.** The ledger re-ran nineteen gains claimed in round-one notes:
  thirteen reproduce, six do not (listed at the end of the ledger). One of the six was
  repeated in the round-two brief: the gain from decoding by Z then N.
- **The winning program was read line by line.** Its only constants are the ones
  visible above.

## 8. Limitations

- **The absolute number is a convention.** It depends on the program-cost rule and on
  the reference machine (Python 3.13, numpy 2.5.3; the winner relies on the
  minimum-norm solution of `lstsq`). The 12,000-bit gap between formulas and neighbour
  models does not depend on it: the resolution cancels in any difference between two
  models, and the neighbour models are also the shorter programs. The few hundred bits
  between the top entries might.
- **The table is an evaluation, not 2,549 independent measurements.** Its values come
  from one least-squares adjustment, many masses are tied to a neighbour by a single
  decay or reaction energy, and the uncertainties are correlated. The score treats
  them as independent. Some of the predictability of a mass from its neighbours is
  therefore a property of how the table was made.
- **One step ahead only.** The score rewards predicting a nuclide next to ones already
  known. Section 5 shows that the winner is not a reliable extrapolator three steps out.
- **Compression is not explanation.** The winner contains no force law. It encodes
  that the mass surface is smooth with four kinds of exception.
- Estimated masses (marked `#`), isomers and 12C are outside the table.
- Internal checks only.

## 9. Dead ends worth remembering

- **Fusing the two leading approaches.** Stencils on the residuals of the local fit,
  or the fit as one more stencil: both need both programs and neither lowers the data
  bits. The stencils cancel exactly what the fit contains.
- **Mixtures of experts with different means.** Allowed by v2 and tested cleanly:
  hedging between two experts beats averaging them by 32 bits, averaging wins by 530
  to 710 with three to eight experts, and a second expert never pays for its code
  (259 data bits for 1,927 of program).
- **One kernel for mean and error bar** (kriging): 61 to 89 data bits for 164 to 230
  of program; 103 bits behind the round-one leader.
- **Decoding orders.** Even-even first, valley first, coarse lattice first, most
  precise first: each loses 750 to 2,000 bits. Interpolation halves the error, but the
  first pass costs more than the later passes save.
- **Shell terms on top of stencils:** 9 bits for 758. **Mirror nuclei:** 327 data
  bits for 443 of program. **Liquid-drop terms inside a local fit:** at most 33 bits
  each (round-one figure).
- Weighting neighbours by measurement precision, cubic terms, a kink at 28, and
  fourth-order stencils all lose.

## 10. Best next question

Does description length rank models, and ideas, the way extrapolation does? The
hold-out test of section 5 was run for the winner and two rivals only. Run it for every
model on the leaderboard and for every ablation in the ledger. If the two rankings
agree, the league measures something about nuclei. If they do not, it measures one-step
interpolation of an evaluated table, and the score needs a term for steps two and
three. The tools exist (`fleet/frontier/make_holdout.py`, `predict_unmeasured.py`).

Second: masses measured since 2020 are a test set nobody tuned on.

## 11. How the run was organised

Two rounds on one machine, about 25 minutes each. Round one: six searchers, each
starting from a different idea, one red team and one clean-room checker. Round two:
three searchers (merge, mixture, kriging), an accountant for the ledger, a second red
team, a predictions agent and the clean-room checker again. The checker was the only
referee; agents wrote only in their own folders; the leaderboard was republished every
few minutes. The rules changed twice on the fleet's own findings (v2 after round one,
v2.1 after round two). Brief for round two: [ROUND2.md](nuclear-masses/fleet/ROUND2.md).

## 12. Reproduce

```
cd science/compress-physics/nuclear-masses
python3 checker/check.py fleet/fuse/model.py     # 20197.3
python3 tools/leaderboard.py                     # every model, twice each
python3 fleet/cleanroom/check2.py fleet/fuse/model.py
python3 tools/sandbox_scan.py
python3 tools/where_bits.py detail.csv           # after check.py ... --detail detail.csv
python3 fleet/frontier/predict_unmeasured.py fleet/fuse/model.py --out pred.csv
```

## 13. Sources

- F.G. Kondev, M. Wang, W.J. Huang, S. Naimi, G. Audi, The NUBASE2020 evaluation of
  nuclear physics properties, Chinese Physics C 45, 030001 (2021).
- W.J. Huang et al., The AME 2020 atomic mass evaluation (I), Chinese Physics C 45,
  030002 (2021); M. Wang et al., (II), Chinese Physics C 45, 030003 (2021).
- G.T. Garvey, I. Kelson, New nuclidic mass relationship, Physical Review Letters 16,
  197 (1966); G.T. Garvey et al., Reviews of Modern Physics 41, S1 (1969).
- J. Barea, A. Frank, J.G. Hirsch, P. Van Isacker, Nuclear masses set bounds on quantum
  chaos, Physical Review Letters 94, 102501 (2005), arXiv:nucl-th/0502038.
- M. Shelley, A. Pastore, A new mass model for nuclear astrophysics: crossing 200 keV
  accuracy, Universe 7, 131 (2021), arXiv:2102.07497.
- J. Rissanen, Modeling by shortest data description, Automatica 14, 465 (1978).
- A.P. Dawid, Statistical theory: the prequential approach, Journal of the Royal
  Statistical Society A 147, 278 (1984).
