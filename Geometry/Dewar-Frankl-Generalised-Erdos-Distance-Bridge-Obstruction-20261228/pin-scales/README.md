# Pinned distances on sparse grids and products

27 December 2026 · AI-assisted research drafts for external review · [Geometry project](../README.md)

For $P\subset\mathbb R^2$ with $|P|=n$, write $D_x(P)$ for the number of positive distances seen by $x$ into $P$, and $L=\log(2n)$. We seek $\max_{x\in P}D_x(P)\gg n/\sqrt L$, the strong form of [Erdős #604](https://www.erdosproblems.com/604). The papers here give proposed proofs for several classes. **The unrestricted pin bound and the unrestricted graph formula remain open in this work.** No priority or external certification is claimed.

## Growing blocks of prime powers · 27 December 2026

[Arbitrarily correlated blocks](../growing-blocks.md) proposes the sharp hereditary bound with no fiber regularity and no exponent limit. It suffices to have at most $C R^\gamma$ split primes up to each $R$ in each block for fixed $\gamma<1/6$, and the result allows more general tails. Inert primes have no count restriction. The proof uses [three section sizes](../three-sections.md), with a [second proof for fixed block size](../two-powers.md). See [§7](../growing-blocks.md#7-consequences-for-hinges-trees-and-bridges) for the graph consequences and [the replay script](../replay-residue-checks.py) for the finite checks. Unrestricted strong #604 remains open here.

## Further results on dependencies · 27 December 2026

The [paired-prime extension](../all-paired.md) removes the comparison of prime sizes for pairs with both exponents one. [Inert powers](../split-inert-full.md) allows one split prime with arbitrary dependence on odd inert prime powers. [Separated blocks](../hinge-transfer/star/separated-blocks.md) permits many split primes with rapid growth. For one coupled mask see the [larger sieve](../low-patterns.md) and [logarithmic refinement](../log-patterns.md). These Gaussian arguments are independent of Price and Zou.

The [balanced projection argument](../hinge-transfer/star/balanced-masks.md) proposes the sharp order when the second-moment ratio of the correlated estimate is bounded. It invokes the arithmetic compression and polylogarithmic pin inputs specified there. The [integer-residue variant](../hinge-transfer/star/rational-residues.md) treats other cases. [Reproduce the additional checks](../replay-residue-checks.py).

## Main statements to review

We propose the stronger aggregate conclusion
$$
                      \sum_{x\in P} D_x(P)\gg n^2/\sqrt L
$$
in each of the following settings. Constants can depend on the fixed positive densities and parameters. The sets, angles, coefficients, and arithmetic data can vary with $n$.

1. **One structured factor.** Take any real sets $A,Y$ with $|A+A|\le K|A|$ for fixed $K$, and any independent directions $v,w$. Keep any fixed positive fraction of $Av+Yw$. The [proof](horizontal-doubling.md) imposes no hypothesis on $Y$ or on the ratio of the factor sizes. Its main step projects comparisons at the problematic short scales to a system with fewer horizontal coordinates. It uses the earlier [progression proof](../pin-fibers/progression-fibres.md).
2. **Independent local restrictions.** In the coefficient square $0\le a,b<m$ choose a modulus $Q\le m^{1-\epsilon}$ for fixed $\epsilon>0$. For each exact prime power dividing $Q$, allow an arbitrary nonempty set of residue pairs modulo that power. Keep any fixed fraction of the sites satisfying all these conditions and map them to $av+bw$ for arbitrary independent directions. The [square proof](crt-pins.md) treats the Gaussian case. [Lattice masks](lattice-masks.md) gives the varying-field gain with a precision assumption. [Removing the extra index](lattice-precision.md) dispenses with that assumption. If the field discriminant is at least a fixed power of $m$ the proposed bound is linear on average. A polynomially sparse set in the original square can satisfy the hypotheses.
3. **Some dependent restrictions in the Gaussian square.** One may use [blocks with controlled projection fibers](regular-crt.md) or [arbitrary paired restrictions](paired-crt.md) at comparable primes of exponent one. See those notes for the exact admissible block sizes and exponents. For [a single correlated set of residues](correlated.md) with bounded second-moment ratio on projections we get the pinned scale up to a factor $\sqrt{\log\log(3n)}$, and remove that loss with an additive energy saving.

In the independent model, for example, a mask can contain half the residues at each small split prime. At a prime where a rotation changes the order of a displacement by $j$, a change of variables saves $p^{-j}$. At the other primes either the mask is close to a translate of a subgroup or the rotation usually misses a definite share of the allowed outputs. These two estimates make it possible to sum over the rotations even when there are many restrictions.

## Additional results

* [Perpendicular directions](perpendicular.md) is an elementary argument independent of the sieve. It gives linear counts at **every** grid pin for arbitrary subsets in explicit regimes of the metric and density. Its last section gives a congruence bound even for exterior lattice pins. The linear conclusion yields the full $n^{v-1}$ graph power by a spanning tree, without any separate bridgeless result.
* [Intermediate primes](sparse-middle.md) improves the quantitative gain in the earlier [sparse rectangle argument](../pin-fibers/sparse-pins.md). With $N$ sites, $K=N/n$, $T=\log K\to\infty$, $T\le c\sqrt{\log N}$, and additive energy at most $n^3/K^\lambda$ for fixed $\lambda>0$, the proposed bound is $\gg_\lambda n^2\sqrt{T/L}$. The paper also handles smaller savings with a joint covering condition on the small-prime orders.
* [Repeated triangles](triangle-inverse.md) tracks displacement multiplicities on specified families of directed edges. It distinguishes the fixed-density inverse known from the work of Mansfield and Passant from the quantitative argument here. Its growing-loss graph conclusion is conditional on the separate [all-tree argument](../hinge-transfer/star/all-trees.md) and its external preprint inputs.
* [Graph transfer](graphs.md) gives the lower bound $n^{v-1}/L^{k/2}$ up to constants for a fixed connected graph with $v$ vertices and $k$ bridges on the indicated classes. Trees use the pin arguments alone. For graphs with cycles the general transfer uses a separate proposed rooted bridgeless theorem. None of these is a two-sided estimate on each individual point set.

## What to check hardest

The first arithmetic proofs to audit are the realization and mask combination in §§5–7 of the one-factor proof, the local-to-global rotation sum in §§4–6 of the square proof, and the relative walk argument in §2 of the precision extension. The latter uses nine-edge walks to recover nine powers of the sieve density from output constraints. The varying-field arguments use the uniform prime estimate adapted from [Price v1, §23](https://hexagonmath.org/2612.03581v1). The two main structured results do not require a general ordinary-distance theorem or a general polylogarithmic pinned theorem.

The balanced high-energy case of the correlated estimate now has a conditional argument in [balanced projections](../hinge-transfer/star/balanced-masks.md). The direct product proof still does not supply that case. An arbitrary set of allowed residues can have highly unbalanced projections, and passing from a periodic restriction to arbitrary planar points remains open.

## Verification

Run `python3 -B replay.py` here with Python 3.10 or later. The [runner](replay.py) compares all ten diagnostics with the recorded outputs. These finite tests check counting identities, transformations, inequalities and examples. A successful replay cannot certify an asymptotic proof.

| Note | Diagnostic | Recorded result |
|---|---|---|
| [horizontal-doubling](horizontal-doubling.md) | [check_horizontal_doubling.py](check_horizontal_doubling.py) | [Output](horizontal-doubling-results.txt) |
| [triangle-inverse](triangle-inverse.md) | [check_triangle_inverse.py](check_triangle_inverse.py) | [Output](triangle-inverse-results.txt) |
| [sparse-middle](sparse-middle.md) | [check_sparse_middle.py](check_sparse_middle.py) | [Output](sparse-middle-results.txt) |
| [crt-pins](crt-pins.md) | [check_crt_pins.py](check_crt_pins.py) | [Output](crt-pins-results.txt) |
| [regular-crt](regular-crt.md) | [check_regular_crt.py](check_regular_crt.py) | [Output](regular-crt-results.txt) |
| [paired-crt](paired-crt.md) | [check_paired_crt.py](check_paired_crt.py) | [Output](paired-crt-results.txt) |
| [perpendicular](perpendicular.md) | [check_perpendicular.py](check_perpendicular.py) | [Output](perpendicular-results.txt) |
| [lattice-masks](lattice-masks.md) | [check_lattice_masks.py](check_lattice_masks.py) | [Output](lattice-masks-results.txt) |
| [lattice-precision](lattice-precision.md) | [check_lattice_precision.py](check_lattice_precision.py) | [Output](lattice-precision-results.txt) |
| [correlated](correlated.md) | [check_correlated.py](check_correlated.py) | [Output](correlated-results.txt) |
