# shell: notes

Best: `model.py` = 23,643.1 bits (program 3,362 + data 20,281.1), table order.
Also kept: `model_fit_shell.py` = 28,659.0 (program 3,127 + data 25,532.0), the pure
formula with shell terms and no neighbour information.

Notation: u, v = valence protons above / holes below the nearest closed shells; w, x the
same for neutrons; magic numbers 2 8 20 28 50 82 126 184 for both; p = u*v/(u+v),
q = w*x/(w+x) (a parabola across each major shell); c = A^(1/3); I = |N - Z|.
All coefficients are refit online by least squares; none is stored.

## Ideas tried (total bits from the checker)

| Idea | Before | After | Verdict |
|---|---|---|---|
| Smooth extras I^2/A^(4/3), 1, I, I/A (shell helper already in the file) | 31,527.3 | 31,207.9 | kept (data -1,322) |
| Six shell terms q, p/c, p/c^2, p*q, min(u,v)*min(w,x), u*w | 31,207.9 | 28,659.0 | kept in `model_fit_shell.py` |
| 23 further terms, one at a time (17 shell, 6 smooth) | 28,659.0 | +11 to +139 | dropped, all worse |
| Neighbour stencil on fit residuals (transverse Garvey-Kelson), no shell terms | 31,207.9 | 26,344.1 | superseded |
| Same with the six shell terms | 26,344.1 | 26,035.5 | superseded |
| Fallback stencils (3-point plane, N-1, Z-1), no shell terms | 26,344.1 | 25,961.2 | kept |
| Same with the six shell terms | 25,961.2 | 26,325.8 | dropped |
| Remove the unused shell helper and the I term | 25,961.2 | 25,180.3 | kept |
| Error window 200 -> 10 (50: 24,079; 20: 23,748; 5: 23,681) | 25,180.3 | 23,643.1 | kept |
| q and p/c added back, with their helper code | 23,643.1 | 24,372.6 | dropped (data -72, program +801) |
| Add neighbours' measurement variances to s^2 (best window, 20) | 23,643.1 | 24,948.3 | dropped |
| Four mixture shapes with 2 to 4 components | 23,643.1 | 23,747 to 23,952 | dropped |
| One error pool for all stencils | 23,643.1 | 24,594.3 | dropped |
| N=Z terms, separate proton pairing (4 terms) | 23,643.1 | +57 to +77 | dropped |
| Extra fallbacks (N-2 and Z-2; isobar) | 25,180.3 | +95; +50 | dropped |

## What each shell term buys (pure formula, drop-one, net of that term's own code)

| Term | Net bits | Data bits | Code bits |
|---|---|---|---|
| q (neutron shell parabola) | 1,731 | 1,742 | 11 |
| p/c (proton parabola / A^(1/3)) | 676 | 708 | 32 |
| p/c^2 | 246 | 299 | 53 |
| p*q | 96 | 128 | 32 |
| min(u,v)*min(w,x) | 80 | 166 | 86 |
| u*w (valence protons x valence neutrons) | 79 | 111 | 32 |

Together: data -2,795; code 246 for the six terms plus 758 for the shared helper (magic
list, bracket function, u v w x p q); net of all code about 1,790 bits. With the stencil
in place (window 200) the same terms, added one at a time, change the data bits by:
q -9, p/c -4, p/c^2 -3, p*q +89, min*min +80, u*w +382. Nothing pays for the helper.

## What failed and why

- Shell terms on top of the stencil. The transverse Garvey-Kelson relation is exact for
  any f(N) + g(Z) + h(A), so a shell term in N or Z alone cancels; only mixed terms
  survive, and their globally fitted size does not match the local one.
- A second-stage correction on shell-crossing flags was not built. For A >= 40 the
  stencil error just past a closure has mean +70 keV against a spread of 210 (N = magic+1,
  63 nuclides) and +61 against 247 (Z = magic+1, 86). Estimated worth under 50 bits.
- Neighbour-variance term: the intrinsic variance estimate (mean of error^2 minus
  measurement variance over a short window) goes negative and s collapses to the floor.
- More global terms: the online fit extrapolates in A, and extra terms add variance.

Where the remaining bits are (stencil model, window 200 run): A < 40 costs 13.6 bits per
nuclide (248 nuclides, 3,373 bits), A 40-80 costs 10.2, A >= 160 about 7. Within the
Garvey-Kelson stencil, |N - Z| <= 2 costs 14.3 bits per nuclide (164 nuclides) against
7.8 elsewhere; N = magic+1 costs 10.6 against 8.2; Z = magic+1 or +2, 9.6 against 8.2.

## Next steps

1. Integrator: do not merge global shell terms into a stencil model. Keep them only for
   a pure formula or where no stencil applies (q and p/c do most of the work there).
2. The light N ~ Z nuclides are the largest pocket. Try a stencil that does not cross
   N = Z (mirror nucleus plus Coulomb shift), or a separate error pool for |N - Z| <= 2.
3. Average several independent stencils to cut the 150-200 keV stencil noise; then test
   one odd-even term after a neutron closure (errors +70, -73, +76 keV at magic+1, +2, +3).

## Checker observations

- Identifier spellings are free and can be read at run time: `list(dict(x_7289_8071=0))[0]`
  returns the keyword name as a string, and so does `str(e)` for a caught NameError.
  Probes with 2 and with 10 numbers in one keyword name both cost 341 program bits.
  Not used here. Possible fix: charge each distinct identifier's spelling once.
