# symmetry: mirror nuclei, pairing, N = Z, light nuclei

Best: `model.py`, **23,826.6 bits** (program 2,969 + data 20,857.6). Baseline `ldm_online` 31,527.3.

What it does: liquid drop refit online with a Wigner feature |N-Z|/A; the residual of each
nuclide is predicted from 11 decoded neighbours (dZ, dN in -2..1, earlier in table order) by a
least-squares fit over the last 80 decoded nuclides, missing neighbours filled with the mean of
the present ones; scale = rms of the last 12 errors in the same class (all-but-one neighbours
present or not); two-Gaussian mixture. Table order, no stored coefficients.

## Ideas tried (total bits; each row measured with the checker)

| Idea | Before | After | Verdict |
|---|---|---|---|
| Neighbour regression on liquid-drop residuals (window 400) | 31,527 | 25,311 | kept |
| Mirror = liquid drop + residual of mirror, nothing else | 25,311 | 25,743 | dropped |
| Mirror via own online fit of displacement, D/(Z-N) = c0 + c1 A^(2/3), last 16 pairs (`model_mirrorfit.py`) | 25,311 | 25,930 | dropped: data -261, program +879 |
| Code compaction: 30 identifiers (5 bits each), from-imports, `@`, no `rcond`, short argument names | program 3,618 | program 3,004 | kept (-614) |
| Wigner term abs(N-Z)/A (extra binding at N = Z) | 24,687 | 24,416 | kept (-270: data -335, program +65) |
| Scale window 60 -> 30 -> 20 errors | 24,544 | 24,416, 24,385 | kept |
| Regression window 400 -> 200 -> 100 -> 80 | 24,385 | 24,085, 23,960, 23,950 | kept (60: 24,006) |
| Scale window 12 and class threshold 8 -> 9 neighbours | 23,950 | 23,917 | kept |
| Tidy: drop unused scale list, one unpack of the stored state | 23,917 | 23,827 | kept (program -90) |
| Single update block (fit one nuclide stale) | 23,827 | 23,884 | dropped: data +72 |
| Mirror, compact: weighted difference rows f(Z,N)-f(N,Z) -> M(Z,N)-M(N,Z) in the liquid-drop fit, then mu = fit + residual of mirror (`model_mirror.py`, weight 3) | 23,917 | 24,033 | dropped: data -327, program +443 |
| same, weight 10 / weight 1 / no separate scale class | 23,917 | 24,062 / 24,256 / 24,074 | dropped |
| Mirror rows in the fit only, no mirror prediction | 24,544 | 24,703 | dropped |
| Z%2 feature (parity stagger of displacement energies) | 24,105 | 24,144 | dropped |
| Scale classes from sigma instead of neighbour count | 24,416 | 25,013-25,026 | dropped |
| Three neighbour-count classes | 24,085 | 24,121 | dropped |
| (-1)^Z, (-1)^N as regression features (local pairing gap learned online) | 23,960 | 23,991 | dropped: data -62, program +93 |
| N = Z indicator (Z==N)/A | 23,960 | 23,965 | dropped: data -45, program +50 |
| Mixtures (.6,.5s)(.4,2s) and (.5,s/3)(.4,s)(.1,4s) | 23,950 | 24,042 / 24,177 | dropped |
| Extra stencil point (-2,+2) | 23,950 | 24,120 | dropped |
| Sum-to-one prior row instead of start-up guard; guard 12; guard 60 | 23,917 | 24,013 / 24,051 / 23,924 | dropped |

## What failed and why

- **Mirror symmetry works physically but does not pay for its code.** With the displacement
  fitted online, the 78 proton-rich mirror partners with A >= 20 go from a median error of
  555-790 keV to 80 keV (own fit) or 178 keV (pinned liquid drop), and the 113 partners save
  230-330 data bits. Every formulation found costs 440-880 program bits. The table has only
  113 mirror pairs, and at 5 bits a node that is too few.
- The plain liquid-drop Coulomb term is useless for mirrors: its charge-odd part is set by
  heavy nuclei and misses mirror differences by 3 MeV (median). It must be pinned by mirror data.
- Displacement residuals stagger by about +-80 keV with the parity of Z of the proton-rich
  partner (T = 1/2 and 3/2; about +-20 keV for T = 1). Real, but 31 bits of code bought nothing.
- Pairing: neighbour stencils cancel a locally constant gap already, so explicit odd-even
  features add little (-62 data bits for 93 program bits).
- Isobaric multiplet quadratic: not tried. Ground states along an isobar are not one multiplet,
  so for this table only the mirror (linear) part applies. Alpha-like chain: not tried
  (41 N = Z nuclides at most; code would cost more than a few bits each could return).
- Light nuclei stay expensive because of tiny uncertainties, not model failure alone: 1H costs
  30.7 bits at 782 keV error; a literal that fixes it costs as much as it saves.
  Final cost: A < 20: 14.5 bits each (1,360 total); N = Z: 15.3 each (629); A >= 60: 7.5 each.

## Next steps

1. Mirror for the integrator: if the merged model already has a residual function and a spare
   regression, the marginal cost falls to about 190 bits for the prediction plus 300 for the
   rows; with an own displacement fit plus the Z-parity term (80 keV or better) it could net
   +100 to +200 bits. Start from `model_mirror.py` (24,032.6; the same tidy-up would take about 65 bits off it).
2. The scale is under-modelled: window and class choices alone moved 600 bits. A scale that
   depends smoothly on A and on the number of present neighbours should buy more than any
   symmetry term.
3. N = Z and A < 20 (2,000 bits together): decode order that reaches N = Z nuclides after both
   neighbours on the same isobar or isotope chain, so they are interpolated, not extrapolated.

## Checker and rules

- **Sandbox hole (not used):** attribute names `builtins`, `os`, `sys`, `open` are not banned,
  and `numpy.ma.core.inspect.builtins.open` is reachable from an allowed import; `static_check`
  accepts it. A model could read the data file. Ban those attribute names, or whitelist.
- Identifier cost is a step function of the number of distinct names: going from 32 to 33
  names adds a bit to every use (about 260 bits here). Argument names of `predict` are free to
  choose because the call is positional.
- `1e2` is cheaper than `100` (16 against 21 bits), `3e4` cheaper than `30000`.
