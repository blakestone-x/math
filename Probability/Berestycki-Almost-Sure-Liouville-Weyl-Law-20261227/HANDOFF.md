# Research handoff · 27 December 2026

The [main paper](paper.pdf) proposes a solution of [Problem 4.5](https://arxiv.org/pdf/2512.02538v1#page=21), with a power saving. [Summary and verification](README.md) · [Sources](sources.tex) · [Independent reviews](reviews).

## Reconstruction and fragile steps

* For the exact covariance field on a centered unit square, split into four squares. If $Y=(2+\gamma^2/2)\log2-\gamma Z$ with $\operatorname{Var} Z=\log2$, then the renewal step has law $4e^{-Y}dP$. The shift is by **minus** $Y$ in the count argument. Its tilted mean is positive only below criticality.
* The source is nonnegative by domain restriction. Its integral uses a trace-class **difference**. Subtracting two infinite traces is invalid. Use the eigenvalue-sum identity in [renewal.tex](renewal.tex), including the kernel case. An integrable forcing alone can have spikes. Average on a short interval on the right and use monotonicity of the count.
* The harmonic part has variance $\log(r_D(x)/r_Q(x))$ at a point of a subdomain. Its squared norm in the Green operator calculation includes a factor $1/\pi$. The [audit](reviews/renewal-audit.md) records the different conventions in older texts. The expected strip mass is controlled by ordinary area for this step.
* For each color, condition on its own weights. Conditioning on all colors could reveal the small fields. Within a square, separate the circle average at radius equal to the side length only after adding the harmonic correction. This gives exact independence in [cells.tex](cells.tex). Bounds on the high probability event are taken back to unrestricted expectations without conditioning on that event.
* For $D$ itself the inner boundary strip may have slowly decaying area. It is the expected Liouville mass that has a power bound by Koebe. For the [spatial law](consequences.tex) first sum the absolute errors over coarse cells and a one-dimensional net of energies. A union bound over all subsets of the grid would not work.

## Further investigations

1. [Theorem 4](rooms.tex) now disproves the proposed Courant and Gaussian estimates in unrestricted bounded simply connected domains. The obstruction leaves a gap between the small positive exponent obtained in the upper bound and the cap $\gamma^2/(4+\gamma^2)$ on any exponent valid for all such domains. Separate the smooth-domain problem. In the rough example the random field is the Dirichlet field on each entire domain and varies as passages open. Check the positive compression estimates in the opening lemma and the passage to the infinite union.
2. For simultaneous finite spectra and mass, use Cameron–Martin shifts to reweight a typical measure. Approximate smooth targets by matching masses on small squares, controlling the logarithmic kernel by a uniform power estimate. Test tiny packets at separated interior points and a diffuse packet near the boundary.
3. In self-similar problems replace the four equal weights by $p_i r_i^{\gamma^2/2}\exp(\gamma Z_i)$ for contraction ratios $r_i$. The predicted coefficient involves the entropy dimension of the initial measure minus $\gamma^2/2$. Establish the mass estimates near touching cells before applying the argument.
4. The paper gives a narrow meromorphic strip past $s=1$. To reach a determinant near zero requires a much more precise remainder. Individually inspect renewal poles and contributions from the boundary before interpreting a second term.
5. Compare future preprints with the [priority search](reviews/priority.md). In particular, distinguish convergence in probability, almost sure convergence of a logarithmic exponent, and almost sure convergence of the unsmoothed normalized count. None of the internal checks is independent human review.

Follow [AGENTS.md](../../AGENTS.md). The standing authorization to publish mathematical checkpoints directly to main carries forward. Refresh main, preserve concurrent work, never force-push, and verify the remote files. No journal submission or external communication is authorized.
