# order: the decoding order (notes)

Best: `model.py` = 23,857.5 bits (program 2,919 + data 20,938.5), checker-verified.
Sweep by Z then N; liquid drop refit online; ridge regression of decoded neighbours'
residuals on one-hot N, Z and A (Garvey-Kelson structure) in a 5x5 window; spread =
median of past absolute errors with the same rounded log2 leverage.

## 1. Orders compared with one fixed predictor

Research harness (not a submission): liquid drop online + the local regression above
with a Gaussian distance kernel, spread classes = (leverage, A<30). Data bits only;
the order key itself costs 70 to 150 program bits, ignored here.

| Order | Data bits | vs default |
|---|---|---|
| Z then N (isotopic chains); Z then -N is the same | 21,298 | -100 |
| default: A then Z (N then Z: 21,405) | 21,398 | 0 |
| sigma > 100 keV last | 21,426 | +28 |
| A, then distance from the valley | 21,429 | +31 |
| A < 20 last (A < 12 last: 21,462) | 21,547 | +149 |
| sigma > 50 keV last (> 20 keV last: 22,002) | 21,613 | +215 |
| valley of stability first, then outward | 22,146 | +748 |
| even Z first, then odd Z | 22,228 (21,354 with a 7x7 window) | +830 (-44) |
| coarse lattice (Z,N multiples of 4, then 2, then rest) | 22,279 | +881 |
| even-even first, then the rest | 22,358 (21,803 with 9x9) | +960 |
| even A first (checkerboard) | 22,802 (21,756 with 7x7) | +1,404 |
| even N first, then odd N | 22,939 (21,430 with 7x7) | +1,541 |
| most precise first (sigma ascending) | 23,428 | +2,030 |
| reverse table order | 30,244 | +8,846 (smooth fit unstable at the start) |

With the final compact predictor the sweeps rank the same, further apart:
Z,N 20,943; A,Z 21,100; N,Z 21,170; Z,-N 21,235 data bits.

Why interleaved orders do not win. Leave-one-out with every neighbour known gives a
median error of 68 keV; the sweep gives 157 keV. But a multi-pass order pays that back
in its first pass: "even Z first" has 207/176 keV on the first pass and 88/96 keV on
the second, a net change of about zero. This is the chain rule: for a predictor close
to the best one, the sum of log errors does not depend on the order. A sweep needs the
smallest window to be close to best, so it wins when code is charged. Sorting by
precision destroys the neighbourhoods and is the worst choice.

## 2. Predictor work for the winning order (checker totals)

| Idea | Before | After | Verdict |
|---|---|---|---|
| Sweep Z,N + liquid drop + local one-hot ridge + leverage spread | 31,527 | 27,294 | kept |
| No smooth fit until 9 masses are known (3He cost 2,031 bits) | 27,294 | 25,371 | kept |
| Ridge .01 -> .003, mixture 6:3:1 at 1, 2, 6 times the median | 25,371 | 24,899 | kept |
| Feedback of neighbours' past signed errors (corr. 0.3 in harness) | 24,899 | 25,164+ | dropped: -60 data, +280 code |
| Compact rewrite (vector features, errors from zip(known, P)) | 24,899 | 24,776 | kept |
| Drop the distance weights | 24,776 | 24,661 | kept (-230 code, +115 data) |
| Prior pseudo-error instead of a pooled fallback | 24,776 | 24,545 | kept |
| Drop the A<30 flag from the spread class | 24,776 | 24,717 | kept |
| Drop the pairing term of the liquid drop | 24,377 | 24,286 | kept |
| Ridge .02, `9e3`, `P[8:]`, no constant feature | 24,286 | 24,133 | kept |
| Mixture tail at 5 instead of 6 times the median | 24,133 | 24,106 | kept |
| Intercept column scaled by 30 (local mean almost unpenalised) | 24,106 | 23,862 | kept |
| Ridge .02 -> .05 | 23,862 | 23,858 | kept |
| One-hot rows without an intercept column | 24,776 | 25,172 | dropped |
| 7x7 window (+324); no surface term (+2,109) | 24,133 | 24,457; 26,242 | dropped |
| No smooth formula at all (harness) | 21,298 | 22,858 | dropped |
| Other orders on the final model (A,Z; N,Z; Z,-N; sigma>50 last) | 23,862 | 24,088 to 25,480 | dropped |

What failed and why: interleaved and precision-sorted orders (the first pass costs
what the second saves); error feedback and wider windows (code cost above data gain);
"light last" and "noisy last" on the compact model (+1,100 bits: its spread classes
do not know which pass a nuclide belongs to).

## 3. Next steps

1. Spread: about 600 bits separate the present code from a calibrated Gaussian with
   the same errors; use the neighbours' sigma and the local fit residual.
2. A two-pass order only pays if the first pass gets a window scaled to its lattice
   (harness: even Z first with 7x7 is 44 bits better than the best sweep). Retry on
   the integrator's stronger predictor: the second pass works at 88 keV, not 157 keV.
3. Light nuclei: 248 nuclides with A < 40 cost 12.7 bits each (3,100 bits).

## 4. Checker and rules

- `np.ma.core.builtins` is a public path to the real `builtins`; `static_check`
  accepts `np.ma.core.builtins.open` (only the bare name `open` is banned), so a model
  could read the data file. Also `np.ma.core.inspect`. Not used here; needs a ban.
- A min-norm least-squares fit on few masses can throw one prediction far off
  (2,031 bits for 3He); nothing flags it, so watch `rms_keV`.
- Mixture weights are normalised, so small integers are cheapest; `9e3` costs 14
  bits where the integer `6000` costs 33.
