# The bit ledger: what each idea is worth

Every number below is the output of `cd nuclear-masses && python3 checker/check.py FILE`
(rules v2, Python 3.13, numpy 2.5.3). An ablation is one exact text edit of the base
file, given in the table; nothing else is changed and nothing is retuned.

- **saved** = data bits of the ablated file minus data bits of the base file.
- **program** = program bits of the base file minus those of the ablated file
  (negative when the model is shorter *with* the idea than without it).
- **net** = saved minus program. Positive: the idea pays for itself.
- A row marked "(added)" is an idea the base file does not contain; its signs are
  those of adding it. The variants themselves are in `scratch/` (not published); each
  can be rebuilt from the edit shown.

Base files (program / data): `models/ldm_online.py` 2,702 / 29,649.3;
`fleet/macro/model.py` 2,499 / 18,533.8; `fleet/local/model.py` 2,972 / 18,244.7;
`fleet/coder/model.py` 3,664 / 19,908.1 (used only for the two spread ideas that the
leaders do not contain). One bit per nuclide is 2,549 bits; halving every error saves
about that much.

## Part 1. The ledger

| Idea, in plain words | Measured in | Ablation (edit) | Saved | Program | Net |
|---|---|---|---|---|---|
| **Global formula, refitted online** | | | | | |
| Volume term: energy proportional to A | `ldm_online` | columns `Z, N` -> one column `N - Z` | 5,598 | -10 | 5,608 |
| Surface term, A^(2/3) | `ldm_online` | drop the column | 4,775 | 52 | 4,723 |
| Coulomb term, Z(Z-1)/A^(1/3) | `ldm_online` | drop the column | 6,057 | 109 | 5,948 |
| Asymmetry term, (N-Z)^2/A | `ldm_online` | drop the column | 4,414 | 92 | 4,322 |
| Pairing term, +-1/sqrt(A) | `ldm_online` | drop the column | 114 | 135 | **-21** |
| Refit the six coefficients online instead of storing them | `ldm_online` | mean from six 4-digit literals (least squares on the whole table); spread code unchanged | -545 | 660 | **-1,205** |
| Same, against the textbook coefficients of `ldm_static` | `ldm_online` | mean from the textbook literals | 160 | 582 | **-422** |
| Error window: last 200 errors, not the whole history | `ldm_online` | `errs[-200:]` -> `errs[-9999:]` | 352 | -24 | 376 |
| Error window 40 instead of 200 (not in the baseline) | `ldm_online` | `errs[-200:]` -> `errs[-40:]` | 246 | -8 | 254 |
| Mixture tail: 10 % of the weight at 5 s | `ldm_online` | return `mu, s` | -150 | 76 | **-226** |
| Spread proportional to 1/A (added) | `ldm_online` | store A x error, divide the rms by A | 126 | 116 | 10 |
| Decode by Z then N instead of table order (added) | `ldm_online` | add `order` = sort by (Z, N) | -65 | 409 | **-474** |
| **Formula refitted around each target (`macro`)** | | | | | |
| Local reweighting: rows weighted by distance^-3 in (Z, N) | `macro` | unweighted `lstsq(X, y)` | 11,244 | 123 | 11,121 |
| Curvature: Z^2, N^2, ZN (what is left of the bulk terms) | `macro` | drop the three columns | 6,060 | 90 | 5,970 |
| Parity terms: proton, neutron, odd-odd | `macro` | drop the three columns | 7,091 | 134 | 6,957 |
| - proton parity alone | `macro` | drop `Z % 2` | 7,266 | 31 | 7,235 |
| - neutron parity alone | `macro` | drop `N % 2` | 6,862 | 31 | 6,831 |
| - odd-odd alone | `macro` | drop `Z % 2 * (N % 2)` | 2,240 | 72 | 2,168 |
| Wigner term, abs(N-Z)/A | `macro` | drop the column | 217 | 85 | 132 |
| Wigner term in the 9-term fit | `macro/model_local_nokinks.py` | drop the column | 399 | 109 | 290 |
| Magic-number kinks, all five | `macro` | drop both lists | 577 | 269 | 308 |
| - kinks at N = 50, 82, 126 | `macro` | drop the N list | 297 | 141 | 156 |
| - kinks at Z = 50, 82 | `macro` | drop the Z list | 198 | 120 | 78 |
| Spread from true errors on *nearby* nuclides (distance^-5) | `macro` | rms of the last 10 true errors in decode order | 279 | 47 | 232 |
| Spread from *true* (out-of-sample) errors | `macro` | same kernel on the residuals of the fit itself | 460 | 15 | 445 |
| Tail at 3 s (10 %) | `macro` | `[(1, s), (0.003, 3e4)]` | 126 | 55 | 71 |
| Floor: 0.3 % at 30 MeV | `macro` | `[(0.9, s), (0.1, 3 * s)]` | 129 | 39 | 90 |
| Both tails against one Gaussian | `macro` | return `m, s` | 886 | 113 | 773 |
| Anisotropic distance (the `- a * b / 2` term) | `macro` | drop the term | 64 | 61 | 3 |
| Softened kernel (`+ 0.5`) | `macro` | drop the term | 32 | 24 | 8 |
| Decode by Z then N (added) | `macro` | add `order` | -69 | 406 | **-475** |
| **Stencils, no formula (`local`)** | | | | | |
| Order one: copy a decoded neighbour | `local` | leave these 11 stencils out of the average | 1,208 | -56 | 1,264 |
| Order two: plane through three neighbours | `local` | cap `len(t) < 2` -> `len(t) < 3` | 7,473 | 0 | 7,473 |
| Order three: eight-point relations (Garvey-Kelson type) | `local` | cap `len(t) < 5` -> `len(t) < 3` | 2,648 | 2 | 2,646 |
| Order four (not in the model) | `local` | cap `len(t) < 9` | -95 | 2 | **-97** |
| Weights 1/MSE^2, against equal weights | `local` | `c = 1` | 2,732,861 | 47 | see note 3 |
| Weights 1/MSE^2, against 1/MSE (inverse variance) | `local` | exponents -1 and `s ** -1` | 90 | 7 | 83 |
| Steps of two (they skip the odd-even staggering) | `local` | steps `1, 999, 998, 1000, -997, 1` | 2,011 | 109 | 1,902 |
| Doubled steps (straight extrapolation along a chain) | `local` | drop the second `1` and `2` | 148 | 20 | 128 |
| Disagreement between stencils added to the variance | `local` | `w = s ** -.5` | 302 | 80 | 222 |
| Online recalibration of the spread (realised / nominal) | `local` | `s = w ** .5` | 60 | 90 | **-30** |
| Three scales (s/2, s, 4s) against one Gaussian | `local` | return `e, s` | 703 | 119 | 584 |
| Three scales against two | `local` | `[(9, s), (1, 4 * s)]` | 103 | 47 | 56 |
| Decode by Z then N (added) | `local` | add `order` | -77 | 308 | **-385** |
| **Spread ideas of `coder`** | | | | | |
| Spread proportional to 1/A | `coder` | `code(mu, 1, c)`, pseudo-sample 1e7 | 2,611 | 23 | 2,588 |
| One spread per context (which stencils were available) | `coder` | one context for all | 1,735 | 3 | 1,732 |
| Two scales against one Gaussian | `coder` | return `mu, s` | 167 | 92 | 75 |
| **Spelling (no physics)** | | | | | |
| Long spelling: `import numpy`, `sigma`, `known`, `list(...)` | `macro` | `from numpy import array`, `from numpy.linalg import lstsq`, arguments `s`, `K`, `[*K.values()]` | 0.0 | 222 | **-222** |

Notes.

1. *Volume.* In a mass-excess fit the columns Z and N carry the nucleon masses and the
   volume energy together; the ablation removes the part linear in A.
2. *Stencil orders* are cumulative: copies only cost 28,365.6 data bits, copies and
   planes 20,892.2, all three orders 18,244.7. Taking one family out of the full
   average costs 1,208 (order one) or 190 (order two); the test that does so costs 56.
3. *Equal weights* average in the trivial estimate "mass excess = 0", which is why the
   figure is absurd. The honest reading is the line below it: squaring the inverse
   variance is worth 83 bits over textbook inverse-variance weights. Exponents 1.5, 3
   and 4 give -17, +121 and +266 data bits against 2.
4. *Length of the error window.* Data bits against window length, same mean throughout:

   | Model | 5 | 10 | 20 | 40 | 80 | 160-200 | all |
   |---|---|---|---|---|---|---|---|
   | `ldm_online`, last n errors | | 29,497 | 29,407 | 29,404 | 29,468 | 29,649 | 30,001 |
   | `macro` mean, last n true errors | | 18,813 | 18,821 | 18,933 | 19,171 | 19,762 | 23,989 |
   | `local`, forgetting time (both rates scaled) | 18,591 | 18,357 | **18,245** | 18,210 | 18,281 | 18,607 | |

   The optimum is 20 to 40 nuclides everywhere; a window of 40 would give `local` 35
   more bits. `macro`'s kernel exponent plays the same role: -1.5, -2, -2.5, -3.5 give
   18,736, 18,535, 18,534, 18,634.
5. *Single steps of `local`* (data bits lost when one step is removed, for 9 to 37
   program bits): (-1,0) 654; (-2,-2) 326; (-2,0) 207; (-1,-1) 130; one copy of (0,-1)
   120; (-1,+1) 119; (+1,-2) 74; (-2,+2) 67; one copy of (0,-2) 41. Every step pays.
6. *1/A in `coder`.* The pseudo-sample of 1e9 is in units of (A x keV)^2; without the
   factor A it was rescaled (1e5, 1e6, 1e7 tried; best shown). Left at 1e9 the
   ablation loses 5,293 bits, most of it an artefact. Without contexts 1/A saves 2,147.

### What the ledger says

- **Where the mean comes from** is worth 5,000 to 11,000 bits per idea for 50 to 130
  program bits each: local reweighting, parity, curvature, and each bulk term of the
  global formula. These return 50 to 230 data bits per program bit.
- **Shell and symmetry refinements** (Wigner, kinks) return 2 to 4 data bits per
  program bit. They pay, but they are within a small factor of break-even.
- **The error bar**: 1/A scaling (2,600 for 23 bits) and one spread per context
  (1,735 for 3 bits) are the best bargains in the table per program bit; a short
  window and nearby true errors add 250 to 450 each. Heavy tails are worth 170 to 900
  bits on a neighbour model and *lose* 150 on the 3-MeV global formula, whose errors
  have no tail.
- **Costs more than it saves**: online refitting of a *global* formula (-1,205: six
  stored numbers are cheaper than a least-squares solver and fit better than a fit that
  has seen only lighter nuclei); the Z-then-N sweep on all three models (-385 to -475,
  and it loses data bits too); the 5 s tail of the baseline (-226); order-four
  stencils (-97); `local`'s online recalibration (-30); pairing in the global formula
  (-21, although the same physics is worth 7,000 bits once the fit is local).
- **Spelling**: 222 bits of `macro` (9 %) buy no data; see `model_p2000.py`.

### Round-one claims checked

| Claim (source) | Claimed | Measured here | Verdict |
|---|---|---|---|
| Z-then-N sweep beats table order (`ROUND2.md`, `order`) | 100 to 157 | -65, -69, -77 data bits on `ldm_online`, `macro`, `local`, before 308 to 409 program bits | **does not reproduce** on these models |
| Spread proportional to 1/A (`coder`) | 3,948 for 21 bits | 2,147 without contexts, 2,611 with (5,293 if the prior is not rescaled) | **does not reproduce**: about two thirds |
| Spread from nearby true errors (`macro`, row 13) | 1,201 | 279 against a 10-error window, 460 against in-sample residuals, 1,229 against a 200-error window | **reproduces only against a long window** |
| Anisotropic kernel (`macro`, row 17) | 108 | 64 data, net 3 | **no longer pays** under v2 |
| "Literal coefficients never beat online refitting" (`macro`) | | for the global formula literals win by 1,205 | **reversed** outside the local fit |
| Online recalibration of the spread (`local`) | kept (retuning its rate saved 216 at the time) | 60 data for 90 program | **no longer pays** |
| Wigner term (`macro`) | 155 / 295 | 217 / 399 | reproduces, larger |
| Parity terms: Z, N, odd-odd (`macro`) | 7,062 / 7,345 / 1,797 | 7,266 / 6,862 / 2,240 | reproduces |
| Kinks (`macro`, row 18) | net 55 | 577 data, net 308 | reproduces, larger |
| Removing the floor (`macro`, row 19) | +223 | +129 | reproduces, smaller |
| Window 200 -> 40 in a global fit (`macro`, row 2) | 159 | 246 | reproduces |
| Order four hurts (`local`) | +99 | +95 | reproduces |
| Doubled step (0,-1) (`local`) | 86 | 120 | reproduces |
| Exponent 1, 3, 4 against 2 (`local`) | +46 / +30 / +89 | +90 / +121 / +266 | reproduces in sign |
| Disagreement term (`local`) | 58 | 302 | reproduces, larger |
| Three scales against two (`local`) | 71 | 103 | reproduces |
| One spread per context (`coder`) | 1,776 | 1,735 | reproduces |
| Two scales against one (`coder`) | 187 for 92 | 167 for 92 | reproduces |
| Short windows beat long (`ROUND2.md`) | 10 to 80 | optimum 20 to 40 | reproduces |

Not retested: mirror nuclei, bulk terms inside the local fit, interleaved orders.

## Part 2. The front: best total against program size

| Program bits | Total | Data | Median error (keV) | File | What it is |
|---|---|---|---|---|---|
| 248 | 40,985.0 | 40,737.0 | 71,479 | `models/uniform.py` | one wide Gaussian |
| **471** | **24,465.5** | 23,994.5 | 289 | `fleet/ledger/model_p0500.py` | plane through three decoded neighbours, minus 300 keV; spread 40 MeV/A |
| **964** | **23,505.2** | 22,541.2 | 141 | `fleet/ledger/model_p1000.py` | six-point relation, else plane, else wide; two scales proportional to 1/A |
| 1,059 | 32,560.0 | 31,501.0 | 1,735 | `models/ldm_static.py` | textbook liquid drop, fixed spread |
| **1,421** | **21,522.2** | 20,101.2 | 119 | `fleet/ledger/model_p1500.py` | local fit of curvature and parity; fixed spread proportional to 1/A |
| 1,888 | 20,197.3 | 18,309.3 | 87 | `fleet/fuse/model.py` (round two, as scored at the end of this budget) | the local fit of `macro`, retuned and respelled; no stencils |
| **2,000** | **20,740.4** | 18,740.4 | 97 | `fleet/ledger/model_p2000.py` | `macro` without Z kinks, anisotropy and softening, respelled |
| 2,480 | 20,864.2 | 18,384.2 | 77 | `fleet/mix/model.py` (round two, same remark) | median of stencil estimates, spread from nearby errors |
| 2,499 | 21,032.8 | 18,533.8 | 94 | `fleet/macro/model.py` | round-one leader |
| 2,663 | 21,135.8 | 18,472.8 | 94 | `fleet/krige/model.py` (round two, same remark) | Gaussian process |
| 2,972 | 21,216.7 | 18,244.7 | 77 | `fleet/local/model.py` | stencils of order up to three |

Budget -> best total found here: **500 -> 24,466; 1,000 -> 23,505; 1,500 -> 21,522;
2,000 -> 20,740** (the `fuse` entry, 1,888 bits, reaches 20,197 and holds the 2,000
point of the whole fleet). Each of the four files was scored twice with different
string-hash seeds and gave the same total.

How many bits of theory buy how many bits of data, along the front:

| Step | Program bits added | Data bits saved | Rate |
|---|---|---|---|
| nothing -> plane through three neighbours | 223 | 16,743 | 75 |
| -> six-point relation, 1/A tails | 493 | 1,453 | 2.9 |
| -> local fit with parity and curvature | 457 | 2,440 | 5.3 |
| -> Wigner, N kinks, spread from nearby errors | 579 | 1,361 | 2.4 |
| -> Z kinks, anisotropy, softening (2,205 bits, 18,533.7 data) | 205 | 207 | 1.0 |

The first 223 bits of "theory" are not a formula at all: the statement that the mass
surface is locally a plane plus f(Z) + g(N). After 2,000 bits the rate reaches one
data bit per program bit; the round-one leaders sit on that flat part. A textbook
liquid drop is far off the front: at 1,059 bits it is 9,000 bits behind a 964-bit
model that knows no coefficient.

How the front was searched (about 60 candidates, all scored by the checker): fixed
stencils with nested fallbacks (plane; longitudinal and transverse six-point
relations; planes tilted along the proton-rich and neutron-rich edges), with constants
tuned offline on the table and charged as literals; the local fit with a fixed 1/A
spread; `macro` with ideas removed in order of the ledger. Not searched: a shortened
`local` (its machinery costs about 2,700 bits before any step is added), and anything
online below 1,400 bits. The numbers are upper bounds on the true front.
