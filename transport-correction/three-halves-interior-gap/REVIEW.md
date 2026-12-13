# Review record for the three-halves compact-interior bound

**13 December 2026 · internal independent and hostile review**

The final review package contains three distinct checks:

1. A primary exact rational assembly with 160-digit outward-rounded block
   factorization on all 30 endpoint matrices.
2. A separately written directed interval type and explicit `2 x 2` Schur
   recurrence, together with independent branch, wall, junction and tail
   checks.
3. A hostile analytic reconstruction of the residual identity, projected low
   coefficient, potential-envelope directions, high-tail normalization,
   correction transfer and singular density passage.

Both directed implementations passed all 30 endpoint matrices at 160 digits.
The independent global determinant lower bound exceeds `6.3722e13`; at the
largest endpoint `t=499`, the repaired directed determinant lower bound is
about `5.2898e14`. Exact branch classifications agree on all fifteen cells.

The review corrected two tempting errors. A coarse spatial mesh appeared to
lose positivity near `t=220`; higher-resolution directed calculations showed
that this was complementarity-remainder under-resolution, not a spectral
counterexample. During tail review, subtracting the target `3/2` from the
rank-one boundary matrix was proposed and rejected: the rank-one form is
fixed, while `3/2` enters only through the residual budget.

It also found a genuine reproducibility defect before release: 100-digit
outward arithmetic was insufficient on the final 10,000-cell block recurrence
and produced an interval crossing zero. Raising both directed implementations
to 160 digits restored a strict positive enclosure; the complete 30-endpoint
replay was then repeated at that precision.

The theorem still imports the certified optimizer-shape lemma and universal
Hermite continuum-remainder lemma. The correction endpoint additionally
assumes existence and physical identification of the limiting constant. No
external peer review or proof-assistant verification has occurred.

