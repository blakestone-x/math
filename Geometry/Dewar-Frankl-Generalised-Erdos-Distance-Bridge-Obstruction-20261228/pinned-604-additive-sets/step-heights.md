# Large rational changes of step in unions of affine grids

**28 December 2026 · Proposed proof for independent review**

[Project](../README.md) · [Different spans](cross-grids.md) · [Quadratic cosets](field-cosets.md) · [Rank two](rank-two.md) · [Checks](check_step_heights.py) · [Output](step-heights-results.txt)

## 1. What a failing sequence would need

Let $P$ be a set of $n$ points partitioned as
$$
 P=\bigsqcup_{i=1}^m P_i,\qquad P_i\subset a_i+A_i[M]^2,\qquad
 [M]=\{0,\ldots,M-1\},
$$
with arbitrary real translations and invertible real step matrices. Suppose
$$
                 n\ge\delta mM^2,\qquad m\le M^{1-\epsilon}                \tag{1}
$$
for fixed $\delta,\epsilon>0$. In particular the latter inequality holds with some $\epsilon>0$ when $m\le n^{1/3-\epsilon'}$ for fixed $\epsilon'>0$, by $n\le m M^2$.

Let $h$ be the maximum of absolute numerator and positive denominator on reduced rational numbers, infinity on irrationals and the maximum over entries on matrices or vectors. Write
$$
 G_i=\frac{A_i^T A_i}{(A_i^T A_i)_{11}},\qquad C_{ij}=A_i^{-1}A_j,\qquad
 a_{ij}=A_i^{-1}(a_j-a_i),\qquad
 H_{ij}=\max(h(G_i),h(C_{ij})).
$$
The height test below involves only steps. The shifts can even belong to a single coset of the common rational span of all steps.

**Claim.** There is an absolute $L$ such that for every fixed $\eta>0$
$$
 \sum_{i,j:\ H_{ij}>(2m)^L}|P_i||P_j|\ \ge\ \eta n^2
 \quad\Longrightarrow\quad
 S(P):=\sum_{x\in P}D_x(P)\gg_{\delta,\epsilon,\eta}
                         \frac{n^2}{\sqrt{\log(2n)}} .                    \tag{2}
$$
Here $D_x$ counts distinct positive distances from $x$ to $P$. For $H_{ij}>M^{A}$ with an absolute constant $A$, a positive density of such arms already implies $S(P)\gg n^2$.

Consequently, if $S(P)=o(n^2/\sqrt{\log(2n)})$, for each sufficiently large set one can choose an index $i$ with $h(G_i)\le (2m)^L$ such that
$$
                 \sum_{j:\ h(C_{ij})\le (2m)^L}|P_j|\ge(1-o(1))n .
                                                                         \tag{3}
$$
Indeed average the exceptional population over the choice of pin piece, weighted by its population. If $m$ is polylogarithmic in $n$, the indicated union of pieces has **polylogarithmic doubling**. Put $T=(2m)^L$. In the coordinates of $A_i$, each difference $P_j-P_k$ from this union lies in a translate of a square of side $O(MT)$ with a rational mesh of reciprocal integer at most $T^8$, by multiplying the eight entry denominators of $C_{ij},C_{ik}$. The same holds for sums. Thus each of the sum and difference sets has size $O(m^2 M^2 T^{18})$. In fact the doubling constant is at most $(2m)^{O(1)}/\delta$.

The linear estimate at very high heights is a finite interpolation extension of [Different spans](cross-grids.md), denoted CG below. The improvement from $M^A$ to a fixed power of $2m$ uses the one-sided sieve of [Rank two](rank-two.md) with **different** step matrices at the two endpoints. The normalization of the ideal at a prime can depend on the ordered pair of pieces. Instead of bounding all possible endpoints at a radius by an ideal count, we will bound the number of rotations for each triple of pieces across **all** pins and radii. A trace identity controls those rotations which can land in another grid on a dense set of inputs.

## 2. A polynomial threshold without any initial arithmetic hypotheses

We prove that there exists an absolute $A$ such that for every family $\mathcal A$ of positive arms $(x,y)\in P_i\times P_j$ with $H_{ij}>M^A$,
$$
 \#\{(x,y,z):(x,y)\in\mathcal A,\ z\in P,\ |y-x|=|z-x|\}
   \ \le\ 4|\mathcal A|+O_\sigma(m^3 M^{3+\sigma})\qquad(\sigma>0).        \tag{4}
$$
In this section polynomial height means at most $M^{O(1)}$ with **absolute** exponent. We take $M\ge2$. Heights retain this property after a bounded number of rational arithmetic operations with nonzero divisors. All bounds before the final choice of $A$ are independent of $A$.

Here is a replacement for the two rational expansions in CG §§3–4. Given a fixed list of boundedly many monomials of bounded degree and a set of integer solutions with all coordinates of magnitude $M^{O(1)}$, take the nullspace of the matrix of their monomial evaluations. There is a basis consisting of rational rows of polynomial height, by choosing a maximal independent set of evaluation rows and solving by minors. Require every basis row to vanish on the chosen monomial list. Every original solution satisfies the new system, and every real equation on that list vanishing on the solutions is a real linear combination of the new equations. We preserve the monomial lists in each use, so the original degree restrictions hold for every row.

Fix pin and two target indices $i,j,k$. In pin coordinates put
$$
 x\in[M]^2,\quad y=a+C v,\quad z=b+E w,\qquad v,w\in[M]^2,
$$
where $G=G_i$, $C=C_{ij}$, $E=C_{ik}$, $a=a_{ij}$ and $b=a_{ik}$. Except for $z=y$, the equation is
$$
 L(s)^T x=F(s),\qquad L=G(y-z),\quad
 F=(y^T G y-z^T G z)/2,\qquad s=(v,w).
$$
Use the construction on the solutions in the box, with all monomials in $s$ of degree at most two and the monomials multiplying $x_1,x_2$ by constants or entries of $s$. This gives
$$
                      l_1(s)x_1+l_2(s)x_2=f(s)                            \tag{5}
$$
with rational affine columns $l_i$ and a quadratic column $f$. The real equation is a linear combination, including coefficientwise on the polynomials.

### Rank at most one

At solutions where the first two columns have rank at most one all two-row minors of the three columns vanish. At least one is a nonzero polynomial. Otherwise, as in CG §3, each row's first two entries are the same scalar multiple of $L_1,L_2$, by their relative primality and independence of their linear parts. Taking a row with nonzero scalar gives also its last entry equal to that scalar times $F$. Thus $\lambda GC$ and $\lambda C^T GC$ have polynomial height for a common nonzero $\lambda$. Division gives $C^T$ and then $\lambda G$ of polynomial height. Normalization $G_{11}=1$ gives the same for $G$, contradicting $H_{ij}>M^A$ for sufficiently large $A$.

There are only $O(M^3)$ choices of $s$ on this locus. If there is an integer pin, $L(s)$ is proportional to a primitive integer vector $u$ by (5), since $L(s)\ne0$. The bisector has equation $2u^T x=r=u^T(y+z)$, hence $r$ is integral. For $\|u\|_\infty>M$ there is at most one pin. For smaller directions put
$$
 U=G^{-1},\qquad D(u)=u^T Uu,\qquad n_u=Uu/D(u).
$$
Reflection gives $y=z+(r-2u^Tz)n_u$. In particular $|r|\le4M^2$.

For each **fixed** $z$ use the same nullspace construction on the set of occurring $(u,v,r)$ with $\|u\|_\infty\le M$, for the two real equations
$$
          D(u) C v-Uu\,r=D(u)(z-a)-2(u^T z)Uu .                           \tag{6}
$$
The monomials are homogeneous quadratics in $u$ alone or multiplying $v_1,v_2$, and linear forms in $u$ multiplying $r$. Thus the new system in $v_1,v_2,r$ has column degrees $2,2,1$ and right hand degree two. If its coefficient matrix has rank less than three at an occurring $u$, it has a nonzero null vector $(v',r')$ of polynomial height by minors. The original homogeneous system gives $D(u) C v'=Uu\,r'$, hence $r'\ne0$ and
$$
                              C^{-1}n_u=v'/r'
$$
has polynomial height with a single absolute exponent, independent of $z$.

There are at most two directions of this last bounded height for the entire ordered pair $i,j$. Indeed suppose there are three distinct projective directions $u_t$ of size at most $M$ with $d_t=C^{-1}n_{u_t}$ of the indicated height. Any two $d_t$ are independent. Write $u_3=b_1 u_1+b_2 u_2$, $d_3=c_1 d_1+c_2 d_2$. All coefficients are nonzero of polynomial height. Since $C^{-1}U u_t=D(u_t)d_t$, this gives $D(u_t)/D(u_3)=c_t/b_t$ for $t=1,2$. Three values determine $U/D(u_3)$ by an invertible linear system on binary quadratic forms. The first two vectors similarly determine $C^{-1}U/D(u_3)$. It follows that $C$ and normalized $G$ have polynomial height, again impossible for large $A$. For each such direction, the pin and first target determine the second target by reflection.

On the remaining occurring directions the new system in (6) has rank three. The argument of CG §4 now applies. A three-row minor nonzero at one such direction is homogeneous of degree five and vanishes at at most five directions. Away from them the two components of $v$ are quotients of rational homogeneous forms of equal degree. If both are constant the fixed $y\ne z$ determines the direction. Otherwise the integer-value estimate [CG §2](cross-grids.md#2-three-elementary-counting-facts) bounds the number up to size $J$ by $O_\sigma(J M^\sigma)$. At each direction rank three gives at most one $v$. Summing over dyadic $J\le M$ with $O(1+M/J)$ pins per direction in the shell and over $M^2$ possible $z$ gives $O_\sigma(M^{3+\sigma})$ triples, after reducing $\sigma$.

### Rank two

The proof of [CG §5](cross-grids.md#5-recovering-the-pin-at-rank-two) through its affine identity applies unchanged to (5). Its hypotheses are rational affine columns, rational right hand side of degree at most two, the original equation in their real span with independent linear parts of $L_1,L_2$, and the degree and box bounds just verified. In brief a largest-degree nonzero minor has degree at least one. Off its zero set, Cramer's rule gives the pin as rational functions of $s$. A reduced nonconstant denominator gives $O_\sigma(M^{3+\sigma})$ solutions by the one-variable integer-value bound after slicing. A polynomial pin has degree at most two. A nonidentity in the original equation costs $O(M^3)$ arguments, and a quadratic identity has a pin component with two independent rational linear factors at top degree, giving $O_\sigma(M^{3+\sigma})$ by CG (4) on two varying entries.

In the remaining affine identity, in physical coordinates the pin is
$$
             (I/2+\tau J)y_{\rm phys}+(I/2-\tau J)z_{\rm phys},             \tag{7}
$$
where $J$ is counterclockwise right-angle rotation. The coefficient $B_\tau=A_i^{-1}(I/2+\tau J)A_j$ of $v$ in the recovered pin has polynomial height. Indeed the Cramer numerators and denominator have polynomial height. Multiplication by the nonzero denominator determines the coefficients of an affine quotient by an injective bounded linear system with polynomial-height entries. If there were two such parameters across any choices of $k$, write
$$
       W=B_\tau-B_{\tau'}=A_i^{-1}(\tau-\tau')J A_j,\qquad
       \frac{\tau}{\tau-\tau'}=\tfrac12\operatorname{tr}(W^{-1} B_\tau).
$$
Thus $C=2(B_\tau-\frac{\tau}{\tau-\tau'}W)$ has polynomial height. So does $WC^{-1}$, a nonzero scalar multiple of $J G$ by the two-dimensional identity $A_i^{-1}J A_i=J A_i^T A_i/\det A_i$. Normalizing again bounds $G$. This contradiction leaves at most one parameter for the ordered pair $i,j$. It determines one second target per arm.

Choose $A$ exceeding all the absolute exponents in the three contradictions. Including the diagonal, at most four targets per arm remain outside the summed error. This proves (4). For positive density the error is $o(n^2)$ under (1) by choosing $\sigma<\epsilon$, which gives the linear bound by Cauchy–Schwarz.

## 3. Orthogonal maps with small coefficients

Return to physical coordinates and write $x=a_i+A_i s$, $y=a_j+A_j t$, $z=a_k+A_k w$. For an orthogonal map $R$ the relation $z-x=R(y-x)$ means
$$
            w=P_R s+Q_R t+c_R,\qquad
 P_R=A_k^{-1}(I-R)A_i,\qquad Q_R=A_k^{-1}R A_j .                            \tag{8}
$$
Dependence on the pieces is understood. For $T\ge2$ call (8) small when both matrices have height at most $T$. Otherwise (8) has at most
$$
                             O(M^4/T+M^3)                                  \tag{9}
$$
solutions in the three boxes. Indeed fix the other three inputs for an entry with height greater than $T$. An irrational coefficient allows at most one choice. For a reduced coefficient $a/b$, distinct solutions are spaced by at least $b$ at the input and $|a|$ at the output. The number of choices is at most $1+M/\max(|a|,b)$.

There is an absolute exponent $K_0$ with the following property. Within **any** family of arms with $H_{ij}>T^{K_0}$, a given positive arm $(x,y)$ has at most one other arm $(x,z)$ related by a small direct map, and at most two related by small indirect maps.

For the direct assertion observe that $R\ne I$ gives invertible $P_R$, and the rearrangement for the pin in (8) has first target coefficient
$$
                 -P_R^{-1} Q_R=A_i^{-1}(I/2+\tau J)A_j
$$
as in (7). Indeed on identifying the plane with $\mathbb C$, the multiplier on the first target in physical coordinates is $-u/(1-u)$ for the rotation $u$. This has real part $1/2$ and determines $u$. Two different small direct rotations for the same $i,j$ would therefore bound $H_{ij}$ by $T^{O(1)}$ by the trace calculation in §2, regardless of the two output pieces. All heights here use only boundedly many arithmetic operations.

For indirect maps fix one such output $z_1$, and let $z_2$ be another. Then $R_2R_1^{-1}$ is a nonidentity direct rotation taking $z_1-x$ to $z_2-x$. Substituting for $t$ in (8) gives its two matrices
$$
                      P_2-Q_2Q_1^{-1}P_1,\qquad Q_2Q_1^{-1}.
$$
These have height at most $T^{O(1)}$. By the direct argument applied to $(x,z_1)$ this leaves at most one $z_2$ when $K_0$ is sufficiently large. For the indirect assertion both arms are required to be in the indicated family. The direct assertion for a fixed $(x,y)$ only requires $H_{ij}>T^{K_0}$ on that first arm.

## 4. Discarding excessive translations

For the rest of the proof consider arms in the range
$$
                     T^{K_0}<H_{ij}\le M^A .                               \tag{10}
$$
First restrict to pairs with $h(a_{ij})>M^B$, for a sufficiently large absolute exponent $B$ depending on $A$. This includes infinite height. We claim that on any family of these arms the number of equal-length comparisons within the family is at most four times its size plus
$$
                      O_\sigma(m^3(M^4/T+M^{3+\sigma})).                    \tag{11}
$$
The estimate will be used with $T=2m$.

Fix $i,j,k$ occurring in a comparison and use pin coordinates with $a,b,C,E,G$ as in §2. Write $v=Ct-s$, $v'=Ew-s$ for the displacement parameters. They have polynomial height since **both** arms satisfy (10). The equation
$$
         F(v,v')=(a+v)^T G(a+v)-(b+v')^T G(b+v')=0
$$
has polynomial-height quadratic part. If five affinely independent parameter points occur in $\mathbb Q^4$, they determine the four linear coefficients and constant of $F$ by interpolation, all with polynomial height. Inverting $G$ recovers $a$ with polynomial height. Taking $B$ above this bound, all occurring parameter points therefore lie in an affine hyperplane. The map $(s,t,w)\mapsto(v,v')$ has rank four. Pull the hyperplane back to six variables and solve for one coordinate. The quadratic part remaining on the five free variables has rank at least two, since restriction of a rank-four form to a hyperplane drops rank by at most two.

We give the integer-point argument in detail to avoid dependence on the hyperplane coefficients. Choose two bounded integer directions in the five variables whose binary restriction is nondegenerate. Its determinant is a nonzero polynomial of degree four in the two vectors, so entries in $\{0,\ldots,4\}$ suffice by interpolation. Complete the directions to a basis with three coordinate vectors. For the matrix $L_0$ of this basis, take new variables equal to its adjugate times the five old variables. They are integral of size $O(M)$ and the old variables are $L_0$ times the new ones divided by $\det L_0$. Thus the quadratic part in the first two new variables is nonsingular. Completing the square leaves a residual polynomial of degree at most two in the last three variables.

If this residual polynomial is nonzero, there are $O(M^2)$ slices where it vanishes, each costing $O(M)$ choices by the polynomial zero bound. Every other slice gives a conic with nondegenerate homogeneous quadratic part and nonsingular projective closure. The integer-point estimate in [Shift incidences §2](shift-incidences.md#2-equal-distances-that-do-not-come-from-rational-isometries) gives $O_\sigma(M^\sigma)$ points. Although stated there for rational coefficients, five integer points force the equation up to scalar to have rational coefficients by the same Bézout and minors argument. This costs $O_\sigma(M^{3+\sigma})$ in all.

For identically zero residual, a definite binary part gives at most one point per slice. An indefinite binary part splits the locus into two affine four-planes in the original six variables. Each maps to an affine subspace of dimension at least two in $(v,v')$ since the kernel has dimension two. This image lies in $F=0$, hence projects injectively to $v$. Otherwise some fixed $v$ would admit an entire affine line of $v'$ on a bounded ellipse. Consequently the image is a graph $v'=Uv+c$ over all $v$. The identity in $F$ gives $U^T G U=G$ and $b+c=Ua$ by comparing quadratic and linear terms. Thus this entire plane gives one fixed physical orthogonal map (8).

There are at most two such maps per triple of pieces. Apply (9) when the matrices are too large and §3 on the remaining comparisons, counting the diagonal separately. This proves (11).

## 5. A sieve for different step matrices

It remains to analyze (10) with $h(a_{ij})\le M^B$. Fix a lower density $\rho>0$ for each of the two pieces in its own box. For each pin piece $i$ use the same similarity throughout the analysis of its targets. Translate $a_i$ to zero and send the first step of $A_i$ to 1. The second step is a nonreal $\zeta$ of rational trace $2(G_i)_{12}$ and rational norm $(G_i)_{22}$. Thus $K=\mathbb Q(\zeta)$ is imaginary quadratic, of absolute discriminant $D\le (2H_{ij})^{O(1)}\le M^{O(1)}$ by clearing the polynomial denominators as in [Rank two](rank-two.md). The constants in this section are uniform even when this field varies with $i$.

For each ordered pair $i,j$ under consideration, the normalized displacement is
$$
          d=d_{ij}(s,t)=(1,\zeta)(a_{ij}+C_{ij}t-s)\in K.                 \tag{12}
$$
All five affine coefficients have polynomial height in the basis $(1,\zeta)$. In particular the norms of nonzero values of (12) have polynomial rational height. Also the product of rational primes supporting any of the nonzero coefficient fractional ideals is at most $M^{O(1)}$ **per ordered pair**. Indeed a common positive integer of polynomial size clears the coefficients into the ring of integers $\mathcal O_K$, and their resulting nonzero integral norms have polynomial size. Take as a bad list $\mathcal B_{ij}$ all prime divisors of this clearing integer and these nonzero norms. Outside that list every nonzero coefficient is a unit at both primes of any split rational prime.

For each split rational prime $p$ choose one prime $\mathfrak p$ above it consistently for this $i$ and denote its valuation by $\nu_p$. Set $\nu_p(0)=+\infty$. Put
$$
          e_{ij,p}=\min_{\text{coefficients of }d_{ij}}\nu_p,\qquad
          b_p(d)=\nu_p(d)-e_{ij,p}\ \ge0 .                                \tag{13}
$$
At any split prime, $b_p(d)\ge h$ for $h\ge1$ is either impossible or one affine congruence of density $p^{-h}$ on the four inputs modulo $p^h$. Indeed divide by a coefficient attaining the minimum and reduce in the local ring modulo $\mathfrak p^h$, whose quotient is $\mathbb Z/p^h\mathbb Z$ since $p$ splits. If only the constant term attains the minimum the condition is impossible. Otherwise a variable coefficient is a unit. Outside the bad list **both** two-variable blocks have a unit coefficient.

We need a sharper test for smaller primes. Let $\mathcal E_{ij}$ consist of primes where $C_{ij}$ or $C_{ij}^{-1}$ has a denominator divisible by $p$. The product of primes in $\mathcal E_{ij}$ is at most $(2H_{ij})^{O(1)}$, independently of the translations. Outside this list the two blocks of variable coefficients have the same minimum valuation. Indeed $(1,\zeta)$ and $(1,\zeta)C_{ij}$ are integral linear combinations of one another over $\mathbb Z_p$. Thus either **both** blocks attain $e_{ij,p}$ or the constant term alone does. In the latter case $b_p(d)=0$ always.

### Keeping many arms

Fix a sufficiently large constant $H$, a fixed $\lambda\in(0,1/12)$ and a sufficiently small positive $\theta<\lambda/2$. Set
$$
               X=M^\theta,\qquad Y=\max(H,D^c)
$$
with $c>0$ small enough that $Y\le X$ for large $M$. A further decrease of $c$ is allowed. Put
$$
                 \Omega_i=\prod_{Y<p\le X,\ p\ {\rm split}}(1-1/p).
$$
By the [uniform split-prime estimate](rank-two.md#uniform-split-prime-estimate), which uses the degree-two zeta explicit formula as in [Price, §23](https://hexagonmath.org/2612.03581v1),
$$
                         \Omega_i\gg_c 1/\sqrt{\log(2M)}.                   \tag{14}
$$
At split $Y<p\le X$ outside $\mathcal E_{ij}$ where both variable blocks attain the minimum, require $b_p(d)=0$. At the other split primes in that interval multiply the arm weight by $1-1/p$ unconditionally. Let $W\in[0,1]$ be the resulting product of indicators and constants. We claim
$$
 \sum_{x\in P_i,\ y\in P_j} W\ge c_\rho \Omega_i M^4,\qquad
 \sum_{s,t\in[M]^2} W\,1_{b_p(d)\ge h}\ll\Omega_i M^4/p^h                 \tag{15}
$$
for any split $p$ without a congruence test and $p^h\le M^\lambda$. Constants in (15) are independent of $c,D$ and the prime lists.

Here are the details for using the [one-band sieve](sieve.md#one-band) when the two step matrices differ. Its Bonferroni polynomials use the bad-event indicators, now the single congruences
$$
                \alpha_p\cdot s+\beta_p\cdot t+\gamma_p=0\bmod p
$$
with $\alpha_p,\beta_p$ nonzero vectors modulo $p$. Their means on residues are still $1/p$ and the events are independent over primes, so the construction there gives $L_*\le W\le U$ with $U\ge0$, means at least $0.9\Omega_i$ for $L_*$ and at most $2\Omega_i$ for $U$, including the constant factors. The block coefficient estimate there uses only that a local Fourier coefficient has modulus at most $1/p$. Thus every coefficient of $L_*$ at a nonzero frequency is $O(\Omega_i/H)$, with common coordinate denominator at most $Q=M^\lambda$ for each frequency of either polynomial by decreasing $\theta$.

In addition each prime contributes frequency $(r_p\alpha_p,r_p\beta_p)/p$ for a scalar $r_p$ modulo $p$. Consequently **either projection** to the first or last two coordinates is injective on the Fourier support. Equality of projections forces equality separately at each prime by the Chinese remainder theorem, then equality of the scalars. On either box the projected frequencies number $O(Q^3)$ and differ in some coordinate by at least $Q^{-2}$ modulo one. Hence their character Gram matrix has diagonal $M^2$ and off-diagonal $O(M Q^2)$ by geometric summation. Its row sums in absolute value are $O(M^2)$ since $Q^5=o(M)$. Cauchy–Schwarz on the two projected Fourier sums over the pieces bounds the total nonconstant contribution of $L_*$ by $O(\Omega_i M^4/H)$. Taking $H$ sufficiently large for $\rho$ proves the first assertion.

For the second, multiply $U$ by the auxiliary condition. Its mean is at most $2\Omega_i/p^h$ by coprimality, and all coefficients obey this bound by nonnegativity. The four-coordinate denominators are at most $M^{2\lambda}$, giving $O(M^{10\lambda})$ frequencies. On a full box a nonzero frequency contributes $O(M^3 M^{2\lambda})$ before its coefficient, proving the bound since $12\lambda<1$.

### Bounding the extra valuations

Fix any $\xi>0$. Discard zero displacements at cost at most $M^2$. We may keep total weight $\gg_\rho\Omega_i M^4$ on arms satisfying
$$
 \begin{aligned}
 b_p(d)&=0\qquad(p>X,\ p\in\mathcal B_{ij},\ p\ {\rm split}),\\
 N(d)&:=\prod_{p\le X,\ p\ {\rm split}} p^{b_p(d)}
                   \ \le\ C_{\rho,\xi} H_{ij}^{\xi}
 \end{aligned} \tag{16}
$$
by a suitable choice of $c$. First, for each bad split prime above $X$, a nonzero extra valuation costs at most $O(M^4/p+M^3)$ unweighted by fixing three variables. There are only $O(\log M)$ bad primes, so (14) suffices.

Among split primes up to $X$, only $p\le Y$ and the list $\mathcal E_{ij}$ can contribute to $N(d)$ on passing arms. For each such prime put $h_p=\lfloor\lambda\log M/\log p\rfloor$. By (15), discarding $b_p(d)\ge h_p$ costs in total
$$
              O\left(\Omega_i M^4 X^2 M^{-\lambda}\right)=o(\Omega_i M^4),
$$
using $p^{-h_p}\le p M^{-\lambda}$. Sum (15) for $1\le h<h_p$ with weight $\log p$ on the remaining arms. This bounds the total weighted $\log N(d)$ by
$$
 O\left(\Omega_i M^4\Big(\sum_{p\le Y}\frac{\log p}{p-1}
                  +\sum_{p\in\mathcal E_{ij}}\frac{\log p}{p-1}\Big)\right)
        = O\left(\Omega_i M^4(\log H+c\log D+\log\log(4H_{ij}))\right).
$$
Indeed the first sum is $O(\log Y)$ by Chebyshev. In the second split at $\log(4H_{ij})$, using $\sum_{\mathcal E_{ij}}\log p=O(\log(2H_{ij}))$ above the cutoff. Since $\log D=O(\log(2H_{ij}))$, choose $c$ sufficiently small depending on $\rho,\xi$. The last logarithmic term is $o(\log H_{ij})$ as $H_{ij}\to\infty$. Thus the weighted log sum is at most $\frac14 c_\rho\Omega_i M^4(\log C_{\rho,\xi}+\xi\log H_{ij})$ for sufficiently large $C_{\rho,\xi}$, covering bounded $H_{ij}$ as well. Markov's inequality proves (16). Here the order of choices is valid because the dependence on $c$ in (14) is used only to absorb terms tending to zero for every fixed $c$.

## 6. A short list of rotations across all radii

Retain the arms selected in §5 for any family of ordered piece pairs satisfying (10), $h(a_{ij})\le M^B$ and the two density requirements. For each pin and positive length group these arms by the entire vector
$$
                       (b_p(d): p>X,\ p\ {\rm split}).
$$
There are $O(1)$ groups per pin and length, **even over all target pieces**. Indeed each positive entry comes from outside the corresponding bad list by (16), so $e_{ij,p}=0$ and both valuations above $p$ of $d$ are nonnegative. Its entry is at most the exponent of $p$ in the numerator of the squared normalized length $d\bar d$. This rational number has polynomial height, the same for every arm at that pin and length. The sum of its numerator exponents over primes above $X$ is $O(1)$, proving the assertion. Using the extra valuations in place of the absolute ones is important here.

For two arms in the same group, with targets in $j,k$, the multiplier $u=d_{ik}(s,w)/d_{ij}(s,t)$ is in $K$ with norm one. At every split prime
$$
              \nu_p(u)=e_{ik,p}-e_{ij,p}
                       +b_p(d_{ik})-b_p(d_{ij}).                          \tag{17}
$$
The last difference vanishes above $X$. We claim that **for fixed indices $i,j,k$**, all such comparisons, over every pin, length and group, use at most
$$
                            O_{\rho,\xi}((H_{ij} H_{ik})^\xi)             \tag{18}
$$
distinct direct rotations. Indeed the two integers $N(d)$ in (16) determine the last difference in (17) at all small primes. The other terms are fixed by the indices. Since $u$ has norm one, the opposite split orders are their negatives and the inert and ramified orders vanish. The fractional ideal of $u$ is therefore determined, leaving at most six units in the imaginary quadratic field. Counting the two integers by (16) gives (18).

## 7. Summing the comparisons

### A weighted estimate for a single map

Use the weight $W$ in §5 on the first arm in (8). For
$$
                           2\le T\le M^{\lambda/16}
$$
and any map with at least one matrix entry of height greater than $T$, we claim the bound
$$
              \sum_{s,t,w\in[M]^2:\ (8)} W(s,t)
                       \ll \Omega_i M^4 T^{-1/4} .                        \tag{19}
$$
We need the factor $\Omega_i$ even when $m$ grows very slowly. If any entry is irrational or has denominator exceeding $M^{\lambda/8}$, (9) with that larger cutoff and (14) suffice. Otherwise take an output row with a large entry. Let $q$ be the least common denominator of its four linear coefficients, so $q\le M^{\lambda/2}$.

If $q\ge\sqrt T$, the integrality condition on this row is empty or a congruence of density $1/q$ on the four inputs modulo $q$. Indeed the subgroup of $\mathbb R/\mathbb Z$ generated by its linear coefficients has order $q$. Omit the sieve tests at primes dividing $q$, keeping the unconditional weight factors. In the upper polynomial this costs at most
$$
                          \prod_{p\mid q}(1-1/p)^{-1}\ll\sqrt q
$$
in the mean, using $(1-1/p)^{-1}\le\sqrt p$ for $p\ge3$. Multiply this upper polynomial by the congruence indicator. The same full-box argument as for the auxiliary condition in (15) works for composite $q$ by coprimality, giving $O(\Omega_i M^4/\sqrt q)$.

If $q<\sqrt T$, one coefficient in this row has absolute value greater than $\sqrt T$, by the height test. The strip where this output lies between $0$ and $M-1$ contains $O(M^4/\sqrt T)$ integer input tuples, by freezing the other three variables. Sum the original upper polynomial over this strip in the input box. For each nonzero frequency, sum first in a coordinate with nonzero frequency. Its section is an interval, giving a bound $O(M^{3+\lambda})$ on the character sum. There are $O(M^{5\lambda})$ frequencies, each with coefficient $O(\Omega_i)$ by nonnegativity. The error is absorbed since $0<\lambda<1/12$. This proves (19), since an input determines at most one output.

### Choice of cutoffs

Fix $\lambda=1/100$ in §5. Choose an absolute $\kappa>0$ with $\kappa K_0<1$ and $\kappa A<\lambda/16$. Take $\xi=\kappa/32$ in (16), and fix an absolute $L\ge 16/\kappa$ in (2). Use $\rho=\eta\delta/16$ for $0<\eta\le1$. The prime-test parameters can now be chosen as in §5.

If either the pairs of §2 or those of §4 with $T=2m$ account for at least $\eta n^2/4$ of the arms in (2), then (4) or (11) gives the linear conclusion by Cauchy–Schwarz, removing at most $n$ zero arms. Indeed the errors are $O(n^2)$ by (1), choosing $\sigma<\epsilon$. Otherwise at least $\eta n^2/2$ pairs are in the range for §5 before imposing the two densities. Discarding every piece with size below $\rho M^2$ loses at most $2nm\rho M^2\le\eta n^2/8$ ordered pairs. Keep the full Cartesian products of the remaining qualifying pairs of pieces when applying §5.

Let $\mathcal W_{ij}\gg_\rho\Omega_i M^4$ be the surviving weight of such a pair in (16), and $\mathcal W$ their total. By (14) and the bound $M^4$ on each piece-pair population,
$$
                       \mathcal W\gg_{\delta,\epsilon,\eta}
                                    n^2/\sqrt{\log(2M)} .
$$
Consider the sum of squared group weights in §6, thus counting ordered comparisons with product weights. The diagonal costs at most $\mathcal W$. By symmetry it suffices to bound the remaining comparisons with
$$
                          H_{ij}\ge H_{ik}
$$
and double the result. For this orientation use (8) with the unique direct rotation relating the displacements, taking
$$
                           T=H_{ij}^{\kappa}.
$$
Then $2\le T\le M^{\lambda/16}$ and $H_{ij}>T^{K_0}$. By the **direct** argument of §3 the small maps contribute at most $\mathcal W$, since each first arm has at most one such other target regardless of $k$. No size condition on $H_{ik}$ is needed for that assertion.

For all other direct rotations (18) and (19), bounding the second weight by one, give a cost for each $i,j$ summed over all $k$ of at most
$$
 O_{\rho,\xi}\left(m\, H_{ij}^{2\xi}\,\Omega_i M^4 H_{ij}^{-\kappa/4}\right)
                    \ll_{\rho,\xi} \mathcal W_{ij}.
$$
Here $m\le H_{ij}^{1/L}$ and $1/L+2\xi-\kappa/4<0$. The total squared group weight is therefore $O_{\rho,\xi}(\mathcal W)$. Cauchy–Schwarz gives $\gg_{\rho,\xi}\mathcal W$ occupied groups, and there are only boundedly many per pin and length. This proves (2).

## 8. Remaining case and checks

For the combined common denominator and containing square bound see [Overlapping grids §1](owned-grids.md#1-statement). The result allows $m$ to grow, but the containing square need not have positive density.

For example take $m$ growing polylogarithmically, with steps $A_i=p_i^{-1}I$ for distinct primes $p_i\ge M^{1/4}$. The translations may all be rational. Each off-diagonal change of step has height at least $M^{1/4}$, so for disjoint dense pieces (2) gives the sharp pin-sum scale. This includes the case of one quadratic coset where [the field-line bound](field-cosets.md) alone gives no information.

The argument does not handle a large collection of mutually small rational step changes with arbitrary shifts inside that coset. In particular the small-map argument loses its uniqueness if all matrices $A_i$ coincide. See [Shift heights](shift-heights.md) for a proposed further restriction on the translations after (3). The [common denominator argument](common-shifts.md) gives polynomial size for $m\ll\log M/\log\log M$. A count of separate ideals for each of the $m$ target pieces would lose a factor $m$ at a single length. The open problem [Erdős 604](https://www.erdosproblems.com/604) is unrestricted and no general grid decomposition is assumed.

Run the [standard-library checks](check_step_heights.py) with assertions and compare with the [saved output](step-heights-results.txt). The tests cover interpolation, height recovery, orthogonal composition, the two frequency projections and the split-prime grouping on small grids. They do not establish the uniform estimates or replace independent review.
