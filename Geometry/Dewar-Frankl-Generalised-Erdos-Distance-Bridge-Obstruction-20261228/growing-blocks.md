# Growing blocks of arbitrarily correlated prime powers

**Direct proof candidate for independent review · 27 December 2026**

## 1. Result

There is an absolute $c_*>0$ with the following proposed property. Fix $K\ge2$ and $0<\epsilon,\delta<1$. Let $Q\le m^{1-\epsilon}$. Partition its prime divisors into blocks $B$, with $Q_B$ the product of the full powers in $B$. Suppose in each block
$$
            \sum_{\substack{p\in B,\ p>K\\p\equiv1\pmod4}} p^{-1/6}
                                    \le c_* .                              \tag{1}
$$
Allow **any nonempty set** $S_B$ of Gaussian residue classes modulo $Q_B$. In the Gaussian integer square $[0,m)^2$ take any set $P$ of $n\ge2$ sites satisfying the restrictions, of size at least $\delta$ times the number of all such sites. Then
$$
        \boxed{\displaystyle \sum_{x\in P}D_x(P)
                  \gg_{K,\epsilon,\delta} \frac{n^2}{\sqrt{\log(2n)}} .}      \tag{2}
$$
Here $D_x(P)$ counts distinct positive distances from $x$. All prime powers are arbitrary. Neither the number of primes in a block nor the number of blocks needs a fixed bound. There is no condition on inert primes, marginal probabilities, fibers or additive energy. Dependence across the blocks is allowed through the positive-density subset.

For example, the following conditions each suffice.

* The number of split primes per block is bounded, regardless of all other primes.
* For some fixed $\gamma<1/6$ and $C$, each block has at most $C R^\gamma$ split primes up to $R$, for all $R\ge2$. Sum over dyadic intervals above $K$ and take $K$ large in terms of $C,\gamma$.
* One mask can couple all the split primes in a list of size $\lfloor R^{1/7}\rfloor$ from $[R,2R]$ with any number of inert powers. No spacing within the interval is required. For large $R$ the left side of (1) is at most $R^{-1/42}$.

The bound persists in every fixed positive fraction of $P$ and under similarity. In particular, for each fixed $\xi>0$, all but at most $\xi n$ pins see $\gg_{K,\epsilon,\delta,\xi} n/\sqrt{\log(2n)}$ distances. Apply (2) to a set of bad pins to see this.

We adapt the section idea of [TS](three-sections.md). A bound exponential in the number of primes is too expensive. Instead we test each split prime on its own, conditional on every other coordinate. If the tests succeed, **any two points determine the signed changes**. When one fails, integrate out that prime first, pay a factor $O(p^{-1/6})$, and repeat on new sets of residues. There is no cost per successful prime. The estimate on the total cost uses all three pairs of points.

## 2. Inputs and normalization

Use [TP](two-powers.md) §§2–3, [CP](pin-scales/crt-pins.md) and [RB](pin-scales/regular-crt.md) for the common setup. The proof uses neither of the two recent general distance preprints. We give the dependence on block size explicitly. Let $l=\min B$ over **all** primes in a block, $S=S_B$ and $d=|S\triangle H|/|S|\le1$ for a closest additive coset $H$. Blocks with $l\le H_0$ for a sufficiently large constant $H_0\ge K$ are exceptional. Otherwise call a block near if $d\le l^{-1/100}$, far if $d>l^{-1/100}$. Put
$$
                   r_B=\sum_{p\in B,\ p\ {\rm split}}1/p .
$$
In nonexceptional blocks $r_B\le c_* l^{-5/6}$. Also
$$
                \sum_{B\ {\rm near}}(r_B^2+d r_B)=o_{H_0\to\infty}(1).
$$
Indeed the squared terms sum over distinct minima. For $d r_B$ the primes $p\le l^2$ contribute at most $p^{-1-1/200}$ each and are globally distinct. The primes $p>l^2$ cost at most $c_* l^{-5/3}$ per block by (1).

Use the tests of TP §2. In RB §2 only the split primes tested enter the row bound $O(r_B)$, and the error sums above give its kernel estimates. There is no test on a far or exceptional block. With $M=\lceil m/Q\rceil$, $X=M^\theta$ as there, a total $\gg\Omega n^2$ arms pass, where $\Omega\gg 1/\sqrt{\log(2n)}$ is the product of $1-1/p$ over tested primes. Group by pin, radius and orders above $X$, at bounded cost per pin and radius. CP §6 still applies at denominator norms $q>M^{1/2}$ because the support of possible denominators and the lower bound on $n$ are unchanged.

For each nonidentity rotation $u$ of moderate denominator write $z=x+u(y-x)$. In a block use the vectors $a,b$ of TP §3, the valuations of $u,1-u$ weighted by log ideal norm, with $b$ truncated at the modulus exponent. Use the local replacement from that section so that these are the actual valuations. It preserves all residue conditions. Put $q_B$ for the part of $q$ on this block, $T_B$ for the kernel size of $1-u$ on the unchanged coordinates and $t=q_B/T_B$. Thus
$$
                            \sum a=0,\qquad \sum b=-\log t.
$$
Use the weight identity TP (3) at $\lambda=1/3$. The norm argument for the identity holds at every positive exponent. The smaller upper limit used in TP is for its later estimates. Bounded primes outside $Q$ still sum geometrically with cost $q_p^{-2/3}$.

As in TS §1, keep a maximizing local representative for each **nonzero vector of signed changes** at the split primes in the block. This vector records the valuation of $u$ on the first side of each split prime. The second side has opposite valuation. Take an unchanged maximum separately. These data across blocks and at bounded primes outside $Q$ fix the Gaussian rotation up to four units. After the common $O(\Omega n^2)$ factor, the moderate comparison bound is thus a product of local sums, apart from bounded factors. Changed near blocks require an outlier, meaning at least one point outside $H$. Indeed if all three were inside, both passing arms would have the same tested order at every changed prime. Test normalization on the changed block costs $1+O(r_B)$ in a near block and one otherwise. Unchanged estimates are given in §6.

## 3. Three pair projections and a test at one prime

Identify $S$ with its integral lift, of Haar volume $\mu(S)$. Use submasks $F_A,F_B,F_C\subseteq S$ of relative volumes $f_A,f_B,f_C$ to restrict $x,y,z$ respectively. In subscripts $B$ denotes the second point. These masks are fixed throughout a list of representatives. We can include **one** extra representative with zero signed vector.

For any measurable set of successful triples on one rotation graph, let $V_{AB},V_{AC},V_{BC}$ be the Haar volumes of its pair projections. Any two points determine the third in the local fields after the replacements. With $V=V_{AB}$, the other volumes equal $V$ and $tV$, respectively, by the two Jacobians. The weighted cost in units of the input volume $\mu(S)^2$ is therefore
$$
              \frac{t^{1/3} V}{\mu(S)^2}
              =\frac{(V_{AB}V_{AC}V_{BC})^{1/3}}{\mu(S)^2}.                  \tag{3}
$$
The same identity holds after removing whole rational primes, using the remaining factors of $t$. We use finite unions of residue sets throughout.

With any current three masks consider one side $j$ of a remaining split prime $p$. For each of the three points hold all other coordinates fixed and let $s_A,s_B,s_C$ be the negative natural logarithms of the three section volumes in coordinate $j$. They are finite on allowed triples. Form the three numbers
$$
             -s_A-s_B,\qquad a_j-s_A-s_C,\qquad b_j-s_B-s_C.                 \tag{4}
$$
Test whether their range is **strictly less** than $\frac12\log p$. A triple is good if this holds on both sides of every remaining split prime, each test using the current masks and fixing all coordinates except the side under test. There is no test at nonsplit primes.

On a good triple the pair $B,C$ determines $a_j$ by rounding $s_C-s_B$ to the nearest multiple of $\log p$. The pair $A,C$ determines $b_j$ from $s_C-s_A$. The pair $A,B$ determines $a_j-b_j$ from $s_A-s_B$. Each pair therefore recovers the whole signed vector on remaining primes. Indeed at a change the two sides have
$$
           a=(J,-J),\quad b=(0,-J),\quad a-b=(J,0)
                    \quad\text{up to exchange},\qquad J=i\log p>0 .
$$
On an unchanged split prime $a=0$ and both entries of $b$ are the same nonnegative multiple of $\log p$. Thus negative entries of $a$ or $b$, or positive entries of $a-b$, suffice in the respective cases.

With identical masks the good $A,B$ projections of changed representatives are also disjoint from their reversals over the **whole** changed list. Reversal negates the rounded vector $a-b$. A pair $(-J,0)$ with $J>0$ cannot occur at any split prime. An unchanged generic representative, with $a=b=0$, is disjoint from both input orders. This applies at the initial test with no primes removed.

## 4. Integrating failures without paying for the other primes

The following estimate is the main step. There is an absolute $C_1$ such that, if $w=C_1\sum_{p\in B,\ p\ {\rm split}}p^{-1/6}<1$, the total weighted cost on the list is at most
$$
                      \frac{(f_A f_B f_C)^{2/3}}{1-w}.                       \tag{5}
$$
For triples failing at least one initial test in §3, the bound has an additional factor $w$. No test of §3 is imposed on the actual arms of the geometric problem. We are partitioning the comparison count.

**Removing a prime.** If a triple is not good, choose a failed side $j$ at $p$. For an upper bound sum over all such choices. Integrate this side first, then the other side of the same prime. Do not require the latter side to fail. In either integration, group each section by $m_I=\lfloor s_I\rfloor$ for $I=A,B,C$. For each mask the new mask is the set of tails whose section has this integer label. Empty sections are omitted. At the second integration use these new masks to form the section sizes. All later tests are made afresh on the resulting masks. Thus each mask depends only on its own preceding labels and the ordered coordinates removed.

In one integration with fixed tails the integral in $x_j,y_j$ is at most the minimum of
$$
             e^{-m_A-m_B},\qquad e^{a_j-m_A-m_C},\qquad e^{b_j-m_B-m_C}.    \tag{6}
$$
Drop one membership condition in turn and use the indicated Jacobian. Record two integers
$$
        e_j=m_C-m_B-\lfloor a_j\rfloor,\qquad
        g_j=m_C-m_A-\lfloor b_j\rfloor .
$$
Let $R$ be the range of $0,-e_j,-g_j$, and $U$ the middle value minus the minimum. The logarithms of (6), after subtracting the first one, differ from these three integers by at most one. Therefore the minimum is at most their geometric mean times
$$
                          C_2\exp(-(R+U)/3)                                \tag{7}
$$
for an absolute $C_2$. On the first side the failure for the true section sizes in (4) implies $R\ge\frac12\log p-4$, by rounding. Summing (7) over **both integer errors** costs $O(p^{-1/6})$ on this side and $O(1)$ on the other. Indeed at fixed integers $R,U$ with $0\le U\le R$ there are at most six ordered possibilities. Assign the three positions to the ordered values $0,U,R$ and translate so that the first position has value zero. The extra exponential decay in $U$ removes a possible logarithmic factor.

We may now discard the tests and selection conditions from the removed coordinates except for the stated lower bound on $R$ at each failed side. Continue until the residual triple passes every remaining test, possibly because no split prime remains. Each step removes a whole prime. Accounting for both possible first sides merely changes the absolute constant.

**Summation at a fixed ordered list of removals.** Fix the ordered primes and first sides, and fix both errors at every removed coordinate. Let $k$ be the number of removed primes. A history $m_I$ now denotes all $2k$ consecutive labels of one point, $F_{I,m_I}$ its residual mask, and $W_I=\exp(-\sum_j m_{I,j})$. The mass bound
$$
                    \sum_{m_I} W_I\mu(F_{I,m_I})
                               \le e^{2k}\mu(F_I)                           \tag{8}
$$
follows by iteration. In one step the mass of the section is greater than $e^{-m-1}$, so weighting the child by $e^{-m}$ costs at most $e$ times its contribution to the parent.

For each rotation and compatible three histories, take the good residual triples in their residual masks and denote their pair volumes by $V_{IJ}^*$. The weighted upper bound for this term, before division by $\mu(S)^2$ and apart from (7), is
$$
                 \prod_{IJ=AB,AC,BC}(W_I W_J V_{IJ}^*)^{1/3}.               \tag{9}
$$
Indeed the geometric means of (6) produce a factor $\exp(\sum (a_j+b_j)/3)$ on removed coordinates. It cancels their part of $t^{1/3}$ because both sides were removed. Apply (3) on the remaining coordinates. This derivation requires only that the tail indicators and subsequent tests no longer refer to the discarded digits, which is why the tests are restarted.

For each of the three pairs, the projection sets in (9) are disjoint when the two histories are retained as part of the pair. To verify this, suppose we are given the histories and residual points of that pair.

* On removed coordinates the $B,C$ histories give $\lfloor a_j\rfloor$ using $e_j$. The $A,C$ histories give $\lfloor b_j\rfloor$ using $g_j$. The $A,B$ histories give $\lfloor a_j\rfloor-\lfloor b_j\rfloor$ using both. In the first two cases the negative entries recover the signed changes, and in the third the positive ones do. The magnitudes are unique since $\log p>1$ for split primes.
* On the remaining coordinates the two residual masks for this pair are determined by their own histories. Hence §3 applies using just the given pair, with no knowledge of the third mask. It recovers all remaining signed changes.
* There is at most one representative with the resulting full signed vector. That rotation and the recorded errors force the third history through the two displayed equations for $e_j,g_j$. The third residual point is also determined by the given two.

This proves the disjointness statement even though the actual failures can depend on all three points. Hölder on (9), followed by (8) for each pair sum, bounds the sum at these fixed errors by
$$
                         e^{4k}\prod_{I=A,B,C}\mu(F_I)^{2/3}.
$$
Divide by $\mu(S)^2$. Summing (7), including the two choices of first side, now costs at most $C_1 p^{-1/6}$ per removed prime with the $e^{4k}$ absorbed. The ordered lists of length $k$ cost at most $w^k$ by allowing repetitions in this numerical majorant. The empty list gives the good initial triples and the nonempty lists cover all initial failures. This proves (5).

**Small primes.** In any exceptional block first remove all split primes $\le K$ in a fixed order without requiring any failure at those primes. Both error sums are bounded absolutely per removed coordinate, and the disjointness argument above still applies. Then use (1) on the remaining primes. Thus (5) with an $O_K(1)$ constant is valid in exceptional blocks whenever $C_1 c_*\le 1/2$. There are at most $H_0$ such blocks.

## 5. Uniform bounds for changes

Suppose $l>H_0$ and $C_1c_*\le1/2$. First restrict all three points to $S$. Include one unchanged generic action $v$, if available, and let $G$ be its probability of good success. Otherwise set $G=0$. Here generic means that both $v$ and $1-v$ are units throughout the block. Its $t$ is one, so its three good projection volumes agree. Divide all volumes by $\mu(S)^2$.

On the changed list, write $E$ for the sum of the good $A,B$ projection masses and $F$ for the sum of the good $B,C$ projection masses. By §3,
$$
                         2E+G\le1,\qquad F+G\le1 .
$$
The good $A,C$ sum is also $E$ by the Jacobian. Hölder in (3) therefore bounds the good changed cost by
$$
                     E^{2/3} F^{1/3}\le 2^{-2/3}(1-G).                     \tag{10}
$$
All initial failures together, including those of the generic action, cost at most $2C_1 c_*$ by (5). Crucially this bound needs no restriction on the relative sizes of $q_B$ and $T_B$.

We also need a bound when $d$ is small. Call a point outside $H$ an outlier. For at least two outliers use (5) with two of the three masks equal to $S\setminus H$, each of relative mass at most $d$, and the third equal to $S$. Summing the three possibilities gives at most $6d^{4/3}$.

For at most one outlier use the estimate of TP §7. Its constant is absolute. The coset factors over rational primes, and on the expanding side of each changed prime, mapping a uniform coset input into a specified coset costs at most $p^{-i}$. Extend inside inputs to the **whole** coset at cost at most $(1+d)^2$, fix any outlier and interchange $y,z$ first if $z$ is that outlier. The resulting weighted cost is at most $C b_* q_B^{-2/3}$, where $b_*=d$ for near blocks (zero outliers excluded) and $b_*=1$ for far blocks. Summing over the signed changes costs at most
$$
   C b_*\left(\prod_{p\in B,\ p\ {\rm split}}(1+2/(p^{2/3}-1))-1\right)
                        \ll b_* l^{-1/2}                                   \tag{11}
$$
by (1), for $c_*\le1$. Thus before near test normalization the changed sum is at most $6d^{4/3}+O(b_*l^{-1/2})$ with absolute constants.

## 6. Closing the product

The unchanged generic success probability is at most $1-cd$ by the additive energy estimate of CP §2 on the whole block, with an absolute $0<c<1/4$. In the singular unchanged case $T_B\ge l^2$ since an odd unchanged prime has equal singular orders on both split sides or residue degree two. Thus this alternative costs at most $l^{-2/3}$ before normalization. Take a maximum of the unchanged alternatives.

**Far blocks.** Choose $d_0>0$ so small that $6d^{4/3}\le cd/4$ for $d<d_0$. In this range (11) is $o(d)$ since $d>l^{-1/100}$. This handles both unchanged alternatives. If $d\ge d_0$, include a maximizing generic action in (10) when considering the generic alternative. The combined cost is at most
$$
                   1-(1-2^{-2/3})cd_0+2C_1 c_* ,
$$
since $G\le1-cd_0$. For the singular alternative take no generic action in (10), obtaining at most $l^{-2/3}+2^{-2/3}+2C_1c_*$. Fix $c_*>0$ sufficiently small in terms only of the preceding absolute constants, then take $H_0$ sufficiently large. These bounds are at most one.

**Near blocks.** The changed total after normalization is $O(d^{4/3}+d l^{-1/2})=o(d)$ uniformly for $d>0$, and zero for $d=0$. The unchanged upper bound $1-cd$ can cost a factor $1+O(r_B)$ from normalization, with the singular alternative smaller for large $H_0$. Hence if $d\ge C_3 r_B$ for a sufficiently large absolute $C_3$, the total is at most one. Otherwise the unchanged test-only bound of RB §3 is $1+O(d r_B+r_B^2)$ after normalization. The additional changed cost is
$$
                  O(r_B^{4/3}+r_B l^{-1/2})
                      =O(l^{-10/9}+l^{-4/3}).
$$
The excesses sum over distinct minima, using §2 also for the test errors.

Together with §4 on exceptional blocks this bounds the product uniformly. The moderate nonidentity comparisons thus cost $O_{K,\epsilon,\delta}(\Omega n^2)$. Use CP §6 to remove arms admitting comparisons of larger denominator in groups of size at least four, losing $o(\Omega n^2)$ arms. For $A_*$ surviving arms, small groups and diagonal comparisons cost $O(A_*)$. Since $A_*\gg\Omega n^2$, Cauchy–Schwarz gives $\gg\Omega n^2$ occupied groups. The bounded multiplicity per pin and positive distance proves (2).

## 7. Consequences for hinges, trees and bridges

For a hinge (two labeled edges sharing a pin), take a pin with $\gg n/\sqrt{\log(2n)}$ radii. All ordered pairs of different radii give injective drawings, hence $\gg n^2/\log(2n)$ different records. This works at all but any fixed positive fraction of pins.

More generally, for every fixed connected simple graph with $v$ vertices and $b$ bridges, on the sets in §1 the proposed lower bound on the number of labeled edge-length records for injective drawings is
$$
                    \gg_{G,K,\epsilon,\delta}
                         n^{v-1}/(\log(2n))^{b/2}
$$
for sufficiently large $n$. For **trees** this uses only (2). For graphs with cycles it additionally uses the repository's proposed rooted bridgeless theorem. In detail, (2) holds on each fixed positive fraction with a new density constant, so it supplies exactly [graph assembly](pin-scales/graphs.md) (2) with gain one. That induction applies verbatim, since forbidding boundedly many previously used sites loses at most that many lengths at each pin. This is a lower bound for the stated class. The matching worst-case scale comes from including unrestricted square grids.

## 8. Scope and checks

Condition (1) admits a single arbitrary joint mask with growing numbers of split primes in the stated range. It does not cover, for instance, a general joint restriction on all split primes up to a growing cutoff. The geometric series in §4 has only been controlled for a sufficiently small tail sum. The square, the restriction on $Q$ and the positive relative density are also essential hypotheses of this proof. The unrestricted strong pinned problem remains open here.

The [half-active family](half-active.md) satisfies the growing-block hypothesis and has vanishing normalized additive energy. Even allowing a change of modulus, a product of comparable size capturing a positive fraction on the same grid must keep all but boundedly many original primes together. Section 4 gives a sharp leading constant for the logarithm of the number of products needed for partial covers when both the permitted block size and the ratio of total primes to block size grow.

The [section checks](check_sections.py) and [output](sections-results.txt) test the section bounds, recovery from pairs and examples with both input orders. The [removal checks](check_removal.py) and [output](removal-results.txt) exercise §4, including a case where a failed test succeeds after two other primes are removed in either order. The [packing proof](two-powers.md) gives a separate route for fixed block size. Finite checks do not certify the asymptotic estimates.
