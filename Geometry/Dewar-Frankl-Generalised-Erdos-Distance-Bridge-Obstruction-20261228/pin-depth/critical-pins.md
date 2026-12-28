# The critical density threshold for exceptional pins

**28 December 2026 · Proposed proof for independent review**

[Exceptional pins](exceptional-pins.md) (EP) asks what happens at $C=(\log 2)q_\rho$ in its §8. At that exact threshold there can be $n^{1-o(1)}$ exceptional pins. We estimate their number on a finer scale. A factor of the inverse square root of a further iterated logarithm separates this regime from one with only a power of $\log n$ exceptional pins. We also give a third term for the worst prescribed root of every fixed connected graph.

## 1. Results

Use a square $\mathcal B=\{0,\ldots,m-1\}^2$, $n=m^2$ and $U\subseteq\mathcal B$ with $|U|\ge\rho n$ for fixed $0<\rho<1$. Write $D_z(U)$ for the number of distinct positive distances from $z$ to $U$. Put
$$
 \begin{gathered}
 L=\log n,\qquad W=\log L,\qquad V=\log W,\qquad R=n/\sqrt L,\\
 h=\log 2,\qquad \alpha=h-1/2,\qquad b=(1-h)/2,\qquad
 q_\rho=\Phi^{-1}(1-\rho),\qquad C_*=h q_\rho ,
 \end{gathered}
$$
where $\Phi$ is the standard normal distribution function. In particular $V=\log\log\log n$. For fixed real $A,B$ let $E=E_\rho(A,B)$ be the maximum number of pins with
$$
             D_z(U)<T(A,B)=R\,W^{-\alpha}e^{-A\sqrt V}V^{-B} .               \tag{1}
$$
Take the maximum over the indicated $U$. The estimates for $E$ hold both for pins in $U$ and for pins anywhere in the plane. The count in the whole plane is finite for large $n$ since each such pin is the circumcenter of three targets.

**At the critical value of EP**, $A=C_*$ and $B=0$, we obtain
$$
 \boxed{\quad
       \log\log(n/E)=W\,V^{-1/(2\alpha)}\,\exp(O_\rho(1)) .
       \quad}                                                              \tag{2}
$$
This gives $n^{1-o(1)}$ pins, yet $E=o(n/L^a)$ for every fixed $a>0$.

More generally write
$$
                  \Delta=(A-C_*)\sqrt V+(B-1/2)\log V .
$$
The following statements apply for fixed $A,B$ whenever $(A,B)\ne(C_*,1/2)$.

* If $\Delta\to-\infty$, then
$$
              \log\log\log(n/E)=V+\Delta/\alpha+O_{\rho,A,B}(1).                 \tag{3}
$$
* If $\Delta\to+\infty$, then
$$
            \log E=bW-h\sqrt{W\big(\Delta-\tfrac12\log\Delta
                                                    +o(\log V)\big)} .     \tag{4}
$$

For example at $A=C_*$ and $B>1/2$, (4) becomes
$\log E=bW-(h\sqrt{B-1/2}+o(1))\sqrt{W\log V}$. For $A>C_*$ the expression inside the parentheses in (4) is $(A-C_*)\sqrt V+(B-3/4)\log V+o(\log V)$, sharpening EP (9). At the new pair $(C_*,1/2)$, [§8](#8-at-the-next-boundary) gives $\log\log(n/E)\asymp_\rho W$, hence still $n^{1-o(1)}$ exceptional pins. The constant on that scale is unresolved.

[Section 7](#7-rooted-graphs) gives analogues of (2)–(4) for all rooted graphs with a bridge at the root. For the minimum number of records at a prescribed root, each bridge at the root contributes an additional $\tfrac12\log W$ to the loss in EP (12), with error $o(\log W)$.

The new factor $V^{-1/2}$ comes from the mass of a bounded strip at the small-prime quantile. For the lower examples, summing the reciprocal representation bound across that strip captures a gain lost by just bounding it by its maximum. For upper bounds, both the accuracy of the two-pin comparison and the mass that remains at this quantile have to be controlled. The argument uses the Chinese remainder theorem, Gaussian factorization, the prime number theorem and Mertens estimate in the fixed progression $1\bmod 4$, and the [Berry–Esseen inequality for independent summands](https://en.wikipedia.org/wiki/Berry%E2%80%93Esseen_theorem#Non-identically_distributed_summands). We detail the sieve refinements to EP. The graph lower bounds additionally use the earlier prescribed-root estimate for bridgeless graphs.

## 2. A height bound for pins in the plane

If $D_z(U)\le R$, then $z\in\mathbb Q(i)$ with least positive integer denominator $d_z$ and
$$
                  d_z\ll_\rho\sqrt L,\qquad |z|\ll_\rho m\sqrt L .          \tag{5}
$$
Indeed some circle has three targets, giving rational coordinates by two bisector equations. Cauchy–Schwarz requires $\gg_\rho n\sqrt L$ ordered pairs of distinct grid points $x,y$ equidistant from $z$. Write $x-y=k v$ with $v$ a primitive integer vector and $k>0$. For $r\le |v|<2r$ there are $O(m/r)$ choices of $k$ for each $v$, and the equation
$$
                   2v\cdot z=2v\cdot y+k|v|^2
$$
gives $O(m/r)$ choices of $y$ on a line of lattice spacing $|v|$. Also $2v\cdot z\in\mathbb Z$, which restricts $v$ to a sublattice of index at least $d_z/2$ by reduction modulo $d_z$. Distinct primitive directions in this lattice, up to sign, have angular separation $\gg d_z/r^2$ by the determinant bound. Hence there are $O(1+r^2/d_z)$ choices of $v$. Separately, $|v\cdot z|\ll m|v|$ puts the directions in an interval modulo sign of length $O(m/|z|)$ if $z\ne0$. Even the full integer lattice then gives $O(1+r^2 m/|z|)$ choices. Summing over dyadic $r\le 2m$ bounds the pair count by $O(n(1+L/d_z))$ and, when applicable, by $O(n(1+Lm/|z|))$. These bounds prove (5).

## 3. Counting with a shrinking error

We record the details that allow the relative error in EP §2 to decrease. The parameter $a$ below tends to infinity with $a\le W$. Use
$$
    K=\left\lceil\frac{100\log a}{\log\log a}\right\rceil,\qquad
    \eta=\frac{1}{1000K},\qquad \delta=a^{-10}.                            \tag{6}
$$
In particular $\eta^{-1}=o(\log a)$. The lattice point $x$ is uniform in the grid or in a translate of an integer square of side comparable to $m$. At each split prime $p$ denote the two conjugate Gaussian prime ideals by the two sides. For a rational pin $z$ omit a pair if $z$ is nonintegral on either side. Otherwise a hit means $x-z$ is divisible on a specified side. Its probability under independent local residues is $1/p$. For a pair of pins use the same local residues, independently sampled at distinct prime ideals. The local model includes compatible residues modulo higher powers when required.

Take a cutoff $Y\to\infty$ with $Y\le L^4$. Call $p\le Y$ small and $Y<p\le n^\eta$ middle, always restricting to split primes. We use the following comparisons.

1. On the middle range, in block $2^{-j-1}\eta L<\log p\le 2^{-j}\eta L$, $j\ge0$, prescribe any hit and miss pattern with at most $2(K+j)$ hit sites, using one or two pins. A site is one side with either or both pins tested, and a hit specifies which pins hit. For a single pin one may instead use one site per rational prime with hit defined as either side hitting. Then the local hit probability is $2/p-1/p^2$.
2. For one pin we may also test the small range. Put $Y_0=\min(Y,L^{1/4})$. At $p\le Y_0$ allow an arbitrary joint event on the residues up to powers $u_p=\lceil4\log L/\log p\rceil$. If $Y_0<Y$, treat $(Y_0,Y]$ as one extra block with cap $2K$ and first-order tests as in part 1.

For every such pattern the grid count divided by the area is within a factor $1\pm O(\delta)$ of its independent probability, including when the events in parts 1 and 2 are combined. The same holds for nonnegative weighted sums of the patterns. A single additional power test at a site in the extra block may be imposed in place of its first-order test, using modulus norm at most $L^{10}$.

Here is a proof of the estimates, including control of patterns beyond the caps. Each block has bounded total local hit probability by Mertens, including the extra block since $\log(L^4)/\log(L^{1/4})=16$. Fix all prescribed hits, keeping their categories. On the remaining sites with prescribed misses apply inclusion-exclusion through order $2(K+j)$, using $j=0$ in the extra block. Write $V_j$ for the upper polynomial and $F_j$ for the unsigned term at the next order. The avoidance indicator on all these blocks lies between
$$
             \prod_j V_j-\sum_j F_j\prod_{i\ne j}V_i
                \qquad\text{and}\qquad \prod_j V_j
$$
by Bonferroni and telescoping. Use separate indices for the extra and first blocks. In the local model the survival probability per block is bounded below by a positive constant. The sum of the local errors is bounded by
$\sum_{j\ge0} O(1)^{2(K+j)+1}/(2(K+j)+1)!=O(\delta)$, also allowing the extra block. This gives the stated relative error in that model.

Each monomial uses a modulus dividing a product of norms at most
$$
 n^{\eta\sum_{j\ge0}(4K+4j+1)2^{-j}}
              (L^4)^{4K+1} L^{10}\prod_{p\le L^{1/4}}p^{2u_p}
                 < n^{1/5}
$$
for large $n$. Tile the square by squares with side that product for the given term. The Chinese remainder proportions are exact on complete tiles. Including full boundary tiles gives a relative error $O(n^{-3/10})$ on each term. The sum of unsigned local means divided by the desired local probability is at most $L^{O(1)}$, by expanding products of one plus the excluded proportions, and dividing by the avoidance probabilities. The fixed hit conditions and any small joint event appear as common factors. This proves the comparison, also when sites are left free.

For ordinary independent hits or lattice hits, the probability that some block exceeds $K+j$ hits is $O(\delta)$ by the union bound over subsets of $K+j+1$ hits and the same factorial estimate. We use two weighted versions.

* For a fixed allowed middle pattern, the lattice cost of exceeding the cap on the extra block is $O(\delta)$ times the local middle probability. Prescribe $K+1$ extra hits leaving the rest free and sum. Likewise the cost of any order at least two in the extra block is $O(L^{-1/4})$ times the local middle probability, by summing single second-power tests. Reaching any power $u_p$ on the small joint event costs $O(L^{-3})$ in the same units.
* For a single pin, let $N$ count middle hits with one site per rational prime. For $1/2\le t\le1$ write
$$
     \lambda=\sum_{Y<p\le n^\eta,\ p\ {\rm split}}(2/p-1/p^2),\qquad
                 Z(t)=\prod_p\big(1+(t-1)(2/p-1/p^2)\big)
                  =\exp\big((t-1)\lambda+O(1/Y)\big),                        \tag{7}
$$
where the product uses the same range and the pin is integral there. In units of $Z(t)$, the lattice mass with weight $t^N$ of a middle cap failure is $O(\delta)$. To see this, fix the indicated subset of hits and drop the weights there. On other sites majorize the product by the same Bonferroni upper polynomials with the hit indicators multiplied by $1-t$, valid by independent random thinning. The local means give at most a constant times $Z(t)$ times the product of the selected hit probabilities. The omitted factors of $Z(t)$ in that block have reciprocal product $O(1)$. The same modulus and boundary estimates apply. Sum the factorial tails as before. In particular $\mathbb E t^N\ll Z(t)$ without any cap, and an independent small event as in part 2 on $p\le Y_0$ can be included at its local cost. This last joint-event observation also holds for any $Y_0$ whose required residue modulus is $n^{o(1)}$ or $\le n^{1/20}$.

### The small-prime quantile

Suppose $v=\log\log Y+O(1)\to\infty$, $a\asymp v$. Let $S_z$ be the total order on both sides of all nonomitted small pairs for $x-z$, excluding $x=z$. For any nonnegative function $w_z$ of the middle pattern alone, zero off the caps in part 1, let $p_z$ be its independent mean. Then for a fixed large $C_1$ and some $c_1>0$,
$$
 \frac1n\sum_{\substack{x\in\mathcal B,\ x\ne z\\
       S_z>v+q_\rho\sqrt v+C_1}} w_z(x)
                   \le p_z(\rho-c_1/\sqrt v).                            \tag{8}
$$
This holds uniformly over $\rho$ in a compact subinterval of $(0,1)$. Indeed the local sum is stochastically bounded above by the sum of independent geometric orders on **all** small sides, with tail probability $p^{-e}$ at order $e$. The mean and variance are $v+O(1)$ by Mertens. The sum of third absolute centered moments is $O(v)$ by the geometric tails. Berry–Esseen gives uniform error $O(1/\sqrt v)$ in the normal approximation. Taking $C_1$ sufficiently large gives the indicated strict margin, with room for the errors in the first weighted comparison above. On the extra block count only first-order hits and discard second powers at that cost. On the smaller primes truncate at $u_p$ with the stated negligible error. This proves (8) by summing over the middle patterns.

Conversely if integral grid points are tested for **distinct** small split primes dividing their squared norm, their local count $S$ is the sum of independent Bernoulli variables of means $2/p-1/p^2$. It has the same Berry–Esseen estimate. Thus $S\ge v+q_\rho\sqrt v-C_1$ has local probability at least $\rho+c_1/\sqrt v$, and each individual atom has probability $O(1/\sqrt v)$. In particular
$$
 \mathbb E_{\rm loc}\big[2^{-S}1_{\{S\ge v+q_\rho\sqrt v-C_1\}}\big]
               \ll v^{-1/2}\exp(-hv-hq_\rho\sqrt v) .                      \tag{9}
$$
The factor $v^{-1/2}$ follows by summing a geometric series of atom bounds. Only first powers are needed in (9).

## 4. Families of size at least $n/M$

Put $v=\log\log\log M$ and assume
$$
                  \exp(\sqrt W)\le\log M\le\sqrt L .
$$
In particular $V/2\le v\le V$. Let $F_\rho(M)$ be the minimum, over the allowed targets and sets $Z$ of at least $n/M$ pins, of $\max_{z\in Z}D_z(U)$. For either convention on pins,
$$
       \log(R/F_\rho(M))
           =\alpha v+C_*\sqrt v+\tfrac12\log v+O_\rho(1).                   \tag{10}
$$

The bounded error is useful at the transition. A single shrinking sieve tolerance in (6) would allow an unbounded number of large prime factors. We condition on the small residues first. For each possible small order we can then choose a separate tolerance. The cost of a finer sieve away from the quantile is offset by fewer small-prime allocations.

### Conditioning on small residues

If any pin sees more than $R$ radii we are done with the lower bound. By (5) restrict to a common denominator $d\ll_\rho\sqrt L$ and retain a family $Z'$ of size $\gg n/(M\sqrt L)$ in the disk $|z|\ll_\rho m\sqrt L$. Put $Y=v^{20}\log M$, so $\log\log Y=v+o(1)$. Omit each split pair over $p\mid d$. At least one of its two sides is nonintegral at $z$ by minimality of $d$. At all other pairs $z$ is integral. Call the latter pairs active.

Split the grid into residue classes $\mathcal B_c$ modulo the integer
$$
       Q_0=\prod_{p\le Y,\ p\ {\rm split}}p^{u_p},
               \qquad u_p=\lceil4\log Y/\log p\rceil .
$$
The prime number theorem gives $\log Q_0=O(Y)=o(L)$. Each class has size $(1+O(Q_0/m))n/Q_0^2$. For fixed $z$ discard classes reaching order $u_p$ at any active small side. This costs $O(Y^{-3})$ in full-grid probability by the local geometric tails. At the remaining classes the small order $S_z$ from (8) is fixed. Keep those with
$$
              S_z\le s_0=\lfloor v+q_\rho\sqrt v+C_1\rfloor,\qquad
              j=s_0-S_z .
$$
The retained classes have full-grid probability at least $1-\rho+c_7/\sqrt v$ by the proof of (8). Moreover for each fixed $z$ and $j$ the classes with that index have probability $O(1/\sqrt v)$. Indeed the mean and variance of the local sum of independent active orders are $\asymp v$. The omitted reciprocal sum is $O(\log\log W+1)=o(v)$ by splitting divisors of $d$ at $W^2$ and using $\log d=O(W)$. Berry–Esseen bounds every atom by $O(1/\sqrt v)$ even when the mean changes. These bounds use only complete tiles and the negligible boundary error.

For class $c$ and $0\le j\le s_0$ let $Z_{c,j}$ be the pins of $Z'$ for which the class is retained with this index. This set is known before any middle tests. Write $\gamma_c=|U\cap\mathcal B_c|/|\mathcal B_c|$.

### A separate sieve for each index

For index $j$ use
$$
 K_j=K_0+\lceil100\log(j+2)\rceil,\qquad
 \eta_j=1/(1000 K_j),\qquad \delta_j=\delta_0(j+2)^{-10},
$$
where $\delta_0>0$ will be small and $K_0$ sufficiently large in terms of $\delta_0$. Choose one designated side at each active pair $Y<p\le n^{\eta_j}$, the same for every pin, and let $w_{z,j}$ be the indicator that there is no hit on any such side. Its local mean is
$$
      P_j=\prod_{\substack{Y<p\le n^{\eta_j}\\p\ {\rm split},\ p\nmid d}}
                   (1-1/p)\asymp\sqrt{\frac{\log Y}{\eta_j L}}.             \tag{11}
$$
Here $p>Y$ dividing $d$ have reciprocal sum $O(\log d/Y)=O(v^{-20})$. Within **each** $\mathcal B_c$ the lattice comparisons of §3 for one and two pins hold to relative error $O(\delta_j)$. Indeed the block with index $i$ uses truncation $2(K_j+i)$, so the factorial error sum is $O(\delta_j)$. The prescribed small modulus $Q_0=n^{o(1)}$ is coprime to the middle sites and the same tile bound applies. Conditioning on the class divides by its known proportion. Errors are uniform for $j=O(v)$.

For distinct $z,z'$ their joint local probability is at most $P_j^2 e^{2S(z,z')}$, where
$$
   S(z,z')=\sum_{\substack{\text{designated sides }\mathfrak p\\
                              \mathfrak p\mid d(z-z')}} 1/p .
$$
Only equal residues can increase the probability relative to independent tests. For any $Z''\subset Z'$ with $|Z''|\ge |Z'|/v^4$ use the exponential moment of EP §4. For fixed $z$ and Gaussian ideal $\mathfrak a$, at most $O(n L^2/\mathrm N\mathfrak a)$ other pins have $d(z-z')\in\mathfrak a$. These are distinct nonzero elements in a disk of radius $O(mL)$ of a square lattice of spacing $\sqrt{\mathrm N\mathfrak a}$. Consequently
$$
 \begin{aligned}
 \frac1{|Z''|}\sum_{z'\in Z'',\ z'\ne z}e^{Y S(z,z')}
 &\ll v^4 M L^{5/2}\prod_{\mathfrak p}
                \left(1+\frac{e^{Y/p}-1}{p}\right)\ll v^4 M L^{5/2},\\
 \frac1{|Z''|}\sum_{z'\in Z'',\ z'\ne z}e^{2 S(z,z')}
 &\le (O(v^4 M L^{5/2}))^{2/Y}=1+O(v^{-20}).
 \end{aligned}
$$
Expand the product over designated sides and use $Y\sum_{p>Y}p^{-2}=O(1)$ in the first line. The second uses Hölder and $\log M\ge W$.

Apply this with $Z''=Z_{c,j}$ when its size meets the requirement. On $\mathcal B_c$ the function
$$
                   f_{c,j}(x)=\frac1{|Z_{c,j}|}\sum_{z\in Z_{c,j}}
                                           \frac{w_{z,j}(x)}{P_j}
$$
has mean $1+O(\delta_j)$ and mean square at most $1+O(\delta_j)$, by the lattice comparison, the last displayed bound and $v^{-20}=o(\delta_j)$. The diagonal costs $O(1/(P_j |Z_{c,j}|))=o(\delta_j)$. Thus the mean of $1_U f_{c,j}$ on this class is at least $\gamma_c-O(\sqrt{\delta_j})$.

Give an arm $(z,x)$ weight $w_{z,j}(x)/P_j$ when its small class for $z$ is retained at index $j$, and zero otherwise. Multiply the last lower estimate by
$$
                  \frac{|\mathcal B_c|}{n}\frac{|Z_{c,j}|}{|Z'|}
$$
and sum over $c,j$. Empty or undersized pin sets may be ignored at total cost $O(v^{-3})$, since each class has $O(v)$ indices. The main term with $\gamma_c$ at all indices is the probability that $x\in U$ and its class is retained, for independent uniform $x\in\mathcal B$, $z\in Z'$. It is at least $c_7/\sqrt v$ by the two densities. For each $j$, the displayed coefficients summed over $c$ are $O(1/\sqrt v)$ by the atom estimate above. Thus the total remaining error is $O(\sum_j\sqrt{\delta_j}/\sqrt v)$, less than half the main term by choice of $\delta_0$. The comparison constants in these errors are independent of $\delta_0$, by choosing $K_0$ to make the factorial sum at most $\delta_j$ and then taking $n$ sufficiently large. Therefore some pin has total retained weight $\gg_\rho n/\sqrt v$ on $U$. Zero displacement may be removed at cost $O(\sqrt L)$.

For a fixed positive radius, $(x-z)\overline{(x-z)}$ fixes each split valuation sum. An omitted pair has one prescribed negative valuation and hence both orders fixed. Nonsplit orders are fixed as well. On active small pairs $S_z$ and therefore $j$ are fixed. The number of allocations there is at most $2^{s_0-j}$ since $e+1\le2^e$ for each total order $e$. The active middle allocations are forced by avoidance on the designated side. Above $n^{\eta_j}$ the total active order is $O_\rho(1/\eta_j)$ by (5) applied to the norm of $d(x-z)$, so there are $\exp(O_\rho(K_j))$ allocations. Each list determines a displacement up to the four Gaussian units. Thus the weight at this radius is
$$
          \ll 2^{s_0-j}\exp(O_\rho(K_j))/P_j
                    \ll_\rho 2^{s_0}\sqrt{L/\log Y}.
$$
The second bound holds since $K_j=O_\rho(1)+O(\log(j+2))$. Dividing the retained weight gives the lower bound in (10), using $\log\log Y=v+o(1)$.

### Matching construction

Take $Y=c\log M$ for a small fixed $c>0$ and let $Q$ be the product of the split primes through $Y$. Then $\log\log Y=v+o(1)$ and $Q\le M^{1/4}$ by the prime number theorem. The pins $Z=\mathcal B\cap Q\mathbb Z^2$ number $\gg n/\sqrt M$. Keep all $x$ with $S(x)\ge v+q_\rho\sqrt v-C_1$ in the notation of (9), counting every tested prime at zero. All pins are included. Complete tiles of side $Q$ give the local law and the boundary error is $O(Q/m)=o(1/\sqrt v)$ in probability, so this set has the required size.

At any such pin the small-prime tests at $x-z$ coincide with those at $x$. Each represented positive squared radius has at least $2^{S+N}$ Gaussian representations by unique factorization, where $N$ counts distinct middle prime divisors. All these representations occur in $[-2m,2m]^2$ with the same $S,N$. Hence
$$
 D_z(U)\le\sum_{u\in[-2m,2m]^2\cap\mathbb Z^2}
              2^{-S(u)-N(u)}1_{\{S(u)\ge v+q_\rho\sqrt v-C_1\}} .
$$
For this upper bound we can use a smaller fixed $c$ so $Q\le n^{1/20}$. Use a sufficiently large fixed $K$ and thus fixed $\eta$ for the upper bound (7), which only needs a bounded relative error. With $t=1/2$ the joint-event version of (7) and (9) bound this by
$$
              O\left(n\sqrt{\frac{\log Y}{\eta L}}\,
                     v^{-1/2}e^{-hv-C_*\sqrt v}\right).
$$
This proves the other side of (10). In particular the error in (10) is uniform over the stated range, also for density in a compact subinterval of $(0,1)$.

### Inversion

If $\Delta\to-\infty$ take two values
$$
             v_\pm= V+\Delta/\alpha\pm C_8
$$
with sufficiently large fixed $C_8$ depending on $\rho,A,B$, and choose $M_\pm$ by $\log\log\log M_\pm=v_\pm$. Both satisfy the stated size restrictions. In (10) the difference between $\sqrt{v_\pm}$ and $\sqrt V$ is $O(1)$ and $\log v_\pm=\log V+o(1)$. Hence $F_\rho(M_-) > T(A,B)> F_\rho(M_+)$ for large $n$. Sandwich $E$ between $n/M_+$ and $n/M_-$ up to rounding. This proves (3), and (2) follows by exponentiating once.

## 5. Sparser families and the extra Gaussian tail factor

Suppose now $\Delta\to+\infty$. Use $a=V$ in (6). Take any $r$ in the range $c_2\log V\le r\le c_3\sqrt V$ for fixed positive constants $c_2,c_3$. Write
$$
       M_r=\sqrt{W r},\qquad
       \Lambda(r)=\alpha V+C_*\sqrt V+\tfrac12\log V+r+\tfrac12\log r .
$$
We show that at a family size with logarithm $bW-hM_r$ up to $O(V)$, the relevant radius scale is $R\exp(-\Lambda(r)+o(\log V))$.

### A lower bound at one pin

For a family of candidate pins assume again that all see at most $R$ radii. Use $Y=L^4$ and count **individual sides** hit on the middle range, calling this count $N'$. All middle pairs are integral by (5). Use weight $w_z(x)=2^{-N'}$ if the block caps $K+j$ hold and
$$
  \mu/2+\sqrt{\mu r}\le N'\le \mu/2+\sqrt{\mu r}+\sqrt{\mu/r},
   \qquad \mu=2\sum_{Y<p\le n^\eta,\ p\ {\rm split}}1/p
                        =W-V+\log\eta+O(1).
$$
Otherwise use zero. The independent mean $P$ satisfies
$$
                      P\asymp e^{-\mu/2-r}/\sqrt r.                       \tag{12}
$$
Replace the independent Bernoulli variables by Poisson variables with matching means, at absolute error $O(\sum_{p>Y}p^{-2})=O(L^{-4})$ in variation by coupling. The weight contributes $e^{-\mu/2}$ and changes the Poisson mean to $\mu/2$. Throughout the chosen interval Stirling's formula gives atoms of order $e^{-r}/\sqrt\mu$. Indeed the exponent at a displacement $s$ from $\mu/2$ is $s^2/\mu+O(s^3/\mu^2)=r+O(1)$, uniformly since $r^{3/2}=o(\sqrt\mu)$. Given the total, each block has binomial count of bounded mean. The sum of conditional cap failure probabilities is $O(\delta)$ by the same factorial estimates as in §3. Summing the interval gives (12). The interval width is important when $r$ grows.

For two distinct pins the independent-residue joint mean is $P^2+O(L^{-3})$. As in EP §3, sites with equal residues divide a nonzero cleared difference of norm $n^{O(1)}$ and thus have reciprocal sum $O(L/Y)$. On other common sites the variation distance from independent hits is $O(1/p^2)$. Apply §3 on the joint patterns. Since $L^{-3}=o(\delta P^2)$, if
$$
                    |Z|\ge V^{12}\max w_z/P ,
$$
the same mean square calculation as in §4 gives mass at least $nP(\rho-O(V^{-5}))$ on $U$ averaged over pins. This size requirement holds whenever
$$
                     \log|Z|\ge bW-hM_r+C_4 V                             \tag{13}
$$
for a sufficiently large constant $C_4$, by (12) and $\mu=W+O(V)$.

By (8) with $v=V$, after removing $x=z$ and the small-prime upper tail some pin retains weight $\gg nP/\sqrt V$. We can also discard any hit of order two or more on an active middle side, at a cost $O(n/Y)=o(nP/\sqrt V)$ per pin by direct single congruence counts. Now $N'$ is fixed at each positive radius on the retained set since all middle orders are zero or one. The factor $2^{-N'}$ pays for all middle allocations. As in §4, any one radius has total weight
$\ll\exp(hV+C_*\sqrt V+O(1/\eta))$. This proves
$$
                \max_{z\in Z}D_z(U)\ge R\exp(-\Lambda(r)-o(\log V))          \tag{14}
$$
whenever (13) holds.

### Matching construction for (14)

Take $Y=cL$ with $c>0$ small enough that the product $Q$ of all small split primes is at most $n^{1/20}$. Start with the small-prime set in §4 using $v=V$. It has density at least $\rho+c_5/\sqrt V$. Put
$$
        \lambda=\sum_{Y<p\le n^\eta,\ p\ {\rm split}} (2/p-1/p^2)
                        = W-V+\log\eta+O(1),\qquad
        t=1/2+\sqrt{r/\lambda},\quad J(t)=1-t+t\log t .
$$
Choose $\lfloor V^{-1}e^{J(t)\lambda}\rfloor$ distinct pins on $Q\mathbb Z^2$ in the grid. This is possible since
$$
                   J(t)\lambda=bW-h M_r+O(V)
$$
by Taylor expansion, and the candidate grid contains at least a fixed power of $n$ points. Discard targets for which $N(x-z)<t\lambda$ at any chosen pin, now counting **distinct middle prime divisors of the squared norm** as in (7). Each such event costs $O(e^{-J(t)\lambda})$ in full-grid probability by the moment $t^N$ in (7). Thus the union costs $O(1/V)$ and the remaining density is still at least $\rho$. Add back the chosen pins.

For an individual pin, before the additions the representation upper bound of §4 gains the restriction $N\ge t\lambda$. We claim the weighted middle factor, also in the presence of an arbitrary prescribed set of small residues modulo $Q$, is
$$
       \mathbb E\big[2^{-N}1_{\{N\ge t\lambda\}}\big]
                 \ll r^{-1/2}\exp(-I(t)\lambda),
        \qquad I(t)=J(t)+ht,                                               \tag{15}
$$
where inclusion of a small event on the left multiplies the right by its independent probability. This is on the enlarged square of representations.

Indeed, write $2^{-N}=t^N(2t)^{-N}$. For the middle cap failures use (7) to pay $O(\delta)Z(t)(2t)^{-t\lambda}$, times that small probability. On the remaining patterns use §3 and sum under the independent law tilted by $t^N/Z(t)$. Its hit probabilities are
$$
                 \frac{t(2/p-1/p^2)}{1+(t-1)(2/p-1/p^2)}.
$$
The variance of their sum is $\asymp\lambda$ and the sum of third absolute centered moments is $O(\lambda)$. Each atom is therefore $O(\lambda^{-1/2})$ by Berry–Esseen. Summing the geometric series for $(2t)^{-N}$ over the retained totals gives an upper bound
$$
             O\left(\frac{Z(t)(2t)^{-t\lambda}}
                             {\sqrt\lambda(1-1/(2t))}\right).
$$
Since $1-1/(2t)\asymp\sqrt{r/\lambda}$ and $\delta=o(1/\sqrt r)$, this proves (15).

Combine (9) and (15), using $I(t)\lambda=\lambda/2+r+o(1)$. There are only $L^{O(1)}$ added pins. Consequently
$$
             \max_{z\ {\rm chosen}}D_z(U)\le R\exp(-\Lambda(r)+o(\log V)),
                 \qquad \log|Z|\ge bW-h M_r-O(V).                        \tag{16}
$$
The two factors $V^{-1/2}$ and $r^{-1/2}$ come respectively from the small-prime quantile and the middle-prime tail.

### Inversion

For fixed sufficiently small $\epsilon>0$ take
$$
                r_\pm=\Delta-\tfrac12\log\Delta\pm\epsilon\log V .
$$
Both are in the stated range for $r$, and $r_\pm+\tfrac12\log r_\pm=\Delta\pm\epsilon\log V+O(1)$. Apply (13)–(14) at $r_-$ to bound the number below (1) from above, and (16) at $r_+$ to bound it from below. The $O(V)$ errors in $\log|Z|$ cost $o(1)$ in $(bW-\log|Z|)^2/(h^2 W)$ because $r=O(\sqrt V)$. Let $\epsilon$ decrease to zero. This gives (4).

## 6. A finer estimate at one prescribed pin

The same strip mass also gives an additional log term in EP §9. For fixed $0<\rho<1$ we have
$$
       \log\frac n{\min_{U,\ z\in U}D_z(U)}
           =hW+C_*\sqrt W+\tfrac12\log W+o(\log W).                        \tag{17}
$$
Here $U$ ranges over subsets of $\mathcal B$ of size at least $\rho n$.

Use $a=W$ in (6), and consider the split primes up to $n^\eta$. For a displacement from a grid pin let $N_1$ count distinct such primes dividing the squared norm, and $N_2$ count with multiplicity. On the full grid, uniformly in the pin, each of $N_1,N_2$ has a distribution function within $O(1/\sqrt W)$ of that of a normal random variable with mean
$$
                       W+\log\eta
$$
and variance $W$. We may assign zero displacement any value at cost $1/n$. This approximation also holds in the enlarged square of §4.

To check it, split at $Y=L^{1/4}$ in §3. Use all the small prime powers up to $u_p$ and the capped middle patterns. The ignored probability is $O(\delta+L^{-3})$, plus $O(1/Y)$ for middle second powers if counting orders on individual sides. The latter bound uses single congruences of modulus norm $p^2\le n^{2\eta}$. For $N_1$ use either-side hits, and for $N_2$ use both individual side orders. The comparison of §3 applies to every event in the retained patterns, giving the local distribution up to these errors. Locally $N_1$ is a sum of independent Bernoulli variables, $N_2$ a sum of independent geometric variables. Both have mean and variance $W+\log\eta+O(1)$ by Mertens and summed third absolute centered moments $O(W)$. Berry–Esseen gives the claimed result since replacing the variance by $W$ costs $O((1+|\log\eta|)/W)$ uniformly in the distribution functions.

For a lower bound, the full grid probability of $N_2\le W+\log\eta+q_\rho\sqrt W+C_6$ is at least $1-\rho+c_6/\sqrt W$ for suitable constants. Thus at least $\gg n/\sqrt W$ points of $U$ satisfy the cutoff. The larger split primes have total order $O(1/\eta)$ for every nonzero displacement. Each represented radius satisfying the cutoff has at most $\exp(hW+C_*\sqrt W+o(\log W))$ representations. For the upper construction at zero keep the points with $N_1\ge W+\log\eta+q_\rho\sqrt W-C_6$ and adjoin zero. This meets the density requirement. Every represented radius has at least $2^{N_1}$ representations in the enlarged square. Each atom of $N_1$ there is $O(1/\sqrt W)$ in probability, so the sum of $2^{-N_1}$ above the cutoff is at most
$$
                  O(n/\sqrt W)\exp(-hW-C_*\sqrt W+o(\log W)).
$$
This proves (17).

## 7. Rooted graphs

Fix a connected simple graph $G$ with $u$ vertices and a specified root. Let $k$ be its number of bridges and $j$ the number of bridges incident to the root. Let $D_{G,z}(U)$ count the ordered edge-length records of injective drawings into $U$ with root at $z\in U$.

First the worst prescribed root satisfies
$$
 \log\frac{n^{u-1}}{\min_{U,z\in U} D_{G,z}(U)}
     =\left(\frac{k-j}{2}+jh\right)W+jC_*\sqrt W+
                    \frac j2\log W+o(\log W).                              \tag{18}
$$
Indeed EP (10) bounds $D_{G,z}(U)$ above by a constant times
$n^{u-1}L^{-(k-j)/2}(D_z(U)/n)^j$ and below by this expression times $(\log W)^{-O_G(1)}$ up to constants. This log error is $o(\log W)$, so (17) proves (18).

Suppose $j\ge1$. Define $E_G$ like $E$, counting pins in $U$ at which
$$
             D_{G,z}(U)<n^{u-1}L^{-(k-j)/2}(T(A,B)/n)^j .                  \tag{19}
$$
Then **(3)–(4) hold for $E_G$ with $o(\log V)$ in place of the bounded error in (3)**. At $A=C_*,B=0$ this gives $\log\log(n/E_G)=W V^{-1/(2\alpha)+o(1)}$. In particular $T(A,B)$ in (19) contributes a factor $V^{-jB}$, so the new transition in the graph threshold uses $V^{-j/2}$.

For the examples the upper side of EP (10) suffices. For the other direction, the factor in its lower bound could affect the coefficient of $\log V$. We reduce that loss by allowing a slight decrease in target density. Start with $U_0=U$. For each $i=1,\ldots,u$ retain only the pins in $U_{i-1}$ seeing
$$
                    \gg R\exp(-o(\log V))
$$
radii into $U_{i-1}$. We may arrange that $|U_i|\ge |U_{i-1}|-O(n/V^2)$. In fact use EP (3) with parameter $V^2$ on $U_{i-1}$, of density at least $\rho/2$. Its factor $G_C(\log\log(V^2))$ has logarithm $o(\log V)$. For large $n$ the exceptional bound in that statement is $O(n/V^2)$.

Place the components after deleting the bridges starting from the root. Use the [prescribed bridgeless estimate](../separated-bridges/core-root.md) as in EP §9, with each new component's attachment fixed and every other vertex chosen in the current pool. It gives $\gg_G n^{w-1}$ internal records for a component of size $w$ avoiding the bounded set of previously used sites. Start with pool $U_u$. For every bridge incident to $z$ choose its other endpoint in $U_u$ in one way per distinct length. For any other bridge from a vertex placed in $U_i$, choose its endpoint in $U_{i-1}$ using the defining property of $U_i$ and use the larger pool $U_{i-1}\supseteq U_i$ in the new component. There are enough layers since a path crosses fewer than $u$ bridges. Used positions cost only boundedly many labels, negligible also at the root by (17) at density $\rho/2$ applied after adjoining the root, which changes no positive radii. Distinct partial records remain distinct. Thus
$$
            D_{G,z}(U)\gg_G n^{u-1}L^{-(k-j)/2}
                   (D_z(U_u)/n)^j\exp(-o(\log V)).
$$
The pin may be outside $U_u$, which is why the upper bounds on exceptional counts in the whole plane are useful. In (8) the altered density changes $C_*$ by $O_G(V^{-2})$, negligible at the precision of (3)–(4). Equivalently, the upper proof may use the same quantile cutoff and the mass margin $\gg 1/\sqrt V$ despite this deletion. The factors $\exp(o(\log V))$ can be absorbed by using $B\pm\epsilon$ and then taking $\epsilon$ to zero in the two inversions. This proves the assertion for (19).

## 8. At the next boundary

There is also a qualitative answer at the new pair $A=C_*, B=1/2$. For single pins into the dense square,
$$
   n\exp\big(-(1+o(1))L^{1/10}\big)\ \le\ E_\rho(C_*,1/2),
    \qquad
   \log\log\log(n/E_\rho(C_*,1/2))=V+O_\rho(1).                            \tag{20}
$$
In particular the count is still $n^{1-o(1)}$. The first bound gives $\log\log(n/E)\le W/10+o(1)$. For the reverse order take $\log M=L^\xi$ in (10), with sufficiently small fixed $\xi>0$. Then $v=V+\log\xi$ and the uniform bounded error is absorbed by $-\alpha\log\xi$, so $F_\rho(M)>T(C_*,1/2)$. This gives $\log\log(n/E)\ge \xi W$ up to rounding. The argument below needs constants beyond (10). We retain the geometry of pins near the center of the square and count sums of two squares directly.

### A small-prime cutoff with the rounding term

Take $Y=L^{1/10}$ and include all split primes $p\le Y$ in the product $Q$. Thus $\log Q=(1/2+o(1))L^{1/10}$. Put
$$
 \begin{aligned}
 M_1&=\lim_{y\to\infty}\left(\sum_{\substack{p\le y\\p\equiv1\bmod4}}1/p
                                    -\tfrac12\log\log y\right),&
 S_2&=\sum_{p\equiv1\bmod4}1/p^2,\\
 \mu&=\sum_{\substack{p\le Y\\p\equiv1\bmod4}}(2/p-1/p^2)
                        =V-\log 10+2M_1-S_2+o(1),&
 q&=q_\rho .
 \end{aligned}
$$
Use the small count $S(x)$ of distinct such divisors of $|x|^2$, counting all at zero. Set
$$
         k=\left\lfloor\mu+q\sqrt V+\tfrac13+q^2/6-1/100\right\rfloor .
$$
Take $U$ to consist of all grid points with $S(x)\ge k$. We claim $|U|\ge\rho n$ eventually.

We give the requisite local normal calculation. For a sum $J$ of independent Bernoulli variables of probabilities $2/p-1/p^2$, or $2/(p+1)$, on these split primes, its mean $\mu_J$, variance and third cumulant are all $V+O(1)$ since the squared probabilities are summable. With $\phi$ the standard normal density, uniformly over integers $j$,
$$
 \Pr(J=j)=\frac{\phi(y)}{\sqrt V}
       \left(1+\frac{y^3-3y}{6\sqrt V}\right)+O(V^{-3/2}),
                  \qquad y=(j-\mu_J)/\sqrt V .                            \tag{21}
$$
Indeed for $|u|\le\pi\sqrt V$ the centered characteristic function at $u/\sqrt V$ is bounded by $e^{-c u^2}$, by multiplying the squared moduli $1-4a_p(1-a_p)\sin^2(u/(2\sqrt V))$ with $a_p$ the Bernoulli probabilities. For $|u|\le\log V$ Taylor expansion of the logs gives
$$
 -u^2/2+(iu)^3/(6\sqrt V)+O((u^2+u^4)/V).
$$
The remainder of order four per summand is $O(a_p u^4/V^2)$ since the log derivatives near zero are $O(a_p)$. Exponentiating replaces the characteristic function by $e^{-u^2/2}(1+(iu)^3/(6\sqrt V))$ with integrated absolute error $O(1/V)$, using the Gaussian tails outside this interval. Lattice Fourier inversion proves (21).

For the first choice of probabilities this gives
$$
 \Pr(J<k)=\Phi(q)+\frac{\phi(q)}{\sqrt V}
   \left(k-\mu-q\sqrt V-\tfrac12+\frac{1-q^2}{6}\right)+o(V^{-1/2}).
$$
In fact sum (21) through $k-1$ using unit cells centered at the integers, so the final boundary is $k-1/2$. On $|y|\le\log V$ the total error from (21) and midpoint quadrature is $O((\log V)/V)$. The omitted tails are negligible by the exponential moment bound for a Bernoulli sum, giving $e^{-c(\log V)^2}$, and the Gaussian bound. Integrating $(y^3-3y)\phi(y)$ gives $(1-y^2)\phi(y)$. The parentheses are at most $-1/100$. The local model is accurate to $O(Q/m)$ in probability on the grid, proving the density claim.

Every pin $z$ in $Q\mathbb Z^2$ in the square of side $m/L$ centered at the grid center belongs to $U$. There are $(1+o(1))n/(L^2Q^2)=n\exp(-(1+o(1))L^{1/10})$ such pins, since $\log L=o(L^{1/10})$. All their positive squared radii are sums of two squares up to $X=(1/2+O(1/L))n$ and have at least $k$ of these small prime divisors.

### Counting the available squared radii

Let $\mathcal R(X)$ count positive sums of two squares up to $X$. We use the classical estimate
$$
     \mathcal R(X)=K_{\rm LR}\frac{X}{\sqrt{\log X}}
             (1+O(1/\log X)),\qquad
   K_{\rm LR}=2^{-1/2}\prod_{p\equiv3\bmod4}(1-p^{-2})^{-1/2}.
$$
For the remainder used here one may apply the Selberg–Delange theorem (G. Tenenbaum, *Introduction to Analytic and Probabilistic Number Theory*, Ch. II.5) with exponent $1/2$. The generating Dirichlet series squared is
$\zeta(s)L(s,\chi_4)(1-2^{-s})^{-1}\prod_{p\equiv3\bmod4}(1-p^{-2s})^{-1}$, by the sum-of-two-squares criterion. The last product converges absolutely for $\Re s>1/2$, and the standard zero-free region for the fixed character gives the required analytic continuation of the remaining factor after division by $\zeta(s)$. The leading term uses $L(1,\chi_4)=\pi/4$.

Among these representable integers the small divisibility indicators have a joint law within $O(W^{O(1)}/L)$ in total variation of independent Bernoulli variables of parameters $1/p$. Indeed for each $d\mid Q$ the joint hit probability is $\mathcal R(X/d)/\mathcal R(X)$ since removing split prime factors preserves representability. The difference from $1/d$ is $O((1+\log d)/(dL))$ uniformly since $\log Q=O(L^{1/10})$. Inclusion-exclusion for all exact patterns counts this error at most $2^{\omega(d)}$ times. Its sum is bounded by a constant times
$$
         L^{-1}\prod_{p\mid Q}(1+2/p)\left(1+\sum_{p\mid Q}2\log p/p\right)
             \ll W^{O(1)}/L
$$
by Mertens. This error is negligible even relative to the tail being counted.

Under that independent law, tilting by two to the number of hits has normalizing constant $\prod_{p\mid Q}(1+1/p)$ and gives probabilities $2/(p+1)$. By (21) the desired tail probability under the original independent law is
$$
            \prod_{p\mid Q}(1+1/p)\,2^{-k}
                       \frac{2\phi(q)+o(1)}{\sqrt V}.
$$
Indeed each fixed atom at $k+j$, $j\ge0$, has tilted probability $(\phi(q)+o(1))/\sqrt V$, and all atoms are $O(1/\sqrt V)$, permitting summation against $2^{-j}$.

Since $\prod_{p\mid Q}(1+1/p)\le\exp((V-\log 10)/2+M_1+o(1))$, the ratio of the resulting upper bound for $D_z(U)$ to $T(C_*,1/2)$ is at most
$$
 K_{\rm LR}\phi(q)\exp\left(
      \alpha\log 10+(1-2h)M_1+
            h(S_2+2/3-q^2/6+1/100)\right)+o(1).                            \tag{22}
$$
Here $X/n=1/2+o(1)$ cancels the factor two in the tail. The floor in $k$ was charged a full unit.

To get a strict bound below one at $Y=L^{1/10}$, use $-\log(1-x)\le x/(1-x)$ for $0\le x<1$. Thus
$$
 \log K_{\rm LR}
   \le -\frac h2+\frac12\sum_{j\ge0}\frac1{(4j+3)^2-1}
   =-\frac{3h}{8}.
$$
Indeed the summand is $\frac14((2j+1)^{-1}-(2j+2)^{-1})$, giving the alternating harmonic series. Similarly,
$$
 S_2\le\sum_{j\ge1}(4j+1)^{-2}
       \le\frac1{25}+\frac1{81}+\frac1{169}
                     +\int_3^\infty (4x+1)^{-2}\,dx<0.078 .
$$

We also use $M_1>-1/2$. The Mertens constant for all primes is $\gamma-\sum_p\sum_{a\ge2}(a p^a)^{-1}>0$ by $\gamma>1/2$ and the bound $\frac12\sum_{n\ge2}1/(n(n-1))=1/2$. Twice $M_1$ is this constant minus $1/2$ for the prime two, plus $\sum_p\chi_4(p)/p$. This last sum equals $\log(\pi/4)-\sum_{p\ {\rm odd}}\sum_{a\ge2}\chi_4(p)^a/(a p^a)>-1/2$ by the Euler product at one and the same bound starting at three. Since $\phi(q)<0.4$, $h<0.694$ and $\log 10<2.303$, the constant in (22) is at most
$$
 0.4\exp\!\left(0.194\cdot2.303+0.194
                +0.694(0.078+2/3+1/100-3/8)\right)<0.99 .
$$
The [rational check](check_critical_pins.py) certifies the last inequality. This proves (20).

Both estimates in (20) hold for stars rooted at their center, since their records lie between the falling factorial $(D_z(U))_j$ and $D_z(U)^j$. For the upper count use (10) with $\xi$ sufficiently small that its radii bound exceeds $2T(C_*,1/2)$. For arbitrary graphs the constant in the upper side of EP (10) need not fit inside the margin of (22). We make no such endpoint claim about them.

## 9. Remaining questions and checks

These results concern fixed positive density in a square grid. They give no unconditional solution of strong Erdős #604 for arbitrary planar sets. The choice of $\eta$ in (6) leaves an error of order at most $\log V/\log\log V$ from uncontrolled large prime allocations near the transition. At $(A,B)=(C_*,1/2)$ can one determine the limiting behavior of $\log\log(n/E)/W$? Section 8 bounds this ratio between a positive constant and $1/10+o(1)$. For the single-root expansion (18), a further term could require tracking rounding at the quantile.

[Exact checks](check_critical_pins.py) · [Recorded output](critical-pins-results.txt). These check the direction counts, simultaneous local tests, conditional weights in separate strips, weighted tails, the finite family optimizations, the transfer to representable integers and the coefficient bound (22). They cannot certify the limiting estimates.
