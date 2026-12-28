# Recovering the steps of thin affine grids

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Step heights](step-heights.md) · [Thin rectangles](../pin-couplings/thin-squares.md) · [Checks](check_thin_steps.py) · [Output](thin-steps-results.txt)

## 1. A height test allowing missing sites

Let $P$ be a set of $n$ sites assigned to invertible affine grids in the plane. Write
$$
 P=\bigsqcup_{i=1}^m P_i,\quad P_i\subset a_i+A_i[M]^2,\quad
 [M]=\{0,\ldots,M-1\},\quad
 L=\log(2M),\quad W=\log L .
$$
Fix $A\ge1$, $0<\epsilon<1$, and assume
$$
          n\ge mM^2 L^{-A},\qquad m\le M^{1-\epsilon}.                    \tag{1}
$$
All the vectors $a_i$ and invertible real matrices $A_i$ are arbitrary. Write $D_x$ for the number of distinct positive distances from $x$ to $P$, and $S=\sum_xD_x$. Use the height of [Step heights](step-heights.md) (ST), with value infinity at any irrational entry. Put
$$
 G_i=\frac{A_i^T A_i}{(A_i^TA_i)_{11}},\quad C_{ij}=A_i^{-1}A_j,\qquad
 H_{ij}=\max(h(G_i),h(C_{ij})).
$$

**Claim.** For a sufficiently large $D=D(A)$ and any fixed $\eta>0$, for large $M$,
$$
 \sum_{i,j:\ H_{ij}>(m L)^D}|P_i||P_j|\ge\eta n^2
       \quad\Longrightarrow\quad S\gg_{A,\epsilon,\eta}n^2/\sqrt L .      \tag{2}
$$
Thus in any failure sequence at the sharp pin-sum scale there is an $i$ with $h(G_i)\le(mL)^D$ and $h(C_{ij})\le(mL)^D$ for pieces $j$ of total population $(1-o(1))n$. This follows by averaging over $i$ with weights $|P_i|/n$.

The new issue in ST is its logarithmic moment on two pieces. Replacing them by whole boxes there introduces a loss of $L^{2A}$ inside the exponent of the height. We use [Thin rectangles](../pin-couplings/thin-squares.md) (TR) at primes where the two linear forms are primitive, and a separate exponential moment where just one of them is primitive. Both earlier arguments and their cited inputs are used as proposed proofs.
## 2. The sieve and primes with two primitive inputs

Use $A_0,B_0,K_0$ for the absolute constants called $A,B,K_0$ in ST. Write $H=H_{ij}$. Assume first that
$$
 (mL)^D<H\le M^{A_0},\qquad h(A_i^{-1}(a_j-a_i))\le M^{B_0},\qquad
                   |P_i|,|P_j|\ge M^2 L^{-A-1}.                          \tag{3}
$$
Fix a small $\xi>0$ in advance. All orders below are on the first chosen side of a split prime in the imaginary quadratic field of ST §5, common at pin piece $i$. Use that section's normalized displacement $d$, bad list $\mathcal B_{ij}$, exceptional list $\mathcal E_{ij}$ and excess $b_p(d)$ above the minimum order among its five affine coefficients. In particular
$$
 \Delta\le (2H)^{O(1)},\qquad
 \prod_{p\in\mathcal B_{ij}}p\le M^{O(1)},\qquad
 \prod_{p\in\mathcal E_{ij}}p\le (2H)^{O(1)}
$$
for the absolute field discriminant $\Delta$ and these lists.

Take $\lambda=1/1000$, a sufficiently small fixed $\theta<\lambda/4$ for the sieve, and set
$$
       X=M^\theta,\qquad Z=L^{10(A+2)},\qquad
                    Y=\max(Z,\Delta^c)
$$
with $c>0$ sufficiently small that $Y\le X$. We can further decrease $c$. On $Y<p\le X$ require $b_p=0$ off $\mathcal E_{ij}$ if both input blocks attain the minimum. At other split primes in this interval multiply the weight by $1-1/p$ unconditionally. The resulting weight $w$ is in $[0,1]$. With $\Omega_i=\prod_{Y<p\le X,\ p\ {\rm split}}(1-1/p)$ we have
$$
 \Omega_i\gg_c L^{-1/2},\qquad
           \tfrac12\Omega_i\le\mathbb E w\le 3\Omega_i,                     \tag{4}
$$
where the expectation is on $P_i\times P_j$. Indeed use ST (14) and TR (4) with the auxiliary function one. The two nonzero linear parts modulo each tested prime give the two injective Fourier projections. The constant factors just multiply the polynomials. The error relative to $\Omega_i$ is $O(L^{A+1}/Y)$.

For $p\le Y$ off $\mathcal E_{ij}$ either the constant alone attains the minimum, giving zero excess, or after normalization both blocks have a unit coefficient. In the second case $b_p\ge r$ is agreement of two primitive affine maps modulo $p^r$. Thus TR §§2–3 give, discarding a set of weight $o(\Omega_i)$ in the expectation,
$$
       \mathbb E\left[w\sum_{\substack{p\le Y\\p\notin\mathcal E_{ij}}}
                    b_p\log p\right]\ll_A\Omega_i\log Y .                  \tag{5}
$$
For clarity, truncate each summand to orders $r\le\lceil\log Y/\log p\rceil$ and discard arms reaching this last order. The powers are at most $Y^2$. The sum of the independent-residue probabilities at the last orders is $O(Y^{-1/2})$, splitting at $\sqrt Y$. Before weighting the probability is $O(L^{A+1}Y^{-1/2})$ by varying a unit index. The log sum through powers at most $Z$ costs $O_A(W)$ before weighting by TR (3), using a scalar product bound for the agreement laws. Above $Z$ use its residue mean $O(\log Y)$ and the two-input Gram bound, as the nonconstant coefficients are $O((\log Y)/Z)$ by summing the geometric tail for each frequency. TR (4) transfers both estimates to the upper sieve polynomial. The constants in (5) are uniform for further decreases of $c$.

Choose $c$ sufficiently small, then $D$ sufficiently large, so that the cost of imposing
$$
            \sum_{p\le Y,\ p\notin\mathcal E_{ij}} b_p\log p
                            \le (\xi/2)\log H
$$
is below $\Omega_i/10$ for large $M$, by (3) and (5). At split primes $p>X$ in $\mathcal B_{ij}$ require $b_p=0$. The discarded fraction is $O(L^{2A+3}(1/X+1/M))$ by ST §5. Discard also zero arms, costing $O(M^{-2}L^{2A+2})$.

## 3. The primes with unequal minima

Set $\mathcal E=\{p\in\mathcal E_{ij}:p\le X,\ p\ {\rm split}\}$. We claim that
$$
 \mathbb P\left(\prod_{p\in\mathcal E} p^{b_p}>H^{\xi/2}\right)
                               =o(L^{-1/2}).                               \tag{6}
$$
At every prime the event $b_p\ge r\ge1$ is empty or a primitive affine congruence on the four indices. The primitive coordinate can change from prime to prime. For any $q=\prod_{\mathcal E}p^{r_p}\le M^\lambda$, $r_p\ge0$, the probability of $b_p\ge r_p$ throughout is at most $16L^{2A+2}/q$. Indeed the full residue count is at most $q^3$ by the Chinese remainder theorem, and the four indices range over full boxes before restricting to the pieces.

Take $0<\alpha\le \xi/2$ with $A_0\alpha<\lambda/2$. On the event in (6) multiply individual prime factors with repetitions until the product first exceeds $H^\alpha$. Its value is at most $X H^\alpha\le M^\lambda$. Thus by a union bound the probability is at most
$$
 16L^{2A+2}H^{-\alpha/2}
                   \prod_{p\in\mathcal E}(1-p^{-1/2})^{-1}.
$$
The product is $H^{o(1)}$ uniformly as $H\to\infty$. For instance there are $O(\log H)$ distinct primes, so the sum of their inverse square roots is $O(\sqrt{\log H})$. Increasing $D$ proves (6). Dropping the sieve here was affordable because the tail is exponentially small in $\log H$.

Combining (4)–(6), on each pair in (3) the retained weight $\mathcal W_{ij}$ is $\gg\Omega_i |P_i||P_j|$ and
$$
       \prod_{p\le X,\ p\ {\rm split}}p^{b_p}\le H^\xi.                   \tag{7}
$$
There is no dependence on the height of the translation in this last upper bound.

## 4. The comparison count

Take an absolute $\kappa>0$ with $\kappa K_0<1$ and $\kappa A_0<1/2$, and take $\xi=\kappa/8$. All requirements on $D$ can now be imposed. If the pairs of ST §2 with $H>M^{A_0}$ account for at least $\eta n^2/4$ of the arms, ST (4) and (1) give $S\gg_\eta n^2$ by Cauchy–Schwarz. In fact $m^3M^{3+\epsilon/2}=o(n^2)$. The same conclusion follows for at least $\eta n^2/4$ arms with $(mL)^D<H\le M^{A_0}$ violating the translation height test in (3). Use ST (11) with $T=mL^{2A+1}$ and $D>(2A+1)K_0$, so $m^3 M^4/T=o(n^2)$.

Otherwise, discarding pieces of population below $M^2 L^{-A-1}$ loses at most $2n^2/L$ arms. Apply §§2–3 to every remaining pair satisfying (3). Their total retained weight $\mathcal W$ is $\gg_{A,\eta} n^2/\sqrt L$. Use the groups of ST §6 at each pin and positive length, recording $b_p$ for split $p>X$. There are $O(1)$ groups per pin and length, as all positive entries there come from outside the bad list and are bounded by orders in the numerator of the normalized squared length. By (7) and ST (17), fixed pieces $i,j,k$ use at most $6(H_{ij}H_{ik})^\xi$ rotations within groups over all pins and lengths. The first-side orders of each rotation are determined by the two integers of (7) and the fixed coefficient minima. They determine its ideal.

Count comparisons with product weights, ordering distinct targets so $H_{ij}\ge H_{ik}$ and doubling. With $T=H_{ij}^\kappa$, ST §3 allows at most one other target per first arm for maps with both matrices in ST (8) of height at most $T$. The others for fixed $i,j$, summed over $k$, cost at most
$$
          O(m H_{ij}^{2\xi} M^4/T)\ll\mathcal W_{ij}
$$
by ST (9), (3), (4) and increasing $D$. The diagonal costs at most $\mathcal W$. Thus the sum of squared group weights is $O(\mathcal W)$, proving (2) by Cauchy–Schwarz.

## 5. Consequence for shifts

Suppose $S=o(n^2/\sqrt L)$ in (1). After a single similarity keep pieces of population $(1-o(1))n$ with steps in $K=\mathbb Q(\sqrt{-d})$ for a squarefree positive integer $d$, satisfying in the basis $1,\sqrt{-d}$
$$
                d,\ h(\text{step matrices})\le (mL)^{O_A(1)}.
$$
Indeed use the reference $i$ of §1. Normalize its first step to 1 and factor $\det G_i$ as $d$ times a rational square as in [Shift heights §6](shift-heights.md) (SH). The hypothesis SH (1) holds with $H=(mL)^{O_A(1)}$ and some fixed smaller exponent margin, since $mM^2/n\le L^A$ and $m\le M^{1-\epsilon}$. As $S$ bounds the pin sum of any subset, SH §5 with $k=\lceil\sqrt L\rceil$ applies. Thus given fixed $\eta>0$, after one more translation we can keep whole pieces of total population at least $(1-\eta)n$ with origins in $K$ of height at most
$$
        M^{O_{A,\epsilon,\eta}(1)}
            \exp\left(O_{A,\epsilon,\eta}\left(
              \log(mL)\left(1+\frac{\log m}{W}\right)^2\right)\right).
$$

To recover each origin subtract one step combination with indices bounded by $M$ from a retained site. This conclusion controls individual heights. No common denominator is inferred. For polylogarithmically many pieces see [Thin affine grids](thin-grids.md) for an application. For larger $m$ the step heights alone can be too large for that application.

Run [the diagnostic](check_thin_steps.py) and compare with [its output](thin-steps-results.txt). It tests mixed primitive congruences, the divisor stopping rule and the recovery of a quadratic basis. These finite checks do not establish the estimates or the dependencies.
