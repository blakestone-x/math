# Undecidability of finite-metric embeddability into compact three-dimensional CAT(0) spaces

**Status:** Complete analytical proof, independently reconstructed by two reviewers. This is an extension of a recent source theorem, not external peer-review acceptance or a formal-proof claim.

## Results

1. Every finite subset of the *particular* three-dimensional cone constructed by [Lebedeva–Petrunin, arXiv:2612.45714v1](https://arxiv.org/abs/2612.45714v1), Theorem 9.1, admits an isometric realization in a compact geodesic CAT(0) space of Hausdorff dimension at most three.
2. Whether a finite metric space with squared distances in $\{0,1,3,4,12,13,15,16\}$ embeds isometrically into such a compact space is undecidable. The problem remains undecidable with no dimension restriction.
3. There is one fixed compact geodesic CAT(0) host of Hausdorff dimension at most three for which finite-metric isometric embeddability is undecidable for rational squared distances. This version uses the countable scaled alphabet $\bigcup_{i\geq1}4^{-i}D$ and does not assert a computable presentation of the host.

## Proof idea

The original construction encodes an undecidable word problem using a cyclic arrangement of infinitely generated cone blocks. We replace each block by a compact convex radial truncation while retaining the necessary finite pair distances. To prove curvature of the compact quotient, contractible routes lift to finite tree gluings, which are CAT(0). Nontrivially winding triangles admit comparison in a convex Euclidean cone fan of total angle at least $2\pi$. This establishes the required upper curvature bound intrinsically even though the map to the original cone need not be globally isometric.

## Prior work and limits

The word-problem reduction, finite squared-distance alphabet, full polar-block cone, and full-cone curvature proof are all due to Lebedeva and Petrunin, [Theorems 1.1 and 9.1, Section 8](https://arxiv.org/html/2612.45714v1). Standard Reshetnyak gluing and metric cone comparison are also prior. The extension is compactness of the realizations, the finite-subset realization for their particular cone, and the fixed compact rational-alphabet host.

We do **not** claim the general compact-ambient Conjecture 10.3 of the source, the CBB(0) undecidability question, or single-host undecidability over a fixed finite alphabet. For any fixed compact host and fixed finite positive alphabet, there are only finitely many possible finite metric types by the packing bound.

## Files

- `manuscript.tex` — standalone analytical proof.
- `VERIFICATION.md` — precise review and scope summary.

The proof does not rely on numerical experiments.


[Compiled manuscript](manuscript.pdf).