# Classification of the symmetric four-collinear anchor ratios

**Theorem (computer-assisted).** A planar set with at least 17 points and at most eight distinct positive distances can contain four collinear points with consecutive gaps proportional to $1:t:1$ only for $t=1$ or $t=2$. Both possibilities occur. Thus no 17-point counterexample to Erdős–Pach #132 can have a symmetric four-point subset on a line. This theorem does not settle the case of a nonsymmetric four-point subset or the full problem.

## Reduction to explicit finite fibers

1. If the entire planar set has any five collinear points, the prior [five-collinear classification](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md) embeds it in the triangular-lattice hexagon of diameter four (with lattice step one). A nonunit primitive lattice direction has length at least √3, as $u^2+uv+v^2$ is 0 or 1 mod 3. Four collinear lattice points would then span at least $3\sqrt{3}>4$. In a unit direction the positive integer gap sizes $m,n,m$ satisfy $2m+n\le 4$, so only $m=1$ with $n=1$ or $n=2$ occurs.
2. The [degree-two projection](symmetric-four-degree2.md) gives algebraic degree at most two. In the explicit affine exception set E, [the rational replay](erdos132-rational-E-review.md) excludes all but 1 and 2, and [the quadratic replay](symmetric-quadratic-affine-E.md) excludes all 212 remaining quadratic embeddings of the 210 factors, after the previous six interval exclusions.
3. Outside E, the [rank-loss reduction](symmetric-four-sum-rank-loss.md) and [nonlifting-circuit enumeration](symmetric-nonlifting-final-25.md) leave precisely the **25 necessary candidates** in [the final index](symmetric-nonlifting-final-25-index.json), six rational and 19 quadratic and all above one. “Necessary” is one-way: the candidate list does not assert any is realized. The same fixed-ratio affine-flat and sign-exact stationary-geometry search as in the quadratic E replay rejects every one of these 25 candidates. For the rational entries, work in the rational subfield of the exact quadratic implementation; scale the anchor gaps to the positive numerator and denominator so no irrational operation is needed for affine coefficients.
4. The realized $t=1$ fiber is the [AP4 classification](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Erdos-132-grid/four-equally-spaced-eight-distance.md). The realized $t=2$ fiber is the [fixed-coordinate classification](symmetric-ratio-two-counts.md). Their 17-point sets have four rare distances, not just the required two. In both cases, the rare squared lengths in lattice normalization are $9,12,13,16$.

## Final exact geometry replay

For the 25 candidates outside E, the direct program visited 368,100 affine flats from 59,240 feasible profiles and geometrically tested the 3,640 critical flats (1,249 rank-deficient). The independent affine traversal initially ignored height tests, giving 468,744 affine flats visited, 66,632 feasible profiles and 4,345 critical flats. The exact signed stationary-distance checks in both traversals found **zero survivors**.

Run these commands from the directory containing the existing E JSON and the final 25-candidate JSON:

    node verify_symmetric_quadratic_E.js --outside symmetric-nonlifting-final-25-index.json 0 4 > out0.jsonl
    # Repeat for shard indices 1, 2, 3 (may run in parallel).
    node verify_symmetric_quadratic_E.js --outside-combine symmetric-nonlifting-final-25-index.json out0.jsonl out1.jsonl out2.jsonl out3.jsonl

The C++20 cross-replay uses signed-overflow traps:

    g++ -O3 -std=c++20 -ftrapv verify_symmetric_quadratic_E_flats.cc -o affine_flats
    node verify_symmetric_quadratic_E.js --outside-list symmetric-nonlifting-final-25-index.json |
      ./affine_flats --explicit |
      node verify_symmetric_quadratic_E.js --outside-geometry symmetric-nonlifting-final-25-index.json

The underlying equations and the completeness arguments for both affine search and radical equality are in the quadratic E note. The final index is input to these fixed-ratio tests; its derivation requires the separate nonlifting-circuit certificate.

## Residual collinearity

If two equal distances among four collinear points share an endpoint, the shared point is the center of a three-term arithmetic progression. If instead the two pairs are disjoint, their endpoint intervals are adjacent, crossing, or nested. Equal adjacent or crossing interval lengths force the two outside consecutive gaps to coincide, while equal nested intervals are impossible. Hence, after the symmetric case, any residual 17-point counterexample with four collinear points and a repeated distance within those four must contain a three-term progression among them. With all six anchor distances distinct this argument says nothing. The arbitrary 17-point problem remains open.