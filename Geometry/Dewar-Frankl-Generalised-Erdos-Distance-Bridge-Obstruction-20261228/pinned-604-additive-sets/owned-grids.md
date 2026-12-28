# A common denominator and a small containing square from overlapping grids

**28 December 2026 · Proposed inverse theorem for independent review**

[Project](../README.md) · [Step heights](step-heights.md) · [Shift heights](shift-heights.md) · [Checks](check_owned_grids.py) · [Output](owned-grids-results.txt)

## 1. Statement

Let $P$ have $n$ points in the union of $m$ arbitrary real affine images of $[M]^2$, where $[M]=\{0,\ldots,M-1\}$, with invertible linear parts. Write $D_x(P)$ for the positive distance count from $x$. Assume, for fixed $\rho>0$,
$$
           n\ge\rho mM^2,\qquad m\le(\log M)/100,\qquad
           S=\sum_x D_x(P)=o(n^2/\sqrt{\log(2n)}).                         \tag{1}
$$
We propose the following necessary condition for such a sequence. After one direct similarity, all but $o(n)$ sites are contained in
$$
       \left\{(a+b\sqrt{-d})/Q:\ a,b\in\mathbb Z,\quad
                  |a|,|b|\le M(2m)^{O_\rho(m)}\right\},                    \tag{2}
$$
where $d$ is a positive squarefree integer $\le (2m)^{O(1)}$ and **one integer** $1\le Q\le(2m)^{O_\rho(m)}$ works for the whole subset. In this normalization both columns of the step matrices of grids covering this subset have rational coordinates of height $(2m)^{O(1)}$ in the basis $1,\sqrt{-d}$. One can keep full grids after omitting grids that contribute $o(n)$ sites in total under a suitable assignment of sites to grids.

**Together with [Common shifts](common-shifts.md), (2) holds throughout $m\le M^{1-\epsilon}$ for fixed $\epsilon>0$**, allowing dependence on $\epsilon$. Indeed for $m>(\log M)/100$ one has $2m\log(2M)\le (2m)^{O(1)}$ and $M^{O(1)}\le(2m)^{O(m)}$. Thus Common shifts (1) with its initial normalization gives exactly the required bounds in that range. The proof here concerns the range (1), where absorbing a power of $M$ would give an unnecessary loss.

For example when $m=o(\log M/\log\log M)$ this gives a containing integer square of side $M^{1+o(1)}$ after clearing the denominator, measured in quadratic field coordinates. Distances there use $a^2+d b^2$. Its density need not be bounded below. The [individual height estimate](shift-heights.md) in a much wider range of $m$ does not by itself give this size of containing square.

The proof couples the one-sided sieve in [Step heights](step-heights.md) (STH) with an incidence estimate on formal coordinates. We have to transfer a bound for **unweighted** comparisons to the sieved arms at the same relative cost as the sieve on independent pairs. Extending every piece to its full grid without resolving overlaps could introduce large multiplicities. We choose the first grid covering each site and keep those choices in the upper sieve.

## 2. The lift before counting

Assign sites to the original grids in any one way and apply STH (3) to discard grids with $o(n)$ assigned sites in total. The field normalization of [Shift heights §6](shift-heights.md) (SH) makes the remaining grids
$$
        \mathcal G_i=a_i+C_i[M]^2,\qquad
             d,\ h(C_i),\ h(C_i^{-1})\le(2m)^A
$$
for an absolute $A$, with rational matrices, arbitrary translations and the original $m$ as an upper bound on the number of grids. Use complex notation with $K=\mathbb Q(\sqrt{-d})$ and the indicated basis. Use $h$ as in SH, equal to infinity outside $K$. Restrict $P$ to its retained sites for the argument, keeping $n$ and $S$ as the original parameters. Write $Y=\bigcup_i\mathcal G_i$, so $|Y|\le mM^2\le n/\rho$. Assign **every** point of $Y$ to the first remaining grid containing it, including those in $P$. Below, all indices are for this assignment except where we explicitly use full grids.

Use a vector space over $K$ with a constant vector $e$ evaluating to 1 and one basis vector $f_i$ per remaining grid evaluating to $a_i$. The row of a site in grid $i$ at parameter $s$ is
$$
                        v_x=f_i+(C_i s)e
$$
where $C_i s$ stands for the corresponding field element. Take a quotient imposing the following relations on the **full grids**.

1. Identify rows for all occurrences of the same site.
2. For $x,y,z\in Y$ with $z-x=u(y-x)$, $|u|=1$, $h(u)\le (2m)^B$, impose
$$
                         v_z-v_x=u(v_y-v_x).                              \tag{3}
$$

Here $B$ is a fixed sufficiently large exponent chosen below, independent of how small a positive density of pairs we may want to test. Evaluation descends and separates distinct sites. Say that two grids are equivalent when $f_j-f_i\in Ke$ in the quotient. This partitions sites as well, since any intersection forces equivalence. Call an arm between different classes a crossing.

Two properties will be used.

* For fixed grid indices $i,j,k$ with $i,j$ inequivalent, **at most one** $u$ in (3) is possible. Reduce (3) modulo $Ke$. Then $f_k-f_i=u(f_j-f_i)$ and the second difference is nonzero.
* All ordered comparisons of positive arms $(x,y),(x,z)$ in $Y$ with the first arm crossing and satisfying (3) number $O_\rho(n^2)$. Indeed their lifted points lie on one affine $K$-line of direction outside $Ke$. It contains at most one site of any grid, hence at most $m$. Apply the rich-line and perpendicular-bisector bounds of [Field cosets §3](field-cosets.md) as in SH §5 to the **distinct** lifted sites, using $m\le\sqrt n$ and $|Y|\le n/\rho$. The diagonal costs $O_\rho(n^2)$ as well.

We will prove that only $o(n^2)$ crossings occur on the retained subset of $P$. For bounded $m$ the hypothesis on $S$ is already impossible by [rank two](rank-two.md) on a largest piece. We may take $m\to\infty$.


## 3. Comparing only at polynomial displacement height

Separate ordered crossing pairs of pieces into two families. Put a pair in the first if **no** arm in the two full grids has $h(y-x)\le M^D$, for a fixed sufficiently large $D$. In the other family $h(a_j-a_i)\le M^{O(1)}$ by subtracting the two step terms of a single such arm. Both classifications apply to whole products.

The first family supplies $o(n^2)$ arms on $P$. Indeed compare arms just within this family. By SH §2 with $D$ sufficiently large, for any pin and two target indices all comparisons apart from $O_\sigma(M^{1+\sigma})$ are on at most two rational orthogonal maps of the displacements. This use only needs the fixed-dimensional interpolation bound in that section. Discard maps whose linear part on the two target parameters has least common denominator above $m^2$. The lattice-index estimate there bounds the total exceptions and discarded comparisons by
$$
       O_\sigma\left(n m^2(M^{1+\sigma}+M^2/m^2)\right).
$$
The second term is $O_\rho(n^2/m)$. Choose $\sigma<1$ so the total is $o(n^2)$. The surviving matrices on the physical displacements have entries of height $(2m)^{O_A(1)}$ in our field basis by SH §2. Delete the first arm of every exceptional or discarded comparison. At each pin and length use any remaining arm as reference and group the others by determinant sign of their map from the reference, using the identity on the reference. Any two arms in a group differ by a direct rotation of height $\le(2m)^B$ for sufficiently large $B$, by fixed-size arithmetic. The second property in §2 bounds the sum of squared group sizes by $O_\rho(n^2)$. Since there are at most $2S$ groups, Cauchy–Schwarz and (1) prove the assertion.

Suppose the other family supplies at least $\eta n^2$ arms along a subsequence for some fixed $\eta>0$. Omit pieces assigned fewer than $\eta\rho M^2/8$ retained sites on either side. At most $\eta n^2/4$ arms are lost. Use the entire products of the remaining qualifying pieces, denoting their ordered index pairs by $\mathcal A$.

## 4. A sieve and a list of rotations

Apply STH §§5–6 to these products, with the following choices and clarifications. We use the same field $K$ for all products and the original real metric. For an input pair $(i,j)$ our displacement is
$$
          d_{ij}(s,t)=a_j-a_i+C_j t-C_i s .
$$
All its coefficients have polynomial height in $M$. For each split rational prime choose one prime above it throughout. Let $e_{ij,p}$ be the minimum valuation of the coefficients there and $b_p$ the extra valuation of the displacement above this minimum.

The needed facts from STH are as follows. Take $\lambda=1/100$, $X=M^\theta$ for sufficiently small fixed $\theta$, and
$$
           Z=\max(H_0,(2m)^\tau),\qquad
           \Omega=\prod_{Z<p\le X,\ p\ {\rm split}}(1-1/p).
$$
Here $H_0$ is sufficiently large for the two densities and $\tau>0$ is sufficiently small. The discriminant is $(2m)^{O_A(1)}$, so the uniform split-prime estimate of [Rank two](rank-two.md#uniform-split-prime-estimate) gives $\Omega\gg_{\tau,A}1/\sqrt{\log(2M)}$.

* In $(Z,X]$ at split primes where both variable blocks attain the minimum, require $b_p=0$. At other split primes there give constant weight $1-1/p$. Denote the product by $W_{ij}(s,t)$. This adapts STH (15), testing even at primes in its exceptional denominator list when the two blocks both attain the minimum. The normalized affine form still has a nonzero projection on each block modulo the prime. Thus both projected Fourier supports are injective as in that proof, and the upper estimate with an auxiliary prime also applies. The lower mass on each dense product is $\gg_{\eta,\rho}\Omega M^4$.
* For any fixed $\xi>0$ keep mass $\gg_{\eta,\rho}\Omega M^4$ on arms for which $\prod_{p\le X,\ p\ {\rm split}}p^{b_p}\le m^\xi$ and $b_p=0$ on bad split primes above $X$, where the bad list includes the prime supports of all nonzero coefficients. To verify this adaptation of STH (16), the two step blocks are related by $C_i^{-1}C_j$. Except for primes in the denominators of this matrix and its inverse, they have equal minimum valuation. The exceptional prime product is $(2m)^{O_A(1)}$. Therefore the weighted first moment of the logarithm of the product up to $X$, after the same high-power deletion as in STH, is
$$
              O_{\eta,\rho,A}\big(\Omega M^4
                    (\log H_0+\tau\log(2m)+\log\log(4m))\big).
$$
Choose $\tau$ small enough in terms of $\xi,\eta,\rho,A$ and then $m$ large. Markov's inequality gives the claimed restriction. The bad primes above $X$ are handled as in STH since their number per pair is $O(\log M)$.
* Group surviving arms by pin, length and the vector of $b_p$ for split $p>X$. As in STH §6, these are $O(1)$ groups per pin and length. Positive extra valuations there can occur only on good primes and are bounded by the exponents in the numerator of the common squared length, of height $M^{O(1)}$. At a fixed triple of indices $i,j,k$ all ordered comparisons in these groups, **across all pins and lengths**, use $O(m^{2\xi})$ direct rotations. Indeed the two small-prime products specify all valuation differences after adding the fixed differences of minima. At the other split sides the orders are the negatives by norm one, and nonsplit orders vanish. The remaining ambiguity is at most six units of $K$.

These steps use no lower bound on the heights of the step matrices. In STH §7 a large height was used to guarantee uniqueness for small maps. Here the quotient in §2 will replace that use.


## 5. Preserving the saving when grids overlap

Sum the squares of the group weights in §4. In counting each comparison use just the first weight as an upper bound. For sites of indices $i,j,k$ the rotation $u$ forces the third parameter $w$ by
$$
         w=R s+T t+c,\quad R=C_k^{-1}(I-U)C_i,\quad T=C_k^{-1}U C_j,       \tag{4}
$$
where $U$ is multiplication by $u$ in the chosen basis. Use $\xi=1/10$ in §4. If an entry of $R,T$ has height above $m^8$, STH (19) with cutoff $m^8$ gives weight $O(\Omega M^4 m^{-2})$ per map. The cutoff is below $M^{\lambda/16}$ eventually. That estimate uses only congruences or strips on the input box and the upper sieve for $W_{ij}$, which are unchanged. The total over $O(m^{3+2\xi})$ maps is $o_\rho(\Omega n^2)$.

For all remaining maps $h(u)\le(2m)^B$ by $U=C_k T C_j^{-1}$, on choosing $B$ large in terms of $A$ and the absolute cutoff exponent. Thus for each fixed triple of indices there is at most one contributing map by §2. For this map let $\mathcal R\subset [M]^4$ be the integer inputs $s,t$ with **all** of the following properties.

* The first and second sites have first covering grids $i,j$ respectively.
* The output $w$ in (4) is integral and in $[M]^2$.
* The resulting site in $\mathcal G_k$ has first covering grid $k$.

Use the full set $Y$ here. We claim
$$
        \sum_{(s,t)\in\mathcal R} W_{ij}(s,t)
                 \ll_{\eta,\rho,A} \Omega\big(|\mathcal R|+M^{7/2}\big).     \tag{5}
$$
To see this, consider membership of each of the three sites in any earlier grid. Applying that grid's inverse affine map gives two real affine functions of the four inputs, required to be integers in $[M]$. Their **linear coefficients** are rational of height at most $(2m)^F$ for a fixed $F$ by (4) and the step bounds. The constant terms may be arbitrary. Take $F$ large enough to include (4) itself and to exceed $\tau$.

In an upper bound drop the tests and constant factors at primes up to $(2m)^F$. The new product of local means is $O_{\tau,F}(\Omega)$ by the bounded reciprocal prime sum between the powers $\tau$ and $F$ of $2m$ (Mertens' theorem for all primes suffices). On the remaining primes use the nonnegative [one-band upper polynomial](sieve.md#one-band) as in STH §5. Its mean and every absolute Fourier coefficient are $O_{\tau,F}(\Omega)$. The frequencies have common coordinate denominator individually at most $M^\lambda$ and involving only primes above $(2m)^F$. There are $O(M^{5\lambda})$ frequencies.

The zero frequency gives the first term of (5). For a nonzero frequency, expand the at most $3m$ exclusions of earlier grids by inclusion–exclusion. Fix three input variables so the fourth has nonzero frequency modulo one. For each term the allowed fourth inputs form an interval intersected with one arithmetic progression, or the empty set. Indeed the positive membership conditions are linear inequalities and integrality constraints. A single rational slope in lowest terms gives one residue class modulo its denominator if any integer input is possible. A constant condition is automatic or impossible. The simultaneous congruences therefore have period supported on primes up to $(2m)^F$. The progression step is coprime to the frequency denominator. The geometric sum on this interval of the progression is $O(M^\lambda)$, independent of that step. The total nonconstant error is at most
$$
                O_{\tau,F}\left(\Omega\,2^{3m} M^{3+6\lambda}\right)
                       \ll_{\tau,F}\Omega M^{7/2}
$$
since $m\le(\log M)/100$. This proves (5). The coprimality is why the lower prime cutoff was raised for this upper bound.

The sum of $|\mathcal R|$ over the maps under consideration is $O_\rho(n^2)$ by the second property of §2. Each counted triple in the full grid union occurs just once, since all three owners are specified and the rotation is determined by the arms. Also $m^3 M^{7/2}=o_\rho(n^2)$. Thus the sum of squared group weights is $O_{\eta,\rho,A}(\Omega n^2)$. The total weight is $\gg_{\eta,\rho}\Omega n^2$ by the density of pairs in $\mathcal A$ and §4. Cauchy–Schwarz on $O(S)$ groups gives
$$
                         S\gg_{\eta,\rho,A}\Omega n^2 ,
$$
contrary to (1). This eliminates the positive density of crossings. The exponent $B$ in §2 used only the absolute exponents in the two matrix cutoffs and the step bounds. In particular it need not vary with $\eta$.


## 6. One minor for all the denominators

Since only $o(n^2)$ arms cross, one equivalence class of grids contains $(1-o(1))n$ points, by the sum of squares of the class populations. Translate its reference origin $a_i$ to zero. Each $f_j-f_i$ for another grid in this class equals $(a_j-a_i)e$ in the quotient by evaluation. We bound these differences **simultaneously**.

Choose a basis of the relation space from the rows of §2. Clear each row separately into $\mathbb Z[\sqrt{-d}]$, using that each relation has a bounded number of terms. The two integer coordinates of every entry are bounded by $(2m)^{O(1)}$ in the variable columns and by $M(2m)^{O(1)}$ in the constant column. Projection onto the variable columns is injective on the relation space since the rows evaluate to zero and $e$ evaluates to 1. Use one nonsingular minor of rank at most $m$ on those columns, with determinant $\Delta$ (one at rank zero). Write the variable part of each $f_j-f_i$ as a combination of the projected basis rows. Cramer's rule uses this **same** $\Delta$ for all $j$. Each numerator determinant and $\Delta$ have integer coordinates at most $(2m)^{O(m)}$, by the determinant expansion and $d\le(2m)^A$.

Subtract the same combinations of the original rows. The remaining constant entries give all $a_j-a_i$ with denominator $\Delta$ and numerators of coordinate size $M(2m)^{O(m)}$. Multiply by $\bar\Delta$ and include the product of the denominators of the step entries of all the grids in the class. The resulting rational integer denominator and resulting numerators on the full grids satisfy (2).

To combine (2) with the individual denominator bound of [Common shifts §6](common-shifts.md#6-individual-denominators), start with the same STH reference grid in both arguments. Choose the final origin from the intersection of their two large classes, with the averaging condition in that section. This is possible because the intersection carries $(1-o(1))n$ sites. Translating by such a site preserves the denominator in (2) and increases the numerator bound by at most a factor of two.

This estimate uses the sieve even though the conclusion describes the unsieved sites. Directly applying an unweighted second moment $O(n^2)$ to the selected mass $\Omega n^2$ would only return $\Omega^2 n^2$ in §5. Another approach to [common denominators](common-shifts.md) uses an averaged conic count with a logarithmic factor and covers larger $m$. Neither estimate handles an arbitrary sparse subset of the resulting quadratic square. The next question is whether the structured subgrids inside (2) allow a sharp estimate even when the small-prime conditions vary with the entire previous residue history.

Run the [finite checks](check_owned_grids.py) and compare with the [saved output](owned-grids-results.txt). The checks cover multiple memberships, exclusion of earlier grids, nonconstant characters on progression sections and a common determinant for translations. They do not establish the asymptotic sieve or incidence estimates. The unrestricted [problem](https://www.erdosproblems.com/604) remains open.
