# Reciprocity forces real growth and monotonicity

Use the assumptions of [the count for arbitrary passive loads](passive-count.md), with real response under conjugation. Assume also that scattering is reciprocal in the amplitude sense $S(E)=S(E)^T$ and that $Y(s)=Y(s)^T$. All $n$ growing roots are real, including multiplicities. At each such root $s_0$ the restriction of $B'(s_0)$ to $\ker B(s_0)$ is negative definite. In particular its order as a determinant zero is exactly its nullity.

## 1. The negative directions

In the harmonic formula of the count proof, the scattering contribution from an incident channel $b$ to an outgoing channel $a$ uses the product
$$
      S_{ab}(y+q/2)\overline{S_{ab}(y-q/2)}
$$
times the real symmetric rank-one matrix with generating vector $(1,y)^T$ and weight $w_q(y)$. The products are unchanged when exchanging $a,b$. Thus $J$ is symmetric on the imaginary axis and hence throughout the right half-plane by reflection across any finite axis segment of the zero differences. In particular $B(s)$ is real symmetric at real $s>0$.

At small positive real $s$ it is positive definite by continuity of $J$ and passivity of $Y$. At large real $s$ the positive particle block and negative thermal Schur complement in Section 1 of the passive count proof give $n$ positive and $n$ negative eigenvalues. At any intervening singular point the increase in the number of negatives from just before to just after is at most the dimension of the kernel. The kernel dimension is at most the order of the determinant zero by expanding in a basis adapted to the kernel. The total order in the whole open right half-plane is only $n$. Hence all roots are real, and both inequalities are equalities at every root.

More explicitly, split off the kernel by orthogonal coordinates and take the Schur complement of its nonsingular complement near $s_0$. The reduced matrix is $(s-s_0)B'(s_0)|_{\ker B(s_0)}+O((s-s_0)^2)$ with the derivative compressed to the kernel. Its first coefficient is nonsingular by equality of multiplicity and nullity. The full jump of negative index proves negative definiteness. The inverse has only first-order poles there, even in a tie.

## 2. Increasing storage speeds up the unstable modes

Order the positive roots with repetitions. If $Y_2(s)\succeq Y_1(s)$ on the positive real axis for two such laws, the ordered roots for $Y_2$ are no smaller, coordinate by coordinate. Indeed the number of roots strictly below any positive $s$ equals the negative index at $s$. If the difference is positive definite at each old root, the number of new roots at or below each such point is at most the number of old roots strictly below it, by the same subspace comparison including the new kernel. Thus the increase is strict in every coordinate. Increasing all flat storage densities strictly is an example.

In particular these results give a way to enclose the ordered roots using inertia tests on the positive real axis only. They do not imply that the very rapid growth predicted at high density is physical. High frequencies are precisely where the assumed continuum response and ideal detector require scrutiny.

## 3. A directed ring can give complex growth

Take the exact Fermi profile. Give $n\ge3$ probes two channels each. Route the first channels cyclically by a constant permutation $P$ and swap every second channel with a distinct channel of the fixed lead. Set every density to $1/(4\pi^2)$ at unit temperature and zero potential. The instantaneous scattering matrix is a frequency-independent unitary. Only the preparation has memory.

Then $K=2I-P$ in the count proof. Put $s=4\pi^2 u$. For an eigenvalue $\lambda=2-e^{2\pi i j/n}$ of $K$ the particle equation has factor $u+\lambda$. The thermal factor after division by $c$ is
$$
                    u+\lambda(1-u^2).
$$
It has one root in each open half-plane. Indeed the real part on the imaginary axis is strictly positive, so continue from positive real $\lambda$ in the right half-plane. No root escapes to infinity on a compact path avoiding zero. A nonreal $\lambda$ gives no real root. Thus exactly one growing root is real when $n$ is odd and two when $n$ is even. A purely real search can miss an arbitrarily large fraction of the count.

## 4. Exact independent count

The [ring test](rings.py) checks every size from three to forty by integer polynomial arithmetic. Its input is the thermal determinant
$$
        (2+u-2u^2)^n-(1-u^2)^n .
$$
Ordinary Sturm variations give the number of positive real roots. For the half-plane count write the determinant at $u=ix$ as $R(x)+iI(x)$. The variation of its phase in units of $\pi$ as $x$ increases from $-\infty$ to $\infty$ is the increase in sign variations of the signed remainder sequence starting with $R,I$. Indeed $I/R$ tends to zero at the two ends. Each passage from $+\infty$ to $-\infty$ adds one to the continuous arctangent branch in units of $\pi$ and adds one sign variation at the first pair. Reverse passages give the opposite signs, and interior remainder zeros do not change the variation. Coprimality is checked by the last nonzero remainder. The leading term gives $2n\pi$ along the right semicircle from bottom to top. The particle determinant has no growing roots since $\Re\lambda>0$. See [results](rings.txt).
