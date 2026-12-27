# Removing the extra lattice index from the congruence bound

27 December 2026 · Proposed proof for independent review

Use [Lattice masks](lattice-masks.md), denoted LM, [Congruence restrictions](crt-pins.md), denoted CP, and [Two rotations](../pin-fibers/sparse-structure.md), denoted SA. The proposed result is **LM (2) assuming just $Q\le m^{1-\epsilon}$**, without LM (1). Thus arbitrary local coefficient restrictions at the prime powers in $Q$ are allowed for every nondegenerate coefficient square, including nonmaximal lattices. Independence of the restrictions across primes is used. The conclusion concerns a subset of fixed relative density in the resulting set.

The idea is to spend the available precision on only a selection of primes. Extremely high precision requirements occur at boundedly many primes. To handle them we prove a relative version of the two-rotation argument. The edges may have been thinned by the full sieve, with no loss depending on its density. Length-nine walks allow us to recover the density factor using a sieve on the *outputs* of the rotations.

## 1. The tests and the retained arms

Keep the notation and parameters of LM §§1–3. We are in its quadratic case after the initial reductions. Put $l=\log(3\Delta)$, $Y=\max(H_0,\exp(\lambda l))$, $M=\lceil m/Q\rceil$ and $X=M^\theta$. As in LM we have $N J(d)\ll m^{20}$ on nonzero differences. In particular $F\le m^{O(1)}$, by taking $d=1,z$ to bound $1/N\mathfrak a$ and $|z|$ polynomially and using the covolume formula
$$
                 F=2|\operatorname{Im}z|/(\sqrt\Delta N\mathfrak a).
$$
We use the [one-band sieve](../pinned-604-additive-sets/sieve.md), including on a bounded number of copies of the free coefficient box. All required dimensions and local density constants are absolute. Choose $H_0$ sufficiently large and $\theta$ sufficiently small for these uses, and $\lambda$ small as in LM.

In particular we use the upper sieve directly for a vector in a box, with affine forbidden congruences on that vector. This follows immediately from the pair form. Enlarge to the full box of side $M$ in dimension $r$ and write each vector as the difference of a point in a doubled box and one in the original box, in at least $M^r$ ways. Apply the pair upper bound on the enlarged boxes and divide by $M^r$. All applications to the walks use $r\le16$. The free box for comparisons in §3 can be smaller, but its side is still at least a fixed power of $m$, so one fixed $\theta$ suffices.

Modify the test at each near split prime $p^k\Vert Q$ in $Y<p\le X$. Use the lifted mask and closest coset $H$ in LM §3, with relative error $d_p\le p^{-1/3}$. Its first projection is a coset modulo $p^t$, $t\le k$. The first projection throughout means the corresponding $p$-adic linear form on coefficient vectors after the identification of $\mathfrak a_p$ with $\mathbb Z_p^2$. It is surjective. The full coset $H$ lies in the image of $\Lambda_p$ at the lifted precision. Indeed its intersection with this image has relative size at least $(1-d_p)/(1+d_p)>1/p$, while any nonempty proper intersection with the image subgroup would have relative size at most $1/p$. Together with the invariance under $p^k\Lambda_p$ proved in LM §3, this identifies its uniform law with the image of the uniform law on a coset of coefficient classes.

* When $t<k$, split that coset into its $p$ children modulo $p^{t+1}$. Call a child regular if its probability $b$ for a uniform allowed class satisfies $|pb-1|\le p^{-1/6}$ and at most a $p^{-1/6}$ fraction of the classes of $H$ in this child are missing from the allowed mask. Forbid the endpoints to belong to the same regular child, using only this first projection.
* When $t=k$, forbid agreement modulo $p^{k+1}$ if both first projections are in the coset modulo $p^k$.

At $t<k$ the sum of the absolute probability differences from the uniform child law, including mass outside the coset, is $O(d_p)$ by comparison to $H$. The extra missing-class test discards at most $O(d_p p^{1/6})$ of the children by averaging. Hence the fraction of children not regular, and the allowed mass outside the regular children, are $O(p^{-1/6})$. At $t=k$ the mass outside the coset is $O(d_p)$. In either case call an endpoint good here if it belongs to $H$ and, for $t<k$, to a regular child. By LM §3 this is decided on the original classes. The forbidden kernel at $t<k$ now has row sums $O(1/p)$ and mean $1/p+O(p^{-1-1/6})$. The tensor lower argument of CP §3 and upper averages of LM §3 apply, with these summable errors. Keep every other test unchanged, and denote by $W$ the passing indicator and by $\Omega$ the product in LM (3). The lower bound remains $\gg\Omega n^2$ and the upper bound is $O(\Omega n^2)$.

We require at each retained endpoint $a$ that
$$
          \sum_{p\text{ near}:\ a\text{ not good at }p}1/p\le C.     \tag{1}
$$
This costs at most a small fixed fraction of $\Omega n^2$ for sufficiently large fixed $C$. Indeed imposing a failure of goodness at a specified prime costs $O(p^{-1/6}\Omega n^2)$ by counting on the ambient mask, dropping just the one test and using the ordinary upper sieve on free coordinates as in LM. Sum with weight $1/p$. Trim the orders at $p\le Y$ outside $Q$ as in LM §3. All retained arms have positive lengths and are grouped by orders above $X$, with a bounded number of groups per pin and radius.

Another consequence of the new near rule will be needed. At a near prime where orders change, some member of the triple of points must fail goodness. In the local Jacobian calculation the cost is therefore $O(p^{-1/6}p^{-j})$ for a change of size $j>0$. Indeed the proof of CP §2 for near cosets first counts the two free inputs outside a good subset, then extends the good inputs to $H$ to bound the chance of a bad recovered input. It works for any good subset of $S\cap H$ with complement of relative size $O(p^{-1/6})$ in the lifted mask $S$.

## 2. Relative two-rotation estimate

Let $u,v$ be distinct nonreal rotations in the field with denominator ideal norms $q_u,q_v\ll m^{20}$. Write $Z=\max(q_u,q_v)$. Form a bipartite graph on two copies of $P$ by taking pairs $(x,y)$ for which the three arms from $x$ to $y,x+u(y-x),x+v(y-x)$ are retained. We show that its number of edges satisfies
$$
                        e\ll \Omega n^2 Z^{-\sigma_0}                \tag{2}
$$
for some $\sigma_0>0$. All constants in this note may depend on $\epsilon,\delta$.

### Walk counts

First the total number of ordered four-cycles with repetitions allowed in the passing graph is $O(\Omega^4 n^4)$. Enlarge to the full masks. At each $t<k$ test on four independent classes, four possible failures have mean $1/p+O(p^{-1-1/6})$ each and pair intersections $O(1/p^2)$ by the row bound. Given the classes, at each $t=k$ or outside-$Q$ test apply the upper sieve to the free endpoint coordinates. When all four tests apply the excluded union has density $4/p+O(1/p^2)$ since the four edge differences are pairwise independent modulo $p$. At $t=k$ all apply except on a fraction $O(d_p)$ of the class quadruples, where we may drop the prime at cost $1+O(1/p)$. Averaging factors over the classes and multiplying proves the assertion.

Put $w(x,y)=1_{\rm edge}/\Omega$, $\eta=e/(\Omega n^2)$. Use uniform probability on each side and write $T$ for the corresponding matrix operator with kernel $w$. Its singular values have bounded sum of fourth powers by the four-cycle estimate. Hence the kernel of $TT^*T$, counting length-three walks in probability normalization, has bounded second moment, by summing the sixth powers. Its mean is at least $\eta^3$. Indeed for the row and column means $r,c$, this mean is $\mathbb E_{x,y} w(x,y)r(x)c(y)$. For $\eta>0$ use Jensen for $\log$ under probability density $w/\eta$ and $\mathbb E r\log r,\mathbb E c\log c\ge\eta\log\eta$. Thus the pairs with kernel at least $\eta^3/2$ have density $\gg\eta^6$ by Cauchy–Schwarz. Take $0<\eta_1=\min(1,\eta)$, the case of no edges being immediate.

Apply the unweighted walk extraction in SA §4 to this last graph. It gives sets $A,B$ of sizes $\gg\eta_1^{O(1)}n$ such that every $x\in A,y\in B$ has $\gg\eta_1^{O(1)}n^2$ walks of length three in that graph. Expanding the three edges independently, each such endpoint pair has
$$
                       \gg\eta_1^{O(1)}\Omega^9 n^8                 \tag{3}
$$
walks of length nine in the original graph. All vertices and the rotated targets on them satisfy (1).

### Counting output tuples

For a fixed rotation $u$ and a walk $a_0=x, a_1,\ldots,a_9=y$ use the outputs
$$
          b_j=(1-u)a_{\rm even}+u a_{\rm odd}\qquad(1\le j\le9)
$$
on each successive edge, using its even and odd endpoints. Then $V=b_1-b_2+\cdots+b_9=(1-u)x+uy$. Choose one endpoint pair from $A\times B$ per distinct $V$. The output tuples of walks for the chosen pairs are all distinct, since $V$ gives the chosen endpoints and the outputs recover the walk successively. We claim the total number of such tuples is at most
$$
                  C\Omega^9 n^9(1+\log(2Z))^{C}.                   \tag{4}
$$

We need only consider $V$ realized by at least one such walk. Fix $V$, hence $x,y$, and fix the coefficient classes of the $b_j$ modulo $Q$. The ninth output is determined by the first eight. In each coefficient of the latter the free interval has length at most $M$. At any tested split prime where both $u,1-u$ are units, work on the first projection. For fixed $V,x,y$ the eight free outputs correspond bijectively by an affine map to the eight internal vertices in this projection, since the successive coefficients are units. Thus the nine input edge differences are uniform and pairwise independent modulo $p$ on the free digits. This holds also on fixing all digits through $k$ for $t=k$, then varying the next digit. Here the linear forms on coefficient differences are surjective even if $p\mid F$. Failure of the unit condition is allowed by dropping those primes throughout. Their product divides $q_u N((1-u)\mathfrak j_u)\le4 q_u^2$, with $\mathfrak j_u$ the denominator ideal. Thus the cost of omitting them from the ninth power product is at most $(1+\log(2Z))^{O(1)}$ by the reciprocal prime bound.

At the remaining near primes omit those where $x$ or $y$ is not good, or $V$ is not in $H$ in the lifted residue group. The latter failure implies one of the nine outputs is not in $H$, since the alternating sum is affine. The total reciprocal cost is bounded by applying (1) to the two endpoints and the nine outputs of one witness walk for this $V$. These omissions are decided at fixed $V$ with its chosen pair, before counting the tuple.

For each $p^k\Vert Q$ we average over allowed tuples of nine classes with alternating sum $V$ modulo $p^k$ in coefficients. Equivalently the first eight are independent uniform allowed classes conditioned on the ninth being allowed. Restrict attention to a near prime still tested. The number of admissible class tuples is between $(1-O(d_p))|H'|^8$ and $(1+O(d_p))|H'|^8$, where $H'$ is the preimage coset in coefficient classes. Indeed $H$ is a union of the fibers of passage to the original classes as in LM §3. With eight independent uniform classes in $H'$, all nine are uniform there, so the lower bound follows by a union bound on missing classes. The upper bound uses just the first eight allowed sets.

If $t=k$, all nine edge tests apply whenever all output classes lie in $H'$. The internal vertices then have first projections in the prescribed coset by affine reconstruction from $x$ and the outputs. For this prime the upper sieve on free coordinates therefore supplies a factor $1-9/p+O(p^{-2})$ except on a fraction $O(d_p)$ of the class tuples, where it may be dropped.

If $t<k$ we show that the passing fraction among the admissible tuples is at most
$$
                         1-9/p+O(p^{-1-1/6}).                     \tag{5}
$$
Work first on eight independent uniform classes in $H'$. The first projections are uniform over the coset modulo $p^k$, by the subgroup map and the choice of $t$. The nine edge tests reduce to equality of the two digits just after $t$ at a regular child. The two endpoint edges have failure probability exactly $1/p$ since $x,y$ are good. Each internal edge has probability $(1-O(p^{-1/6}))/p$ and any two failures together cost $O(1/p^2)$. We must subtract the part of a failure on which an output class is missing from the mask.

For any internal edge, its digit difference is independent of every individual output class under this uniform law. Indeed on the eight independent internal vertex digits it is a difference of two neighbors, whereas the output forms use either one endpoint digit or two neighbors with coefficients summing to one. Thus the forms are independent in pairs. Conditioning on a whole output class adds nothing about other projected digits, by uniformity on a coset and the affine sum constraint. More explicitly any eight output classes are independent uniform on $H'$, and we can use a set of eight containing the specified class. The same independence holds for an endpoint edge except for its own output. Hence these missing-class losses are $O(d_p/p)$ per such intersection. For an endpoint edge and its own output the failure specifies the child of the good endpoint. In this child the fraction of the full $H'$ class count missing is $O(p^{-1/6})$ by the regular-child rule. This loss therefore costs $O(p^{-1-1/6})$ as well. Subtract these errors from the lower Bonferroni bound for the union of failures and divide by the admissible tuple count to get (5).

Apply the upper sieve in the sixteen free scalar coordinates to all outside-$Q$ tests and the applicable $t=k$ tests, ignoring the box restriction on $b_9$. Use (5) for $t<k$. Given $V$ the class conditions and counting factors just described multiply over the primes. If $R(v)$ counts tuples of allowed coefficient classes with alternating sum $v$ modulo $Q$, we have thus bounded the contribution for this $V$ by
$$
              O\left(M^{16}\Omega^9 (1+\log(2Z))^C R(V\bmod Q)\right).
$$
Indeed the errors in (5) and the analogous averaged factors are summable. There are $O(M^2)$ possible $V$ per residue class since $V$ is an alternating sum in the original box. Also $\sum_v R(v)=s^9$ for $s$ the number of allowed classes, and $sM^2\asymp_\delta n$. This proves (4).

Comparing (3) and (4) for both rotations bounds
$$
        |A-\mu B|+|A-\nu B|\ll \eta_1^{-C}(1+\log(2Z))^C n,
        \qquad \mu=u/(u-1),\quad\nu=v/(v-1).
$$
The triangle inequalities and ideal-fiber proof of SA §§4–5 now give (2). For detail, put $R_0=\eta_1^{-1}(1+\log(2Z))$. If $R_0\ge m^c$ for a sufficiently small fixed $c>0$, (2) follows by decreasing $\sigma_0$, since $Z\ll m^{20}$ and $\eta$ is bounded. Otherwise $|B|\ge n R_0^{-O(1)}$ up to a constant, so $\log |B|\gg_\epsilon\log m$ for small $c$ by $n\gg_\delta m^{2\epsilon}$. The triangle inequalities give $|B-B|+|B-(\mu/\nu) B|\le O(R_0^{O(1)})|B|$. The separation bound $N J(d)\ll m^{20}$ and the digit proof of SA §5 imply the numerator and denominator norms of $\mu/\nu$ are $O(R_0^{O(1)})$ on decreasing $c$ further. Its reconstruction formulas give $Z\ll R_0^{O(1)}$. Absorb the logarithmic factor by decreasing the exponent in (2).

## 3. Selecting the primes at which to use full precision

Use the large denominator deletion of LM §5 unchanged at $q>m^{\epsilon/3}$. Its proof only uses the number of allowed ratios after the trimming of §1, the ambient size and the separation bound. The deletion costs $o(\Omega n^2)$, and surviving groups of size at least four have no such comparisons. Groups of smaller size contribute only three times the arm count to the sum of squared group sizes.

For split $p\mid Q$ assign cost
$$
            w_p=\frac{3v_p(F)\log p}{\epsilon\log m},
                       \qquad \sum_p w_p\le C_1 .
$$
The sum bound follows from §1. Any collection of total cost at most one can be handled at full local precision in the upper sieve of LM §4. Indeed refine the classes modulo $Qq\prod p^{v_p(F)}$ with the extra factors only at the selected primes. Its size is at most $m^{1-\epsilon/3}$. All unselected near primes where orders do not change can still contribute their first-arm tests as in the original classes, at cost $1-1/p+O(p^{-1-1/6})$ averaged at each such prime, since the extra lift for membership of a rotated point is not used there. In applying these upper sieve arguments take $\theta$ small enough for the reduced free sides.

Let $E=\{p:w_p>1/20\}$, of bounded cardinality. Write $q=q_E q_L$ by prime support in $E$ and outside it. First dispose of rotations with $q_E>q_L^A$ for a large fixed $A$. For $Z\ge2$ there are $O((1+\log Z)^{|E|} Z^{2/A})$ such rotations of norm $q\le Z$, since $q_L<Z^{1/A}$ and there are at most $6\cdot 2^{\omega(q)}$ choices at fixed norm. At one base arm, if there are $b$ such nonreal rotations to members of its group, then $b\le1+b(b-1)$. Sum the ordered pairs by (2) in dyadic intervals of their maximum norm. The total number of comparisons in question is $O(\Omega n^2)$ on choosing $4/A<\sigma_0$. Real rotations cost at most two per arm. We need only bound the remaining nonreal comparisons, for which
$$
                           q_E\le q_L^A .                            \tag{6}
$$

For each such denominator, let $k$ count the prime divisors outside $E$ with positive cost. If $k=0$ set $D=\varnothing$. Otherwise let $D$ be the changed primes among these with $w_p>1/(4k)$. There are $O(k)$ candidate names for $D$ over all denominators with this $k$. Write $q_L=q_D q_0$ by support in $D$ and outside it. Select the following primes at total cost at most one.

* All changed primes in $q_0$ dividing $Q$ cost at most $1/4$.
* Partition $D$ into boundedly many sets of cost at most $1/4$ and choose the set contributing most to $\log q_D$. Such a partition follows by packing greedily since each cost is at most $1/20$. We recover the Jacobian factor at most $q_D^{-s_0}$ for some fixed $0<s_0<1/4$.
* Of all far primes outside $E$ where both $u,1-u$ are units choose one set of cost at most $1/4$ capturing at least a fixed fraction of $\sum p^{-1/3}$ on these primes, by the same partition.

Use the CP and LM local estimates on the selected primes. At primes of $q_0$ outside $Q$ the surjectivity argument of LM §4 pays $1/p^j$ for a change of size $j$, with no precision cost. Unselected changed primes cost at most a factor two each by dropping a test. We obtain the following upper bound per rotation, divided by $\Omega n^2$:
$$
    C^{1+|D|} q_D^{-s_0} q_0^{-1}
       \prod_{\substack{p\mid q_0\\p\ {\rm near}}}(C' p^{-1/6})
       \exp\left(-c\sum_{p\in\mathcal A(u)}p^{-1/3}\right),         \tag{7}
$$
where $\mathcal A(u)$ consists of the far primes outside $E$ with $u,1-u$ both units. We take $H_0$ large enough that $C'p^{-1/6}\le1$ at near primes. Here $C'$ for the near-prime Jacobian bound is absolute. Changes in $q_0$ can only occur at split primes up to $Y$, near primes or far primes.

## 4. Summing (7)

### A moment estimate

Let $R\ge Y$ and allow only far primes up to $R$ in $q_0$, with no extra restriction on $q_D$ or $q_E$. Ignore the exponential in (7). Then the sum of this majorant times $q_L^{1/\log R}$ over rotations satisfying (6) is
$$
                               O((\log R)^C).                       \tag{8}
$$
Take $H_0$ large in terms of $s_0$. For a fixed $q_L$ the number of choices of $q_E$ and its ideal sides is $O((1+\log q_L)^{|E|})$ by (6). Bound this by $O((\log R)^{|E|}q_L^{1/\log R})$. Include the remaining ideal-side choices by factors two per distinct prime, up to a global six.

For a fixed $k$ and $h=|D|$, choose the primes of $D$ in at most $2^{C_2 k}$ ways. Summing over their positive exponents costs at most $C_3^h/(h!)^{s_0/2}$, including the factors $C^{|D|}$ and the two small moment powers, by the geometric series and distinctness. In $q_0$ at least $k-h$ distinct primes occur. Insert a factor $B_0>2^{C_2+1}$ per distinct prime to pay for this count, retaining a saving $B_0^{-(k-h)}$. The resulting Euler product is at most a fixed power of $\log R$. Indeed for $p\le R$ the log factors are $O_{B_0}(1/p)$ by $p^{2/\log R}\le e^2$. Above $R$ only near primes occur and the log factors are $O_{B_0}(p^{-1-1/12})$. Summing $2^{C_2 k} B_0^{-(k-h)} C_3^h/(h!)^{s_0/2}$ over $0\le h\le k$ gives a constant, proving (8).

### When a far prime divides $q_0$

Group by the highest far prime of $q_0$ lying in $[R,2R)$ for dyadic $R$. Then $2R\ge Y$. By (8) at $2R$, the tail $\log q_L>(\log(2R))^2$ costs $O((\log(2R))^C/R)$. If at most $R^{2/3}$ far primes lie in the interval then just requiring one in $q_0$ gives a further factor $O(R^{-1/3})$ in the Euler majorant of (8), by summing its possible local factors with positive exponent. Otherwise, when $\log q_L\le(\log(2R))^2$, all but $O_A(1+\log R)$ of these primes are in $\mathcal A(u)$. Indeed the others either belong to $E$ or divide $q N((1-u)\mathfrak j_u)\le4q^2$, and (6) gives $\log q\le(A+1)\log q_L$. Thus the exponential in (7) costs at most $\exp(-c'R^{1/3})$ for large $R$. All these bounds are summable on the dyadic intervals.

### No far prime divides $q_0$

Use (8) at $R=Y$. Let $B=l^{1+s_0/4}$. The range $\log q>B$ costs
$$
      O\left((\log Y)^C\exp(-B/((1+A)\log Y))\right)=O(1)
$$
by (6) and $\log Y\ll 1+l$. It remains to consider $\log q\le B$ for unbounded $l$. We use an additional uniformity in LM (4).

Fix $q_E,q_D$ and the sides of all their split denominator factors. Put $q_*=q_E q_D$. The number of nonreal rotations with these prescribed factors and $q_0\le Z$ is at most
$$
                          O(\tau(d)(1+Z/\sqrt d)),                  \tag{9}
$$
where the field is $\mathbb Q(\sqrt{-d})$ with $d$ positive squarefree and $\tau$ is the divisor function. To see this write $u=\gamma/\bar\gamma$ with $\gamma=a+b\sqrt{-d}$, $\gcd(a,b)=1$ and $ab\ne0$, as in LM. For $h=\gcd(a,d)$, we have $a^2+d b^2\le 4h q_* Z$ and $h\mid a$. At each prime in $q_*$, $\bar\gamma$ lies in the prescribed denominator ideal to the specified power. This imposes a linear congruence on $a,b$ of that prime-power modulus, with coefficient one on $a$, by the split residue map. All these primes are coprime to $h$ since primes dividing $d$ ramify. Hence the pairs lie on a lattice of index $h q_*$. The enclosing rectangle has area $O(h q_* Z/\sqrt d)$. Its primitive integer vectors in the lattice number $O(1+Z/\sqrt d)$. Indeed order the rays in each open quadrant and sum the triangle areas between successive vectors and the origin, each at least $h q_*/2$ by the determinant. There is only one primitive vector on each oriented ray. Sum over $h\mid d$ to get (9).

The factors involving $D$ have controlled total mass in this range. Since $k\le B/\log2$, all possible primes of $D$ belong to a common set of size $O(B)$ by the cost threshold. Therefore the sum over $q_D$ and its sides with weights $C^{|D|}q_D^{-s_0/2}$ is at most
$$
                       \exp(O(B^{1-s_0/2}))=\exp(o(l))
$$
by multiplying geometric series and bounding reciprocal power sums by those on the initial positive integers. The choices of $q_E$ and its sides cost only $O((1+B)^{|E|})$. Also $\tau(d)=\exp(o(l))$ by the divisor bound.

Finally every nonreal rotation has $q\ge\sqrt\Delta/2$ since $qu$ is integral. Thus (6) gives $\max(q_D,q_0)\ge \exp(c_A l)$ for some fixed $c_A>0$ and large $l$. Divide the $q_0$ range into $O(1+B)$ dyadic intervals $(Z/2,Z]$, starting at $Z=1$. After setting aside the already summed $q_D^{-s_0/2}$ and the subexponential costs above, (7) and (9) bound the remaining contribution on an occupied interval by a constant times
$$
                      q_D^{-s_0/2}(Z^{-1}+1/\sqrt d)
                                  \ll \exp(-c'' l).
$$
This proves a bounded total in the last case too.

## 5. Conclusion

The surviving arms number $\gg \Omega n^2$, and (2), (6)–(9) and the small-group and large-denominator arguments bound the sum of squares of their group sizes by $O(\Omega n^2)$. Cauchy–Schwarz gives $\gg \Omega n^2$ pin-radius groups. There are boundedly many groups per pin and radius, so LM (3) proves the stated bound. In particular the discriminant gain of LM survives the removal of its extra index condition.

This derivation uses independent restrictions at different primes before passage to a fixed-density subset. Its relative walk bound relies on that product structure for the output tuples, and does not establish a bound of this order for arbitrary sparse grids or arbitrary planar sets.

[Finite checks](check_lattice_precision.py) · [Output](lattice-precision-results.txt)
