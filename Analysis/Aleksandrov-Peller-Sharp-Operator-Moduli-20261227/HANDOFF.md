# Research handoff · 27 December 2026

[Statements, significance and navigation](README.md) · [PDF](paper.pdf) · [Source](paper.tex) · [Independent reports](reviews) · [Earlier program](../Morgenshtern-Candes-Sharp-Positive-Superresolution-20261226/FINDINGS.md)

## Status

The main open question targeted is the sharpness at a prescribed perturbation of the Aleksandrov–Peller logarithm. The manuscript proposes a full proof in Theorem 1. The key short argument for the Lipschitz case is in [tree.tex](tree.tex), independent of the general construction for higher differences. The unitary and normal operator sections can also be read separately. Treat all answers as proposed until specialist review. Consult [the searches and limitations](reviews/ap-priority-cmb.md) before making any priority statement.

## Reconstruction and stress tests

1. Start with binary words of depth n. Set $D_{xx}=\sum x_j32^{-j}$ and take the alternating sum of the prefix projection increments starting with a minus sign. The signed first differing bit gives mass between $1/2$ and 1 in each group in every row. Arbitrary nonnegative weights require summing the error over earlier bits for each later coefficient. Arguing that every single group still has the right sign would be wrong.
2. Solve the commutator equation off the diagonal using $X_{ij}=Y_{ij}/(\lambda_j-\lambda_i)$. The first commutator loses the diagonal and has norm at most two. Division costs at most twice the inverse separation in norm by Cauchy–Schwarz in each row and column. This estimate is essential at a prescribed scale. Taking just a derivative at zero would lose control of the scale.
3. For order p, localize polynomials of degree $p-1$ at nodes. A mixed difference with $p-1$ scalar steps exposes the function values on the tree. Use a finite grid identity to control it by pure differences. Check both [the reduction](higher.tex) and [the independent audit](reviews/ap-higher-audit.md). The factors in that reduction need not be uniform in p.
4. For the half-line endpoint, summing the triangular costs of all row groups loses the required bound. Keep older column groups as rectangles, then use orthogonality of the disjoint rows. For the normal problem take spectral annuli before division by $z-w$. The two proofs in [normal.tex](normal.tex) allow independent checks of the operator estimates. The unbounded case needs a domain argument.
5. For the disk use moving centers and two zero derivative conditions at every level. In the continuous derivative problem the dimension truncation retains the coarsest levels. In Theorem 1 it retains the finest. See [the audit](reviews/ap-analytic-cmb.md) for details.

## Next operations

* Strengthen the [Lean proof](formal/README.md) to a finite orthogonal perturbation theorem. For real matrices take $U=(I+sX)(I-sX)^{-1}$. The exact identity $(I-sX)(UDU^*-D)(I+sX)=2s[X,D]$ avoids differentiating the matrix exponential. The same identity holds for the alternating value matrix. Even the crude estimate $\|X\|\le 2^{n+1}32^n$ suffices for logarithmic order after reducing the depth by a fixed factor. Use the energy identity in Binary.lean and verify the extension to a single Lipschitz rule independently of n.
* Determine sharp finite-size growth in Theorem 5 for orders at least two. First test whether the second divided difference of a scalar function with bounded second derivative has bilinear multiplier norm of order $\log N$ or $(\log N)^2$. On spectra of both signs, try a smoothly truncated version of $x|x|$ with a central spectral block. A lower bound must include a controlled perturbation size.
* For the normal question, check singular-value analogues of the one-input estimate. Identify which losses are forced by weak trace norm endpoints. A family of formally similar full-norm bounds does not by itself imply a weak trace norm estimate.
* Check sources in the remaining original-language literature and recent preprints under the terminology of Schur multipliers, normal intertwining, operator Bernstein inequalities and Dini classes. The extension result may overlap work of Kissin, Shulman and Turowska. Reports in this directory record searches, internal checks and their limits.

Standing instructions in [AGENTS.md](../../AGENTS.md) authorize substantive dated mathematical checkpoints directly on main. Refresh main and preserve concurrent work, never force-push, and verify the remote files. No external correspondence, announcements or journal submissions are authorized.
