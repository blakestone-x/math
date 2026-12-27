# An inverse theorem from a power saving on the list of lengths

**Conditional research argument.** We assume the intermediate proofs specified in [longer paths §§2–4](../next/longer.md), [the first sieve §§1–2](../direct-sieve.md) and §§22–25 of [Price v1](https://hexagonmath.org/pdf/2612.03581v1), with the parameter changes proved below. Section numbers above 10 refer to Price. The implication from (1) uses no further graph bound or separate hypothesis on pinned distances. The optional graph criterion uses the drawing inputs of the earlier arguments.

## 1. A common starting estimate

Let $P$ be an $n$-point planar set, $L=\log(2n)$ and $W=\log L$. For a directed family of nonzero segments of size $\alpha n^2$, write $q n^3=\sum_s m_s^2$ where $m_s$ is its multiplicity at length $s$. Suppose that for all such families and all $u\ge\max(1,q)$,
$$
             \alpha\ll (L^{-0.1\lambda}u)^{1/3.6036}              \tag{1}
$$
for a fixed $0<\lambda\le1$. This is (4) of [longer paths](../next/longer.md) at $S=L^\lambda$. It persists under similarity and positive-density restrictions, since the area and the normalized energy change in units by constant factors.

**Proposed conclusion.** A positive fraction lies after similarity in a Price box of parameter
$$
                    T=L^{1-\epsilon/2},\qquad \epsilon=0.001\lambda,
$$
in a conjugation-stable number field of degree $d'\le200W^2$, in the relabeled units below. In particular $d'T=o(L)$. This is a coarse box. Its size suffices for the two-pattern argument of [the restart §5](restart.md). It need not be small enough for the box iteration.

Here are useful sources of (1), allowing an initial restriction to any fixed positive fraction.

* Suppose all but $O(n^2/L^\gamma)$ ordered pairs have lengths in a list of $O(n/L^\gamma)$ numbers for some fixed $\gamma>0$. This includes $O(n/L^\gamma)$ ordinary distances. Cauchy–Schwarz on the list gives $\alpha\ll L^{-\gamma}+L^{-\gamma/2}u^{1/2}$, including the exceptions. Take $\lambda\le\gamma$, using the trivial bound for $u\ge L^{0.1\lambda}$.
* Conversely (1) gives such a list for some $\gamma>0$. Take the family of all segments at lengths with multiplicities $\le nL^{0.05\lambda}$. It has $q\le L^{0.05\lambda}$, so is exceptional with a fixed power saving. The remaining lengths number at most $nL^{-0.05\lambda}$.
* Suppose a fixed connected simple graph with $v$ vertices and $m\ge2$ bridges in a path has $O(n^{v-1}/L^{2(m-1)/3+\gamma})$ labeled injective length records for some fixed $\gamma>0$. Here the path is formed by contracting the components left on deleting the bridges, allowing arbitrary attachments. Use the minimal-connector reduction and [longer paths §1](../next/longer.md) with ordinary comparison norm $O(n(\sqrt L+L^{2/3}q^{1/3}))$, taking reversal closure for the norm bound. At $m=2$ this uses just the derivation of [branching §2, equation (2)](branching.md) with rectangle loss $0.001$, before the later condition on $\Delta$. At $m=3$ it uses the repeated list with two connectors. For $\alpha\ge L^{-1}$ we get
  $$
                   \alpha^{2.002m}\ll L^{-\gamma}u^{(m+2)/3}.
  $$
  Take $\lambda\le\gamma/m$. For $u\le L^{0.1\lambda}$ the right side is $O(L^{-0.9\gamma})$, enough for (1). For larger $u$ or $\alpha<L^{-1}$ use the trivial bound.

We use (1) through [longer paths §§2–4](../next/longer.md), starting from its (4), with the actual $L$ retained in the incidence losses. This gives (21.1) for an arbitrarily small fixed height exponent and generation at richness $\exp(L^{0.05\lambda})$. Relabel the resulting positive fraction by $P,n,L,W$. A collinear positive fraction is already inconsistent with (1), since there each length has multiplicity at most twice the size.

## 2. Two scales for the prime ideals

Put
$$
 b=10^{-5}\lambda,\qquad Q=L^b,\qquad R=L^{1-\epsilon},
 \qquad H_i=R Q^i\quad(0\le i\le50).
$$
Here $\epsilon=100b$ and $H_{50}=T$. Use (21.1) with $0<\rho<b/10^{10}$ sufficiently small for compression. Denote the field by $K$, its degree by $d\le200W^2$, the progression by $B$ with rank $r$ and widths $M_i$, the offsets by $A$, and write $U=P-P$. In particular
$$
 \log M_1\ge L^{1-2\rho},\qquad
 r+|\log(|B|/n)|+\log(2|A|)+\kappa\ll L^\rho,\qquad
 \kappa=\max(1,\log(|U|/n)).
$$

Use §§25.1–25.2 at the **smaller** parameter $Q$ everywhere, with their $S_0$, $H_*=\exp(2L^\rho)$ and $Y$ satisfying $\log Y\sim L$. This is [the first sieve §1](../direct-sieve.md) with the generation check $6b+\rho<0.05\lambda$. We do not need generation at richness $\exp(R)$.

For $\log D_K\ge Q^{0.8}$ use the large-discriminant step of [the first sieve §2](../direct-sieve.md) at $Q$. The hypotheses for (23.3) include $\log D_K\le H_*^2\le\exp(Q^{0.01})$, $d=Q^{o(1)}$, at most $\lceil dW^5\rceil$ hits after deletion and log norm at most $L=Q^{1/b}$. The comparison budget $O(n^3Q^{0.09})$ gives marks of energy $O(n^3Q^{0.09})$ by minimum-conflict references. By (1) these cost $o(n^2)$ segments. This gives one label per length and a common list of $\le\exp(2Q^{1.1})$ ratios via quotients through the references.

For $\log D_K<Q^{0.8}$ forbid comparisons with any disagreement in orders above $p>Y$ off $S_0$. By (25.3) and inversion, each has motion richness $\le\exp(2Q^{0.09})$. The same budget by (2.1), reference argument and (1) allow removing all marks at cost $o(n^2)$. Every remaining realization at one length now agrees on those orders.

Continue in the small-discriminant case until the two cases are combined below. For each pair count hits at all degree-one prime ideals above rational primes $p\notin S_0$ with
$$
                              R<\log p\le\log Y .
$$
Count each hit ideal once. Give excluded pairs and the diagonal weight zero. The mean over the full square is bounded by
$$
       \sum_{R<\log N\mathfrak p\le\log Y}\frac1{N\mathfrak p}
               +o(1)\le \log((\log Y)/R)+O(1)\le\epsilon W+O(1)
$$
by (25.2) on single eligible ideals and (23.1), since $d+\log D_K\ll R$. Retain pairs with at most $10\epsilon W$ hits. Markov leaves at least $(0.9-o(1))n^2$ pairs after the preceding deletions. At a fixed squared length the set of hit primes, orbits and orders is fixed by $v\tau v$ and the exclusions of §25.1(3), exactly as in §25.6. In fact at each such prime there is at most one positive order, which may exceed one. Record every choice between conjugate ideals, using at most
$$
                     2^{10\epsilon W}\le L^{10\epsilon}            \tag{2}
$$
labels per length. No one-sided sieve or distribution conditioned on few hits is used.

Repeat just §25.1(2) with log cutoff $R$, excluding at least $\lceil Q^{0.01}\rceil$ distinct hit primes up to that cutoff off $S_0$. The proof uses only $\beta_1$ a unit there and $O(Q^{0.01}R)=o(\log M_1)$. Its factorial bound $2(O(dW))^{\lceil Q^{0.01}\rceil}/\lceil Q^{0.01}\rceil!$ absorbs the $\exp(O(L^\rho))$ transfer. Recording primes and orders costs log size $O(Q^{0.01}(R+d\log(2+dH_*)))$, plus the old $S_0$ list. With equal labels and length, orders above this cutoff agree off $S_0$. Differencing the lists and using the fixed-ideal count in §25.1 gives a common list of $\le\exp(H_1)$ ratios.

In **both** cases, color by length and label. We have retained at least $0.8n^2$ segments for large $n$, with (2) and a common ratio list of size at most $\exp(H_1)$. We also have a much shorter list at the small primes. With $J_0=(d+2)^{10}\lceil\log R\rceil$ the orders of the ratios above $p\le R^{J_0}$ have joint list size $\le\exp(Q^{0.1})$. Indeed $J_0\log R=Q^{o(1)}$ and §25.1 at $Q$ gives the cutoff $\lceil Q^{0.01}\rceil$ for distinct primes here. This last list uses the actual displacements, including in the large-discriminant case.

## 3. Moving the large thresholds of §22

The restriction $R\le L^{0.01}$ and the output $R^{20}$ of Proposition 22.1 would not work at the new $R$. We give the changes to its proof. Use $h(u)$, $k_g$, $s_p,x_p$ and the linear map $\alpha x$ of §22. The letter $\alpha$ in this map denotes the list of generators. All heights, log sizes and log widths below are in the original logarithmic units. A fixed power of $d$ or $W$ is $Q^{o(1)}$. Even $(2+d+r+W)^{100}$ is $o(Q)$ since $\rho<b/10^{10}$. Thus the factor $Q$ from each $H_i$ to $H_{i+1}$ absorbs the dimension costs indicated below. Also $\log M_1\gg L^{1-2\rho}\gg H_{50}$ with a ratio tending to infinity.

### 3.1. Heights and overlap

For each ratio $u$ on the list with $h(u)>H_3$, exclude source displacements in $U\cap u^{-1}U$. By (22.4) on $U$ and its longest progression as in §25.2, the sum of the excluded displacement counts is
$$
                 \le n\exp(H_1+O(\kappa)-cH_3/d)=o(n).
$$
The cost is $o(n^2)$ segments. For rotations with $h(u)\le H_3$, omit motions with $k_g<n\exp(-H_5)$ from comparison counts. Their total cost is
$$
              \le n^3\exp(O(d^2(H_3+1))-H_5)=o(n^3),
$$
using the height count in §22.2 and $\sum_t k_{u,t}=n^2$. Call the rotations occurring at or above this richness threshold with $h(u)\le H_3$ significant. For rotations of height $\le F_0=Q^{0.2}$, regardless of significance, the total comparison count is $O(n^3Q^{0.21})$. Indeed use the same calculation at $F_0,Q^{0.21}$ then (2.1) over $O(1+Q^{0.21})$ dyadic levels. It remains to analyze significant rotations of height $>F_0$, called middle rotations.

### 3.2. The module and the short coordinates

Repeat §22.3 in the field $E$ generated by the significant rotations. It is stable under conjugation by inversion. We supply bounds to replace the successive powers used there.

* Choose at most $d$ generators and the basis of monomials $v_j$ of degree $\le d^2$. Their integral multiples $\gamma_j$ use log denominators at most $d^2 H_3$ and have log sizes at most $2d^2 H_3$. The log index of their integer span and $\log|\operatorname{disc} E|$ are $O((d+2)^5(H_3+1))\le H_4$. The rounding error in $E_\infty$ is at most $\exp(H_4)$ per embedding by rounding in this basis.
* Significant overlap gives $|P-uP|\le n\exp(O(H_5))$ by the triangle estimate. As in §22.3 the logarithmic Ruzsa distance along a monomial is $O(d^2H_5)$, and $|\sum_j v_j B|\le n\exp(O((d+2)^4H_5))\le n\exp(H_6)$ by (5.2).
* Choose a plateau $\exp(H_9)\le H\le\exp(2H_9)$ with $N_H=N_{H\exp(2H_4)}$ in the notation of §22.3. This uses $2(r+1)H_4=o(H_9)$. Form $W_*,\Lambda,\mathcal K$ from these relations as there. Integral lifts of $\Lambda\cap\mathcal K$ can be taken with all coordinates bounded at every embedding by $(1+rH\exp(H_4))M_i\le\exp(H_{11})M_i$. Indeed subtract a combination of the defining relations after rounding its coefficients as above. Two such rounded lifts of equal evaluation differ by a relation with coordinate bounds $\le H\exp(2H_4)M_i$, using the sharper first bound. The plateau therefore gives injectivity of evaluation on the intersection.
* For integral vectors with coordinate bounds $\exp(H_{11})M_i$ the number of evaluations is at most $n\exp(H_{13})$. In the $\gamma_j$ basis a common denominator is given by the index, and cofactors give coefficients of size at most $\exp(2H_{11})M_i$. Clearing and absorbing the integers in $\gamma_j/v_j$ costs $\exp(O(dr H_{11}))$ translates of the boxes in $\sum_j v_j B$. Together with the preceding sumset bound this proves
  $$
                       |\Lambda\cap\mathcal K|\le n\exp(H_{13}).   \tag{3}
  $$
* Call indices long at $\log M_i\ge H_{15}$. This includes index 1, whose image has nonzero evaluation. Use $W_0$ for their $E$-span, $\Lambda_0$ for their integral span over $\mathcal O_E$ and $\psi$ for projection modulo $W_0$. All short widths are below $\exp(H_{15})$. In the two determinant arguments at the end of §22.3 the matrices have size $\le r$ and entries at most $H\exp(H_{15})$ at every embedding. Inverting by cofactors and clearing by the absolute norm of the determinant gives log sizes $O((d+1)(r+1)(H_{15}+\log(2r)))\le H_{17}$. Thus $\psi(w_i)$ have a common integer denominator and cleared coordinates bounded by $\exp(H_{17})$. Likewise there is $1\le D_0\le\exp(H_{17})$ with $D_0(\Lambda\cap W_0)\subseteq\Lambda_0$. As there, one clears only on the short coordinates, then subtracts the full relations. No bound on the long widths is required.

### 3.3. Lifting and the exceptional displacements

For each offset pair use (22.6), allowing only the middle rotations satisfying the small-prime list in §2. This includes all remaining same-color comparisons in this range. For a single possible rotation (22.4) bounds the number of source displacements by $n\exp(O(\kappa)-cF_0/d)$. For two or more use the two witnesses of §22.4. The log clearing cost before including the integer parameters is $O((d+2)^3(H_3+1))\le H_4$. Hence $m_0\le\exp(H_4)$ clears $c,c'$ with entries bounded after clearing by $\exp(H_4)M_i$. Clearing also the rotation in the motion equation costs at most a further $\exp(O(H_3))$ in coefficient sizes, within the $\exp(H_9)M_i$ threshold for lifting. This gives (22.7).

We check that the sum over offsets of the exceptional counts of §22.5, including the single-rotation case, is at most $n\exp(-Q^{0.18})$. Count pairs of a rotation and a source displacement. Write $z=\psi([c+x])$ as there.

* For $z\ne0$ use the projection fiber argument, with $T_1$ the number of projected values on $B$ and $m_1=|B|/T_1$. The number of projections in the enlarged box is $\le O(1)^rT_1$, with $T_1\le\exp(O(r(1+H_{15})))$. The set $Z$ in §22.5 has size between $m_1$ and $O(1)^r m_1$, doubling $\le O(1)^r$, and contains the longest progression. Equal evaluations in the enlarged integer boxes imply equal classes by the relation cutoff. Thus (22.4) still gives (22.9) with the saving $\exp(-c_1 h(u)/d)$, since $\log M_1\gg H_3$. The two projections in (22.7) have a common clearing integer given by $m_0$ times the denominator of the projected basis. The cleared $z$ has coordinates bounded by $\exp(H_{19})$ at all embeddings using the $H_4,H_{15},H_{17}$ bounds and at most $r$ terms. A nonzero coordinate therefore prescribes at most $H_{21}$ rational primes for the denominator ideal of $u$ in $E$. This uses only $\log$ of its absolute norm. Summing over $z$ uses $T_1m_1=|B|$ and costs no factor $\exp(H_{15})$.
* When $z=0$ and $\dim_E W_0\ge2$, use (22.11). The primes of $m_0D_0$ number at most $H_{21}$. Outside them, for $j_p$ defined as in §22.5, two independent long coordinates impose density at most $p^{-2j_p}$ after fixing all the other residues. The simultaneous modulus $\prod p^{j_p}$ is at most $N_E\operatorname{den}_E u\le\exp(H_3)$, whereas each long interval has width at least $\exp(H_{15})$. Thus the Chinese remainder count loses at most $2^r$, even when the two coordinates depend on the prime. Use (22.11) and (22.4) on $U$ to powers $3/4$ and $1/4$ as there.

For clarity, in both cases the prescribed-prime sum (22.10) off $p\le R^{J_0}$ is $1+o(1)$, since $dH_{21}(R^{J_0})^{-c_1/(8d)}=o(1)$. In the second case the other primes give the convergent product with weights $p^{-3j/2}$ of §22.5, with $(1+dj)^d\le p^{j/8}$. At $p\le R^{J_0}$ the list of §2 costs at most $\exp(Q^{0.1})$, also after restricting orders to $E$. At fixed denominator ideal the ideal of the rotation is determined by conjugation, and the log number of rotations is $O(d^2+d\log(2+H_3))=Q^{o(1)}$. The remaining estimate includes the factor $\exp(-c_1F_0/(8d))$, sufficient for the claimed bound after the list, the fixed-ideal count and $\exp(O(L^\rho))$ for rank, offsets and progression size.

Discard every remaining source segment with any of these exceptional displacements, at cost at most $n^2\exp(-Q^{0.18})$. We have used ordinary displacements throughout, so no estimate for sparse passing pairs is needed.

## 4. Using (1) again

Let $\mathcal E$ be the relation of (22.12), empty if $\dim_E W_0\ge2$. Take the remaining segments outside $\mathcal E$. In each same-color comparison a middle rotation would have to give either an exceptional displacement already discarded or $z=0$ with $\dim_E W_0=1$, which places the source in $\mathcal E$. This is exactly the classification of §22.6. Thus §3.1 bounds the sum of squares of color multiplicities by $O(n^3Q^{0.21})$. By Cauchy–Schwarz within each length and (2), the normalized **uncolored** energy of this family satisfies
$$
                  q\ll L^{10\epsilon}Q^{0.21}.
$$
It follows from (1) that its area is
$$
         O\left(L^{(-0.1\lambda+10\epsilon+0.21b)/3.6036}\right)
              =o(1),
$$
since $10\epsilon+0.21b=0.0100021\lambda$. Therefore $|\mathcal E|\ge(0.8-o(1))n^2$ and $\dim_E W_0=1$. The use of the uncolored energy here is the reason that the extra labels in (2) are affordable. Neither the total number of distinct distances nor any graph count is needed in this step.

Finally use §22.7. Write $\mathfrak a$ for the fractional ideal there and $T_\sigma$ for the radii in the line, before the offset factors. From (3) its volume argument gives
$$
    \prod_\sigma T_\sigma
       \le n\exp(H_{13}+O(d\log(2d)))\sqrt{|\operatorname{disc} E|}\,N_E\mathfrak a .
$$
Fix a second endpoint with at least the average number of first partners in $\mathcal E$. Translating by this endpoint and dividing by the evaluation of a long generator gives those partners in $E$. The pair-specific denominators are $\le\exp(H_4)$, and the enlarged radii are at most $\exp(2H_4)T_\sigma$ by the bounds for $c,c'$. The total log overhead in the volume, including changing $n$ to the number retained, is at most
$$
             H_{13}+O((d+1)H_4+d\log(2d)+1)=o(H_{50}).
$$
Also $\log|\operatorname{disc} E|\le H_4$ and $[E:\mathbb Q]\le d$. This proves the coarse box assertion. The strict gaps leave room for fixed changes in the sizes used to define $L$.

The argument does not force (1) without a hypothesis. It does not give a bounded box from (1) alone. [Exact parameter checks](check_two_scales.py) and [their output](two-scales-results.txt) include the label exponent, width margins and a finite model for converting comparison counts. They do not test the cited asymptotic inputs.
