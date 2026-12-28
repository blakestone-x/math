# Small sums with a dilate via adaptive finite-place digits

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Rotation spaces](rotation-spaces.md) · [Dilate height](dilate-height.md) · [Checks](check_adaptive_digits.py) · [Output](adaptive-digits-results.txt)

## 1. An almost quadratic threshold

Take a nonempty finite $A\subset\mathbb C$ of size $a$, a scalar $\lambda\in\mathbb C^\times$, $K\ge1$ and $k=\log(2K)$. We propose
$$
     |A+\lambda A|\le Ka,\qquad
     \log a\ge C k^2\log(2+k)
        \quad\Longrightarrow\quad
     \lambda\text{ algebraic},\quad
     [\mathbb Q(\lambda):\mathbb Q]\ll k,\quad
     \log M(\lambda)\ll k.                                               \tag{1}
$$
All constants are absolute, with $C$ sufficiently large. With the primitive integral minimal polynomial written as $b\prod_{j=1}^d(X-\lambda_j)$, $b>0$, the Mahler measure is $M(\lambda)=b\prod_j\max(1,|\lambda_j|)$. All logarithms are natural unless marked otherwise.

More precisely, under the same hypotheses there is a rational subspace $W\subset\mathbb C$ with
$$
  H(X\bmod W)\ll k^2\log(2+k),\qquad
  (\dim_{\mathbb Q} W)(1+h(\lambda))\ll k,                                \tag{1a}
$$
where $X$ is uniform on $A$ and $h(\lambda)=d^{-1}\log M(\lambda)$ is absolute logarithmic height. In particular a substantial number of independent directions required to account for most of the entropy strengthens the height estimate.

This lowers the cubic size threshold of [Dilate height](dilate-height.md). The method is different. The transition from a compact open subgroup $H$ to $\lambda H$ at the contracting finite places costs at most $k$ in entropy. When its contribution to doubling is too small to pay for the transition, we expose a **quotient** of those digits on which the entropy itself is small. The resulting subgroup is again stable under multiplication by $\lambda$. The finite-place argument alone works at a quadratic threshold. To include all Archimedean absolute values we apply it to a short polynomial in $\lambda$ chosen in §4.

For the list problem in [Consecutive heights](consecutive-heights.md), one may replace its size requirement by
$$
                     L\ge C_\delta k^2\log(2+k),\qquad k=\log(2m).         \tag{2}
$$
Section 6 supplies the degree-weighted coefficients required there using (1a) on the root pieces, and the degree-weighted height estimates in Dilate height (7)–(8) under (2). Using only (1) on a path scalar would give a bound weighted by its own degree, which could be too small.

## 2. Which digits to expose

For finite-valued random variables on an abelian group let $H(X)$ be Shannon entropy and
$$
                      d(X,Y)=H(X'-Y')-\tfrac12 H(X)-\tfrac12 H(Y),
$$
where $X',Y'$ are independent copies of the marginals. We use the triangle inequality for this distance and [Green–Manners–Tao, *Sumsets and entropy revisited*, Proposition 1.3](https://arxiv.org/abs/2306.13403). In particular, for sufficiently small absolute $\epsilon_0>0$, if $d(X,X)\le\epsilon_0$ then some uniform subgroup law $U_D$ satisfies $d(X,U_D)\le12d(X,X)$. Also $d(X,Y)\ge |H(X)-H(Y)|/2$ by conditioning on either summand.

Consider a finite abelian group $G$, a finite probability vector $(p_i)$ and a family of variables $U_i$ in $G$. For a subgroup $D\le G$ write
$$
  h_D=\sum_i p_i H(U_i\bmod D),\qquad
  \delta_D=\sum_{i,j}p_i p_j\,d(U_i\bmod D,U_j\bmod D).
$$
The subscript zero denotes the trivial subgroup.

**Lemma.** Suppose $h_0\le B$ and $\log|G|> B+1$. Some proper subgroup $D<G$ has
$$
                              h_D\ll (1+B)\delta_D,\qquad\log|D|\le B+1 .                     \tag{3}
$$

If $\delta_0$ is sufficiently small there is a subgroup $D$ with
$$
                      \sum_i p_i d(U_i,U_D^{\rm unif})\le25\delta_0.     \tag{4}
$$
Here $U_D^{\rm unif}$ denotes the uniform subgroup law, in distinction to the given variables. Indeed choose $i_0$ with $\sum_jp_jd(U_{i_0},U_j)\le\delta_0$. By the triangle inequality $d(U_{i_0},U_{i_0})\le2\delta_0$, so the cited result and another triangle inequality give (4). If $\delta_0$ is below a sufficiently small absolute constant, $D$ is proper, since the left side for the whole group is $(\log|G|-h_0)/2>1/2$. Also
$$
             d(U_i,U_D^{\rm unif})=H(U_i\bmod D)
                         +\tfrac12(\log|D|-H(U_i))
                                \ge\tfrac12 H(U_i\bmod D).
$$
In particular $h_D\le50\delta_0$ and $\log |D|\le h_0+50\delta_0\le B+1$.

To charge the **actual** quotient cost, observe that any family on any finite abelian group with mean entropy $h\le(\log 2)/4$ and mean distance $\delta$ satisfies $h\ll\delta$. For $\delta$ larger than a fixed small constant this is immediate. For smaller $\delta$, (4) applied to that family must give the trivial subgroup, since a nontrivial subgroup would cost at least $(\log 2-h)/2$ in mean distance. The trivial subgroup costs $h/2$. Apply this observation in $G/D$ to the preceding $D$ when $\delta_0$ is sufficiently small. This proves (3). For all remaining $\delta_0$ simply use the trivial subgroup, with $h_0\le B$.

## 3. A finite-place inverse estimate

For an algebraic number $T\ne0$, write $F=\mathbb Q(T)$ and let
$$
   b_+(T)=\sum_{\mathfrak p:\ v_{\mathfrak p}(T)>0}
                       v_{\mathfrak p}(T)\log N\mathfrak p ,
$$
with integral ideal orders. Thus $b_+(T)$ is the log norm of the numerator ideal of $T$ in $F$. For the moment use arbitrary upper bounds $B,J\ge0$ such that
$$
                 |A+TA|\le e^B a,\qquad |A-A|\le e^J a .
$$
We claim
$$
          \log a>C_1(1+B)J\qquad\Longrightarrow\qquad b_+(T)\le B+1.       \tag{5}
$$

More generally there is an $F$-linear subspace $V$ of the $F$-span of $A$ such that
$$
          H(X\bmod V)\le C_1(1+B)J,\qquad
          (\dim_F V)b_+(T)\le B+1,                                        \tag{5a}
$$
where $X$ is uniform on $A$. This implies (5) since $V=0$ would give entropy $\log a$.

Identify the $F$-span of $A$ with $F^r$. If $r b_+(T)\le B+1$, take the whole space. Otherwise take the additive group
$$
                     \mathcal R=\prod_{v_{\mathfrak p}(T)>0}F_{\mathfrak p}^r
$$
of the indicated local completions in $r$ coordinates, with $F^r$ embedded diagonally. Start with a compact open additive subgroup $H$ containing $A$ and satisfying $TH\subseteq H$, for instance a product of sufficiently large fractional ideal balls. At every step we maintain compactness, openness and $TH\subseteq H$. Then $G=H/TH$ has
$$
                            \log|G|=r b_+(T)>B+1
$$
by the scaling of additive Haar measure at these places.

Let $X,Y$ be independent and uniform on $A$. Write $X_H=X\bmod H$. The entropy in the next sector is at most $B$. Indeed
$$
 \begin{aligned}
     \log a+B\ \ge\ H(X+TY)
       &\ge H(X_{TH})+H(Y\mid Y_H),\\
     H(X_{TH})-H(X_H)&\le B .                                             \tag{6}
 \end{aligned}
$$
For the first term on the right condition the sum modulo $TH$ on $Y$. For the remaining entropy given the sum modulo $TH$, condition additionally on $X$, so the coset of $Y$ modulo $H$ is specified.

For each value $i$ of $X_H$ take a representative of its coset and subtract it in the conditional law of $X$, reducing modulo $TH$ to obtain $U_i$ in $G$. Use the probabilities $p_i=\Pr(X_H=i)$. The left side of the second line of (6) is exactly $h_0$ from §2. Choose $D$ by (3) and let $H'$ be its preimage in $H$. This is a **strict** refinement, still compact open, with $TH'\subseteq TH\subseteq H'$. It satisfies
$$
 \begin{aligned}
  H(X_{H'})-H(X_H)&= h_D,\\
  H((X-Y)_{H'})-H((X-Y)_H)&\ge h_D+\delta_D .
 \end{aligned}
$$
For the second line, condition the additional digits on the two individual cosets modulo $H$. Given these cosets, the two laws are independent, with their difference in $G/D$ up to a fixed translate. Consequently the sum of $\delta_D$ over any number of steps is at most $H(X-Y)-H(X)\le J$. Indeed the difference of the two projected entropies starts at zero and never exceeds this bound, since
$H(X-Y\mid (X-Y)_H)\ge H(X\mid X_H)$ by conditioning also on $Y$.

### How many directions can survive?

Continue the process indefinitely, writing $H_i$ for the successive subgroups and $D_i\subset H_i/TH_i$ for the retained subgroups, so $H_{i+1}$ is the preimage of $D_i$. This is possible since the index of $TH_i$ in $H_i$ is constant. The partition on $A$ eventually stabilizes by finiteness. Take $V$ to be the $F$-span of the differences of sites still in a common class of the final partition, and write $s=\dim_F V$. Since this partition determines $X\bmod V$, (3) and the bound on the sum of the $\delta_D$ give the first inequality of (5a).

Let $V_{\rm loc}$ be the product of the spans of $V$ over the indicated completions. The intersections $H_i\cap V_{\rm loc}$ eventually stabilize. Indeed choose $s$ surviving differences forming an $F$-basis of $V$. Each $H_i$ contains their $\mathbb Z[T]$-span by stability, hence its closure. This closure contains an open subgroup of $V_{\rm loc}$. To see this explicitly, identify $V$ with $F^s$ via the chosen basis, put $d=[F:\mathbb Q]$ and group the selected places by rational prime $p$. On each of the $s$ coordinates, the $\mathbb Q_p$-linear map
$$
      \mathbb Q_p^d\longrightarrow\prod_{\mathfrak p\mid p,\ v_{\mathfrak p}(T)>0}F_{\mathfrak p},
           \quad (c_j)_{j<d}\longmapsto \sum_{j<d}c_jT^j
$$
is onto by the power basis and the standard factorization
$F\otimes_{\mathbb Q}\mathbb Q_p=\prod_{\mathfrak p\mid p}F_{\mathfrak p}$. Its image of $\mathbb Z_p^d$ contains an open subgroup by choosing a basis from the columns. The products of these images are in the closure by the Chinese remainder theorem on the integer coefficients at the finitely many rational primes. This gives a common open subgroup of all the intersections. It has finite index in the first compact intersection, proving stabilization.

For all sufficiently large $i$, let $J_*=H_i\cap V_{\rm loc}=H_{i+1}\cap V_{\rm loc}$. Its image modulo $TH_i$ is in $D_i$. Since $T$ preserves $V_{\rm loc}$ bijectively, $TH_i\cap V_{\rm loc}=T J_*$. Thus
$$
                    s b_+(T)=\log[J_*:T J_*]\le\log |D_i|\le B+1
$$
by scaling in $s$ dimensions and (3). This proves (5a). It matters here that $F$ is generated by $T$. Using (5a) over a larger field without accounting for the degree of the extension would not be justified.

For a transcendental $T$ the size hypothesis of (5) is impossible. Project the finite-dimensional $\mathbb Q(T)$-span of $A$ to $\mathbb Q(T)$ by a linear map injective on $A$, avoiding finitely many proper hyperplanes over an infinite field. Then specialize $T$ to an arbitrarily large positive integer avoiding the finitely many poles and collisions among sites. Neither sumset upper bound increases and the numerator norm becomes arbitrarily large, contradicting (5).

## 4. A short polynomial detecting all Archimedean expansion

For an algebraic $\lambda$ of degree $d$, there is a monic integral polynomial $P$ of degree $1\le t\ll\log(2+d)$, with all coefficients bounded in absolute value by an absolute constant, such that
$$
 \begin{gathered}
        T=P(\lambda)\ne0,\qquad \mathbb Q(T)=\mathbb Q(\lambda),\\
        \sum_{j=1}^d\log|P(\lambda_j)|
             \ \ge\ t\sum_{j=1}^d\log^+|\lambda_j|-O(td).                 \tag{7}
 \end{gathered}
$$
For bounded $d$ use $P(X)=X-r$ with $r$ one of $0,\ldots,d$ at distance at least $1/3$ from every conjugate. Such a choice exists since each conjugate excludes at most one integer. For $|\lambda_j|\ge 2(d+1)$ use $|\lambda_j-r|\ge|\lambda_j|/2$ and for the other values use the distance bound. Here and below the cutoff for bounded $d$ is absolute.

For sufficiently large $d$, take a prime $t$ between $8\log_2 d$ and $16\log_2 d$ by Bertrand's postulate. Then $t^2<d$. There are $(2^t-2)/t>d^2+d$ monic irreducible polynomials of degree $t$ over $\mathbb F_2$, by counting the elements of $\mathbb F_{2^t}$ outside $\mathbb F_2$ in their Frobenius orbits. For each such reduction consider all its monic degree-$t$ lifts with lower coefficients in $\{0,1,2,3\}$.

### Keeping the full field

For two distinct conjugates $z,z'$ at most one reduction has a lift $P$ with $P(z)=P(z')$. Otherwise take another such lift $Q$ of a different reduction and put $R=P-Q$. Then $1\le r=\deg R<t$, since the two reductions have constant term one and are different. At $(z,z')$ both polynomials
$$
            \frac{P(X)-P(Y)}{X-Y},\qquad \frac{R(X)-R(Y)}{X-Y}
$$
vanish. Their leading homogeneous parts are coprime over $\mathbb C$, since the nonidentity $t$th and $r$th roots of unity are disjoint. If $r=1$ the second polynomial is constant nonzero. Otherwise Bézout gives at most $(t-1)(r-1)$ common points, since coprime leading parts imply no common factor. But conjugating the pair in the splitting field gives at least $d$ points, by transitivity on the first coordinate. This is impossible. Discarding at most $\binom d2$ reductions ensures that every remaining lift has distinct values at all the conjugates. In particular the field is preserved, and the value is nonzero since $t<d$.

### Avoiding extremely small evaluations

For each $z$ put $R_z=\max(1,|z|)$ and $w_z(P)=|P(z)|/R_z^t$. When $|z|\ge5$ the leading monomial dominates and $w_z(P)\ge1/4$. When $|z|\le1/5$ the nonzero constant term gives the same bound. For $1/5\le|z|\le5$, at most one reduction has a lift with
$$
                       w_z(P)<\exp(-C_2 t\log(2+t))                       \tag{8}
$$
for a sufficiently large absolute $C_2$. Indeed lifts $P,Q$ from different reductions have nonzero integral resultant, since their reductions are coprime and both leading coefficients are one. The adjugate of the Sylvester matrix gives $UP+VQ$ equal up to sign to the resultant, with $U,V$ of degrees $<t$ and coefficients bounded by $(2t)!\,3^{2t}$. This follows also by writing the matrix of the map $(U,V)\mapsto UP+VQ$ and using the adjugate on the constant polynomial. Hence at $|z|\le5$ the two values cannot both satisfy (8). Discarding at most $d$ further reductions leaves at least one.

Fix any remaining reduction and choose each lower coefficient of its lift independently by adding either zero or two to its binary representative with equal probabilities. For $1/5\le|z|\le5$,
$$
                       \Pr(w_z(P)<10^{-t})\ll t^{-1/2}.                   \tag{9}
$$
Indeed every random step $2z^i/R_z^t$, $0\le i<t$, has modulus at least $2\cdot5^{-t}$. Project onto either the real or imaginary coordinate, choosing one with at least $t/2$ projected steps of magnitude at least $\sqrt2\,5^{-t}$. Flip the corresponding bits to make the steps positive and freeze the other bits. An interval of length $2\cdot10^{-t}$ then contains an antichain of subsets of the remaining steps, since any proper inclusion increases the sum by more than the interval length. The antichain has probability $O(1/\sqrt t)$ by the middle binomial bound. For clarity, on a random maximal chain of subsets its expected number of members is at most one, and each particular subset occurs on that chain with probability at least the reciprocal of the middle binomial coefficient.

By (8)–(9), $\mathbb E\log^+(1/w_z(P))\ll t+t\log(2+t)/\sqrt t\ll t$ at each conjugate. Sum and choose a lift realizing at most the mean total deficit. This proves (7).

## 5. Completing the inverse estimate

Assume the hypotheses of (1). By Ruzsa's triangle inequality $|A-A|\le K^2a$, and by Plünnecke–Ruzsa $|lA-l'A|\le K^{2(l+l')}a$ for nonnegative integers $l,l'$. In particular $|A+A|\le K^4a$.

For the degree bound we recall [Rotation spaces §2](rotation-spaces.md). Apply it with ambient size $a$, doubling exponent four and parameter $\max(2,K)$. Its common interval of length $\gg(\log a)/k$ gives a positive-dimensional rational subspace $V_A(s)$ of dimension $O(k)$ for the uniform law on $A$. The argument there uses the dimension theorem of Manners in the form of [Green–Manners–Tao, Theorem 1.8](https://arxiv.org/abs/2306.13403). By Rotation spaces (5), $V_A(s)=V_{\lambda A}(s)=\lambda V_A(s)$ except on a set of parameters of measure at most $2\log K$. Our interval is larger when $C$ is sufficiently large. The powers of $\lambda$ applied to any nonzero element of this invariant space therefore give algebraicity and $d\ll k$.

Apply (5) to $\lambda^{-1}$ using $B=\log K$ and $J=2\log K$, since $|A+\lambda^{-1}A|=|A+\lambda A|$. This gives
$$
                           \log b=b_+(\lambda^{-1})\ll k .                \tag{10}
$$
To recall the identity, for each rational prime $p$ the maximum $p$-adic coefficient norm of the primitive minimal polynomial is one. By multiplicativity of this norm over the splitting field it equals $|b|_p\prod_j\max(1,|\lambda_j|_p)$. Multiplicativity follows by normalizing each factor to norm one and reducing modulo the maximal ideal. Counting the embeddings above each place with local degree as multiplicity yields $v_p(b)=\sum_{\mathfrak p\mid p} f_{\mathfrak p}\max(0,-v_{\mathfrak p}(\lambda))$, where $f_{\mathfrak p}$ is the residue degree. This proves (10).

Take $P$ from (7). We have
$$
                           |A+P(\lambda)A|\le a\exp(O(tk)).                \tag{11}
$$
Here is the covering argument. Put $S=A-A$. Whenever $|A+D|\le Ma$, a maximal disjoint family of translates of $A$ by elements of $D$ gives a covering of $D$ by at most $M$ translates of $S$. Thus $\lambda A$ is covered with at most $K$ translates, so $\lambda S$ is covered with at most $K^2$ translates of $2S$. For each coefficient $c$ of $P$, $2S+cA$ is covered by $K^{O(1)}$ translates of $S$ by the signed sumset bound, since the coefficients are absolutely bounded. Starting with the leading copy of $A$, contained in a translate of $S$, perform $t$ operations $D\mapsto\lambda D+cA$ with the successive coefficients of $P$. The number of covering translates of $S$ increases by at most $K^{O(1)}$ per operation. The final set contains $P(\lambda)A$ by taking the same element of $A$ each time. Adding $A$ proves (11).

Use (5) for $T=P(\lambda)$ with $B=O(tk)$ and $J=2\log K$. Its size threshold holds since $t\ll\log(2+d)\ll\log(2+k)$. As $T$ generates the field, we obtain
$$
   t\sum_j\log^+|\lambda_j|-O(td)
         \le\log|N_{\mathbb Q(\lambda)/\mathbb Q}(T)|
         \le b_+(T)\ll tk .
$$
Divide by $t$ and combine with (10) and $d\ll k$ to prove (1).

### Retaining the rank gain

Use (5a) for both $\lambda^{-1}$ and $T=P(\lambda)$, taking the intersection $V$ of the two resulting spaces over $F=\mathbb Q(\lambda)$. The information needed to specify a coset of an intersection is at most the sum of the two quotient entropies. Hence $H(X\bmod V)\ll k^2\log(2+k)$. For $s=\dim_F V$ we have
$$
                    s\log b\ll k,\qquad s b_+(T)\ll tk .
$$
Consequently (7) gives $s\log M(\lambda)\le O(k)+O(sd)$, or
$$
                 (\dim_{\mathbb Q}V) h(\lambda)
                         \le O(k)+O(\dim_{\mathbb Q}V).
$$
To cap the additive term, intersect $V$ with the rational subspace of dimension $O(k)$ supplied by the Manners argument of Rotation spaces §2. Specifically that proof gives a subset $A'$ of size at least $a\exp(-O(k^2))$ whose difference span has dimension $O(k)$. The number of occupied cosets of that span is at most $|A+A|/|A'|$ by disjoint translation. The extra entropy loss is thus $O(k^2)$. For the resulting $W$ multiply the last inequality by the ratio of rational dimensions, handling zero dimension trivially. This proves (1a).

## 6. Applications to two list experiments

### Uniform circles

We detail the replacement in [Dilate height §4](dilate-height.md). Use its notation and fixed hit threshold $\delta$, taking (2) and the same smallness assumption on the normalized sum of distances. The degree $D$ of the normalized field on the large set of pins still satisfies $D\ll_\delta k$ by Rotation spaces (1). The piece decomposition and the two-partner estimate
$$
                 |A_y+\lambda A_y|\le |A_y|\exp(O_\delta(k))
$$
of Dilate height (9) are unchanged. Here the two rotations $u,u'$ at an arm give $\lambda=r(u)/r(u')$ with $r(u)=u/(1-u)$.

Call a piece $A$ bad if **some** rational subspace $U$ of dimension below $D/16$ has $H(X\mid X\bmod U)\ge L/2$ for $X$ uniform on $A$. This depends just on the piece. Its definition does not require a simultaneous choice of the spaces in (1a) for different dilates.

Discard hits with bad first-target piece by precisely the entropy and incidence step following Dilate height (10). To verify its input, for each bad piece fix one witnessing $U$. On $[2L/D,4L/D]$ the objective of Rotation spaces (3) at $U$ is at least $L/4$. The maximizing space is therefore nonzero of dimension at most $D/2$. The transport failure probability for each remaining hit with such a piece is $O_\delta(kD/L)<1/2$. A single parameter retains at least half their mass with all three spaces nonzero and of dimension below $D$. The two line families of Rotation spaces §§4–5 now bound this mass by $O(\sqrt\rho)$, where $\rho$ is the normalized sum of pinned distances. This gives the same discard budget as before.

After discarding arms with just one surviving hit, apply (1a) to each required pair of hits on a common arm. Each piece has log size at least $L-O_\delta(k)$. Thus by (2) its space $W$ in (1a) has conditional entropy at least $L/2$ in the definition above. The piece was not bad, so $\dim_{\mathbb Q}W\ge D/16$ and $h(\lambda)\ll_\delta k/D$. The two-rotation identity and the application of Effective lines at the end of Dilate height §4 give its (7)–(8) unchanged. This proves the claimed replacement of the size threshold in that argument.

### Consecutive windows

For [Consecutive heights](consecutive-heights.md) (CH) take any sublist supplying probability at least $\eta$ with $\eta$ fixed, using (2) with constants chosen for $\eta$, and $1\le j\le1/\rho$. The underlying field on the large set of pins is the same for every sublist and $D\ll_\eta k$ by the window case of Rotation spaces (1). Retain CH §2 through (4) with the same piece extraction and popularity thresholds, counting all comparisons before restricting to the windows. Replace its progression and low-rank discard by the following.

Use the same bad pieces as above. Discard hits with a bad first-target piece **before** pruning. The cost is at most $\eta n^2 j/10$ triples. In fact on each witnessing space the objective is again at least $L/4$, so the maximizing space has dimension between one and $D/2$. By CH (4) and Rotation spaces (5) the three spaces of each such hit are transported exactly except with probability $O_\eta(kD/L)<1/2$ over the parameter. Fixing one parameter retains at least half the hits in question with exact transport. As in CH §2 their stabilizer fields have degree below $D$, so the lines over the conjugation-stable subfields have at most $8\rho n+2$ sites. Projective lines with different spaces contain at most $4K\le\sqrt n$ sites for the extraction parameter $K=C_\eta m$. The **window** estimate of Rotation spaces §5 gives probability $O((j\rho^2)^{1/4})=O(\rho^{1/4})$ for these retained triples. This proves the discard estimate for sufficiently small $\rho$.

Now prune and take the component in CH §2 as there. Choose its root $F_0$ containing the first target of a surviving hit. This piece is not bad. The bounded closed paths used in CH (5) still give
$$
          |F_0-\alpha F_0|,\quad |F_0-\beta F_0|
                              \le |F_0|\exp(O_\eta(k)).
$$
For each of $-\alpha,-\beta$ apply (1a) to $F_0$. Since $\log |F_0|\ge L-O_\eta(k)$, its space $W$ has conditional entropy at least $L/2$ for the choice of constant in (2). Thus $\dim_{\mathbb Q}W\ge D/16$ each time. This gives exactly $D h(\alpha),D h(\beta)\ll_\eta k$ in CH (5), including when the path scalars generate fields of smaller degree than $D$. The argument applies both to the high-height sublist test with $\eta=\delta/2$ and to the retained list for the sites version. CH §§3–6 then need only $D\ll_\delta k$ and $L\ge C_\delta k^2$ in addition to these coefficient bounds and the same incidence hypotheses.

### Scope and remaining loss

The [finite diagnostic](check_adaptive_digits.py) and [recorded output](adaptive-digits-results.txt) test the entropy refinements and the polynomial choice in small examples. They cannot verify the asymptotic estimates.

The factor $\log(2+k)$ in the size threshold comes from testing $P(\lambda)$ of logarithmic degree. For a bounded degree $d$ one can take $t=1$ with a constant depending on $d$, giving the quadratic threshold. For general degree, [Digit characters](digit-characters.md) proposes a way to reach the quadratic threshold by working with the action of the original scalar on the digit groups. The unrestricted sharp estimate in [Erdős 604](https://www.erdosproblems.com/604) is still open.
