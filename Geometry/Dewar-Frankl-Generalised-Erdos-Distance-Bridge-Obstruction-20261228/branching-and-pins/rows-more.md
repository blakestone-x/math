# Thick rows on different rational translates of the horizontal lattice

27 December 2026 · Proposed proof for independent review

**Claim.** Fix $C,\alpha>0$ and an integer $B\ge0$. On horizontal row $j$ at arbitrary real height $b_j$ take points of the form

$$
              (u_j+x,b_j),\qquad x\in A_j\subset\mathbb Z.
$$

The heights are distinct. Assume $m_j=|A_j|\ge n^\alpha$, where $n=\sum m_j$, and $A_j$ is in an interval of length $C m_j$. The total horizontal span is at most $n^C$. Each $u_j$ is rational with reduced denominator at most $n^C$, **squarefree and having at most $B$ prime factors**. No list of allowed primes is fixed. Then

$$
                 \sum_{x\in P}D_x(P)\gg_{C,\alpha,B} n^2/\sqrt{\log(2n)},    \tag{1}
$$

where $D_x(P)$ counts distinct positive distances into $P$. A common similarity is allowed. In particular the shifts may use entirely different prime denominators on different rows, so their least common denominator need not be polynomially bounded.

This extends [the common-origin proof](../separated-bridges/rows-real.md), denoted by RR below. We use its quadratic correspondence lemma with the rational-label extension proved here, the uniform split-prime sum in [the rank-two note](../pinned-604-additive-sets/rank-two.md), and the [one-band sieve](../pinned-604-additive-sets/sieve.md) as applied to unequal intervals in RR §4. This does not require the proposed global hinge transfer. The split-prime estimate uses the argument of [Price, §23](https://hexagonmath.org/2612.03581v1).

## 1. Rational labels and the field of a pin-radius class

As in RR we can assume $\max m_j<n/4$ and start with ordered row pairs $j\ne k$, $m_j\le m_k$, of weight at least $3n^2/8$, with $m_jm_k$ the weight of a pair. For the arm from a pin on row $j$ to a target on row $k$ write

$$
        a=u_k-u_j+y-x,\quad x\in A_j,\quad y\in A_k,\quad
        \beta=b_k-b_j,\quad t=\beta^2,\quad r=a^2+t .
$$

In this note $r$ is a squared distance. Write $S_{jk}$ for the rational primes dividing the reduced denominator of $a$, independent of $x,y$. Then $|S_{jk}|\le2B$ and $v_p(a)=-1$ at these primes. A second arm from the same pin to row $l$, of horizontal and vertical displacements $a',\gamma$, has equal squared distance only if

$$
                  D=t-\gamma^2=(a')^2-a^2 .
$$

The numerator and denominator of $D$ have magnitude at most $n^{O_C(1)}$ by the assumptions. If $D\ne0$, for fixed $j,k,l$ the number of possible horizontal displacement pairs is $n^{o(1)}$. Multiply both displacements by the product of the three row denominators and use the ordinary divisor bound on the resulting difference of integer squares. This costs at most $m_j n^{o(1)}$ arms for each triple. In case $D=0$ a given $t$ allows at most two target rows and two horizontal displacements per radius.

The graph lemma of RR §1 applies to the nonzero **rational** labels $D$ of this height. Indeed the identity $t=(s+D)^2/(4s)$ with $s=(b_k-b_l)^2$ and the bounds of two and one on incidences of a given label at opposite vertices depend only on the real values. The quadratic extension and specialization argument there uses only that a bounded sequence of resultant operations produces rational polynomials of bounded degree with polynomially bounded integer coefficients after clearing denominators. This remains true because each path has bounded length and uses only boundedly many rational numbers of the stated height. No simultaneous clearing across paths is needed.

Apply the lemma and the weighted deletions of RR §2 with $\delta=\alpha/4$. Their cost is $O(n^{2+\delta-\alpha+o(1)})$ by the triple estimate above and $m_j\le\min(m_k,m_l)$ in a comparison. If the unbounded pairs have weight $\ge n^2/8$ the same linear aggregate conclusion follows. Otherwise we have ordered row pairs of total weight $\gg n^2$ with all their $t$ of the same bounded degree $d$ over $\mathbb Q$ and of height $n^{O(1)}$. The second deletion of RR §2 also applies, since $\mathbb Q(t)\subseteq\mathbb Q(s)$ and the label $D$ is rational. In more detail, if $s\notin\mathbb Q(t)$ then $s$ has degree $2d$, so a label $D$ producing degree $d$ identifies two distinct conjugates $s_1,s_2$ via $D^2=s_1s_2$. At most $O_d(1)$ such labels occur at a fixed right vertex. This costs $O_d(n^{2-\alpha+o(1)})$ further arms. Both deletions are negligible compared with $n^2/\sqrt{\log n}$ and can be intersected with our later selections at the end.

Consequently in each remaining pin-radius class all fields $K=\mathbb Q(i\beta)$ agree. Indeed $\mathbb Q(\beta^2)=\mathbb Q(\gamma^2)$, and $\beta\gamma$ belongs to that field by the retained $s$ or the zero-gap case. These fields are nonreal, conjugation stable and of degree $2d$. They can vary across classes. Set $z=a+i\beta\in K$. All conjugates of $z$ and $r=z\bar z$ are between $n^{-C_1}$ and $n^{C_1}$ in modulus. Their numerator and denominator ideals have norms at most $n^{C_1}$, increasing $C_1$ as needed. This follows by clearing polynomially bounded integer denominators, bounding conjugates via the polynomial test for $t$, and using nonzero integer norms. The constant depends only on fixed data.

## 2. Valuations with varying denominators

Fix a prime ideal $\mathfrak p$ of $K$ over $p$, with additive valuation $w$ normalized to take integer values, and $e=w(p)$. For a given pin and radius write

$$
        m=w(r),\qquad \lambda=w(z),\qquad \mu=w(\bar z),\qquad
        d_0=\min(0,m/2).
$$

We have $\lambda+\mu=m$. If $\lambda\ne\mu$ then

$$
           \min(\lambda,\mu)=w(2a)\ge -e\,1_{p\in S_{jk}}.              \tag{2}
$$

This also shows equality of the two valuations whenever $a=0$. In particular

$$
       |\lambda-d_0|\le \max(0,\lambda)+ e\,1_{p\in S_{jk}}.           \tag{3}
$$

For $m<0$ and unequal valuations both lie above or at $-e$ and $-e\le d_0<0$. For $m\ge0$ use the same lower bound if $\lambda<0$. In the equal case the estimate is immediate. For $z'$ from the same class, the exponent in the denominator ideal of $z'/z$ is at most

$$
 \max(0,w(z))+e\left(1_{p\in S_{jk}}+1_{p\in S_{jl}}\right),          \tag{4}
$$

by the upper bound in (3) for the first arm and the lower bound $w(z')\ge d_0-e1_{p\in S_{jl}}$ for the second. Hence over all rational primes $p\le Y$ the denominator norm is at most

$$
         Y^{8dB}\prod_{\mathfrak p\mid p,\ p\le Y}
                 (N\mathfrak p)^{\max(0,w(z))}.                      \tag{5}
$$

Here $\sum_{\mathfrak p\mid p} e\log N\mathfrak p=2d\log p$. Primes fixed by conjugation can always be omitted entirely since then the allocation is forced.

Take $X=n^\theta$ with $\theta>0$ sufficiently small. At $p>X$ with $p\in S_{jk}$ discard arms with $w(r)\ge0$ at any prime over $p$. For fixed rows and pin, the excluded integers $y$ for one prime ideal are in at most one class modulo $p$. Indeed for two such integers differing by $h\ne0$, the difference of squared distances is $h(2a+h)$, with $w(2a+h)=-e$ since $p$ is odd for large $n$. Thus $p\mid h$. At cost $O_{C,d,B}(m_k/X+1)$ per pin and target row this removes all such arms, a power saving.

For the remaining arms there are boundedly many allocations of all the $w(z)$ at $p>X$ inside a given pin-radius class. At $m=0$ the discard and (2) force both valuations zero. Only $O_{C_1}(1/\theta)$ other prime ideals and total absolute order occur by the ideal norm bounds for $r$. Each $\lambda$ then has boundedly many choices by (2), since $e\le2d$. Thus partitioning by these large allocations costs a bounded factor, uniform over all classes.

## 3. Irrational squared height differences

Suppose $d>1$. Fix a small $\epsilon>0$, then choose $\theta$ sufficiently small in terms of $\epsilon$ and the fixed data. For fixed pin and target row the condition $w(z)\ge h>0$ at $\mathfrak p$ restricts $y$ to at most one residue class modulo $p^{\lceil h/e\rceil}$, by taking differences. For $p\le X$ put $H_p=\lceil 2\log X/\log p\rceil$. First discard arms reaching $w(z)\ge e H_p$ anywhere over these primes. The total cost is $O_{C,d}(m_k/X)$ since $X^2\le p^{H_p}\le X^3\le m_k$. Summing the same residue bounds for $1\le h\le eH_p$, with weight $\log N\mathfrak p$, gives total positive log norm

$$
             O_{C,d}\left(m_k\sum_{p\le X}\frac{\log p}{p-1}\right)
                  =O_{C,d}(m_k\log X)
$$

on the remaining arms. By Markov's inequality and (5) with $Y=X$, a constant fraction remains for which the denominator norm of every ratio $z'/z$ in the same class with identical large allocations is at most $n^\epsilon$. Indeed the extra factor in (5) is $X^{8dB}$.

Further partition each class with given large allocations by intervals of length $\epsilon\log n$ for $\log|\sigma z|$ at every embedding, as in RR §3. The height bound in §1 makes the number of parts bounded. Each ratio $u=z'/z$ within a part has absolute multiplicative height at most $n^{2\epsilon}$, so there are $O(n^{C_2\epsilon})$ possible ratios across all parts and fields, by the bounded-degree minimal-polynomial count in [the specialization note](../pinned-604-additive-sets/specialization.md).

For a fixed nonreal such $u=u_1+i u_2$ of modulus one, and fixed $\beta$, the condition that $u(a+i\beta)$ have **rational** real part holds for at most one rational $a$. Two different ones would imply $u_1\in\mathbb Q$ by subtraction and then $u_2\beta\in\mathbb Q$, forcing $\beta^2\in\mathbb Q$ since $u_2^2=1-u_1^2\ne0$. Delete these exceptional choices, at cost $o(m_k)$ per pin and target row by taking $C_2\epsilon<\alpha/2$. Only $u=\pm1$ remains, so each part has at most two targets. This yields $\gg n^2$ pin-radius pairs in this case.

## 4. Rational squared height differences

Now $d=1$ and $K$ is imaginary quadratic, of absolute discriminant $\Delta\le n^{C_3}$ as in RR §4. At each split prime there are two integer orders $\lambda,\mu$ with sum $m=v_p(r)$. We explain the required change to the one-sided sieve. Choose one prime ideal above each split rational prime, the choice depending only on $K,p$. At a tested odd prime $p$ of exponent one use **one residue exclusion** for $y-x$ modulo $p$ as follows.

* If $p\notin S_{jk}$, exclude the residue giving $w(z)\ge1$ at the chosen ideal, padding an empty test by any single residue. For $m\ge0$ the two orders are nonnegative by (2), so survivors have order zero at the chosen ideal. For $m<0$ both orders are $m/2$.
* If $p\in S_{jk}$, the sum $z+\bar z=2a$ has valuation $-1$. If one side is locally integral, exclude the residue giving order at least one on **that** side. Local integrality depends only on the rows and the prime, since changing $y-x$ adds an integer. The other side then has order $-1$. If neither is locally integral, use any one residue as a padding exclusion. In this last case orders are equal, because unequal negative integers with minimum $-1$ are impossible.

These tests are legitimate since $z=u_k-u_j+i\beta+(y-x)$ and the local residue ring at a split prime modulo its $h$-th power is $\mathbb Z/p^h\mathbb Z$. At any tested prime with exponent one, an unequal allocation caused by a denominator can therefore occur only at $m=-1$. This value is impossible for an arm with $p\notin S_{jk}$. In a fixed pin-radius class every such prime must consequently divide the denominator of **every** surviving horizontal displacement. There are at most $2B$ of them and they cost at most $2^{2B}$ allocations. At all other such primes the allocation is fixed by the radius and the chosen ideal, independent of the row.

At bounded split primes, including $2$ if needed, we may instead use a test of fixed exponent $h$ on the chosen ideal, excluding $w(z)\ge h$ or padding an empty exclusion as before. If $m<-2$, (2) forces equality. Otherwise $\lambda,\mu\ge-1$ and the chosen order is less than $h$, so at most $h+1$ choices remain. This costs only a bounded factor when the primes and exponents are bounded.

Use the one-band estimates of RR §4 with minimum modulus $H$ sufficiently large and $X=n^\theta$ sufficiently small as a power of $n$. For each row pair the tested primes, exponents and exclusions above are fixed on that pair. If $\Omega=\prod(1-p^{-h_p})$ over tested primes, at least $c_C\Omega m_jm_k$ pairs pass. An additional congruence at an untested prime of modulus $p^h\le n^{\alpha/20}$ gives at most $O_C(\Omega m_jm_k/p^h)$ passing pairs. The varying rational shift changes only the excluded residue, so the Fourier estimates on the integer difference $y-x$ are unchanged.

For bounded $\Delta$ test every split prime $p\le X$, with the least exponent $h_p$ such that $p^{h_p}\ge H$. Then $\Omega\gg1/\sqrt{\log n}$ by the reciprocal prime sum. Grouping by the boundedly many allocations over the tested primes and the large allocations of §2, all fractional ideals $(z)$ in one group agree. Ratios are units in the imaginary quadratic field, so there are at most six choices.

For large $\Delta$ choose $Y=\Delta^c$ with $c>0$ sufficiently small that $Y\le X$ and $Y^2\le n^{\alpha/20}$. Take $\Delta$ above a fixed threshold making $Y\ge H$. Test all split $Y<p\le X$ at exponent one. The uniform reciprocal prime sum of the rank-two note gives $\Omega\gg_c 1/\sqrt{\log n}$. At untested split $p\le Y$ discard an arm reaching order $\lceil\log Y/\log p\rceil$ on either side. The auxiliary bound gives loss $O_C(\Omega m_jm_k/\sqrt Y)$, splitting the sum at $\sqrt Y$. Summing the same bound at lower orders with weights $\log p$ gives total positive log norm $O_C(\Omega m_jm_k\log Y)$ over small split primes for the remaining passing pairs. Thus a fixed positive fraction in units of $\Omega m_jm_k$ survives with this individual log norm at most $C_4\log Y$, for a constant independent of $c$. Here take $c$ small first using the uniform constants, then increase the threshold for $\Delta$.

In each remaining pin-radius class group by the large and tested allocations, at bounded cost. All primes fixed by conjugation already have forced allocations. For two members of a group, (5) restricted to split primes bounds the denominator norm $b$ of $u=z'/z$ by $Y^{8B+C_4}\le\Delta^{1/3}$, choosing $c$ accordingly. Thus $bu$ is an algebraic integer by the additive index of the denominator ideal, and $|bu|=b<\sqrt\Delta/2$ for large $\Delta$. A nonreal integer of this imaginary quadratic field has imaginary part of magnitude at least $\sqrt\Delta/2$. It follows that $u=\pm1$ and multiplicity is bounded here too.

All sieve counts precede intersection with the power-saving deletions in §§1–2. Their total weight after summing over the selected row pairs is $\gg n^2/\sqrt{\log n}$. The deletions cost $o(n^2/\sqrt{\log n})$. Only surviving pairs are used for the comparisons across rows in a pin-radius class. This proves (1).

## 5. Consequences and limits

Any fixed positive-density subset retains a comparable number of points on rows meeting the hypotheses with relaxed constants. Discard rows on which the retained fraction is below half the prescribed density. The usual application to a subset of bad pins then gives $\gg n/\sqrt{\log n}$ radii into $P$ at all but an arbitrarily small fixed fraction of its pins, with a constant depending also on that fraction. The [graph assembly argument](../pinned-604-additive-sets/extensions.md) gives the full bridge exponent on this class. For general graphs it uses the additional bridgeless result.

The squarefree hypothesis matters to the proof. A horizontal denominator of order $p^2$ could yield orders $(-2,0)$ at a split prime with $m=-2$, indistinguishable from the equal pair $(-1,-1)$ by the radius. The argument detecting every ambiguous prime from the parity of $m$ would then fail. The separate [few-progressions theorem](few-progressions.md) removes all step and origin restrictions in a smaller range for the number of rows.
