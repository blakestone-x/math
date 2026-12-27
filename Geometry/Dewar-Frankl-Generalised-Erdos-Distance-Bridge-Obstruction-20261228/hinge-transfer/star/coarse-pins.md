# Pins in a coarse box after compression

**Conditional note for review.** We use the specified intermediate arguments of [Price v1](https://hexagonmath.org/pdf/2612.03581v1), the [compression argument](../next/longer.md) and the proposed polylogarithmic pin bound of [Zou v1](https://www.proofforum.org/abs/PF:2026.000053), Corollary 1.2. The calculations below do not independently verify those inputs. Section numbers above 10 refer to Price.

Suppose $n$ points belong, up to similarity, to a Price box of parameter $T\le L^{1-c}$, $L=\log(2n)$, $c>0$ fixed, and degree $(\log L)^{O(1)}$. Suppose also that the area inequality (4) of [longer paths](../next/longer.md) holds with a fixed $\lambda>0$ in its notation and persists on positive-density restrictions, allowing changes of constants. We can then use its compression through (21.1) with generation at richness $\exp(L^{0.05\lambda})$, with the relabeling there. We do not need an ordinary distance bound at this point.

Fix $Q=L^q$ with $0<q<10^{-5}\lambda$ and $q<10^{-5}$. We claim that on the compressed set $P$, again of size $n$ in the current units, every $A\subseteq P$ with $m=|A|\ge n/Q$ satisfies
$$
                  \sum_{x\in A} D_x(A)
           \gg \frac{m^2}{Q^B\sqrt L}.                          \tag{1}
$$
Here $D_x$ counts distinct positive distances and $B$ is fixed independently of $q$. One may take $B=3+C_{\rm p}$ if the pin estimate in [the localization note §2](box-local.md) holds with power $C_{\rm p}$. Thresholds may depend on $q$. The point of (1) is that the exponent of $L$ beyond $1/2$ can be arbitrarily small. It is not the exact endpoint. Section 5 explains how to use the same prime estimates for a new box at a larger scale.

## 1. Counting very large prime allocations

Write $W=\log L$, $X=L/W^{10}$ and
$$
                      j_0=\lceil(\log Q)/10\rceil.
$$
Use (21.1) with sufficiently small fixed height exponent $\rho>0$, say $\rho<10^{-12}q$ and below the compression thresholds. The two scales used below are $Q$ and $Z=Q^{0.02}$. At either scale $U_0$ we use §§25.1–25.2, replacing their $R$ by $U_0$. In particular the $S_0$ and $Y$ in each application are those of the scale being used. We have $L^\rho<U_0^{10^{-9}}$, $d=[K:\mathbb Q]\le200W^2$, $\log Y\sim L$, $\kappa=\max(1,\log(|P-P|/n))\ll L^\rho$ and $\log M_1\ge L^{1-2\rho}$. Generation for the wide indices holds by §21.5, since freezing the offsets and widths below $\exp(U_0^{0.4})$ costs at most $\exp(O(L^\rho(1+U_0^{0.4})))$ cosets, whose square is below the generating richness. The preliminary exclusions cost $O_A(n^2L^{-A})$ for each fixed power $A>0$. Here and below this notation for an error exponent is independent of the point subset. Indeed the factorial bounds and the errors exponential in a positive power of $U_0$ in those sections suffice for every such power. Impose exclusions in both orientations.

The field $K$ in (21.1) lies in the coarse box field $E_0$. To see this, take the original coarse box coordinates $z_i$ and use the normalization by ratios of differences of §21.4. The compression is by restrictions and similarities. We can use direct similarities throughout, conjugating a coordinate system first if necessary. The new points $x_i$ are integral in $K$, and
$$
                     x_i-x_j=b(z_i-z_j),\qquad b\in E_0^\times .
$$
The latter claim follows by taking a single nonzero difference. The discriminant tower formula gives $\log D_K\le\log D_{E_0}\le L^{1-c+o(1)}$, allowing the fixed changes in size. Write $\mathfrak a$ for the old fractional ideal, $d_0=[E_0:\mathbb Q]$, and $m_i\le e^T$ for the original point denominators. Every nonzero difference of the old coordinates has
$$
   \mathfrak b_{ij}=(m_i m_j(z_i-z_j))\mathfrak a^{-1}
       \quad\text{integral},\qquad
   \log N\mathfrak b_{ij}\le L+O(d_0 T+d_0+1)=(1+o(1))L .     \tag{2}
$$

For $p\notin S_0$ with $\log p>X$, a positive order of $v=x_i-x_j$ at any $\mathfrak p\mid p$ in $K$ forces a positive order of $\mathfrak b_{ij}$ at every extension of $\mathfrak p$ in $E_0$. Indeed $\beta_1$ in (21.1) is a unit there by the definition of $S_0$. Since $\beta_1\in 2(P-P)$ and the points are integral, at least one actual displacement $v_*$ has order zero at $\mathfrak p$. Its old cleared ideal is integral. Comparing $v/v_*$ cancels $b$ and all the point denominators are units at $p$. This proves the claim even if the similarity introduced a large common factor at other primes.

By §25.1(3), on surviving pairs only a single degree-one prime ideal above each such $p$ can have positive order. If at least $j_0$ rational primes occur, the product of the $\ell=\lfloor j_0/2\rfloor$ smallest is at most $\exp(0.6L)<Y$ for large $L$, by (2) and the bound on the mean of the smallest logarithms. These $\ell$ ideals give a product tested in (25.2), since $\ell\le\lceil dW^5\rceil$. Summing that estimate over all possible products bounds the fraction of these pairs by
$$
 \frac1{\ell!}
 \left(\sum_{X<\log N\mathfrak p\le\log Y}\frac1{N\mathfrak p}\right)^\ell
       +e^{-U_0^{0.07}/3}
 \le \frac{(O(\log W))^\ell}{\ell!}+e^{-U_0^{0.07}/3}
 \ll_A L^{-A}.                                                  \tag{3}
$$
The sum uses (23.1), valid since $X\gg d+\log D_K$ by the coarse hypothesis. The last bound uses $\ell\asymp_q W$. Remove these pairs.

At a fixed squared length $v\bar v$, the sums of the orders on each exchanged pair of ideals are fixed. There are fewer than $j_0$ hit rational primes off $S_0$ above $\log p>X$ and all orders there are nonnegative. Each hit gives at most two allocations, regardless of its order, by the single-ideal property. Label by these allocations, with at most
$$
                        2^{j_0}\le Q^{0.1}                      \tag{4}
$$
possibilities for large $L$. In particular this uses a cutoff strictly below the $Y$ of §25, with no comparison marks at all.

## 2. A useful counting rule

See also the [weighted completion lemma](weighted.md) for the general inequality including exceptions.

In the two cases below we form undirected graphs on $A$ indexed by a key. Call their edges seeds. The graphs are simple and each seed belongs to just one graph. In each graph write $d_x$ for the degree of a nonisolated vertex and form the set
$$
                 C_x=\{x\}\cup\{y\sim x:d_y\le d_x\}.
$$
We include all distances within $C_x$, including those between neighbors which need not be seeds. Use weight $1/d_x$ for this set. Two facts are useful.

* The sum over all sets of $|C_x|(|C_x|-1)/d_x$ is at least a constant times the number of seeds. In each graph $\sum_x(|C_x|-1)$ is at least its number of edges and $\sum_x d_x$ is twice that number. Apply Cauchy–Schwarz.
* For each vertex $p$ and key the total weight of sets containing $p$ is at most two. The set centered at $p$ costs at most one, and at most $d_p$ other sets can include it, each of weight at most $1/d_p$.

The sets will have size at most $\exp(Q)$, so the pin estimate gives at least $\gg Q^{-C_{\rm p}}$ times the seed count in weighted pin-length incidences. If each pin-length pair is seen in at most $Q^{0.1}$ keys, its total weight is at most $2Q^{0.1}$. We may also discard incidences witnessed only by bad ordered pairs when each such pair belongs to a unique key and their total number is negligible. In that case each bad ordered pair costs at most two by the second fact.

We use one further variant of (22.4). It applies to any $u\in K^\times$ with $h(u)=\log N\operatorname{den}_K u+\sum_\sigma\log^+|\sigma u|$. The covering and iteration there apply to all nonzero scalars. If the denominator term is at least half the height, use the absolute **leading** coefficient of the primitive minimal polynomial, which is at least $\exp(h(u)/(2d))$ since it clears $u$ to an algebraic integer. Take at most that many consecutive choices in the given progression at each digit. A coincidence after subtracting and dividing by the step would produce a nonzero integral polynomial vanishing at $u$ whose leading coefficient is smaller in absolute value. Gauss's lemma excludes this. The large embedding argument is unchanged. Also $h(u^{-1})=h(u)$ by the product formula. In particular for $U=P-P$,
$$
            |U\cap u^{-1}U|
       \le n\exp\left(O(\kappa)-c_1\min(\log M_1,h(u))/d\right) \tag{5}
$$
for an absolute $c_1>0$, by Plünnecke–Ruzsa and the progression from (21.1).


## 3. Small discriminant

Suppose $\log D_K\le Q^{0.1}$ and take $U_0=Q$ in §1. For $p\notin S_0$ impose the following additional test.

* For $Q^{0.1}<\log p\le Q^{0.6}$ avoid **every** degree-one ideal, including the self-conjugate ones.
* For $Q^{0.6}<\log p\le X$ avoid one fixed member of each exchanged pair of degree-one ideals.

Let $\omega$ be the product of $1-1/p$ over all selected ideals. By (23.1) on both intervals and the negligible squared reciprocals,
$$
             \omega\gg Q^{-0.5}(Q^{0.6}/X)^{1/2}
                      \gg Q^{-0.2}/\sqrt L .                    \tag{6}
$$
For subsets of size at least $n/Q$ their product has passing fraction $\omega+O_A(L^{-A})$ before the exclusions. Use the Bonferroni calculation in §25.4 with $\lambda'=Q^{0.05}$, $s=\log Q$ and $b=\lceil W^3\rceil+3$. We have $bX=o(L)$ and $r_{\rm rank}\lambda'=o(L)$. The remaining overhead in §24 is $o(\lambda')$ since $\log H_*=2L^\rho$, $d\le200W^2$ and $\kappa\ll L^\rho$. Repeated hits over a rational prime cost $\exp(-Q^{0.1}/2)$ in the full square off the diagonal, by using the cutoff $Q^{0.1}$ in the proof of §25.1(3) with widths $\ge e^{Q^{0.4}}$. This absorbs the factor $Q^2(1+O(dH_*))^{b+1}$. The diagonal cost $Q^2(1+de^X)^{b+1}/n$ is negligible. These checks also cover including all degree-one ideals in the short interval. Thus after exclusions there remain $\gg\omega m^2$ ordered pairs on $A$.

For each such pair with displacement $v$ the key $J(v)$ is the whole vector of ideal orders off $S_0$ at $\log p>Q^{0.6}$. For the ratios $u=w/v$ of any two retained displacements with the same key, allowing different lengths, the list of possible $u$ has size at most $\exp(Q^{0.15})$. Indeed all intermediate orders in the first interval are zero by the test and §25.1(3). The list through $\log p\le Q^{0.1}$ including $S_0$ has log size at most $Q^{0.13}$ by §25.1. Take differences of two listed vectors and use the archimedean bins and unit estimate at the end of that section. Neither the bin argument nor this estimate at a fixed fractional ideal needs a rotation.

For every ratio on this list with $h(u)>Q^{0.25}$, remove all remaining edges with displacement in $U\cap u^{-1} U$. By (5), the cost is $O_A(n^2L^{-A})$ in total, multiplying by at most $n$ per displacement. The remaining edges are the seeds. Their degrees at a fixed key are at most $\exp(Q^{0.15})$, by comparing all arms at a single vertex to one chosen arm there.

If $v,w$ are two distinct seed displacements out of the same vertex with the same key, then $h(w/v)\le Q^{0.25}$. Since $h(1-w/v)\le h(w/v)+d\log 2$ and the inverse has the same height, $1-w/v$ has order zero over every $\log p>Q^{0.6}$. Therefore $v-w$ has exactly that same key. This proves that **every** pair in every $C_x$ carries the seed key at all these places.

In particular for a given squared length occurring within any of the $C_x$, the orders defining the key have the following properties. Above $X$ in log prime they are supported at fewer than $j_0$ rational primes and at most one ideal per rational prime, since they are inherited from a seed. Thus the number of possible allocations is at most (4). Below that cutoff in the key the avoided side has zero order, higher-degree hits are absent and self-conjugate orders are fixed by the length. All key orders come from the squared length and the allocation choice. Hence the multiplicity bound of §2 holds even for pairs that were never tested as seeds. Equations (6) and (4) with §2 prove (1).

## 4. Large discriminant

Suppose $\log D_K>Q^{0.1}$ and use $U_0=Z=Q^{0.02}$ in §1. We work without an avoidance test. Set $S=S_0\cup\{p:\log p\le Z^{0.1}\}$ and $b_*=\lceil dW^5\rceil$. Remove displacements having at least $b_*$ hit rational primes off $S$ through $\log p\le X$. The product of any $b_*$ corresponding degree-one ideals has log norm at most $b_*X=o(L)$ and hence norm at most $Y$. As in (3), (25.2) with the elementary bound $O(dW)$ for the sum of reciprocals gives a loss
$$
                    O\big((O(dW))^{b_*}/b_*!+e^{-Z^{0.07}/3}\big)
                         \ll_A L^{-A}
$$
in area. Orders at these hits are one by §25.2, since $2X<\log Y$ for large $L$ and all bad squares with norm at most $Y$ were removed. For the same reason all products of these hit ideals on one remaining displacement are good, by the bad-product exclusion there.

Compare pairs at equal length with equal allocation label from §1. The ratio $u$ is a rotation. Its denominator ideal off $S$ has norm $Q(u)$ with $\log Q(u)\le b_*X$. There are no discrepancies over $\log p>X$ off $S$, so the preceding paragraph covers this denominator. Thus $|U\cap u^{-1}U|\le n e^{8\kappa}/Q(u)$ by (25.2). The grouping in §25.3 by orders on $S$ and archimedean bins has log count $O(Z^{0.13})$. Lemma 23.3 applies with scale $Z$ since
$$
 Z^{0.8}<\log D_K\le \exp(Z^{0.01}),\qquad
 b_*\le Z^{0.005},\qquad
 b_*X\le Z^{C(q)}
$$
for some fixed $C(q)$. Thus the sum of $1/Q(u)$ over these rotations with $\log Q(u)\ge Z$ is at most $\exp(O(Z^{0.13})-Z^{0.5})$. Remove every edge with displacement in any of the corresponding intersections. The other rotations number at most $\exp(Z^{1.1})$ by §25.3, so (5) removes those with $h(u)>Z^2$ in the same manner. Both losses are $O_A(n^2 L^{-A})$. Again these are deletions of source displacements, with at most $n$ edges per displacement. All the tests can be imposed symmetrically.

Let $F$ be the field generated by all remaining comparison ratios. Then $F\subsetneq K$. Indeed choose at most $d$ generators of height $\le Z^2$ and clear each with its denominator norm. The resulting integral generators have log absolute values at most $2Z^2$ in every embedding. Monomials of total degree at most $d$ span the field, by successive adjoining or by stabilization of the span under multiplication. A basis drawn from these monomials has discriminant of log absolute value $O(d^2 Z^2+d\log(2d))$ by the determinant bound, so the field discriminant satisfies the same bound. This is smaller than $Q^{0.1}=Z^5$.

Use the remaining pairs as seeds on $A$. The key of an edge is the affine $F$-line through its endpoints inside $K$. There are $\gg m^2$ ordered seeds. The degree at one vertex in one line is at most $\exp(Z^{0.15})$. To check this, any two nonzero seed differences along that line have ratio in $F^\times$, even at unrelated lengths. At every $p\notin S$ the two differences each have positive order at at most one prime over $p$, which must have degree one. All other orders are zero. If an order of the ratio is nonzero at a prime of $F$ over $p$, it has the same strict sign at **every** prime of $K$ over that prime. This would require a single such extension, of residue degree one over the rational prime, with ramification index one since $p\notin S_0$. The local degree sum would give $[K:F]=1$, impossible. Hence the ratio has zero orders off $S$. As in §3 the low-prime list and the unit bound at a fixed ideal give at most $\exp(Z^{0.15})$ ratios, proving the degree estimate.

Every pair in each $C_x$ lies on its key line. If a generated edge fails any seed test, it can cost at most two in the weighted count by §2, because its affine $F$-line is unique. The total loss $O_A(n^2L^{-A})$ is negligible against $m^2 Q^{-C_{\rm p}}$. For all other generated pairs at a given pin and length the label (4) determines the line, since the ratio of any two such displacements with the same label belongs to $F$. The weighted count proves (1) in this case too.


## 5. A fresh box after trimming the ordinary distance count

Here is the second use of §1. Let $R=L^a$ with $q<a<10^{-5}\min(1,\lambda)$ fixed. Suppose on the same compressed set a subset $V$ omits $o(n)$ points and has
$$
                         D(V)\ll nR^{0.02}/\sqrt L.             \tag{7}
$$
Only a positive-fraction conclusion is sought at this step. One can keep the original ambient set for every sieve and comparison estimate. Choose the scale of §1 afresh as $U_0=R$, using $\lceil(\log R)/10\rceil$ for $j_0$. The conclusion (4) now holds with $R$ in place of $Q$. We use the same $X=L/W^{10}$. All compression and generation checks remain valid. We do not identify the keys of this application with any key used for (1).

For $\log D_K<R^{0.8}$ apply the one-sided avoidance of §25.4 on $R<\log p\le X$ off $S_0$, with no short interval of full avoidance. By (23.1) the product $\omega$ satisfies $\omega\sqrt L\gg R^{1/2}$. The uniform estimate on products with side masses at least $\exp(-R^{0.32})$ follows as in §25.4 since $W^3 X=o(L)$. The other two upper bounds of (22.2) follow from $1/\omega\le R^{O(1)}$. With the §1 exclusions the high label now specifies all orders off $S_0$ above $\log p>R$ at a given length, using the avoided side on the intermediate interval. Thus §25.1 supplies the small-prime list in (22.3) and at most $\exp(R^{1.1})$ comparison ratios altogether. As in §3, (5) allows deletion of all edges affected by heights above $R^2$ at negligible cost.

For $\log D_K\ge R^{0.8}$ take $\omega=1$ and apply the first two paragraphs of §4 with $Z$ replaced by $R$. The condition $\log D_K\ge R^{0.8}$ suffices for those paragraphs. There is no need here to show that the field of the remaining rotations is proper. We again have (22.3), including the small-prime list from §25.1.

In either case restrict the survivors further to $V^2$. This loses $o(\omega n^2)$ pairs. For example apply (22.2) to $(P\setminus V)\times P$ using its first estimate when possible, and its last estimate with exponential saving in $R^{0.32}$ otherwise. Now use §§22.2–22.6 on the ambient set up to the support argument. The count there of comparisons outside $\mathcal E$ in (22.12) is $O(\omega n^3 R^{0.21})$. The ordinary distance bound is needed only at the support argument, where the number of colors on the surviving pairs is now at most $R^{0.1}D(V)$. If $M$ surviving pairs lie outside $\mathcal E$, Cauchy–Schwarz gives
$$
       \left(\frac{M}{\omega n^2}\right)^2
         \ll \frac{R^{0.1+0.02+0.21}}{\omega\sqrt L}=o(1).
$$
Thus $\mathcal E$ contains $\gg\omega n^2$ passing pairs. The remainder of §§22.6–22.7 gives a box of parameter $R^{20}$ up to fixed factors on a positive fraction. This step uses neither the old marks beyond $Y$ nor a separate first construction for each shape of bridge tree.

