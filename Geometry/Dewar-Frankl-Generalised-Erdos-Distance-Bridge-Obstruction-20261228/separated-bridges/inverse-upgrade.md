# What few hinges force on all the points

Research draft for review · 27 December 2026

Let $P$ be a planar set of $n$ points. Write $D_z(U)$ for the number of positive radii from $z$ into $U$, $D(S,P)$ for the number of distinct positive distances between $S$ and $P$, and $D(P)=D(P,P)$. Let $H(P)$ count ordered pairs of arm lengths realized by three distinct points with one common center. Put

$$
 L=\log(2n),\quad R=n/\sqrt L,\quad \alpha=\log 2-\tfrac12.
$$

Suppose $H(P)\le C R^2$, with $C$ fixed. The [hinge iteration, §6](../hinge-transfer/iteration.md) proposes that a positive proportion of $P$ lies in a bounded arithmetic box in the sense of [Price, Definition 1.2](https://hexagonmath.org/pdf/2612.03581v1). **The applications to arbitrary sets below are conditional on that step and its inputs.** A separate input to the structural refinements is the argument in [Dave Goel, v2, Lemma 4.8 and §5](https://hexagonmath.org/pdf/2612.04101v2). These preprint arguments have not been certified here.

We separate these dependencies by taking as our starting assumption a normalized core. After a direct similarity there are a conjugation-stable nonreal field $K\subset\mathbb C$ from a fixed finite list, $d=[K:\mathbb Q]$, $B=n^{1/d}$ and a set

$$
 U\subseteq P\cap\mathcal O_K,\qquad |U|\ge c n,\qquad
 |\sigma x|\le A B\quad(x\in U,\ \sigma:K\hookrightarrow\mathbb C).       \tag{1}
$$

Goel's Lemma 4.8 gives (1) from the proposed box conclusion. A real field would give a line with $\gg n$ points, impossible for large $n$ by taking a pin at an end of this collinear subset. Constants below may depend on $C,c,A$ and the field list. We take $n$ sufficiently large in terms of these data.

## 1. Conclusions

* Every point lies in $K$. All of $P$ is covered by $O(\sqrt n)$ lines in each of two transverse directions, some line has $\gg\sqrt n$ points and every nonzero real plane polynomial of degree $k$ vanishes at $O(k\sqrt n)$ points of $P$. The height and denominator bounds are in §2.
* For every fixed $0<\epsilon<1$, there is $S\subset P$ with $|S|\ge (1-\epsilon)n$ such that after a further common integer scaling depending only on the data and $\epsilon$, all of $S$ is integral in $K$ with conjugates $O_\epsilon(B)$. Thus $|S+S|\ll_\epsilon n$. Moreover $D_z(U)\gg_\epsilon R$ for every $z\in S$ and $D(S,P)\ll_\epsilon R$. The latter includes distances across the exceptional set boundary.
* With $T=\log L$, we obtain the following bound for distances on the **entire** set, including pairs of exceptional points,

$$
       D(P)\ll R\, T^\alpha\exp\big(O(\sqrt{\log T})\big).             \tag{2}
$$

In fact all but $O(\sqrt{L/\log L})$ pins see at least $R\, T^{-\alpha}\exp(-O(\sqrt{\log T}))$ distinct positive distances into $U$. This last statement and (2) need only (1) and the hinge hypothesis. They do not require the height or projection estimates of §2.

The obstruction to replacing (2) by $O(R)$ in this argument is the contribution of the small split primes at sparse pin sets. Even the stronger bound $D(P)\ll R$ in this regime would leave open the sharp pinned conjecture for sets with unbounded $H(P)/R^2$.

## 2. Localizing the number-field argument

For every $z\in P$ the unequal ordered pairs of radii at $z$ are injective hinges, so

$$
 D_z(U)\le D_z(P)\le 1+\sqrt{H(P)}\ll R.                            \tag{3}
$$

There are three distinct equidistant targets in $U$, necessarily noncollinear. Two independent perpendicular bisector equations solve for $z$ and $\bar z$ over $K$. Indeed for targets $x_i$ and $x_0$ the left sides are $z(\bar x_i-\bar x_0)+\bar z(x_i-x_0)$ and the right sides are $x_i\bar x_i-x_0\bar x_0$. Thus $z\in K$. We will also use the following coarse consequence independently of Goel. The determinant $\Delta\ne0$ is integral with all conjugates $O(B^2)$ and the numerator for $z$ has conjugates $O(B^3)$. The nonzero integer norm gives a lower bound $\gg B^{-2(d-1)}$ for every $|\sigma\Delta|$. Consequently for some integer $1\le b_z\le n^{O(1)}$ we have $b_z z\in\mathcal O_K$ and $|\sigma z|\le n^{O(1)}$ uniformly. One may take $b_z=|N_{K/\mathbb Q}\Delta|$.

Write $\tau$ for conjugation, $F=K^\tau$, $m=[F:\mathbb Q]=d/2$ and choose $\omega\in\mathcal O_K\setminus F$ once per field. Use the coordinates $\phi(z)=(u,v)$ defined by $z=u+v\omega$, $u,v\in F$. The fixed integer homothety in Goel §5.1 ensures $\phi(U)\subseteq\mathcal O_F^2$, changing $A$ by a bounded factor. Put

$$
 Q(z)=N_{F/\mathbb Q}\{a\in\mathcal O_F:a\phi(z)\in\mathcal O_F^2\},
 \quad
 h(z)=\prod_{\rho:F\hookrightarrow\mathbb C}
       \max(1,|\rho u|/B,|\rho v|/B).
$$

Here $N$ on an ideal is its absolute norm and both embeddings of a complex pair are included. In these coordinates the conclusions of Goel's Theorems 5.2, 5.5 and 5.6 give

$$
 Q(z)h(z)\le L^\alpha \exp(O(\sqrt{\log L})),\qquad
 \left|\pi\{z\in P:X\le Q(z)h(z)<2X\}\right|
 \le \sqrt n/X^2\quad (X\ge X_0)                                  \tag{4}
$$

for each coordinate projection $\pi$. We are using the **proofs** there with a local hypothesis. Applying those theorem statements directly would assume a global bound we do not have. Here are the substitutions.

1. Goel's (5) is exactly (1). In (8) the number of ordered equidistant distinct targets from a pin is at least $|U|^2/(1+D_z(U))-|U|\gg n\sqrt L$ by (3). This same lower bound holds with changed constant on every subset of at least $|U|/2$ targets. It supplies Step 1 of §5.3 and the repeated application after the typical endpoint selection in §5.4. The lattice and weighted pair upper bounds count targets for a single pin. The preliminary $Qh\ll\sqrt L$ from §5.3 is thus available throughout §5.4.
2. In the proof of Theorem 5.6, the core, bounded list of fields and preliminary $Qh$ bound suffice to choose the projected pins and run Steps 1–3. In Step 4 the survivors are targets in $U$ for **one** $z\in P$, with bounded multiplicity at every distance. Consequently that step gives $D_z(U)\gg R\sqrt{\log X}$, contradicting (3) for large $X$. No estimate for the union of the distance sets is needed.

For $Qh<X_0$, the coordinates have $O(\sqrt n)$ values by clearing the bounded integer $Q$ and counting in a fixed integral basis of $\mathcal O_F$, since $B^m=\sqrt n$. Summing (4) gives the same order for each projection on all of $P$. The two families of parallel lines and the rich line follow. In real coordinates $(u,v)$, a polynomial of degree $k$ vanishes identically on at most $k$ vertical lines, each with $O(\sqrt n)$ points, and meets each remaining vertical fiber in at most $k$ points. This gives the curve bound.

Multiplying the two projection bounds on each shell and summing dyadically yields

$$
           |\{z\in P:Q(z)h(z)\ge X\}|\ll n/X^4\quad(X\ge X_0).       \tag{5}
$$

For a prescribed $\epsilon$ take $X\gg 1+\epsilon^{-1/4}$ so the tail has at most $\epsilon n/2$ points. On the complement clear the denominators by $\operatorname{lcm}(1,\ldots,\lceil X\rceil)$, since $Q(z)\phi(z)$ is integral. All conjugates of the scaled points are $O_\epsilon(B)$. The sumset lies in an integral coefficient cube of side $O_\epsilon(B)$ in dimension $d$, giving the doubling claim.


## 3. Pin families at two different densities

We prove a quantitative estimate for exceptional pins. For $s\ge e$ write

$$
              g(s)=(\log s)^\alpha\exp(C_1\sqrt{\log\log s}).
$$

With suitably large fixed $C_1,M_0$, we claim

$$
\begin{aligned}
 |\{z\in P:D_z(U)< R/g(M)\}|&\ll n/M &&(M_0\le M\le L),\\
 |\{z\in P:D_z(U)< R/g(L)\}|&\ll \sqrt{L/\log L}.
\end{aligned}\tag{6}
$$

Only the first line uses (5). The second follows using just the coarse determinant estimates after (3). In fact it bounds the bad pins in the whole plane, even without assuming the hinge bound. By definition each candidate bad pin sees $o(n)$ radii into $U$, giving three targets on a circle and hence the same determinant estimates. Although the second line allows a growing loss in the number of radii, the exceptional set is much smaller.

For the first line discard $Qh>M$ using (5). If at least $n/M$ bad pins remain, fix a common integer $Q_0=Q(z)\le M$ by pigeonholing. This gives a family $Z$ of at least $n/M^2$ distinct bad pins with $Q_0 z$ integral of conjugates $O(BM)$. Put $Y=M^{d+4}$. For the second line take any family $Z$ of at least $C_2\sqrt{L/\log L}$ bad pins and put $Y=L^2$. Here $C_2$ is a sufficiently large fixed constant. We derive a contradiction for either family.

### 3.1. Sieve and correlations

Use split prime ideals $\mathfrak p$ of $F$ in $K$ of norms $Y<q=N\mathfrak p\le n^\eta$, for a sufficiently small fixed $\eta>0$. Designate one of the two primes $\mathfrak P,\tau\mathfrak P$ over each $\mathfrak p$ once for all pins. A target $x\in\mathcal O_K$ passes at $z$ if it avoids the residue of $z$ at each designated prime. Omit the test at $\mathfrak p$ if $z$ has negative valuation on either side. The omitted pair then has a fixed valuation on that side for all integral targets. There are no omissions for the first family since $q>Q_0^d$. For the second family the omitted primes lie over divisors of $b_z$, with total reciprocal weight $O(L/Y)$ by the norm bound.

Let $\Omega=\prod_{\mathfrak p}(1-1/q)$ before omissions. Then

$$
             \Omega\asymp_\eta \sqrt{\log Y/L}.                     \tag{7}
$$

Indeed $\sum_{q\le y,\,\mathrm{split}}1/q=\tfrac12\log\log y+O_K(1)$ follows from the prime ideal Mertens estimate in $K$ as in Goel §5.4. Each split pair contributes twice, the inert contribution is bounded by a convergent series and the ramified primes are finite. The single-pin density $\Omega_z$ after omissions is between $\Omega$ and $(1+o(1))\Omega$ uniformly.

Here and below the densities before counting points refer to independent uniform local residues. For pins $z,z'$ let $I_{\mathfrak p}$ indicate that both tests apply and their residues agree. The two-pin density is at most

$$
          \Omega_z\Omega_{z'}\exp\Big(2\sum I_{\mathfrak p}/q\Big).   \tag{8}
$$

For the second family the sum is $O(L/Y)$ **for each distinct pair**. Every indicated prime divides the nonzero algebraic integer $b_z b_{z'}(z-z')$ of absolute norm at most $n^{O(1)}$. For equal pins use the exact density $\Omega_z$. After averaging and dividing by $\Omega^2$, the diagonal contributes $O(1/(|Z|\Omega))=O_\eta(1/C_2)$.

For the first family even including equal pins, the mean of $I_{\mathfrak p}$ is $O(M^{d+2}/q)$. For fixed $z$ the possible integral $Q_0 z'$ lie in a single class modulo $\mathfrak P$ in a coefficient cube of side $O(BM)$. Tiling by cubes of side $q\le B$ bounds their count by $O(nM^d/q)$, and $|Z|\ge n/M^2$. For $Y_j=Y^{2^j}$ put $S_j=\sum_{Y_j<q\le Y_j^2}I_{\mathfrak p}/q$ over testing primes. Then $S_j=O(1)$ and $\mathbb E S_j\ll M^{d+2}/Y_j$ by the prime ideal estimate. Telescoping the exponential over these blocks gives

$$
 \mathbb E\exp(2\textstyle\sum_j S_j)-1
 \le \sum_j \exp(O(j+1))\,\mathbb E S_j
 \ll M^{d+2}/Y\ll M^{-2}.
$$

Thus in either case the mean two-pin density is at most $(1+\delta)\Omega^2$ for any prescribed small constant $\delta>0$, taking $M_0,C_2,n$ sufficiently large after $\eta$ is fixed.

### 3.2. Counting in the ambient lattice

Here are details of the passage to counts, including the moment estimate used below. We follow the block sieve in Goel's proof of Theorem 5.6, Step 2, based on Price §26.3. Let $\mathcal A$ be a coefficient cube of side $\asymp B$ in an integral basis of $\mathcal O_K$, containing $U$, with $a=|\mathcal A|\asymp n$. For one or two pins the passing count lies within relative error $\delta$ of $a$ times the local density for sufficiently small fixed $\eta$. The same estimate holds for a translate of any fixed nondegenerate parallelepiped dilated by $B$, using volume in coefficient coordinates.

To verify this, partition tests into blocks $2^{-j-1}\eta\log n<\log q\le 2^{-j}\eta\log n$. Their excluded proportions are at most $2/q$ with sum bounded by a field constant $C_3$ in each block. In each block take the alternating inclusion-exclusion polynomial $V_j$ up to even order $k_j=2(k_0+j)$ in the exclusion indicators and let $E_j$ be the unsigned term of order $k_j+1$. The passing indicator is between

$$
     \prod_j V_j-\sum_j E_j\prod_{i\ne j}V_i
     \qquad\text{and}\qquad V=\prod_j V_j.
$$

This follows by the two Bonferroni inequalities and telescoping with nonnegative upper polynomials. Under independent residues the block survival density is bounded below by a positive constant and $\mathbb E E_j\le C_3^{k_j+1}/(k_j+1)!$. A sufficiently large fixed $k_0$ makes both expectations within relative error $\delta/2$ of the true density. Choose $\eta$ so that $\eta\sum_{j\ge0}(k_j+1)2^{-j}<1/(4d)$. The product of norms in any monomial is at most $n^{1/(4d)}$.

Tiling by integral cubes of side this product gives the exact Chinese remainder proportions on full cubes, as an ideal norm annihilates its residue ring. The sum of absolute local means of all terms is bounded by $(1+\#\text{blocks})\prod(1+2/q)\le L^{O(1)}$. The boundary cost per monomial is at most $O(n^{-1/(2d)})$ times its unsigned local mean in relative volume units. Indeed one may also include congruences at the small primes with combined modulus of norm $Y^{O(1)}=L^{O(1)}$ by multiplying the tile side by that norm. The ratio to $B$ is then at most $n^{-1/(2d)}$ for large $n$, and full boundary tiles bound the error. This proves the assertion since all the local survival densities are at least $L^{-O(1)}$.

In particular for any nonnegative polynomial weight $W$ in small-prime congruence indicators whose expansion has $L^{O(1)}$ terms and coefficients bounded by $L^{O(1)}$, each term involving moduli of combined norm $Y^{O(1)}$, one has for a single pin

$$
 \frac1a\sum_{x\in\mathcal A}1_{\mathrm{pass\ at\ }z}(x) W(x)
 \le (1+\delta)\Omega_z\,\mathbb E_{\mathrm{loc}} W
       +O(n^{-1/(2d)} L^{O(1)}).                                  \tag{9}
$$

Use the **same** upper polynomial $V$ multiplied by $W$, then expand. Independence separates the two local means. The lattice error is bounded termwise in absolute value, so cancellation in a centered moment costs no factor in the main term.

Let $f(x)$ be the fraction of pins at which $x$ passes. By (8) and the lattice counts its mean on $\mathcal A$ is at least $(1-\delta)\Omega$ and its mean square at most $(1+\delta)^2\Omega^2$. Thus the mean of $(f-\Omega)^2$ is at most $5\delta\Omega^2$ for $\delta<1$. Choosing $\delta$ small enough in terms of $|U|/a$ and using Cauchy–Schwarz yields

$$
                \sum_{x\in U}f(x)\ \ge\ |U|\Omega/2.                \tag{10}
$$


### 3.3. The cost of the small primes

For each pin, retain only passing $x$ for which

$$
               |\sigma(x-z)|\asymp\max(B,|\sigma z|)
                  \quad\text{at every embedding }\sigma.             \tag{11}
$$

This loses at most $|U|\Omega/8$ from $U$ per pin. Indeed the upper bound is automatic by (1), as is the lower bound when $|\sigma z|>2AB$. Otherwise $|\sigma(x-z)|<rB$ restricts $x$ to a slab in the cube, enclosed in a translate of a fixed parallelepiped dilated by $B$ of volume $O(rn)$, using a nonzero real linear functional from that embedding. Apply §3.2 with $r$ fixed sufficiently small and sum over embeddings. In particular $x\ne z$.

Let $\mathcal D_z$ consist of both primes of $K$ above each split $\mathfrak p$ with $q\le Y$ at which $z$ is integral on both sides. For $\mathfrak P\in\mathcal D_z$ put $k_q=\lceil 4\log Y/\log q\rceil$ and define

$$
   J_z(x)=\sum_{\mathfrak P\in\mathcal D_z}
             \sum_{e=1}^{k_q}1_{v_{\mathfrak P}(x-z)\ge e}.
$$

The valuation is normalized to take integer values on $K^\times$. Each indicator is one local class of density $q^{-e}$, with modulus of norm at most $Y^5$. Under independent local residues, grouping powers at each prime,

$$
 \mu_z=\mathbb E J_z\le \sum_{\mathfrak P\in\mathcal D_z}1/(q-1)
        \le \log\log Y+O(1),\qquad
 \operatorname{Var}(J_z)\ll 1+\log\log Y.
$$

Indeed the contribution to the variance from one prime is at most $\sum_{e\ge1}(2e-1)q^{-e}\ll 1/q$. This counts both primes above each split place and uses the prime sum from (7). Apply (9) to $W=(J_z-\mu_z)^2$, whose terms have moduli of norm at most $Y^{10}$. The aggregate number of passing points reaching the truncation at any prime is $O(a\Omega Y^{-3})+o(a\Omega)$, by (9) applied to the sum of the last indicators, since $q^{-k_q}\le Y^{-4}$ and $|\mathcal D_z|=O(Y)$. Chebyshev's inequality now allows us to impose

$$
 \sum_{\mathfrak P\in\mathcal D_z}v_{\mathfrak P}(x-z)
       \le \log\log Y+C_4\sqrt{\log\log Y}                          \tag{12}
$$

with a further loss at most $|U|\Omega/8$ per pin, for sufficiently large $C_4,M_0,n$. We may take $C_4$ independently of $M$.

By (10) some $z\in Z$ has at least $|U|\Omega/4$ retained targets. At a fixed positive distance the element $(x-z)\tau(x-z)$ is fixed, so at each split pair the valuation sum is fixed, and elsewhere the valuation itself is fixed. If $z$ is nonintegral on either side, the corresponding valuation is fixed by $z$ alone. If the pair is tested, the designated valuation is zero. At untested integral pairs of norm $>n^\eta$, there are at most $O(1/\eta)$ prime factors with multiplicity in total, since $b_z(x-z)$ is integral of nonzero absolute norm at most $n^{O(1)}$. These pairs give $O_\eta(1)$ possible allocations. For the small pairs the number of allocations is bounded by

$$
 \prod_{\mathfrak p}(j_{\mathfrak p}+1)
 \le 2^{\sum j_{\mathfrak p}}
 \le (\log Y)^{\log 2}\exp(O(\sqrt{\log\log Y})),
$$

where $j_{\mathfrak p}$ is the nonnegative valuation sum in (12). Once all valuations have been assigned, any two nonzero displacements with those valuations have ratio a unit of $\mathcal O_K$. By (11) all its conjugates are bounded. Only boundedly many such units exist by integral lattice counting. Thus the preceding allocation bound controls multiplicity up to a constant.

Dividing the retained count by this multiplicity and using (7) gives

$$
       D_z(U)\gg R\,(\log Y)^{-\alpha}
                           \exp(-O(\sqrt{\log\log Y})).
$$

For the first family $\log Y=(d+4)\log M$, and for the second $\log Y=2\log L$. Taking $C_1$ sufficiently large contradicts the definition of the bad pins in both cases, proving (6).

## 4. Returning from pins to the total distance count

For any $S\subseteq P$ with $D_z(U)\ge b>1$ on $S$, fix for each length in $D(S,P)$ a witnessing segment with one endpoint $z$ in $S$. Each of the other radii at $z$ supplies an injective hinge with this first length. Distinct first lengths use disjoint records. Therefore

$$
       D(S,P)\le \frac{H(P)}{b-1},
       \qquad
       D(P)\le \frac{H(P)}{b-1}+\binom{|P\setminus S|}{2}.          \tag{13}
$$

For the near-full conclusion intersect the subset after (5) with the good pins from the first line of (6) for a sufficiently large fixed $M$ depending on $\epsilon$. This costs at most a further $\epsilon n/2$ and gives $D(S,P)\ll_\epsilon R$. For the entire set take the second line of (6) with $b=R/g(L)$ in (13). The pairs within the exceptional set cost $O(L/\log L)=o(R)$. This proves (2).

