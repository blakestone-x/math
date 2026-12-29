# Verification and source record

Both independent nonauthor audits pass exact slack compression, random face expectation, full rank of retained anchors, exposed-vertex persistence under positive RHS perturbation even for degenerate faces, cyclic upper bound theorem and the growth constant. Reproduce exact supplementary checks with:

    node checker.js
    node independent-checker.js

Author enumeration: 288 configurations, 3,024 retained subsets, 10,404 face vertex counts, 635 degenerate-support cases, 1,239 compressed vertices, 100 recurrence and 100 root checks. Independent signed-matrix exact Cramer enumeration: 384 configurations, 4,032 retained faces, 2,316 compressed vertices, 81 degenerate retained faces, 6,413 direct doubled-anchor vertices and 81 growth checks. All executed and passed. The analytic proof is not a finite extrapolation. The five-page PDF was compiled twice and visually inspected.

Current primary source and prior screen refreshed December 29 (rolling September 29–December 29 window): Ivanov 2607.08944v1, Rangineeni aiXiv2612.03684 / DOI10.5281/zenodo.25059255, classical positive bases, Gale theory and McMullen UBT. Existing #73 and prior lower construction credited. Canonical overlap search found earlier Kelvin estimate only in this exact scope; no guarantee of settled priority. No claim of optimality or formal verification.
