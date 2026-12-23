# Decisions and negative results · 23 December 2026

This continues the [original screen](../2026-12-23/README.md) and the [previous checkpoint](../2026-12-23-frontiers/decisions.md). We selected two questions with specific improvements that a kernel could verify. The coset conjecture had already been reported false by Ke Xiang. We treat that project as a search for a smaller witness. The open graph problem is the optimal asymptotic order. Lewis’s tentative prediction was already contradicted by the prior checkpoint.

## Cosets

**FAILED** A restricted four-layer search for the same pattern gave no admissible profiles. Other tries with exceptional block sizes 2, 3 and 5 reached search limits. An attempted 25-block packing in the order-288 group did not produce a witness. None of those failures excludes general packings. See [the search notes](cosets/search49.md) for the restrictions and how the eight-layer search succeeded.

**LEAN-VERIFIED** [The 49-block packing](cosets/README.md) uses a common sign constraint and two independent binary coordinates. The Python audit reconstructs the group from permutations, reads the printed rows and checks all pairs. Lean checks the certificate independently of Python. The product family uses the same exceptional layer once. The hand explanation and search history are guides to the finite certificate.

**Next check.** Does a group of order 144 admit 23 six-element cosets, a triple and a pair with no intersections? This particular pattern would give 25 cosets and leave one point. Test without prescribing the three reserved positions.

## Circulants

**FAILED** A line with just the centered $q$ parameters need not cover the required two coordinates in a pair of lines. In [small tests](circulants/pilot.txt), even $q=13,p=19$ required extra width. [The pilot](circulants/pilot.py) tests individual slope pairs and the repair on orders 6, 8, 10 and 12. In these tests the exceptional set already fills the base group. They stress the arithmetic only. For the proof we bound the extra width independently of $q$ once the finite group is fixed.

**LEAN-VERIFIED** [The new proof](circulants/proof.md) uses exact coverage at a variable scale, followed by a separate lift preserving space for the involution. A strict gap at a finite seed absorbs the bounded degree overhead. A gap tending to zero along a subsequence would not give the stated converse. The certificate has finite data, with no effective search cutoff established here.

**INFORMAL PROOF** The earlier [approximate-cover argument](../2026-12-23-frontiers/circulants/proof.md) and the [stronger parity argument](../2026-12-23-frontiers/circulants/parity.md) keep their original status. The Lean proof here uses a different route to $65/162$. The stronger $\sqrt2-1$ bound remains outside this verification.

**Next check.** The finite criterion allows a controlled number of missed sums. Try to construct the first approximate cover from the parity argument with an explicit bound on its missed residues, retaining inverse closure through the second lift.

## Repeat search for prior work

We repeated the [previous search](../2026-12-23-frontiers/circulants/prior.md) with combinations of “disjoint left cosets”, “Sun”, “counterexample”, “49”, “288”, “48”, “undirected circulants”, “65/162”, “degree diameter”, “odd degrees”, “two-basis” and “convergence”. Sources included arXiv metadata, DataCite, [MathOverflow](https://mathoverflow.net/questions/316709) and 2026 GitHub submissions including AI-assisted formalizations. Exact parameter searches were repeated after deriving the results.

* [Ke Xiang, 4 December](https://doi.org/10.5281/zenodo.24818450) reports a counterexample with 2,161 cosets. The [abstract](https://api.datacite.org/dois/10.5281/zenodo.24818450) supplied those figures. We did not validate that manuscript. The previous repository example uses 73.
* [Solved Conjectures #51](https://github.com/vincentkoc/solved-conjectures/pull/51) reports a formal diameter-two limit, a supremum over finite symmetric seeds, rectangular lifts, exceptional layers and reserving the involution for parity. [Truth Mines #892](https://github.com/tomato414941/truth-mines/pull/892) reports a common limit for exact and approximate covers at each fixed diameter. These overlap substantially with the general transfer question. We do not claim the convergence result or the general strategy. We read the public descriptions and did not independently replay those projects.
* [Jia and Shen](https://arxiv.org/abs/2612.35261) credit work by Cinna Davis with OpenAI Codex. The delayed coordinates used in the exact cover are adapted from that work. [The construction notes](../2026-12-23-frontiers/circulants/construction.md) explain the changes for inverse closure and the order-130 graph.

We found no additional independent match for these exact numerical results in the records returned. Some searches timed out, OpenAlex rate-limited requests, and indexing of recent results is incomplete. The earlier repository already contains the $65/162$ value. This search cannot establish novelty. Lean verifies the formal claims only.
