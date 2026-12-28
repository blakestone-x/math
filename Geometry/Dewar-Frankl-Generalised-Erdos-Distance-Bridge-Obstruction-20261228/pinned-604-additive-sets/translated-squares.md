# Arbitrary translates of the integer square

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [All powers](../pin-couplings/all-powers.md) · [Common shifts](common-shifts.md) · [Checks](check_translated_squares.py) · [Output](translated-squares-results.txt)

## 1. Statement

Take fixed $0<\epsilon,\delta<1$ and integers $M,m\ge1$ with $m\le M^{1-\epsilon}$. Suppose a set $P$ of $n\ge2$ distinct points lies in the union of
$$
                  a_i+[M]^2,\qquad 1\le i\le m,\qquad
                  [M]=\{0,\ldots,M-1\},
$$
where the $a_i$ are **arbitrary real shifts**, and $n\ge\delta mM^2$. A common similarity is allowed. Write $D_x(P)$ for the number of distinct positive distances from $x$ to $P$. We propose
$$
              \sum_{x\in P} D_x(P)\gg_{\epsilon,\delta}
                            n^2/\sqrt{\log(2n)} .                          \tag{1}
$$
There are no assumptions on separation, overlap, height or repetitions of shifts modulo the integer lattice.

This would include arbitrary placements of $m$ dense integer squares very far from each other, even when some lie in the same lattice and others do not. In [All powers](../pin-couplings/all-powers.md) (AP) the residue pattern can be arbitrary but clearing its denominators must give a square of side at most polynomial in the free side. Here the common denominator can be much larger and the squares need not fit into a small region.

Use as internal proof candidates AP and its dependencies, [Common shifts](common-shifts.md) (CH) and [Shift heights](shift-heights.md) (SH). In particular refer to [Moving cosets](../pin-couplings/prime-square.md) as MC and [Three labels](../pin-couplings/three-labels.md) as TL. We give the changes to their arguments in detail.

## 2. Reduction to separate rational shifts

Suppose (1) fails along a sequence with left side $o(n^2/\sqrt{\log(2n)})$. We may take $M\to\infty$. Assign each site to a containing square and discard empty pieces. Use SH §1 with $d=1$, all step matrices the identity, and its $H$ a sufficiently large constant times $m$. Indeed $mM^2\ll_\delta n$ and $m\le n^{1/3-\epsilon'}$ for some fixed $\epsilon'>0$ at large $M$. As the pin sum is subquadratic, after a translation we can keep whole pieces containing at least $3n/4$ sites with shifts in $\mathbb Q(i)$ satisfying
$$
                          \log(2h(a_i))\ll (\log M)^3 .                    \tag{2}
$$
Here the height $h$ of $(a+ib)/c$ in relatively prime integer coordinates, $c>0$, is $\max(|a|,|b|,c)$. This use of SH needs only a fixed fraction of the sites.

Keep pieces with at least $\delta M^2/4$ assigned sites, losing at most another $n/4$. Write $P,n,m$ for the retained sites and their counts, changing the constants only by fixed factors. All pieces are now dense. Thus a lower bound as in (1) on this set suffices for a contradiction.

Take $Q$ to be the least common multiple of the individual denominators in (2). Use the label $Qa_i\bmod Q$ of the scaled sites. Give each label $c$ probability $\mu(c)=w_c/m$, where $w_c$ counts pieces of this label. The support is denoted by $S$. In particular for any label $c$,
$$
       \sum_{p\mid Q:\ c\bmod p^{v_p(Q)}\ne0}\log p
                         \ll(\log M)^3 .                                  \tag{3}
$$
Only primes of the individual denominator occur. From now on the only use of the size of $Q$ is via individual estimates such as (3).

At a split prime $p\equiv1\bmod4$ write $k=v_p(Q)$, possibly zero. For a nonzero arm $d=y-x$ distinguish the two **unscaled** orders of $d$ in the two copies of $\mathbb Q_p$ from the **scaled** orders of $Qd$, obtained by adding $k$. Use the scaled orders for AP. Their differences between arms equal the differences in unscaled orders. The sum of the unscaled orders is determined by the squared length $d\bar d$.

## 3. Two kinds of displacements

Put
$$
             Z=M^{1-\epsilon/2},\qquad X=M^\theta
$$
for a sufficiently small fixed $\theta>0$ in terms of the parameters, with $X<Z$. Write a direct rotation as $u=\alpha/\beta$ in reduced Gaussian terms, $q=N\beta$ its denominator norm. The least integer denominator of its matrix equals $q$. Indeed $\alpha,\beta$ have equal norm and are coprime, so $\beta$ has at most one factor above each split prime, in the sense of one side with arbitrary exponent, and has no nonsplit factors. Hence for an integer $l$, $\beta\mid l$ exactly when $q\mid l$. The matrix of an indirect isometry fixing zero is obtained by composing a rotation with conjugation and has the same denominator.

Fix a large absolute $B$. At each pin separate positive arms into those with $h(d)>M^B$ (high) and the others (low). For high arms we first reduce to at most two groups per pin and length with every comparison satisfying $q\le Z$.

### High displacements

Fix a pin $x$ and two ordered target pieces $i,j$. Write the displacements as $a_i-x+v$ and $a_j-x+w$ with $v,w\in[M]^2$. By the first part of CH §4, or SH §2 with its interpolation threshold taken just above the polynomial minor bound, outside $O_\sigma(M^{1+\sigma})$ ordered matches the high comparisons lie on at most two affine identities
$$
                        a_j-x+w=U(a_i-x+v)
$$
with $U$ a rational orthogonal matrix.

Indeed five affinely independent solutions would determine all the linear and constant coefficients of the squared-length equation by minors of polynomial height. The two linear parts recover both offsets, impossible for large $B$. The rational affine constraint on the solution set then permits the conic slicing argument in [Field cosets §2](field-cosets.md), as in CH. This uses the true equation to verify any identities. The threshold for this argument is independent of $B$ once $B$ is large enough.

A specified $U$ of denominator $l$ costs $O(1+M^2/l)$ inputs $v$ for this fixed pin and two pieces. The successful inputs lie in one coset of the Gaussian denominator ideal, conjugated for an indirect map, with spacing $\sqrt l$. Delete first arms of exceptional comparisons and of comparisons using a map of denominator $>Z$. In each remaining nonempty length class choose a reference target, attach to every target one surviving map from the reference, including the identity, and group by its determinant sign.

Comparisons within a part are now direct, of denominator at most $Z^2$. For given $x,i,j$ **only one** such direct rotation is possible across all these comparisons, even across different lengths. Indeed for two different rotations,
$$
          (u-u')(a_i-x)=w-w'-uv+u'v' .
$$
The right side and the inverse of the nonzero coefficient have polynomial height in $M$ with fixed exponents independent of $B$. This would force polynomial height of the first displacement with an exponent less than $B$ for our choice. Thus we can delete first arms of comparisons in the parts with $q>Z$ at cost $O(1+M^2/Z)$ per ordered pair of pieces. Keep the parts even if a reference has gone.

The total deleted at this pin, taking $\sigma=\epsilon/2$, is
$$
                O_\epsilon(m^2(M^{1+\sigma}+1+M^2/Z))
                          \ll_{\epsilon,\delta} n M^{-\epsilon/2}.         \tag{4}
$$
The low displacements require a different count after the tests at individual primes.

## 4. Tests and selection of arms

Use AP §§2–3, revealing the joint nonsplit part and then all split prime powers in decreasing order with law $\mu$. Use $\mathcal P$ consisting of the split divisors of $Q$ through **$Z$** for the scores, kernels, selections and profile estimates. As in AP choose $\lambda$ small, then $H$ large and fixed. Use $H\le Y<X$ as determined below.

* For $Y<p\le X$ at split primes use exactly the two tests of MC §3 with the cores of AP. Test 2 is one exclusion on the free digits, or a constant, since the shifts in scaled coordinates are fixed modulo $Q$.
* For $X<p\le Z$ at split divisors of $Q$, use the same test 1 when it applies, with the same clipping. In place of test 2 take constant weight $1-1/p$. There are no free exclusions here.

Write $W$ for the resulting arm weight, $\mathcal K$ for the product of normalized test 1 kernels and $\Omega$ for the product of $1-1/p$ over the test primes in both ranges. By the fixed ratio of logarithms at $X,Z$ we still have
$$
                          \Omega\asymp\sqrt{\log Y/\log(2n)} .
$$
For each pair of pieces the upper full-box bound on total arm weight is $O(\Omega M^4\mathcal K)$ and the lower bound on the assigned sites is $\gg_\delta\Omega M^4\mathcal K$ by the [one-band sieve](sieve.md). Indeed after taking out the label weights and constants only exclusions on differences of the two free integer vectors remain, with one forbidden linear residue at each relevant prime. The lower bound holds for any translates of those exclusions. The kernel bounds MC (6) and the reference selection hold under $\mu$ since they use the conditional probability laws and the dense set of labels, here the full support.

### Exceptional intervals

Use MC §4 with cuts at every depth on either side. The bounds on the exceptional scale must use (3) in place of a bound on $\log Q$. In a dyadic interval $[R,2R)$ an exceptional prime has
$$
             \mu(c\bmod p^k\ne0)\gg R^{-0.14}.
$$
For a cut either the cell or its complement avoids zero and has mass at least $R^{-0.04}$. For the far alternative, histories of mass at least $R^{-0.04}$ are far from every pair of uniform cells. In particular some marginal has counting $\ell^1$ distance greater than $p^{-1/10}$ from the atom at zero. This gives the stated bound by integrating over those histories, enlarging from the ball to all labels. Thus at a witnessing scale with at least $R^{0.8}$ exceptions,
$$
                      R^{0.66}\log R\ll (\log M)^3.
$$
In the interval case set $Y=\exp(R^{0.19})$ and $\eta=R^{-0.04}$. Then $2R<Y<X$ and $\log Y=o(\log M)$ uniformly. In the fixed case keep $Y=H,\eta=1$.

Use the successes of MC §4 in the interval case with one modification. For a far success require **both** labels far at that prime in the witnessing ball. The success rectangle still has kernel mass at least $\eta^2/2$ by MC (6). For this kind keep only the orientation
$$
                                w_x\le w_y,
$$
writing $w_s$ for the multiplicity of the label of site $s$. This costs at most a factor two by symmetry of the arm weights and these successes. For cut successes keep the original orientation. For the fixed case use the original score orientation and pruning in AP. In all cases we retain the required reserve of order $\eta^2\Omega n^2$, weighted also by the success fraction in the interval case. In that case each retained arm has success fraction at least $a_0=c_0\eta^2$ as in MC. Zero arms and the losses in (4) are negligible on this scale.

## 5. Free digits and grouping

We need two additional exclusions on individual arms. We use bounds per pair of pieces, relative to $\Omega M^4\mathcal K$. The label conditions and success fractions of §4 are constant on such a pair. Thus exclusions of arbitrarily small relative cost preserve a fixed fraction of the reserve by the dense lower sieve. The global deletions such as (4) may be applied last.

### Orders through $Y$

For an arm $d$ and a prime $p$, integrality of $d$ at $p$ means both unscaled orders are nonnegative. This depends only on the two pieces. Require on low arms
$$
    \sum_{\substack{p\le Y\ {\rm split}\\ d\ {\rm integral\ at}\ p}}
                 v_p(d\bar d)\log p\le C_0\log(2Y) .                       \tag{5}
$$
Include even primes dividing $Q$. At such an integral difference, on either side order at least $j$ imposes a single free affine condition of density $p^{-j}$ on the two free vectors. For $p^j\le M^\kappa$ with $\kappa>0$ small fixed, the auxiliary one-band sieve therefore gives relative cost $O(p^{-j})$. For larger powers use the last such $j$, hence cost $O(M^{-\kappa/2})$ because $Y=M^{o(1)}$. The positive low lengths have $O_B(\log M)$ relevant powers per prime. Thus the relative first moment is $O(\log(2Y))$ by summing geometric series and $\sum_{p\le Y}(\log p)/p\ll\log(2Y)$. This proves the exclusion is affordable for large fixed $C_0$.

### Orders above $X$

First delete arms with a strictly positive and a strictly negative unscaled order at the same split prime $p>X$. Such a prime divides the individual denominator of one of the two shifts, so there are $O((\log M)^3)$ candidates per piece pair. A positive order on an integral side costs a fraction $O(1/p+1/M)$ of the full pair box, by varying one free coordinate. We can drop all free tests for this deletion, losing at most a factor $1/\Omega$. The resulting cost is negligible.

On low arms now record both orders at all split primes $p>X$. There are boundedly many choices per length since the numerator and denominator of $d\bar d$ have polynomial size and the sum of the two orders determines their weak sign, with zero sum forcing both zero. Group at each pin and length by this record.

For high arms we record only the allocations where the sum is **positive**, and only for $X<p\le Z$. We can afford to require the sum of all positive orders there to be bounded by a sufficiently large fixed constant.

* In fact order at least one on an integral side costs a relative $O(1/p)$ uniformly for $p\le Z$ above $X$. Split both free vectors into classes modulo $p$. The event takes fraction $1/p$ of class pairs. Apply the upper sieve to the remaining boxes of side comparable to $M/p\ge M^{\epsilon/2}$, since $p$ is coprime to all free test primes. Here $\theta$ is chosen small enough for these smaller boxes. Sum using $\sum_{X<p\le Z}1/p=O_\theta(1)$ and use Markov.
* Order at least two costs a fraction $O(1/p^2+1/M)$ of the full box. Even after dropping the free tests the sum of these costs relative to the sieve main term is $O((1/X+Z/M)/\Omega)=o(1)$.

Thus the positive allocations have boundedly many choices per length. Refine the high groups by these records. Above $Z$ no prime can change on a high comparison by §3.

In particular at a change with $X<p\le Z$ in a high group **both** arms have both unscaled orders nonpositive. Therefore both scaled orders are at most $k$. This supplies the order consequences needed from test 2 at these changes, despite its omission. A negative order must occur, so $p\mid Q$. There is no need to count the allocations of all negative orders at these primes.

### Deleting large denominators on low comparisons

Fix a pin and two ordered target pieces. For low comparisons $q\le M^{O_B(1)}$ by rational arithmetic on the two arms. We claim that at most $M^{o(1)}$ rotations are possible for these inputs.

The two displacement denominators in lowest terms are determined by the pin and the two pieces. If there is a low comparison both are $\le M^B$. At a changed prime dividing neither denominator, both arms are integral locally. If $Y<p\le X$, the scaled orders of both arms are at least $k$ on both sides. Test 1 cannot pass in this case. Test 2 forces the first order exactly $k$ on each arm, so this change is impossible. Above $X$ the orders were recorded. For $p\le Y$, the two nonnegative orders of the first arm sum to $v_p(d\bar d)$, which therefore bounds the order gap. By (5) the part of $q$ supported off the two denominators is at most $(2Y)^{C_0}=M^{o(1)}$.

There are $o(\log M)$ distinct prime divisors of the two denominators. For any fixed $\tau>0$ the count of choices of signed powers supported on them, with product of the prime powers at most $M^{C_B}$, is at most
$$
             M^{\tau C_B}\prod_{p\mid d_1d_2}(1+2/(p^\tau-1))
                         = M^{\tau C_B+o(1)},
$$
where $d_1,d_2$ are these integer denominators. Let $\tau$ decrease to zero. Including the remaining part and its signs, and four units, proves the claim.

For $q>Z$ each such rotation costs $O(1+M^2/Z)$ first targets, by the lattice count of §3. Thus deleting the first arms of all these comparisons costs at most
$$
                   m^2 M^{o(1)}(1+M^2/Z)
                       \ll_\delta n M^{-\epsilon/2+o(1)}
$$
per pin, negligible for our reserve. We have now ensured $q\le Z$ in every group. The deletions in §§3 and 5 replace the two-rotation deletion in AP.

## 6. Returning to the rotation integral

For a fixed $u$ with $q\le Z$ the comparison is
$$
                           z=x+u(y-x).
$$
Given the pin and first target **pieces**, the input labels are fixed. Lift each scaled input uniformly modulo $Qq$ by splitting the free vectors modulo $q$. This determines integrality of $Qz$ and its label modulo $Q$. Require that label to belong to $S$. There is no need to choose an output piece. For actual inputs $z$ is uniquely determined as a site, so allowing every feasible label overcounts without any factor of $w_z$.

On each such lift the remaining boxes have sides comparable to $M/q\ge M^{\epsilon/2}$. Use the upper one-band sieve on the free tests on the first arm at unchanged primes. Their affine conditions are still nontrivial since $q$ is a unit there. Drop the second arm weight when convenient. At changed tested primes the normalization cost of dropping tests is at most $(1-1/p)^{-1}$. Thus as in [Free points §4](../pin-couplings/free-points.md), summing the comparison weights $W(x,y)W(x,z)$ in units of $\Omega n^2$ costs at most a fixed constant times the integral with **independent input labels of law $\mu$**, uniform lifts, and the usual normalized kernels. Indeed each input piece pair is counted with the same box bound and the fraction of pairs at labels $c,c'$ is $\mu(c)\mu(c')$. This works also after reversing endpoints with the inverse rotation, using fresh input pieces for $x,z$.

The lifts are precisely the local Haar averages used by AP. At each $p^r\Vert q$ the expanding coordinate uses the next $r$ free digits, and the other side needs no further information. We retain necessary label conditions including successful label tests. When needed, the consequences for labels of the allocation restrictions in §5 at changed primes may also be imposed in this integral. We isolate two details.

### Largest change and first powers

In MC §5 the largest changed prime above $Y$ still has both first orders at most $k$ by the tests and §5, and test 1 still applies at every eligible pair. The argument that the smaller order is strictly below the common core depth therefore persists, including at primes above $X$. This yields the same predictable residue and prefix saving. The very same hypotheses are enough for AP §5 on first powers when the expanding side is the first. When it is the second we need that if test 1 was not used and the first order is below $k$, the second is at most $k$. This too holds, by §5 above $X$. In each use the agreement through the smaller order plus one is visible on the labels.

### The symmetric integral with repeated residues

The interval case at far successes uses the symmetric integral in MC §5. Order the two endpoints so $w_y\le w_z$, at cost at most two in the comparison count. By the arm orientation of §4, on these paths
$$
        \mu(x)\mu(y)\le(\mu(x)\mu(y)\mu(z))^{2/3},
$$
where the arguments refer to the labels. Thus in the upper integral replace the product of the two input probabilities by the expression on the right. It factors into the required product of the $2/3$ powers of all three conditional probabilities. Include **all** label factors in this replacement, also the nonsplit and untested ones. This is a pathwise majorization and does not condition the transition laws. The level estimates of MC apply to the actual conditional laws. The cost from singular and changed levels is $q^{O(1)}$ up to fixed constants as before, independent of $Q$. The representative pin is far at each of its successful primes by construction. In the fixed case, none of the signed one-label bounds requires this replacement or uniform probabilities on the complete labels.

## 7. Completion and a wider range for rational shifts

For clarity, the change of $Y$ leaves the interval estimates valid. For a largest change in $[U,2U)$ above $Y$, $8R^{0.04}\le0.001\log(2U)$ for large $H$, so the AP §2 bounds sum to $o(\eta^2)$. With all changes through $Y$, the Euler estimate [Intermediate widths (8)](../pin-couplings/intermediate.md) for the one-label bound discards $\log q>R^{0.36}$ at cost
$$
      \exp\big(O(R^{0.04}+\log R)-c R^{0.36-0.19}\big)=o(\eta^2).
$$
The shared cut argument and the exponential saving at the far successes in MC §5 are unchanged for the remaining denominators, by §6. In particular there are $\gg R^{0.72}$ successes on a retained arm and at most $O(1+\log q)$ changed or singular primes. The conclusion uses $\eta^2\sqrt{\log Y}=R^{0.015}\ge1$.

In the fixed case use AP §§2–7 with the integral of §6 above and decreasing prime order throughout. This includes the family argument with actual scaled orders, possibly very large prime powers and arbitrary conditional probabilities. No common denominator size bound occurs after the selection, grouping and reduction to $q\le Z$. In both cases we have only a bounded number of groups per pin and length and the same reserve, so we obtain (1), a contradiction.

### Polynomial individual heights

If after one translation the shifts are rational with $h(a_i)\le M^A$ for fixed $A$, the proposed conclusion holds throughout the wider range
$$
                          m\le M^{2-\epsilon},
$$
with constant also depending on $A$. We give the details since the larger number of pieces affects the lift step.

Trim to dense pieces directly, so (2) holds. Use $B$ sufficiently large in terms of $A$, making every arm low. Take $Z=M^{2-\epsilon/2}$ and use all the same selections. The high-arm count (4) and the high-arm positive-order estimate above $X$ are unnecessary. We only need the low-arm records and deletion of opposite signs, which work for all $p>X$. The low-arm large denominator deletion still costs $O_\delta(n M^{-\epsilon/2+o(1)})$ per pin.

For $q\le Z$ split each input free vector into classes modulo the **Gaussian ideal $(\beta)$** of index $q$ instead of the rational integer $q$. Translating either unscaled input by $\beta$ times a Gaussian integer changes the output by a Gaussian integer. Thus the scaled output's integrality and label are determined. On every expanding side these lifts are uniform on exactly the required $r$ extra digits, independently by the Chinese remainder theorem. In particular the label integral is the same as for lifts modulo $q$.

For each lift write the free vector as a representative plus $\beta$ times a Gaussian integer. The remaining regions are contained in translated integer boxes of side $O(M/\sqrt q)$, with enclosing boxes chosen of size comparable to $M/\sqrt q\ge M^{\epsilon/4}$. At unchanged free test primes multiplication by $\beta$ is invertible on both sides. We may translate the boxes separately, adjusting the excluded residues, then use the same upper sieve with $\theta$ sufficiently small. The pair bound per lift uses $O(M^4/q^2)$ in place of $M^4$, exactly the factor for the $q^2$ equiprobable lift pairs. This proves the required integral estimate and completes the wider-range argument.

## 8. Scope and checks

The result applies to every fixed positive fraction of $P$, giving the usual almost-all-pins and fixed tree consequences. It does not allow arbitrary linear parts on the individual squares. In particular [Step heights](step-heights.md) can control a change of lattice without making all the lattices identical. Nor do we have a decomposition of arbitrary planar sets into this many dense square pieces. Unrestricted [Erdős 604](https://www.erdosproblems.com/604) remains open.

Run [the diagnostic](check_translated_squares.py) and compare with [its output](translated-squares-results.txt). It examines rotation uniqueness, lattice counts, order cancellation and records, and the effect of multiplicities on the symmetric estimate. Also run the [AP checks](../pin-couplings/replay.py) and [plane checks](replay.py). These are finite tests. The upstream arguments including the conic and height reductions, sieve and limiting rotation estimates remain proof candidates.
