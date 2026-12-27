# Arbitrary powers and any fixed number of primes per restriction

**Direct proof candidate for independent review · 27 December 2026**

## 1. Statement and strategy

Fix $D\ge 1$ and $0<\epsilon,\delta<1$. Let $Q\le m^{1-\epsilon}$. Partition the prime divisors of $Q$ into blocks of at most $D$ primes each, writing $Q_B$ for the product of the exact prime powers in a block. Choose an arbitrary nonempty set $S_B$ of Gaussian residue classes modulo each $Q_B$. Write
$$
    V=\{w\in\mathbb Z[i]\cap[0,m)^2:\ w\bmod Q_B\in S_B\text{ for every }B\}.
$$
For $P\subseteq V$ with $n=|P|\ge\delta|V|$ and $n\ge2$, we propose
$$
             \sum_{x\in P} D_x(P)\gg_{D,\epsilon,\delta}
                        \frac{n^2}{\sqrt{\log(2n)}} .                         \tag{1}
$$
Here $D_x(P)$ counts distinct positive distances from $x$. **All exponents are unrestricted**, including in the same block. Both the number of blocks and the prime-size ratios can grow without bound. There is no regularity hypothesis on any fiber. In particular this includes one completely arbitrary set of residues modulo an integer with boundedly many distinct prime factors. The same result holds after a similarity. By applying (1) to a subset of bad pins, all but an arbitrarily small fixed fraction of the pins see $\gg n/\sqrt{\log(2n)}$ distances, with constants also depending on that fraction.

This subsumes the pairs in [AP](all-paired.md) and the asymmetric case in [OP](one-power.md). We give the new part in full, using the sieve and denominator results of [CP](pin-scales/crt-pins.md) and [RB](pin-scales/regular-crt.md). No general ordinary-distance or polylogarithmic pinned preprint is used.

The two difficulties are different. At one prime a change can have arbitrarily many sizes. We group rotations by their valuations, using a **global** norm inequality to justify keeping just one local representative per group in a product bound. Then, on one common pair of inputs, we bound intersections of the successful events of those representatives. We use Cauchy–Schwarz separately at each prime ideal, including separate choices on the two sides of a split prime. We also use the same argument with the two outer endpoints as inputs. This last estimate controls the cost of a weight needed in the global sum.

## 2. Setting up the comparison count

Use $M=\lceil m/Q\rceil$, $X=M^\theta$ for sufficiently small fixed $\theta>0$, and a constant $H_0$ to be chosen last. In one block suppress $B$ and write
$$
       l=\min B,\quad S=S_B,\quad s=|S|,\quad
       d=|S\triangle H|/s
$$
for a closest additive coset $H$. We have $d\le1$ by using a singleton. Leave blocks with $l\le H_0$ exceptional and untested. Call a nonexceptional block near if $d\le l^{-1/100}$ and far otherwise.

Use RB §2. At split primes $H_0<p\le X$ outside $Q$ test for order zero in one fixed projection of the arm $y-x$. In near blocks, at split $p\le X$ and only for a pair inside $H$, require that order to equal the order of the projected subgroup of the coset, using the full modulus exponent if the projection is a singleton. Let $\Omega$ be the product of $1-1/p$ over the primes tested. The RB kernel row bound is $O_D(1/l)$, and the errors $O_D(l^{-2}+d/l)$ over near blocks have arbitrarily small sum as $H_0$ increases. Thus the same lower sieve gives $\gg\Omega n^2$ passing arms, where $\Omega\gg 1/\sqrt{\log(2n)}$.

Group passing arms by pin, length and the two orders above $X$ as in CP §4, at bounded cost per pin and length. In comparisons
$$
                    z=x+u(y-x),\qquad u=\alpha/\beta\ne 1
$$
take reduced Gaussian terms. We have $N\alpha=N\beta=q$. The denominator is supported on split primes dividing $Q$ and bounded split primes outside it. CP §6 applies unchanged to comparisons with $q>M^{1/2}$. Consider only $q\le M^{1/2}$ below. There are finitely many rotations under consideration.

By CP §4 and RB §3 the upper cost per rotation, apart from a single common $O(\Omega n^2)$ factor, is bounded by a product of local costs. The raw cost at a block is the probability, on two independent uniform integral lifts of $S$, that $z$ is integral and in the lift. We use normalized additive Haar volume on the integral rings. All calculations can be performed to sufficiently many digits. For a changed near block require in addition that at least one of $x,y,z$ be outside $H$. Indeed both arms inside the coset would have the same tested order at each changed prime. Dropping the remaining tests costs a normalization $1+O_D(1/l)$ on that block, exactly one on far and exceptional blocks. For unchanged near blocks we can keep the test on the first arm including the free-digit factor of RB. The upper sieve constant is paid once, outside the product.

## 3. Local coordinates, a weight and two input orders

In a block use one coordinate per prime ideal $\mathfrak p\mid Q_B$. Write $a,b$ for the real vectors whose entries are respectively
$$
 \operatorname{ord}_{\mathfrak p}(u)\log N\mathfrak p,\qquad
 \min(\operatorname{ord}_{\mathfrak p}(1-u),
                    \operatorname{ord}_{\mathfrak p}(Q_B))\log N\mathfrak p .
$$
Let $\ell=a-b$, distinct from the least prime $l$. At a changed split prime of size $p$ put $J=i\log p$ where $i$ is the positive absolute order change. Up to interchanging sides, the entries of $(a,b,\ell)$ there are
$$
                 ((J,-J),(0,-J),(J,0)).
$$
At unchanged primes $a=0$, $b\ge0$, $\ell=-b$. At an odd unchanged split prime the two entries of $b$ agree by reciprocity. This gives
$$
 L=\|\ell_+\|_1=\log q_B,\qquad R=\|\ell_-\|_1=\log T_B,\qquad
 \sigma=\sum b=R-L,\qquad t=e^{-\sigma}=q_B/T_B.                            \tag{2}
$$
Here $q_B$ is the block part of the denominator norm, distinct from $Q_B$. The positive and negative parts are nonnegative. The product $T_B$ is the kernel size of $1-u$ on the **unchanged** coordinates modulo the block powers. A singularity means $T_B>1$. Since $\beta$ is a unit there, $\prod_B T_B$ divides $N(\beta-\alpha)\le4q$. We may therefore insert the weight
$$
         4^\lambda\prod_B t_B^\lambda\prod_{p\nmid Q}q_p^\lambda
                                       \ \ge 1,\qquad 0<\lambda\le 1/8,       \tag{3}
$$
where $q_p$ is the $p$-part of $q$. At bounded primes outside $Q$ the weighted costs sum geometrically by $q_p^{-1+\lambda}$.

For local probability estimates only, if an unchanged multiplier has order of $1-u$ above the truncation, replace it on that ideal by a unit with the same residue and exact truncated order of $1-u$. This preserves the integral success event, including coset restrictions, and $\sum a=0$. We need no conjugacy of these replacements. In all global arguments use the original rotation.

Call the event of raw success $E_u(x,y)$. We may also use any specified additional membership conditions on the three points. On independent allowed lifts of $y,z$, let $F_u(y,z)$ be the corresponding event that
$$
                        x=y+(z-y)/(1-u)
$$
is integral and allowed, with the same conditions. The local replacements just specified are used in both events. The Jacobian of $(x,y)\mapsto(y,z)$ has absolute value $t$, so
$$
                \Pr(F_u)=t\Pr(E_u),\qquad
                t^\lambda\Pr(E_u)=\Pr(E_u)^{1-\lambda}\Pr(F_u)^\lambda.       \tag{4}
$$
Thus unrestricted raw cost is at most $\min(1,1/t)$. Also $(x,y)\mapsto(x,z)$ preserves volume and switches $u$ to $u^{-1}$.

## 4. Why a separated list of representatives suffices

Work one block at a time. For a changed block call a candidate eligible for grouping if
$$
                        L\ge16,\qquad |R-L|\le L/100.                        \tag{5}
$$
Other changed candidates are kept by **exact signed changes**, maximizing their weighted costs locally within this alternative. Unchanged candidates need just one maximum. Among candidates satisfying (5) take one with largest weighted local cost, delete it and all remaining candidates with
$$
              \|\ell-\ell'\|_1\le \tfrac18\max(L,L'),                         \tag{6}
$$
and repeat. Count this deleted set as one choice with cost that of its representative. Use the actual local upper cost being summed, including the outlier requirement for near blocks. The same normalization applies throughout the changed case.

We justify charging only once per choice. Fix one choice in every block and the signed changes outside $Q$. If no grouped choice occurs, these data determine the rotation up to four units. Otherwise suppose two distinct global rotations $u,v$ have the same choices. In a grouped block let $H_*$ be the representative's $L$. Since $L$ is 1-Lipschitz in $\ell$ for the $\ell^1$ norm, every member has distance at most $H_*/7$ from the representative. The log of the block denominator norm of $u/v$ is at most $2H_*/7$. Indeed taking the difference of the two positive-part coordinates at a split prime recovers the signed change in log units. In other blocks and outside $Q$ the ratio has no denominator.

At each ideal take the lesser of the two negative-part coordinates of $\ell_u,\ell_v$. Their sum in the block is at least $(0.99-2/7)H_*$. These common valuations are supported on unchanged ideals where the ratio is congruent to one to at least that precision. Writing $u/v=A/B'$ in lowest terms and summing over grouped choices gives
$$
          (0.99-2/7)\sum H_*
              \le\log N(A-B')\le\log4+(2/7)\sum H_* .
$$
This is impossible since $\sum H_*\ge16$. Thus the entire sum is at most four times the product of the local sums just described, with the global constant of (3). The selection does not require that a combination of representatives be a single global rotation.

Two representatives in one block have distance greater than the right side of (6). In each interval $H_*\le L<2H_*$ there are at most $C_D$ of them. Indeed their vectors lie in an $\ell^1$ ball of radius $5H_*$ in dimension at most $2D$ and have mutual distances greater than $H_*/8$. Disjoint smaller balls give this bound. In particular there is no factor counting the exponents in the modulus.

## 5. Four forms and their intersections

For the representatives in a block we require estimates on a single common probability space. First take four forms
$$
                     A=x,\quad B=y,\quad C=x+u(y-x),\quad D'=x+v(y-x).
$$
On each form impose membership in a subset of the allowed lift of respective relative mass $f_A,f_B,f_C,f_{D'}$. Use the common allowed-input probability normalization even with these additional restrictions. The integral of the four indicators in this normalization is bounded by
$$
       \sqrt{f_A f_B f_C f_{D'}}
       \exp\left(\tfrac12\sum_{\mathfrak p}
                  \min(a_u+b_v,a_v+b_u)_{\mathfrak p}\right).               \tag{7}
$$
Here one can use arbitrary multipliers with finite valuations, taking $a,b$ to be their actual log-weighted valuations and those of one minus the multiplier.

To see this, freeze the other coordinates. For the integral in one local field apply Cauchy–Schwarz to the factors on $(A,C)$ and $(B,D')$. The two Jacobians give log cost $(a_u+b_v)/2$ on that ideal, and the four remaining factors are the $L^2$ norms of the four sections. We may integrate over the entire local field since the indicators on $A,B$ impose integrality. Pairing $(A,D')$ and $(B,C)$ instead permits the minimum in (7). Proceed through the ideals, taking section norms of the previous norms. The four final norms give the displayed square root times the squared Haar volume of the allowed set, canceled by the input normalization. This proves (7) even for fully correlated restrictions. The third pairing $(A,B),(C,D')$ is also available when its determinant is nonzero.

For raw events $E_u,E_v$ the exponent in (7) equals
$$
              (\sigma_u+\sigma_v-\|\ell_u-\ell_v\|_1)/4,                    \tag{8}
$$
by expanding the minimum. For $E_u(x,y),E_v(y,x)$ replace the difference by a sum since the second multiplier is $1-v$. On every split prime,
$$
       \|\ell_u+\ell_v\|_1\ge(\|\ell_u\|_1+\|\ell_v\|_1)/3
$$
with norms restricted to that prime. The only possible cancellation is $(J,0)+(-h,-h)$ or its exchange, and $|J-h|+h\ge(J+2h)/3$. At nonsplit primes both entries are nonpositive. Thus (8) on distinct representatives in the same input order and its reversed version on **any** two representatives are at most
$$
                       -\tfrac1{40}\max(L_u,L_v)
$$
by (5) and separation. These conclusions hold also if we invert all multipliers, which just permutes the two sides at every changed prime.

For $F_u,F_v$ use multipliers $1/(1-u)$ and $1/(1-v)$. The respective vectors for the first are $-b_u,\ell_u$ in place of $a_u,b_u$. Thus (7) has exponent
$$
             (-2\sigma_u-2\sigma_v-\|a_u-a_v\|_1)/4.                        \tag{9}
$$
The difference here can vanish for distinct representatives. Sort into intervals $[2^j L_0,2^{j+1}L_0)$ for $j\ge0$, $L_0=\max(16,\log l)$. Within each interval give each representative a distinct index from a common list of length $C_D$. Color by this index and the parity of $j$. In a color the larger $L$ of any two is at least twice the smaller. Since $\|a\|_1=2L$, (9) is at most $-\max(L_u,L_v)/5$ there.

Set $\eta=l^{-1/50}$. In each estimate the sum of all relevant exponential errors is $O_D(\eta)$. Indeed pairs with larger index $j$ number $O_D(j+1)$ and cost at most $\exp(-2^jL_0/40)$ each. In particular, if $Z=\sum_u\Pr(E_u)$ over any sublist of representatives, with unrestricted raw successes, then
$$
        \Pr\left(\bigcup_u(E_u(x,y)\cup E_u(y,x))\right)
                         \ge2Z-O_D(\eta),\qquad
        \sum_u\Pr(F_u)\ll_D 1 .                                            \tag{10}
$$
Use the first two terms of inclusion-exclusion for the first bound and separately in each color for the second. In the second bound with both inputs restricted to relative masses at most $d$, the right side becomes $O_D(d^2+d\eta)$ by (7). The same holds for the first-order sum of $E_u$ with both inputs so restricted. If one input and the output are restricted to relative masses at most $d$, the corresponding sum is $O_D(d)$. The input event alone has mass at most $d$, and both output forms in the intersection are restricted, so the square root saves at least $d$. These bounds apply to common fixed restrictions on the named forms, as will be the case below.

## 6. The unchanged action competes for the same inputs

An unchanged action with no singularity has raw success at most $1-cd$ for absolute $c>0$ by the additive energy proof of CP §2 on the whole finite block. With a singularity in a nonexceptional block its weight alone is at most $l^{-2\lambda}$. On unchanged near blocks we also have the test-only upper bound $1+O_D(d/l+l^{-2})$ from RB §3 after normalization, since the local weight is at most one.

For a sharper bound on the nonsingular alternative, take any one unchanged nonsingular action $v$. It has $a_v=b_v=\ell_v=0$. For every grouped representative $u$, both (8) and its reversed version bound the intersection exponent with $E_v$ by
$$
                 (R_u-L_u-\|\ell_u\|_1)/4=-L_u/2.                           \tag{11}
$$
These intersection probabilities sum to $O_D(l^{-1/2})$ by the interval count. Thus for $Z$ defined on **any** sublist in (10), inclusion-exclusion on the changed successes in both input orders together with the single event $E_v$ gives
$$
                             \Pr(E_v)\le 1-2Z+O_D(\eta).                     \tag{12}
$$
In particular the competing action can be chosen to maximize the unchanged nonsingular probability after the changed representatives have been selected.

## 7. Cost of changes and outliers

Write $b_*=d$ for near blocks and $b_*=1$ otherwise. We first record an estimate for changes with at most one outlier, meaning a class outside $H$. Omit zero outliers in a near block. Their raw cost is $O(b_* e^{-L})$.

Indeed the coset is a product over rational primes by coprimality. At every changed split prime let $J_0$ be the open additive subgroup lifting its coset up to translation. For $v=u$ or $1-u$, the chance that $v$ sends a uniform point of $J_0$ into a specified translate of $J_0$ is at most $p^{-i}$, since its projection on the expanding side is a subgroup larger by the factor $p^i$, with uniform Haar distribution. This also works for the inverse multiplier on the opposite side. If $x$ is outlying fix it and vary $y$ in the coset, if $y$ is outlying fix it and vary $x$, and if $z$ is outlying first interchange $y,z$. For zero outliers fix $x$ and vary $y$. Extending an inside input to $H$ costs at most $1+d$, and a required outlying input costs at most $d$. Multiplication over the changed primes proves the estimate.

For at least two outliers the raw probability is $O(d\min(1,t^{-1}))$. In fact one of $x,y$ and one of $y,z$ must be outlying, so use (4) in both orders. It follows for **ungrouped** changes in nonexceptional blocks with $H_0>e^{16}$ that the total weighted cost before test normalization is
$$
  \ll_{D,\lambda} b_* l^{-1+\lambda}+d\,l^{-\lambda/100}.                    \tag{13}
$$
For at most one outlier use $t^\lambda\le e^{\lambda L}$. For the rest, $|\log t|>L/100$ gives exponential decay at least $e^{-\lambda L/100}$. For any fixed $\kappa>0$ summing $e^{-\kappa L}$ over exact nonzero signed changes gives at most
$$
               \prod_{p\in B}(1+2/(p^\kappa-1))-1\ll_{D,\kappa}l^{-\kappa}.
$$
In exceptional blocks the estimate without a near saving gives $O_{D,\lambda}(1)$, including the boundedly many signed changes of $L<16$ where $\min(t^\lambda,t^{-1+\lambda})\le1$. The grouped cost there is bounded by (4), Hölder and (10). There are at most $H_0$ exceptional blocks.

For grouped changes in a nonexceptional block we give all needed bounds before test normalization. For any sublist, (4) and (10) give the unrestricted weighted estimate
$$
            \sum_u t_u^\lambda\Pr(E_u)
             \le Z^{1-\lambda} C_D^\lambda\le Z+O_D(\lambda),                \tag{14}
$$
where $C_D$ can be increased to bound the dual sum in (10). The last inequality is uniform for $0\le Z\le 2$ and $\lambda\le1/8$. For $t_u\le1$ use $Z$ directly.

For grouped changes with at most one outlier the weighted cost is $O_D(b_* l^{-1+\lambda})$ by the interval count and the estimate at the start of this section. For at least two, use the following bounds on any sublist. The symbols $E,F$ include the indicated restrictions.
$$
\begin{array}{c|cc}
\text{required outliers} & \sum\Pr(E_u)&\sum\Pr(F_u)\\ \hline
 x,y\ \text{or}\ x,z & O_D(d^2+d\eta)&O_D(d)\\
 y,z & O_D(d)& O_D(d^2+d\eta)
\end{array}                                                               \tag{15}
$$
These are exactly the restricted versions after (10). For the $x,z$ entry in the first column interchange $y,z$ and apply the result to the entire inverted sublist. In all one-input estimates the output is also required to be an outlier. Overcounting triples with all three outside is harmless.

In near blocks, Hölder applied to (4) and (15) gives $O_D(d(d+\eta)^\lambda)$ for at least two outliers. In far blocks with $d<d_0$ we only need a small error on the sublist $t_u>1$. For the second row use $t_u^\lambda\Pr(E_u)=t_u^{-1+\lambda}\Pr(F_u)\le\Pr(F_u)$. For the first row use Hölder as before. Since $\eta\le d$ in far blocks, together these give $O_D(d^{3/2})$, with a constant independent of $\lambda$.

## 8. Summing the product

In far blocks with $d\ge d_0$ use the whole grouped list to define $Z$. For $d<d_0$ use only $t_u\le1$. In the former case (13)–(14) bound the total changed cost by $Z+O_D(\lambda)+o(d)$, and in the latter (13)–(15) give $Z+O_D(d^{3/2})+o(d)$. Here $o(d)$ is uniform over blocks as $H_0$ increases after fixing $\lambda$, since $d>l^{-1/100}$ and $\eta=l^{-1/50}$.

For unchanged nonsingular actions use the lesser of $1-cd$ and (12). Before errors the remaining margin after adding $Z$ is
$$
                        \max(cd,2Z)-Z\ge cd/2.
$$
For a singular unchanged action use $l^{-2\lambda}$ and $Z\le 1/2+O_D(\eta)$ from (10). These are alternatives for one unchanged maximum. Choose $d_0$ sufficiently small in terms of $D,c$, then $\lambda$ sufficiently small in terms of $D,c,d_0$, then $H_0$ sufficiently large. This gives a total factor at most one for every far block.

For near blocks the total changed cost, including test normalization, is
$$
               O_{D,\lambda}(d\, l^{-\lambda/100})
$$
by (13), (15) and $d+\eta\le2l^{-1/100}$. If $d\ge l^{-1+\lambda/200}$ the unchanged saving $1-cd$, even multiplied by $1+O_D(1/l)$, absorbs this cost. The singular alternative is smaller than the same upper bound. If $d<l^{-1+\lambda/200}$ use the test-only bound in §6 to obtain a total factor at most
$$
                           1+O_{D,\lambda}(l^{-1-\lambda/200}).
$$
The excesses sum over the distinct block minima. This also handles $d=0$.

The product from §4 is bounded, proving $O_{D,\epsilon,\delta}(\Omega n^2)$ comparisons of moderate denominator. By CP §6 delete arms admitting comparisons of larger denominator in groups of size at least four, at a cost $o(\Omega n^2)$. Small groups contribute at most three comparisons per surviving arm and the identity adds at most one per arm. If $A_*$ arms remain then $A_*\gg\Omega n^2$ and the sum of squares of group sizes is $O(A_*)$. Cauchy–Schwarz, followed by the bounded number of groups per pin and length, proves (1).

The dimension bound enters the packing count in §4, the number of colors in §5 and the sum over signed changes in §7. The argument gives no absolute constant for growing block size. Arbitrary planar point sets need not have the stipulated density in any such system of residue restrictions.

[Local four-form checks](check_two_powers.py) · [Recorded output](two-powers-results.txt) · [Global packing checks](check_packing.py) · [Recorded output](packing-results.txt)

The finite tests exercise particular inequalities and examples. They do not verify the asymptotic argument or its dependencies.
