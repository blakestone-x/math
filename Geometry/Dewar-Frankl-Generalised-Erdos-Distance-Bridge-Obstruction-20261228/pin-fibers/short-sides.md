# A logarithmic side length suffices

27 December 2026 · Proposed strengthening of [the progression and levels theorem](progression-fibres.md), abbreviated PL

Fix $r,\delta,\alpha>0$ with $r$ an integer. Let $B,h,v,w,Y$ have the meaning in PL. Replace its hypotheses by
$$
 P\subset h(B)v+Yw,\qquad |P|=n\ge\delta\, |h(B)|\, |Y|,
 \qquad |h(B)|\ge n^\alpha,\qquad \min_\nu N_\nu\ge \log(2n).
                                                               \tag{1}
$$
Then the same aggregate estimate, and thus the same pin and graph consequences, hold. Injectivity of $h$ on $B$ is unnecessary. One may replace $\log(2n)$ by a fixed positive multiple, changing the implicit constant. It is the number of distinct horizontal labels that must be polynomial, while the coefficient lengths may have very different scales. The levels are still arbitrary.

We give the reductions and all changes to the proof. The critical point is how to allow a short coordinate to be the unique supplier of a residue at a prime too large for that coordinate. Use the multiband and small-set estimates of [the sieve note](../pinned-604-additive-sets/sieve.md).

## 1. Removing repetitions

In $\mathbb R^r$ scale coordinate $\nu$ by $1/N_\nu$ and write $\Gamma_0$ for the scaled integer lattice. In this paragraph $h$ denotes the correspondingly rescaled linear functional. Let $V$ be the real span of its lattice kernel vectors in the doubled unit cube. Project orthogonally onto $V^\perp$. The image $\Gamma$ of $\Gamma_0$ is a lattice since $V$ is spanned by lattice vectors (extend a basis of the rational subspace in lattice coordinates to a rational basis and clear denominators). Two lattice points of the unit cube have equal labels exactly when their projections agree. The functional factors through the projection. The projected dimension $s$ is positive by (1).

There is a basis $e_1,\ldots,e_s$ of $\Gamma$ with Gram–Schmidt lengths $l_j\le1/\min N_\nu$, $l_{j+1}\ge\sqrt3\,l_j/2$, and $|e_j|\ll_r l_j$. Choose a shortest vector and recurse in its orthogonal projection. Each shortest vector is primitive, so the lifted basis together with it is a basis. The projected original generators of length at most $1/\min N_\nu$ span at every stage. A nonzero projected vector lifts with component along the last shortest vector of magnitude at most half the latter's length, proving the successive lower comparison by shortestness. Reduce all earlier components of a lift in reverse Gram–Schmidt order by subtracting integer multiples. The resulting components are bounded by $l_i/2$ for $i<j$, proving the length bound. Back substitution shows that every projected point of the unit cube has integer coordinates $O_r(1/l_j)$ in this basis.

Conversely $\gg_r\prod l_j^{-1}$ distinct projected lattice points lie in a ball of fixed radius, by taking combinations with coordinates at most $1/l_j$ in magnitude. Each lifts into a fixed enlargement of the original unit cube. Write the component in $V$ in a basis selected from the generating vectors of the doubled cube, round the coefficients and subtract those integer multiples. This enlarged lattice box is covered by $O_r(1)$ lattice translates of the original box. Hence its projection contains at most $O_r(|h(B)|)$ lattice points. In the new basis we have covered the labels by a box of size $M\ll_r |h(B)|$ with every width $\gg_r\min N_\nu$. Use the induced generators $h(e_j)$.

The new box has image size at least $c_r M$. A nonzero integral relation $k$ with $|k_j|\le\epsilon N'_j$ on every coordinate of the new box of radii $N'_j$ would make this size at most $M\sum_j |k_j|/(2N'_j+1)$, by counting the first points of the chains of step $k$. Choose $\epsilon$ small and partition into a sufficiently large fixed number of intervals per coordinate. Assign one representation to each point and keep a densest product. After recentering as in PL this ensures injectivity on $8B$ and keeps comparable size and density, with all widths $\gg_r\log n$. Discard thin rows as in PL. Rename the dimensions and set $H=\min N_\nu$. We have $M\gg n^\alpha$ and some coordinate of size at least $n^\kappa$ for fixed $\kappa>0$. Since $M\ll n$, coefficient sizes are polynomial.

## 2. The reduction to one field

Use PL §1 as written. Its peeling loss only needs $M\gg n^\alpha$. In the individual-field argument in PL §2 keep the normalization by the minimum over **all** horizontal coefficients. The only change needed is to bound positive orders over $p\le X=n^\theta$ before applying the sieve. At ideals where a coefficient with side length $\ge n^\kappa$ attains the minimum the argument there works for $3\theta<\kappa$. At all other ideals the rational prime divides the norm of a fixed nonzero integral generator from a long coordinate, so there are $O(\log n)$ possible primes, with $O(\log n/\log H)$ above $H$. For $p>H$ delete every positive hit at such an ideal, costing $O(M/H)$ per prime for each pin and row pair, hence $o(M)$ in all. For $p\le H$ discard orders reaching
$$
                 e\big(\lfloor\log H/\log p\rfloor+1\big).
$$
This costs $O(M/H)$ per prime, hence $O(M/\log H)$ in total by the Chebyshev prime count. Below the caps the congruence test costs $O(M/p^{\lceil k/e\rceil})$ at order $k$, so the total weight is $O(M\log H)$. Along a subsequence with $\log H\gg\log n$ use PL directly, reducing its fixed exponent. We may thus assume $\log H=o(\log n)$, so these estimates suffice for every fixed small budget in PL §2. All other steps of that section use the polynomial size of $M$. We now have its common field $K$.

## 3. Long-coordinate actions and field selection

Make the marks of PL §3, adding every $N_\nu$ and taking the jumps for **every nonempty subset of generators** using the group generated by just that subset in the admission test. There are boundedly many marks. Group as in PL, so $U_i,T_i$ satisfy the same log comparisons. In band $i$ use the long coordinates with $N_\nu\ge U_i$, their group $\Lambda_i$, and their corresponding field $F_i$ at $T_{i-1}$. Each other side is at most $T_{i-1}=U_i^{o(1)}$. Each band has long entries by the polynomial size of the largest side. Let $h_0$ be the group containing $H$. Thus $\log U_{h_0}\asymp\log H$ and $h_0<q$. The first $h_0$ bands have no short coordinates.

Make the usefulness test of PL on the **whole** box, with $U=U_i$, $W=U^\tau$. For each long source coordinate, freeze all other source entries and all short output entries. There is a fiber with $\gg N_\nu/(W T_{i-1}^r)$ distinct input values. The small-gap argument gives $ms\Lambda_i\subseteq\Lambda_i$ for $m\le U^{O_r(\tau)+o(1)}$. For the embedding estimate maximize $N_\nu|\sigma g_\nu|$ only over the long coordinates. The short outputs cancel, giving $|\sigma s|\le U^{O_r(\tau)+o(1)}$ as before. These bounds still imply admission below $U$. Use the same list and candidate selection as in PL.

In PL (7), $s_v D-D$ is now covered by $O_r(T_{i-1}^{2r})$ translates of $m_v^{-1}\Lambda_i$, by fixing both short vectors. Take the homogeneous size test with this group. If it is small, delete solutions in every translate. The number of exceptional sets increases by $U^{o(1)}$ only. Otherwise varying each long input coordinate gives $m A y_v y_u\Lambda_i\subseteq\Lambda_i$ with $m\le U^{O_r(\tau)+o(1)}$. The height estimate in PL therefore proves the same compatibility (6). All field discriminant bounds there persist.

Use the projected maps in PL §4, choosing them with polynomial heights on the horizontal coefficients. In the real subfield of $K$ take a rational spanning list of bounded size and polynomial height from products of the given field generators by taking real parts. Here the field in PL §2 can be taken generated by $i,c,g_\nu$ and possibly $\beta_0$. Use functionals $t\mapsto\operatorname{Tr}_{(K\cap\mathbb R)/F_i}(at)$ with $a$ an integer combination of that list. The nonvanishing requirements, at most $O(n^2+r)$, each rule out a proper hyperplane by nondegeneracy of trace. A grid of integers of size larger than this count in each coordinate suffices. The traces have polynomial height by the bounded degree and the field operations involved. All projected horizontal coefficients are nonzero. Use the same archimedean restriction (8) of PL. The loss $O(M/H)$ there is harmless.

## 4. The tests and the large exceptional primes

Keep $X_i=U_i^\theta$, $X_0=H_0$ from PL, with $\theta$ small. Write $X_*=X_{h_0}$. Leave the interval
$$
                              X_*<p\le H                              \tag{2}
$$
untested. It is contained in the next band for large $n$. At all other primes in the bands use the following rule. In **both** $K$ and the projected fields keep normalizing by the minimum over **all** horizontal coefficients. At each prime ideal say the minimum is available if a long coordinate attains it. In the projected field availability is identical on the two sides exchanged by conjugation. If available, run the projected test of PL. With the short differences fixed this is still an affine condition in long residues, with the same upper density since the order acts on $\Lambda_i$. The shift determining activity in PL still uses only the level, because all short coefficients are integral after normalization. With no minimum available omit that prime-ideal pair from the tests. We will delete all positive hits there separately.

Pad the union for each $p$ to the sum of its density upper bounds in PL over the tested ideal pairs. This cardinality on the long residues is integral since the good-prime span argument gives $f$ at most the number of long entries. The bound is below one for large $H_0$. Choose the padding also for all possible short differences in fixed enlargements. Thus the padded densities are independent of the short differences. The multiband sieve gives $\gg\Omega_\beta M^2$ passing pairs in each row pair with $\Omega_\beta$ satisfying PL (9). The small-set deletion of §3 costs $o(\Omega_\beta M^2)$ by the multiband version of the same estimate as in PL. For available minima in $K$, perform the cap and Markov argument of PL (10) at the primes in each band outside (2), using its own $X_i$ and the auxiliary estimate on long entries. The resulting budget per band is $C_0\log X_i$, with $C_0$ independent of further decreases in $\theta$. This includes primes below $H_0$ in the first band, with the additional fixed caps there.

We justify the remaining deletions relative to $\Omega_\beta M^2$. Fix $p>H$ and a prime ideal in the current ambient or projected field where the minimum is unavailable. A positive hit depends only on the coefficients attaining the minimum, besides the fixed shift. If the shift has negative normalized order no hit is possible. Otherwise the normalized equation modulo the ideal involves only these coefficients. Let $l$ be the largest group containing a minimizing coordinate. Then $h_0\le l<i$. Dropping all bands through $l$ costs at most $O_\theta(\sqrt{\log U_l})$ in the upper estimate, by the partial product calculation in PL (9). Freeze both endpoints through group $l$. The remaining tests have the same means and the multiband upper bound on the remaining full boxes, since every frozen coordinate is short for them and only differences were used. The fraction of frozen pairs giving the hit is $O(1/p+1/N_\nu)$ by varying a minimizing coordinate $\nu$ in group $l$. Hence the relative cost is
$$
              O_\theta\big(\sqrt{\log U_l}(1/p+1/N_\nu)\big).
$$
There are $O(\log n/\log H)$ such primes per field and band. Indeed a ratio of a long coefficient to a minimizing one has positive order, and each such ratio has polynomial height. There are boundedly many coefficients, bands and fields with one map per field per band.

For $l=h_0$, use $N_\nu\ge H\gg\log n$ to get total $O_\theta(1/\sqrt{\log H})$. For $l>h_0$, use $p>X_l$, $N_\nu\ge U_l$ and $\log H=o(\log U_l)$ to get $o(1)$. We may therefore discard all these hits in either field. At omitted projected pairs both orders are now nonpositive after normalization and comparability in PL (3) forces equal allocations at equal projected norm. Thus the projected descent still works everywhere outside (2).

## 5. The interval between $X_*$ and $H$

In this interval use only the ambient field. We claim that after further deletions the remaining pairs satisfy
$$
       \sum_{X_*<p\le H}\sum_{w\mid p}\lambda^+\log Nw
                           \le C_\theta\log H .                    \tag{3}
$$
Here the constant may depend on the subsequence and on $\theta$.

We first record why the tests in bands above $h_0$ can be retained in the following estimates. Let $B_0$ be a nonnegative trigonometric polynomial in all coefficient differences, of frequencies with individual common denominators at most a fixed power of $H$, supported on primes $\le H$. On full endpoint boxes the sum of $B_0$ times the passing indicator for the upper bands is at most
$$
              O(1)\Big(\prod_{i>h_0}\Omega_i\Big)\sum B_0,
$$
where $\Omega_i$ is the survival product in band $i$. Indeed majorize the upper bands by their nonnegative Bonferroni polynomials and remove the highest successively as in the multiband sieve. After freezing all shorter entries, the lower product including $B_0$ has coefficients bounded by its constant term in the current active variables. The disjoint prime supports give unique decomposition. The Gram estimate there applies since $H^{O(1)}=U_{h_0+1}^{o(1)}$ and the other denominator exponents can be made small enough. The sum of that lower product over the two full active boxes is comparable to its constant term times the square of their size by geometric summation, including when the constant is zero. Hence each removal costs $O(\Omega_i)$ times the full lower-product sum. This proves the stated bound without any uniformity hypothesis on the short entries of $B_0$.

Drop the tests through $h_0$ at cost $O_\theta(\sqrt{\log H})$ and use this bound with $B_0$ the indicator of hitting order $e+1$ at one ideal over $p$ in (2). Its modulus divides $p^{e+1}$, and its full-box density is $O(p^{-2}+H^{-1})$ by the minimizing-coordinate test. Summing the relative bounds costs
$$
         O_\theta\big(\sqrt{\log H}(1/X_*+1/\log H)\big)=o(1).
$$
Delete these hits. Only orders at most $d$ remain.

We need a sharper mean estimate at order one. For each $p$ put $D_p=H/p$. Retain from the lower bands just the primes up to $Z_p=\min(X_*,D_p^\zeta)$ with a sufficiently small fixed $\zeta>0$. All coordinates are active there. The product cost for the omitted lower tests is at most
$$
                C_\theta\sqrt{\log H/(1+\log D_p)}                 \tag{4}
$$
by the partial-interval form of the prime estimate in PL (9). Indeed a restriction within any band only raises the eligible lower endpoint, and $\log X_*\asymp_\theta\log H$. With $D_p$ bounded simply drop all lower tests.

Use $B_0$ equal to the hit indicator times the nonnegative upper polynomial of the retained primes, rebuilt in one band at cutoff $Z_p$ with all coordinates active. Its mean under independent residues is at most $C\prod_{p'\le Z_p}(1-g_{p'})/p$ (using $g_{p'}=0$ for untested primes). On the two full integer boxes the same upper bound holds up to a constant. To see it, expand the Bonferroni polynomial into signed products of excluded-residue indicators. For small enough $\zeta$ there are at most $D_p^{1/4}$ terms each of modulus $q'\le D_p^{1/4}$. This follows from the product bound in the one-band construction and one term per squarefree modulus. Each term with the hit has modulus $p q'$ and independent mean at most $1/p$. Counting the residues of one endpoint with the other fixed gives relative error $O_r(p q'/H)$ by the coordinate intervals. Thus the total absolute error is $O(1/(p\sqrt{D_p}))$, absorbed since the retained product is $\gg_\theta (1+\log D_p)^{-1/2}$. These estimates also hold with no retained primes. The high-band argument applies since the frequency denominators are polynomial in $H$.

Consequently the mean weight relative to $\Omega_\beta M^2$ is at most a constant times
$$
                 \sum_{X_*<p\le H}\frac{\log p}{p}
                     \sqrt{\frac{\log H}{1+\log(H/p)}}
                          \ll\log H .
$$
Indeed group by integer parts of $\log(H/p)$, use the Chebyshev bound on each group, and sum the inverse square roots. This proves (3) by Markov, choosing the constant to retain a fixed fraction after all restrictions.

## 6. Crossing the untested interval

Group at $p>X_q$ and descend through bands $i>h_0$ as in PL §5, stopping at $p>H$. Before each step the log denominator is at most $4q C_0\log X_i+O_\theta(\log H)$ by PL (4) and (3). The last term is $o(\log U_i)$, so choosing $4q C_0\theta<\xi/2$ suffices. In each part any ratio of equal-radius displacements now has height at most $H^{C_1}$ for some fixed $C_1$, since only primes $\le H$ remain and (8) of PL controls the archimedean places.

Here is a final deletion made in advance. It addresses the possibility that $c$ has very large height, which could give many primes with unequal orders of $c+i$ and $c-i$. There are at most $H^{C_2}$ rotations of degree $\le d$ and height at most $H^{C_1}$, for a fixed $C_2$. Apply the homogeneous usefulness test of PL §3 with threshold $M/H^{C_2+3}$ and remove all first-equation matches for scalars failing that test, over these rotations in $K$. The translate argument there bounds the loss per row pair by $O(M^2/H^3)=o(\Omega_\beta M^2)$ even without a sieve estimate, since $H\gg\log n$. Apply it in both directions by deleting at each first arm. The useful scalars in these comparisons have height $H^{O(1)}$. Indeed apply the fiber argument of §3 above using as long coordinates those in groups strictly above $h_0$. Their lengths exceed every fixed power of $H$ and the short volume is $H^{O(1)}$. Thus, if even one nonreal comparison remains in a part after the descent to $H$, the identity
$$
                         2c y_u=s_{\bar u}-s_u
$$
shows that $c$ has height $H^{O(1)}$. If none remains the multiplicity is already at most two per part.

The primes in (2) where the orders of $c+i$ and $c-i$ differ are consequently bounded in number by the divisor bound on their quotient and $\log X_*\asymp_\theta\log H$. At each of these ideals the normalized orders have fixed sum and both are at most $d$ by the cap in §5. If both are nonpositive there is just one allocation by PL (3). Otherwise there are at most $2d$ additional choices by specifying the positive side and its order. At all other primes in (2), negative parts on the two sides coincide within each arm. A nonpositive sum gives a unique allocation. Positive sums are supported on boundedly many ideals, since on any one representative all such sums together have log weight $O_\theta(\log H)$ by (3) and conjugation. Their orders are bounded by the cap. Thus refining by **all** allocations in (2) costs only a bounded factor.

Continue from $h_0$ down to one as in PL. The $O_\theta(\log H)$ term is now absent, so the original small choice of $\theta$ still suffices even at the slowest scales. The fixed caps complete the multiplicity bound. Summing over row pairs proves the assertion under (1).

The shortest-side assumption enters in §4 through the cost $\log n/(H\sqrt{\log H})$ and in §6 through the cheap final deletion. It cannot simply be omitted from this proof. This result does not provide the unrestricted pinned theorem.


**Slightly shorter sides.** The same proof works along any sequence with $H\sqrt{\log H}/\log n\to\infty$. In particular one may take the lower cutoff $\log(2n)/(\log\log(3n))^{1/2-\epsilon}$ for any fixed $0<\epsilon<1/2$. This condition survives fixed-factor reductions. In §2 the large-prime cost is $O(M\log n/(H\log H))=o(M)$. In §4 the cost for $l=h_0$ is $O_\theta(\log n/(H\sqrt{\log H}))=o(1)$ and for $l>h_0$ use $\log\log n=O(\log H)$. In §6 one still has $H^{-3}=o(1/\sqrt{\log n})$. These are the only places requiring a comparison of $H$ to $\log n$.

For the aggregate bound alone there is therefore a sufficiently large constant $C=C(r,\alpha,\delta)$ allowing $H\ge C\log(2n)/\sqrt{\log\log(3n)}$. Otherwise choose instances with this constant replaced by $j$, $n\to\infty$ and the normalized aggregate tending to zero as $j\to\infty$. Their $H\sqrt{\log H}/\log n$ tends to infinity, contradicting the preceding sequential assertion. For applications requiring a new density, allow the constant to depend on that density as well.
