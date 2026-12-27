# Pinned distances from arbitrary locations into a set of bounded doubling

Blake Stone research repository · 27 December 2026 · AI-assisted proof candidate for review

For a finite target set $Y\subset\mathbb C$ let $D_x(Y)$ count the different positive distances from $x$ to $Y$.

**Proposed theorem.** Given $L\ge1$ and $\epsilon>0$, there is $c=c(L,\epsilon)>0$ such that for every $Y$ with $|Y|=n\ge2$ and $|Y+Y|\le Ln$,

$$
 \left|\left\{x\in\mathbb C:
 D_x(Y)<c\,n/\sqrt{\log(2n)}\right\}\right|<\epsilon n.
 \tag{1}
$$

The exceptional count is over the entire plane. Thus two sets of comparable size suffice for a sharp cross-set bound when only the target has bounded doubling. In particular any $n$ distinct prescribed pins give $\sum_x D_x(Y)\gg_L n^2/\sqrt{\log(2n)}$. Square grids show sharpness in order by the Landau–Ramanujan theorem. An arbitrary positive-density subset of such a target has bounded doubling too. The exceptional set may depend on the target subset.

This extends the proposed [bounded-doubling theorem](../pinned-604-additive-sets/bounded-doubling.md) (BD). It uses that manuscript's homogeneous rotation fields and orders in §1 and its local exclusions in §2, together with the [algebraic note](../pinned-604-additive-sets/specialization.md), the [sieve note](../pinned-604-additive-sets/sieve.md), and the [allocation lemma](../pinned-604-additive-sets/leaves.md). The four inputs here are the versions in [commit 1b166f7](https://github.com/blakestone-x/math/tree/1b166f7aec546a3a380cbec7827eaf7d97e54378/Geometry/Dewar-Frankl-Generalised-Erdos-Distance-Bridge-Obstruction-20261228/pinned-604-additive-sets). We use the prime-sum estimate and one-sided sieve ideas credited there to [Price, §§23, 26–27](https://hexagonmath.org/2612.03581v1). The global distinct-distance and inverse results in recent manuscripts are unnecessary.

The main difficulty is that bad pins can be very sparse in the coordinates of the target box. We group them by the smallest scale of a rotation about the pin which matches many box points. This gives a covering by translates of the target box, with density potentially decaying as a power of that scale. To sieve a sparse set of pins we omit a growing initial interval of primes. A separate partition of the valuations on an intermediate interval then allows us to use the minimality of the rotation scale.

## 1. Reduction and specialization of the pins

If (1) fails, there is a sequence with $n\to\infty$ and sets $X$ of $\lceil\epsilon n\rceil$ distinct pins satisfying $D_x(Y)=o(n/\sqrt{\log n})$ uniformly on $X$. Indeed for bounded $n$ every pin sees at least one positive distance.

Apply [Green–Ruzsa, Theorem 1.1](https://arxiv.org/pdf/math/0505198#page=2) to $Y$ in the torsion-free additive group of the plane. As in the reduction of BD, pass to a subsequence of fixed rank and fix any bounded coordinates by pigeonholing. On the growing sides partition each interval into a sufficiently large fixed number of comparable subintervals, say 1000, and keep a product of at least the original density. After translating both targets and pins, enclose that product by a symmetric coefficient box

$$
 B=\prod_{j=1}^r([-N_j,N_j]\cap\mathbb Z),\qquad
 N=\prod_j N_j\asymp n,\qquad N_j\to\infty.
$$

Write $v(a)=\sum_j a_j z_j$ and $mB$ for dilation of the coefficient intervals by $m$. We can assume $v$ injective on $32B$ since all differences of that dilation fit in the old difference box, where properness excludes nonzero kernel vectors. The retained targets have the form $v(A)$ for $A\subset B$, $|A|\gg N$. Passing to fewer targets preserves the bad-pin inequality.

At every bad pin there are two nonparallel perpendicular bisectors of distinct retained target pairs through the pin. Otherwise all equal-distance pairs there would be exchanged by reflection in one fixed line, so each radius would have at most two targets. This would give at least $(|A|-1)/2$ positive radii. Choose two such bisectors per pin. Their intersection expresses the coordinates of the pin as rational functions of the $2r$ real generator coordinates by a two-by-two linear system. Degrees are bounded and the integer coefficients are polynomially bounded in $N$.

Use the sampling lemma of the algebraic note, §1. Include in its finite sign tests the injectivity tests, the nonzero determinants defining all chosen pins, the pairwise distinctions of pins, and all comparisons between their squared distances to targets, including comparisons to zero. Clear denominators with even powers. The dimension and degree stay bounded independent of the number of pins. After specialization and a common integer scaling we have integral $z_j$ in a conjugation-stable number field $K$ with $[K:\mathbb Q]\le d$ fixed, and all pins in $K$. The conjugates of the generators and pins have modulus $\le N^{O(1)}$. Each pin $x$ has its own integer $1\le q_x\le N^{O(1)}$ with $q_x x$ integral. Indeed the nonzero determinants have algebraic integer values after clearing the bounded-power generator denominators, so their norms clear the quotients and bound their conjugates from below by inverse powers. In particular every nonzero $q_x(x-v(a))$ for $a\in B$ has absolute norm between 1 and $N^{O(1)}$. No common denominator over all pins is required.

## 2. The first scale of a rotation about the pin

Write $H(u)$ for the absolute multiplicative height as in the algebraic note, §3. Below $H$ without an argument denotes a set of pin coefficients. Rotations have $u\in K$, $u\bar u=1$. For $j=1,3$ put

$$
 S^{(j)}_{u,x}=\{a\in jB:\ v(b)-x=u(v(a)-x)
                    \text{ for some } b\in jB\}.
$$

Let $t_x$ be the smallest $t\ge2$ such that some $u\ne1$ has $H(u)\le t$ and $|S^{(3)}_{u,x}|\ge N/t$. This exists and is at most $N^{O(1)}$. A nontrivial pair at a common positive radius supplies a ratio with polynomially bounded height by §1 and the height estimate in the algebraic note. The bounded-height list is finite. Choose a dyadic $T\ge2$ for which $\gg N/T$ pins have $T\le t_x<2T$, using $\sum_{j\ge1}2^{-j}=1$. Keep just these pins.

Use exactly the homogeneous sets of BD, §1,

$$
 S_u=\{a\in 2B:\ v(b)=uv(a)\text{ for some } b\in 2B\}.
$$

They satisfy $|S_u-S_u|\ll_r |S_u|$. To recall the argument, difference pairs of solutions belong to $4B\times4B$ and satisfy the homogeneous equation. Partition this rectangle into boundedly many pieces with differences in $2B\times2B$. Subtracting one representative per nonempty piece maps its solutions injectively into the original solution set, where each source has a unique image. Project onto the source coordinates.

If $S^{(1)}_{u,x}$ is nonempty, choose one matching pair $(a_0,b_0)$. Subtraction and addition of this pair give

$$
 S^{(1)}_{u,x}\subset a_0+S_u\subset S^{(3)}_{u,x}.
 \tag{2}
$$

Thus for $T>2$, $u\ne1$ and $H(u)<T$, either there is no actual match on $B$ or $|S_u|\le N/T$. Indeed a strict excess would give a witnessing parameter below $T$. This use of $3B$ avoids any assumption about doubling of an affine slice.

**Covering the pins.** There are $O_d(T^{d(d+1)})$ choices of witnessing $u$ of height at most $2T$ by the algebraic note. For one such $u$ put $Q=v(3B)$. Some translated copy of $uQ$ meets $Q$ in at least $N/(2T)$ points. It follows that $|Q-uQ|\ll_r TN$. Indeed, with $R=Q\cap(uQ+w)$, the Ruzsa triangle inequality gives

$$
 |Q-(uQ+w)|\,|R|\le |Q-R|\,|R-(uQ+w)|\le |Q-Q|^2.
$$

The inequality follows by choosing a representation of each difference and inserting each element of $R$ as its intermediate point. The possible pins are in $D=(Q-uQ)/(1-u)$. Since $(1-u)(D+Q)\subseteq(Q+Q)-u(Q+Q)$ and $Q+Q$ is covered by $O_r(1)$ translates of $Q$, we have $|D+Q|\ll_r TN$. Take a maximal disjoint collection of translates $x+Q$ with $x$ among these pins. There are $O_r(T)$ such translates and every pin in this group belongs to one of the corresponding $x+Q-Q$.

Pigeonholing a single group and translate gives a pin set

$$
 x=c+v(h),\quad h\in H\subseteq 6B,\qquad
 |H|\gg N/T^{A_0}
 \tag{3}
$$

for a fixed exponent $A_0$, with $c$ itself a pin. We can also allow $H\subseteq12B$ if the offset is shifted to another pin of the same translate. All the estimates below use this larger bound. The displacements $w=x-v(a)=c+v(h-a)$ have coefficient differences in $13B$. The set used for matches in (2) becomes $h-a_0-S_u\subseteq15B$ in those coordinates. Sieve estimates on fixed enlargements allow these boxes and their differences.

**Separation at infinity.** For each embedding $\sigma$ of $K$ put $R_\sigma=\max_j N_j|\sigma z_j|$. All $|\sigma v(h-a)|$ are at most $13rR_\sigma$. If $|\sigma c|>30r R_\sigma$, the absolute values of all $\sigma w$ are comparable to $|\sigma c|$. For the other embeddings partition the pin coordinates $\sigma x/R_\sigma$ into squares of a small fixed side $\xi$. Their product lies in a bounded region. Keep a largest product cell, preserving (3) up to a fixed factor. For each such embedding discard targets with scaled coordinate within $4\xi$ of its cell center. Holding all coefficients except a maximizing $j$ fixed, the loss is $O_r((\xi+1/N_j)N)$ per embedding. Choose $\xi$ small enough that $|A|\gg N$ remains. All remaining displacements are nonzero and all conjugates of their pairwise ratios are bounded by a fixed constant.

## 3. Scales and the high primes

Use the homogeneous fields $F(t)$ of BD, §1, generated over $\mathbb Q$ by all rotations of height at most $t$ satisfying $|S_u|\ge N/t$. They are nested and conjugation-stable. Put $M=\max_j N_j$. Mark 2, the side parameters $N_j$, the jumps of $F$ up to $M$, and also $T$. After taking subsequences, group consecutive marks with bounded ratio of logarithms as in BD. Use $U_i,T_i$ for the minimum and maximum of group $i$, $0\le i\le s$. Then $T_0=O(1)$, $\log T_{i-1}=o(\log U_i)$ and $\log T_i=O(\log U_i)$. Write $k$ for the group containing $T$. If $T>M$, it belongs to the group of $M$ since $T\le N^{O(1)}$. Thus every $U_i$ has a nonempty set of long indices $I_i=\{j:N_j\ge U_i\}$, and the others have $N_j\le T_{i-1}$ when $i\ge1$.

For each $i>k$ write $F_i=F(T_{i-1})$. Two conclusions of BD, §1 apply unchanged, since the extra mark only subdivides gaps.

- If $H(u)<U_i$ and $u\notin F_i$, then $|S_u|\le N/U_i$.
- The additive lattice generated by $z_j$ for $j\in I_i$ admits an action by an order of $F_i$ whose absolute discriminant is at most $T_{i-1}^{O(1)}$.

The second conclusion uses the long source fibers of the **homogeneous** matches. No multiplication of the pin offset by that order is asserted.

Choose $C_0>A_0+1$ and a sufficiently large fixed $H_0>2d$. Set

$$
 P_0=H_0T^{C_0},\qquad Z_k=P_0,\qquad Z_i=U_i^\theta\quad (i>k)
$$

with $\theta>0$ sufficiently small and fixed. If $k<s$, then $P_0<Z_{k+1}$ eventually. Band $i>k$ tests primes $Z_{i-1}<p\le Z_i$ on the long coordinates $I_i$. If $k=s$, there are no high bands.

For clarity, we specify the affine modification of BD, §2. Choose an $F_i$-linear $\phi_i:K\to F_i$ nonzero on every nonzero $c+v(z)$ with $z\in13B$ by avoiding finitely many proper subspaces. At a prime ideal $J$ of $F_i$ above $p$ normalize $\phi_i(c+v(z))$ by subtracting the minimum valuation of the long coefficients $\phi_i(z_j)$, meaning divide locally by the corresponding power of a uniformizer. Choose $\phi_i$ also nonzero on the individual generators. A side is active if the normalized short sum, **including $\phi_i(c)$**, is integral. For each orbit of two distinct conjugate ideals test the sole active side, a predetermined side if both are active, or neither if neither is active. The test requires normalized valuation zero. Fixed ideals need no test.

For fixed short coordinates the normalized long terms are integral and include a unit. The excluded density is at most $1/p$ per tested side. Away from the order discriminant the reduced long span is the full residue field by the order action, giving at most $p^{-f_J}$ for residue degree $f_J$. Pad to the sum $g_p$ of these bounds over the two-element orbits, one term per orbit, even if inactive. This is an attainable integer number of residues since $f_J\le |I_i|$ at good primes. Fix this padding for every integer short tuple. It gives a test indicator $W(z)$ on all coefficient differences with $g_p\le d/p$ independent of the short tuple.

As in BD, §2, the product $\Omega=\prod_p(1-g_p)$ satisfies

$$
 \Omega\gg 1/\sqrt{\log(2N)} .
 \tag{4}
$$

Indeed $\log Z_{i-1}\gg\log T_{i-1}$ even at the first high band since $\log T_k=O(\log T)$. Hence the number of discriminant primes in each band is bounded. Higher residue degrees cost a bounded reciprocal sum. The degree-one estimate of the algebraic note, §2, gives at most $\tfrac12\log(\log Z_i/\log Z_{i-1})+O(1)$ per band for the other terms. Sum and use $\sum g_p^2=O_d(1)$. The constant can depend on the final $\theta$. For no tests set $W=\Omega=1$.

## 4. Sieve estimates for sparse pins

The product minorant and equation (3) of the sieve note give

$$
 \sum_{h\in H,\,a\in A}W(h-a)
 \ \ge\ \tfrac12\Omega |H||A|-O(\Omega N^2/P_0)
 \ \gg\ \Omega |H|N.
 \tag{5}
$$

The main term follows by taking the polynomial error parameter smaller than $1/(10(s+1))$. The last step uses (3) above and $H_0$ large enough. The resulting lower constant is independent of further decreases of $\theta$. We need two forms of upper bound.

**Small matching families.** For any integer translate $D'$ of $S_u$ or $-S_u$ contained in $15B$, equation (4) of the sieve note gives

$$
 \sum_{z\in D'}W(z)\ll\Omega N\sqrt{|S_u|/N}.
 \tag{6}
$$

Its proof works with the fixed lower threshold $H_0$ even though the first tested prime exceeds $P_0$. Dropping tests below $H_0(N/|S_u|)^2$ only removes those present, so the same product estimate applies. The doubling condition was checked before (2).

**One endpoint fixed.** For any fixed $h$ and an additional condition of density at most $b$ in the long variables modulo $p^l$ given the short variables, we have

$$
 \sum_{a\in B} W(h-a)\,\mathbf 1_{\rm condition}(h-a)
 \ll b\Omega N .
 \tag{7}
$$

Here the auxiliary prime is at one band of scale $U_i$, with $p^l\le U_i^\lambda$ for sufficiently small fixed $\lambda>0$. A test at that prime is first dropped at bounded cost. We may insert the extra band $k\ge1$ with no ordinary tests. Without an auxiliary condition the bound is $O(\Omega N)$. Crucially this requires no density hypothesis on the pins.

To prove (7), majorize by the product of the upper polynomials of the sieve note, including the auxiliary indicator in its own band after padding and dividing by $b>0$. The case $b=0$ is immediate. In band $i$ each factor is nonnegative with mean $O(\Omega_i)$ independent of the short entries, where $\Omega_i$ is the band product. Its coefficients have modulus $O(\Omega_i)$ and each frequency has denominator at most $U_i^{2\lambda}$, by choosing $\theta$ small. Remove the highest band first, freezing the short target entries. On the active target box of volume comparable to $V=\prod_{j\in I_i}N_j$ the lower factors form a nonnegative trigonometric polynomial with constant coefficient $r_0$. Its coefficients are bounded by $r_0$ in modulus. Distinct bands have disjoint prime supports, so the constant coefficient of the whole product on this slice is the top mean times $r_0$. The other coefficients are $O(\Omega_i r_0)$.

Every frequency has denominator at most $Q_*=U_i^{2(s+1)\lambda}$ and there are $O_r(Q_*^{r+1})$ possible frequencies. Each nonconstant character sums to $O(VQ_*^2/U_i)$ by summing in one nontrivial coordinate. For $2(s+1)\lambda(r+3)<1$ the whole sum is $O(\Omega_i r_0 V)$, while the sum of the lower product alone is at least a constant times $r_0 V$ by the same estimate. This holds also when $r_0=0$. Summing over short entries and inducting proves (7). The translation by $h$ changes only phases or frozen entries. In particular all constants are independent of reductions in the final prime exponents.

## 5. Two ranges of omitted primes

First suppose $k\ge1$, so $T\to\infty$. Choose $\gamma>0$ sufficiently small. Split the primes omitted below the sieve as follows.

- The low range $p\le T^\gamma$ uses long indices $I_k$.
- When $k<s$, the intermediate range $T^\gamma<p\le P_0$ uses $I_{k+1}$. When $k=s$, treat everything above $T^\gamma$ by the large-prime partition in §6.

The ordinary high bands retain their own long indices. For **each** of these ranges with upper limit $Z$ and long indices $I_i$, use the ambient field $K$ and put

$$
 b_J(w)=v_J(w)-\min_{j\in I_i}v_J(z_j)
$$

for each prime ideal $J$ above a prime $p$ in that range. These valuations can be negative. Given the short entries of $h-a$, the event $b_J(w)\ge l$ for $l\ge1$ has density at most $p^{-\lceil l/d\rceil}$ modulo $p^l$ in the long entries. Indeed after local normalization one long coefficient is a unit, so varying its integer coordinate gives at most one residue class modulo $p^{\lceil l/e_J\rceil}$ with ramification index $e_J\le d$. If the short part is nonintegral the event is impossible.

For all remaining pairs the displacements are nonzero. Use the cap $l_p=d\lceil 2\log Z/\log p\rceil$. Then $p^{l_p}\le Z^{3d}\le U_i^\lambda$ for all sufficiently large sizes. This requires $3d\theta<\lambda$ for high bands, $3d\gamma\log T\le\lambda\log U_k$ for the low range, and uses $\log P_0=o(\log U_{k+1})$ for the intermediate range. By (7) discarding all cap violations costs $O(\Omega N/Z)$ per pin in each range. For surviving pairs the total of the positive parts weighted by $\log p$, summed over pairs at a fixed pin, is $O(\Omega N\log Z)$ since

$$
 \sum_{l\ge1}p^{-\lceil l/d\rceil}=d/(p-1),\qquad
 \sum_{p\le Z}\log p/(p-1)\ll\log Z .
$$

By Markov's inequality we can impose, in every range,

$$
 \sum_{J\ {\rm in\ range}} b_J(w)^+\log p\le C_2\log Z
 \tag{8}
$$

while retaining a fixed positive proportion of the lower bound in (5). Choose $C_2$ sufficiently large independently of decreases in $\gamma,\theta$. There are boundedly many ranges.

If $k=0$, $T$ is bounded and all indices belong to $I_1$ since each $N_j$ diverges. Use (8) only on the high bands. For the finitely many $p\le P_0$, normalize using $I_1$. A negative normalized valuation is then determined by $c$ alone, constant across all candidates. At each of these finitely many ideals impose a fixed sufficiently large upper cap on the nonnegative valuations. This costs an arbitrarily small fixed fraction of (5) by (7), since $U_1\to\infty$. Thus all their valuation differences are bounded.

**Sparse rotations.** Fix $0<\beta<1$ with $\beta d(d+1)<1/4$. For every $i>k$ remove the matches from each pin $x$ under any $u\notin F_i$ with $H(u)\le U_i^\beta$. The first fact in §3 and (2), (6) give a cost per pin at most

$$
 O\big(\Omega N U_i^{\beta d(d+1)-1/2}\big)=o(\Omega N)
$$

using the uniform multiplier count in the algebraic note, §3. For $k\ge1$ also remove matches under **every nonidentity** $u$ with $H(u)\le T^\beta$. Now (2) and the minimality of $t_x$ give the same estimate with $T$ replacing $U_i$. These removals leave $\gg\Omega |H|N$ pairs. A match here means a source with any image in $B$, whether or not the image passes the sieve.

## 6. Bounded multiplicity per pin and length

Fix a retained pin $x$ and a positive length. All candidates $w=x-v(a)$ have the same value $w\bar w$. We partition them into boundedly many classes.

**Large primes.** If $k<s$, fix all valuations of $w$ in $K$ above $p>Z_s$ within each class. If $k=s$, use $p>T^\gamma$ instead. In either case the log of the cutoff is comparable to $\log N$ for our fixed parameters. The integral element $(q_xw)\overline{(q_xw)}$ is common to the length and has absolute norm at most $N^{O(1)}$. Hence the sum of exponents over these primes is bounded. There are boundedly many ways to divide these exponents between conjugate factors. Subtracting the valuations of $q_x$ causes no variation within a class.

**Unsifted partitions.** In each range of (8), apply the unsifted allocation lemma to the valuations $b_J(w)$ on exchanged prime pairs of $K$. Their sums are constant on each pair by the common squared length. Their negative parts come from the normalized short sum including $c$, a linear form on the vector consisting of 1 and the short coordinates of $h-a$. The latter have absolute value at most $13T_{i-1}$. Fixed ideals have constant valuation automatically. By (8) and the lemma, after at most $2^r$ subclasses per range, for any two displacements in a class with $u=w'/w$,

$$
 \sum_{J\ {\rm in\ range}} |v_J(u)|\log \mathrm N J
 \le C_3(\log(13T_{i-1})+C_2\log Z).
 \tag{9}
$$

Here $\mathrm N J$ denotes ideal norm. The same bound applies to the sum of the full spreads over that subclass. The constant $C_3$ depends only on rank and field degree.

When $1\le k<s$ the intermediate range therefore has total weighted spread $O(\log T)$, as $\log T_k=O(\log T)$ and $\log P_0=O(\log T)$. Every prime there has $\log p>\gamma\log T$, so the sum of the integer spreads is $O(1/\gamma)$. Refine immediately by **all** valuation allocations on that range. There are at most $2^{O(1/\gamma)}$ possibilities, a constant since $\gamma$ is fixed. This removes the effect of the large initial sieve cutoff from the height bound at the last step.

**High bands.** Descend from $s$ to $k+1$. At step $i$ the valuations over primes above the current upper cutoff already agree. The log norm of the denominator ideal of $u$ in $K$ is bounded by the remaining sums in (9), plus a bounded term for the fixed primes if $k=0$. The low range contributes $o(\log U_i)$ when present. Thus the bound is

$$
 \big(o(1)+C_3 s C_2\theta\big)\log U_i .
$$

All archimedean conjugates are bounded by §2. By the height estimate of the algebraic note, §3, taking $C_3 s C_2\theta<\beta/2$ ensures $H(u)\le U_i^\beta$. The deletions of §5 therefore force $u\in F_i$.

The projected ratio $\phi_i(w')/\phi_i(w)$ is now the same $u$. As $u\bar u=1$, the sums of normalized projected valuations at conjugate pairs in $F_i$ are constant. The short part including $\phi_i(c)$ supplies the truncated linear forms. If the sum is nonnegative, both sides must have been active and the fixed tested side has valuation zero, fixing the allocation. If the sum is negative both normalized valuations are nonpositive, by the test rule in §3. The sifted allocation lemma therefore applies. Every prime in this band exceeds $Z_{i-1}\ge (13T_{i-1})^{c_i}$ for some fixed $c_i>0$ along the sequence, using $Z_k=P_0$ at the first high band. There are boundedly many simultaneous allocations. Refine by them. The valuations of $u$ in $F_i$ vanish throughout the band, including at fixed ideals, and hence also vanish in $K$ by extension of valuations. This completes the induction.

**Final ratios.** If $k=0$, only the finitely many small primes with bounded valuation differences remain. Hence $H(u)$ is bounded and there are boundedly many ratios to one representative by the algebraic note. If $k\ge1$, only the low range remains. By (9) its contribution is at most

$$
 C_3\big(\log(13T_{k-1})+C_2\gamma\log T\big)
 \le \big(o(1)+C_3 C_2\gamma\big)\log T.
$$

Taking $C_3 C_2\gamma<\beta/2$ gives $H(u)\le T^\beta$. All such nonidentity matches were removed in §5. This leaves just one displacement in each final class. The constants in (5) relative to $\Omega|H|N$, in (7), and in the choice of $C_2,C_3$ can be fixed before the final decreases of $\theta,\gamma$. The number of valuation classes and the lower constant in (4) can depend on those final fixed exponents.

Consequently each pin and length accounts for boundedly many retained targets. Equations (4) and (5), with the stated deletions, give $\gg |H|N/\sqrt{\log(2N)}$ different pin-radius pairs. This contradicts the uniform bad-pin inequality on this nonempty subfamily, proving (1).

## 7. A graph consequence

Assume additionally the bounded-multiplicity theorem for bridgeless graphs in [Dense families of planar distance drawings, Theorem 1](../beyond-bridgeless/dense.pdf). Let $G$ be a fixed connected simple graph with $v$ vertices and $b$ bridges. Root the tree of components obtained after deleting the bridges at the component of a specified root vertex. Give each vertex a prescribed set of $n$ allowed points in the plane. Suppose only that **the endpoint on the child side of each bridge** has an allowed set of doubling at most $L$. The sets can otherwise be unrelated. For every fixed $\eta>0$ and sufficiently large $n$, for all but $\eta n$ allowed root images there are

$$
 \gg_{G,L,\eta} n^{v-1}/(\log(2n))^{b/2}
$$

ordered lists of edge lengths on injective drawings. For instance this works on a common arbitrary $n$-point set containing a positive-density subset of bounded doubling, by restricting the incoming endpoints to that subset. The same proof allows sizes between $\delta n$ and $n$ with constants depending on fixed $\delta>0$.

Indeed induct upwards on subtrees, allowing up to $v-w$ occupied points avoiding the pin of a subtree of $w$ vertices. Good pins must work uniformly over these exclusions. Take the exceptional fraction at each child small enough to leave at least half of its allowed incoming pins. Their doubling is at most $2L$. By (1), outside a union of arbitrarily small fixed size relative to $n$, each outgoing attachment sees $\gg n/\sqrt{\log(2n)}$ radii into the corresponding good child set. Restrict each outgoing vertex accordingly. This costs arbitrarily few root pins and leaves each local domain of size $\gg n$.

For a component of size $a$, each remaining root pin admits $\gg n^{a-1}$ local injective assignments even after the bounded exclusions. On the union of the domains of size at most $vn$, use the companion theorem with deletion budget so small that all but an arbitrarily small fraction of pins lose fewer than half this lower bound. This leaves $\gg n^{a-1}$ local records at those pins by bounded multiplicity. Singletons are immediate. For each local record keep one placement and choose child endpoints one radius at a time, preserving all exclusions and then adding the child's records. All losses to occupied points remove only boundedly many distances. Multiplication over components and bridges proves the assertion, including the leaf step. For the classical grid example all domains can coincide, giving the matching upper order by the [square-grid argument](../Every-Fixed-Graph-Exact-Square-Grid-Law.md).

The bounds here are qualitative in the doubling and density parameters. The subsequence grouping does not control the constants for growing doubling. The argument leaves open the sharp general planar case in which the targets have no prescribed additive structure. No external peer review, formal verification or priority claim is made.
