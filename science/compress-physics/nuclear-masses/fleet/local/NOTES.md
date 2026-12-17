# local: prediction from neighbours already decoded

Best: `fleet/local/model.py`, **20,808.7 bits** (program 2,564 + data 18,244.7;
7.16 data bits per nuclide, median error 77 keV). Baseline `ldm_online`: 31,527.

## What the model does
No mass formula. Nuclide (Z, N) is the integer 999Z+N; a step to a neighbour is one
integer. From 9 backward steps (two listed twice) every product of up to three
operators (1 - shift) is built in one line (232 stencils). Each is a generalised Garvey-Kelson relation:
exact for a local quadratic plus any function constant along one of its steps, so
pairing and shell terms in N, Z, A or N-Z alone cancel. Stencils whose neighbours are
all decoded are averaged with weights 1/MSE^2, MSE being each stencil's own
exponential average of squared error. Spread^2 = (nominal variance of the average +
disagreement between stencils) x recent ratio of realised to nominal error; three
scales (s/2, s, 4s). Missing neighbours just remove stencils; the survivors carry
their own (larger) recorded errors, so the spread widens by itself.

## Ideas tried (total bits; checker runs)
| idea | before | after | verdict |
|---|---|---|---|
| online liquid drop + all 64 mixed differences of 6 steps on its residuals, 1/MSE^2 weights, calibrated spread | 31,527 | 23,600 | kept |
| weight exponent 1 / 3 / 4 instead of 2 | 23,819 | 23,865 / 23,849 / 23,908 | dropped |
| faster forgetting of stencil errors (.98 -> .95) | 23,819 | 23,733 | kept |
| faster forgetting of the calibration, .98 -> .95 | 23,819 | 23,603 | kept |
| the same, .95 -> .9 (on the next base) | 23,819 | 23,733 | kept |
| only products of order <= 3 | 23,819 | 23,738 | kept |
| add disagreement between stencils to the variance | 23,819 | 23,761 | kept (x4, x16: worse) |
| three mixture scales instead of two | 23,819 | 23,748 | kept |
| extra step (-2,-2) | 23,655 | 23,476 | kept (largest single step) |
| extra step (+1,-2) | 23,655 | 23,606 | kept |
| extra steps (-2,+1), (1,-3), (0,-3), (0,-4), each alone | base of the time | +7 to +71 | dropped |
| rewrite 1: error averages as one list, residual dict, stencils by doubling (with both steps and the three scales) | 23,476 | 22,329 | kept (program 5,071 -> 4,020) |
| rewrite 2: integer codes, stencils as pair lists in one comprehension | 22,329 | 21,811 | kept (program 3,523) |
| plane instead of liquid drop as the base | 21,811 | 21,782 | led to next row |
| no base formula at all, raw masses | 21,811 | 21,064 | kept (program 2,515; data +261) |
| step (0,-1) listed twice (linear extrapolation along the chain) | 21,064 | 20,978 | kept |
| greedy search over 26 further steps: (0,-2) twice, (-2,+2) | 20,957 | 20,901 | kept |
| retune rates (1/20, 1/14) and tail scale 4s | 20,901 | 20,809 | kept |
| spread calibrated from error ratios of the 4-8 nearest decoded nuclides | 20,809 | 21,413 | dropped |
| products of order 4 allowed | 20,901 | 21,000 | dropped |
| four or more mixture scales | 20,901 | 20,920 / 21,132 | dropped |

## What failed and why
- Neighbour-based calibration of the spread does save data (about 70 bits) but its
  code costs about 630; the decode-order average is already local enough.
- The liquid-drop base only helped the low-order fallbacks at chain starts: worth
  about 260 data bits against about 1,000 bits of code. `model_ldm.py` (21,811) keeps
  that version so a merged, better smooth formula can be dropped into `f`.
- More steps and higher orders: new stencils are nearly collinear with old ones and
  amplify noise (order 4 sums 15 masses); gains fell below 30 bits per step.
- Errors are set by physics, not weighting. Final model, median error and bits each:
  A>=100: 52 keV, 6.0; A=40-99: 149 keV, 8.8; A=20-39: 394 keV, 10.4; A<20: 960 keV,
  13.3 (the 248 nuclides below A=40 cost about 2,860 bits).

## Most promising next steps
1. Decoding order built for interpolation: inside each isobar go from both ends to
   the middle (or decode poorly measured nuclides first) and add the mirrored steps
   (+1,-1) = -998 and (+1,0) = -999, so precise mid-chain nuclides are bracketed. The
   predictor already skips whatever is not decoded, so only `order` and two integers
   are needed.
2. Use the free uncertainties: add sum(c^2 sigma^2) of a stencil's neighbours to its
   variance, so stencils touching poorly measured nuclides are down-weighted.
3. Merge with a smooth-plus-shell formula and difference its residuals (hook:
   `model_ldm.py`); this should mainly help A < 40 and chain starts.

## Checker remarks
- Mixture weights are renormalised, so integer weights are free of float digits.
- Hole (not used): the attribute blacklist does not stop `numpy.char.overrides.inspect`
  (a non-underscore path to the standard `inspect` module, hence to `os`, `linecache`,
  `builtins.open` and to the caller's frame). A model could read the data file or the
  checker's own variables without tripping any static rule. Suggest running models
  with a numpy proxy that exposes only whitelisted functions.
