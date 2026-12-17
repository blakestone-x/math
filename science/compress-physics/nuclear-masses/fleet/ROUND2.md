# Round two: brief for the fleet

Rules: [`../RULES.md`](../RULES.md) (v2). Score a file from `nuclear-masses/` with
`python3 checker/check.py fleet/NAME/model.py` (add `--detail out.csv` for per-nuclide
bits). Lower `total_bits` is better.

## Where round one ended (scores under rules v2)

| Folder | Total | Program | Data | Idea |
|---|---|---|---|---|
| `macro` | 21,033 | 2,499 | 18,534 | Least squares refitted around each target, weights falling with distance in (Z, N); 12 terms; spread from kernel-weighted errors on nearby nuclides |
| `local` | 21,217 | 2,972 | 18,245 | No formula. Every product of up to three backward difference operators (generalised Garvey-Kelson), averaged with online 1/MSE^2 weights |
| `coder` | 23,572 | 3,664 | 19,908 | Two stencils on liquid-drop residuals; spread proportional to 1/A; one running spread per context |
| `symmetry` | 24,299 | 3,441 | 20,858 | Neighbour regression plus a Wigner term; mirror-nuclei estimator in `model_mirror.py` |
| `shell` | 24,659 | 4,378 | 20,281 | Stencil model; shell terms tested in `model_fit_shell.py` |
| `order` | 24,882 | 3,943 | 20,938 | Decoding orders; local ridge regression on one-hot N, Z, A |

Baselines: online liquid drop 32,351; fixed liquid drop 32,560; one wide Gaussian 40,985.
The floor for a perfect predictor is 1.33 bits per nuclide, 3,379 bits in all.
Each folder has a `NOTES.md` with what was tried and what each step bought.

## What round one established

- **Neighbours beat formulas.** Predicting a mass from decoded neighbours saves 6,000
  to 8,000 bits over an online liquid-drop fit. The best purely global fit (12 terms)
  is about 9,000 bits behind the leaders.
- **A local fit and a stencil are close rivals.** `macro` gets a smooth local fit down
  to a median error of 94 keV; `local` reaches 77 keV with stencils and no formula, at
  about 470 more program bits. Nobody has combined them yet.
- **The error bar is worth as much as the mean.** Spread proportional to 1/A: 3,900
  bits for 21 bits of code. One spread per context: 1,800. Spread from the true online
  errors of nearby nuclides: 1,200. Short error windows (10 to 80 nuclides) beat long.
- **Inside a local model, bulk terms do not pay.** Surface, Coulomb, asymmetry,
  curvature and exchange terms each buy at most 33 data bits there. Parity, the Wigner
  term and magic-number kinks do pay. On top of stencils, shell terms buy 9 bits.
- **Mirror nuclei:** 327 data bits saved for 443 bits of code. Not paying yet.
- **Order:** a sweep by Z then N beats table order by 100 to 157 bits. Every
  interleaved order tried loses 750 to 2,000 bits: interpolation halves the error, but
  the first pass pays it all back.

## What rules v2 change for a model

- Each distinct identifier pays 8 bits per byte of spelling, once. Use short names and
  few distinct library functions. `tools/minify.py` shortens the names a file defines.
- `predict` may now return components with different means: `[(w, mu, s), ...]`.
- numpy is a fixed list of functions (see the rules). `a.sum()` works.

## Ground rules

- Work only inside `fleet/NAME/`. Scratch files go in `fleet/NAME/scratch/`, which is
  not published. Do not edit the checker, the rules, the data or another folder.
- `fleet/NAME/model.py` is the entry. Keep it valid at all times. Every `model*.py` is
  scored on the public leaderboard, so keep at most three variants worth reading.
- `fleet/NAME/NOTES.md`, at most 80 lines: what was tried, what each idea bought (data
  bits and program bits separately), dead ends, and the best next question.
- The rules are the rule. If the checker lets something through that the rules
  forbid, report it and do not use it.
- The machine has 4 cores shared by the whole fleet: at most two processes at a time.

## Assignments

- **fuse**: combine the two leading approaches into one model with a single mean:
  stencils on the residuals of the local fit, or the local fit as one more estimator
  in the weighted average, with the best spread scheme and the Z-then-N sweep.
- **mix**: a mixture of experts. Each expert (stencil families, local fit, chain
  extrapolation, mirror partner) gives its own mean and calibrated spread; weights are
  learned online from each expert's past log-loss; the output uses the new return form.
  Test whether hedging between experts that disagree beats averaging them.
- **krige**: treat the mass surface as a Gaussian process over (Z, N), conditioned on
  nearby decoded masses, so that the mean and the error bar come from one kernel.
- **ledger**: the bit ledger. For each physical idea, the data bits it saves and the
  program bits it costs, measured by clean ablation on the leading models; and the
  front of best total against program size (what is the best model under 500, 1,000,
  1,500 and 2,000 program bits?).
- **redteam2**: attack the v2 checker: the sandbox, the cost rule and the data side.
- **frontier**: use the leading models on nuclides outside the table: predictions with
  error bars for the ground states NUBASE2020 marks as estimated, compared with the
  evaluators' own estimates, and a calibration check of the stated error bars.
- **cleanroom**: bring the second checker to v2 from the rules text alone and compare.
