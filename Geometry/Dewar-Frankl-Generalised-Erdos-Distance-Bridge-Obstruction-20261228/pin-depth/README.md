# Pinned distances at prime powers and translation overlaps

**27 December 2026 · Research notes for review** · [Project index](../README.md)

For $n$ points, let $D_x$ count positive distances from $x$ to the others and put $L=\log(2n)$. A lower bound of order $n^2/\sqrt L$ for $\sum_x D_x$ guarantees a pin with at least a constant times $n/\sqrt L$ distinct distances. Our estimates require additional hypotheses. Neither unrestricted Erdős #604 nor the full graph formula is proved here.

## What to read

| Note | Main conclusion | Scope |
| --- | --- | --- |
| [Two edges at a prescribed endpoint](rooted-path.md) | Gives the missing logarithmic loss for a bridge incident to a root with no adjacent leaf. With the earlier bounds, this proposes an exhaustive three-case classification for fixed connected graphs. | All budgets in the square model. The full displacement is kept through the first collision count. |
| [Exceptional pins](exceptional-pins.md) | Gives a proposed sharp exponent for the count of pins below a specified radius threshold. At fixed grid density, each bridge at the root contributes $\log 2$ and each other bridge $1/2$ to the leading loss coefficient. | The plane bound has a dense target in a fixed number field. The matching examples and graph expansion are for square grids. |
| [How much can a prescribed root lose?](prescribed-root.md) | Upper and lower bounds of matching order for the log loss on a single edge, bridgeless graphs and several other cases. The location of a marked vertex can change the scale even for a triangle with a leaf. | Worst prescribed root on subsets of a square of side $\lceil\sqrt{n e^T}\rceil$, $1\le T\le\log n$. This differs from choosing a favorable pin in #604. |
| [Typical pins and bridges](typical-pairs.md) | A stronger estimate outside a small exceptional set of pins. Gives matching order of log loss for graphs with bridges when none touches the prescribed root. | Uses prime-power counts and Fourier orthogonality on the square. The two-edge path at an endpoint is treated in the new argument above. |
| [Sharp count for unequal endpoints](unequal-endpoints.md) | A uniform $O(m\log(2m))$ upper bound and matching construction. Rooted bridgeless graphs admit the full power of $n$ at almost every root. | The count holds for a lattice square and arbitrary real endpoints of unequal norm. The graph argument assumes $m\le n^{1-\delta}$ for fixed $\delta>0$. It uses the classical incidence theorem. |
| [An entropy test with no bound on the modulus](block-entropy.md) | A growing gain for pinned distances, and for every bridge in §7, even when every proper subset of the local digits is uniform. The example has matching upper and lower bounds on the log energy deficit. | See (1) for the direct entropy criterion on sparse squares and (8) for a hereditary family. Uses the preceding rooted result for cycles. |
| [Projection sizes](profile-cover.md) | Removes both additional projection-size conditions A and B from the conditional-law argument below. | Retains its marginal condition and the bound on largest atom times largest support. |
| [Joint information at biased prime powers](entropy-depth.md) | Under a small pin sum, almost all points must occupy few joint residue classes at the selected depths. Section 8 gives a stronger pin bound for arbitrarily correlated labels in restricted alphabets. | Gaussian squares of log density loss $T=\log(m^2/n)$ with large $T\le c\sqrt{\log(m^2)}$. Direct argument using earlier sieve and cluster estimates. |
| [Conditional laws with no lower atom bound](one-sided-chain.md) | The sharp order of the pin lower bound for two classes of dependent congruence restrictions. Section 7 exhibits full single-coordinate projections and separates the example from smaller distortion and independent product tests. | Dense subsets of allowed grid sites. See §1 for the transition, coset and marginal hypotheses. Direct argument using earlier sieve and height estimates. |
| [Occasional digit predictions](rare-digits.md) | Even occasional correct guesses of a leading digit can control rotations. Section 6 gives structure in the small pin regime. | Imaginary quadratic boxes with a separate cost bound on all unpredicted primes. The sharp conclusion in §7 is conditional on the one-step and terminal results cited there. |
| [Translation overlaps for three bridges](translation-packets.md) | Converts a family of motions sharing one linear part into many translations, then gives two sufficient tests for the three-bridge law. | The translation calculation in §2 is elementary. The graph consequences depend on the earlier reductions, external preprints and rooted estimates listed in the note. |

Here “direct” means that the argument does not invoke a general distance theorem of Price or Zou. Earlier local estimates, standard theorems and all newly proposed proofs still require scrutiny. An implication that assumes auxiliary results does not certify them.

The separate [single transition condition](../pin-couplings/support.md) pursues the larger family without the marginal hypothesis of the projection argument. It requires its own review.

## Reproduce the checks

Run `python3 -I replay-depth.py` from this directory. It executes the eleven standard-library scripts in separate processes and compares stdout against the recorded files. Each note links to its own script and output. These finite computations check identities, small cases and parameter inequalities. They cannot establish uniform estimates as the point count grows.
