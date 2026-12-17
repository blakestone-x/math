# mix: mixture of experts
Best: `model.py`, **20,864.2 bits** = 2,480 program + 18,384.2 data (7.21 bits per
nuclide, median error 76.5 keV, table order). Round-one leaders: 21,033 and 21,217.

## The question: location mixture or one averaged mean?
Same experts, two rules. "Mixture": each expert is its own component (own mean, own
online spread, weight from its recent log-loss or from spread^-q). "Average":
precision-weighted single mean, calibrated spread, scale mixture. Data bits:

| Experts | Average | Mixture | Source |
|---|---|---|---|
| local fit + stencil median (2) | 18,157.3 (program 4,463) | **18,124.9** (program 4,407) | checker: `model_avg2.py`, `model_mix2.py` |
| local fit + round-one stencil average (2) | 18,148.2 (18,056.5 with kernel spreads) | **18,041.7** (18,021.2 with 4 scales each; 18,037.0 with kernel spreads) | offline |
| local fit at two kernel widths (2) | 18,643.9 | **18,448.6** (one width alone: 18,533.8) | offline |
| stencil families by order (3) | **18,581.5** | 19,291.6 | offline |
| the same + local fit (4) | **18,281.1** | 18,947.9 | offline |
| 7 stencil families + local fit (8, one scale each) | **18,371.7** | 18,900.9 | offline |
| quartiles of the stencil estimates (3) | **18,613.3** (the median alone) | 18,614.4, program +402 | checker |

The offline harness reproduces the checker's data bits of both round-one leaders exactly.

Answer. Hedging wins only between a few strong experts with different failure modes
(fit against stencils, or two kernel widths of one fit): by 32 bits in the
checker-scored pair, by 20 to 195 bits offline. Among many weak, correlated experts
(stencil families) averaging wins by 530 to 710 bits: their errors are noise to average
out, not regimes to choose between, and the limit of 8 components leaves one scale per
expert. Neither rule pays for a second expert under the v2 cost: the fit as second
expert buys 259 data bits (18,384.2 to 18,124.9) for 1,927 program bits. The best total
is a single-mean model whose combination rule is a plain vote.

## What `model.py` does
Every product of up to three backward difference operators over 11 steps (232 stencils,
built as in `local`) is one expert. Mean: the median of the available experts of the
highest order; no error statistics, no weights. Spread: rms of the model's own past
errors weighted by (squared distance in (Z, N) + 2)^-3. No numpy.

## Steps (checker)
| Step | Program | Data | Total |
|---|---|---|---|
| `local` of round one (1/MSE^2 weights, 232 running error averages) | 2,972 | 18,244.7 | 21,216.7 |
| median of top-order stencils + the kernel spread of `macro` | 2,671 | 18,613.6 | 21,284.6 |
| isotropic kernel | 2,570 | 18,613.3 | 21,183.3 |
| step (-1, 0) listed twice: extrapolation along the isotonic chain | 2,597 | 18,438.4 | 21,035.4 |
| step (+1, -2) removed (greedy search over the step list) | 2,560 | 18,411.5 | 20,971.5 |
| state in a default argument, `P += [m]`, `sum(x, start)` for the empty case | 2,489 | 18,411.5 | 20,900.5 |
| kernel (d2 + 2)^-3 instead of (d2 + .5)^-2.5 | 2,480 | 18,389.6 | 20,869.6 |
| floor scale 3e4 -> 1e4 | 2,480 | 18,384.2 | 20,864.2 |

Biggest gains: the duplicated step (-175 data, +27 program); the isotropic kernel
(-101 program, data unchanged); shorter state handling (-71 program). The median vote
itself trades 369 data bits for 301 program bits; it pays only after the step list is
retuned for it. Net against `local`: -492 program, +139 data.

## Dead ends (change against the model of the time)
- Spread scaled by the disagreement of the stencils (interquartile range times a
  kernel-calibrated ratio): data +752, program +274.
- Location mixture of per-order medians (orders 3, 2, 1): data +35, program +467.
- Sweep by Z then N, with (-1, +2) replacing (+1, -2): data +51, program +250.
- Mean of the two middle values: data -21, program +102. Tails (5, s/2), (4, s),
  (1, 4s): data +142; (.8, s), (.2, 3s): +64; (.1, 4s): +20.
- Products of four operators: data +354. Dropping the duplicated steps 1, 2: +345.
  Extra steps (-1, -2): +183; (-2, +1): +117. Kernel exponent -1.5: +280.
- One raw stencil as mixture partner of the local fit: data -184 (offline), two: -244;
  the stencil machinery costs more than that. Fit, stencil average and their average as
  three components: 18,009.0 offline, 28 bits better than two.

## Checker and rules
- No fault found in the v2 checker during this work.
- The rules say "module-level state is allowed". `model.py` keeps its state in a mutable
  default argument (`P=[]`): charged like any code, 35 bits cheaper than a module-level
  list (2,515 + 18,384.2). The rules should say whether that counts.
- Cost facts: a method name such as `append` pays 48 bits of spelling; the 33rd
  distinct identifier adds a bit to every use (an `order` function cost 250 bits here).

## Best next question
The median is a vote decided by which steps are listed (one duplicate moved 175 bits).
Does a weighted median with a few online weights per step (about 100 program bits)
recover the 139 data bits lost against the 1/MSE^2 average? And what is the cheapest
second expert with a different failure mode (a five-term fit on the 30 nearest
nuclides?), given that for that pair the mixture rule beats averaging?
