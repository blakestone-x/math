# An eight-coordinate obstruction with singleton shells 32 and 2467

## Statement

On the standard torus $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$, write $e_p(x)=\exp(i p\cdot x)$ and $S_t=\{p\in\mathbb Z^3:|p|^2=t\}$. A field on shell $t$ means $-\Delta U=tU$ componentwise, equivalently Fourier support contained in $S_t$. A singleton has exactly one antipodal frequency pair.

**Theorem.** Five real pointwise orthonormal fields in $\mathbb R^8$ on the respective shells $32,33,441,2466,2467$ cannot have exactly $\{32,2467\}$ as their singleton shells.

This concerns one support pattern. No unrestricted nine-coordinate lower bound, assertion of existence or optimizer reduction is made. The two proofs below separate according to whether the **residual** on shell 2466 has constant norm one. Both allow the other residuals to have variable or vanishing length.

## Reduction to a four-space with one scalar row

A singleton is a circular motion in a fixed real plane, since its two cosine and sine coefficients must be orthonormal. Two different singleton shells have perpendicular planes: the four signed cross sums are distinct, so all pairings of the coefficients vanish. A field on a distinct shell $t$ perpendicular to a singleton $P$ of frequency $p$ projects onto its plane as $u J P$ where $J$ is a quarter-turn and $u$ is a real scalar polynomial. Separating plane components in the Laplace equation gives
$$
                -\Delta u=(t-|p|^2)u,\qquad p\cdot\nabla u=0.
$$
In particular all three remaining fields have zero projection onto the high singleton plane.

Denote the frequency of the shell-32 singleton by $p$. In the fixed real four-space complementary to both singleton planes denote the residuals by $D,A,Q$ on $33,441,2466$ respectively. Denote the three real scalar multipliers of $JP$ by $d,a,c$, respectively. Thus
$$
  (d,D),\quad (a,A),\quad (c,Q)
$$
are pointwise orthonormal in $\mathbb R\oplus\mathbb R^4$. The scalar supports are contained, respectively, in
$$
             H_m=\{l\in S_{m-32}:l\perp p\},
             \qquad m=33,441,2466.
$$
All these fields are finite Fourier sums. After signed permutations take $p=(0,4,4)$ and write $e=(1,0,0)$. Then
$$
 H_{33}=\{\pm e\},\quad
 H_{441}=\{(\pm11,k,-k):k=\pm12\},\quad
 H_{2466}=\{(\pm16,k,-k):k=\pm33\}.
$$
The supports may be smaller, including empty. The only use of the exactly-two condition after this reduction is that when $c=0$ the unit $Q$ is not a singleton, and when $d=0$ the unit $D$ is not a singleton.

## Proof in two independent branches

1. **[Unit branch](unit.md), $c=0$.** An exact support classification on the 720-point shell forces $Q$ to have two pairs or a rectangular box. A long face of a box is incompatible with the low shell 33, including three exceptional face families. With two pairs the orthogonal residuals reduce to complex scalar fields with a common carrier. Their norm and orthogonality identities are incompatible.
2. **[Nonunit branch](nonunit.md), $c\ne0$.** An occupied scalar frequency $h$ forces a nondegenerate pair of high coefficients at $h\pm p$. Their incidence with shell 33 restricts the residual to one or two horizontal carriers, except at low real span, treated separately. In rotating coordinates the first two unit fields use fixed perpendicular planes. The high coefficient at $h$ is nonzero, isotropic and perpendicular to both, impossible in a real line.

The two branches exhaust the scalar row, proving the theorem. $\square$

## Elementary conventions used by both branches

All real fields are complexified with the **bilinear** dot product for Fourier identities. Coefficients at opposite frequencies of a real vector field are conjugate. A scalar star denotes conjugation of values, so it also reverses frequencies. Where a real target plane is identified with $\mathbb C$, the metric is the real part of the Hermitian product. In $\mathbb C^2$ the dagger denotes Hermitian transpose.

* At twice an occupied frequency of a unit pure vector field the bilinear coefficient square is zero by strict convexity. This isotropy also holds when the norm square equals one minus the square of a real scalar on a strictly smaller shell. A nonzero isotropic coefficient spans with its conjugate the complexification of a real two-plane, since its real and imaginary parts have equal positive lengths and are perpendicular.
* A sum of real scalar squares on distinct positive shells cannot equal one: the doubled frequency of any occupied coefficient on the largest occupied shell has exactly one nonzero contribution, and the empty sum is zero.
* The convex hull of the support of a nonzero scalar Laurent polynomial times a nonzero vector Laurent polynomial is the Minkowski sum of the two support hulls. In each direction their extreme face terms multiply without vanishing in at least one component, by the Laurent domain property. In particular the width of $ZZ^*$ is twice that of a nonzero scalar $Z$ in every direction, so a constant-modulus nonzero scalar has only one frequency. These statements also hold on the half-integral frequency lattice by working on a doubled torus.
* A unit real field on one positive shell in a real space of dimension at most three is a singleton. Order its signed support by strictly decreasing generic linear functional, as $x_1,\ldots,x_N$, with $x_N=-x_1$. Inductively, at $x_1+x_j\ne0$ for $1<j<N$, every other decomposition uses only earlier points. Their coefficients are proportional to the first by induction, so the other terms vanish by isotropy. The coefficient at $x_j$ is therefore perpendicular to the first, hence proportional to it: a totally isotropic subspace of complexified real three-space has dimension at most one. If $N\ge4$ this would put a coefficient and its conjugate on the same isotropic line, impossible. In particular two unit fields on different positive shells in real dimension three cannot be pointwise perpendicular, since two singleton planes would have to be perpendicular.

## Independent reproduction

Python 3.9+, standard library only, assertions enabled. From this directory run, for instance in Bash:

~~~bash
set -eo pipefail
python3 -IB unit_verify.py | cmp - unit_replay.txt
python3 -IB nonunit_verify.py | cmp - nonunit_replay.txt
~~~

The [unit checker](unit_verify.py) enumerates every signed shell by nested integer coordinate bounds and checks the last square by integer square root. The [nonunit checker](nonunit_verify.py) independently scans sorted nonnegative triples $i\le j\le k$ with $3i^2\le t$, $2j^2\le t-i^2$, $k^2=t-i^2-j^2$, and restores every sign and permutation. The respective [unit replay](unit_replay.txt) and [nonunit replay](nonunit_replay.txt) are exact. The combinatorial and lattice tests are supplements to the arguments, not a formal verification or external review.
