# Overlapping Gaussian steps and intervals of prime orders

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Gaussian steps](gaussian-steps.md) · [Step heights](step-heights.md) · [Checks](check_step_intervals.py) · [Output](step-intervals-results.txt)

## 1. A case with unrestricted overlap

Write $[M]^2=\{s+it:0\le s,t<M,\ s,t\in\mathbb Z\}$ and use Gaussian height $h((b+ic)/l)=\max(|b|,|c|,l)$ in relatively prime integral coordinates with $l>0$. At each split rational prime $p\equiv1\bmod4$ label the two Gaussian orders $v_1,v_2$ once and for all, normalized by $v_h(p)=1$. The prime will be understood locally. Take order $+\infty$ for zero.

Fix $0<\delta,\epsilon<1$ and $A\ge1$. Suppose after a common similarity
$$
          P\subset\bigcup_{i=1}^m(a_i+g_i[M]^2),\qquad
          n=|P|\ge\max(2,\delta mM^2),\qquad m\le M^{2-\epsilon},
$$
where $0\ne g_i\in\mathbb Q(i)$, $h(g_i)\le M^A$, and $a_i\in\mathbb Q(i)$. Assume at every split prime, for $h=1,2$,
$$
                0\le e_{ih}=v_h(g_i)\le v_h(a_i).                          \tag{1}
$$
For the sets $E_i$ of split primes where $e_{i1}+e_{i2}>0$, assume the uniform tail condition
$$
                 \lim_{H\to\infty}\sup_{M,i}
                    \sum_{\substack{p\in E_i\\p>H}}\frac1p=0.              \tag{2}
$$
There is **no restriction on intersections** of the $E_i$, or on the powers beyond the step height. For example, the steps may have arbitrary supports in a fixed set of split primes with convergent reciprocal sum. They may also use arbitrary overlapping sets of split primes above $c\log M$ for a fixed $c>0$, since the log norm budget allows only $O_{A,c}(\log M/\log\log M)$ such primes. One can take arbitrary integer translates in each grid's own coordinates. More generally (1) imposes no denominator condition at inert or ramified primes.

**Claim.** If $D_x$ counts the positive distances from $x$ into $P$, then
$$
                         \sum_{x\in P}D_x\gg n^2/\sqrt{\log(2n)},           \tag{3}
$$
with constants depending only on the fixed parameters and the rate in (2). If also $h(a_i)\le M^A$ for every $i$, we can drop the restriction on $m$ altogether.

The proof uses the sieve of [Step heights §5](step-heights.md) (ST). For unbounded shift heights it also uses the rational displacement deletion of [Gaussian steps §2](gaussian-steps.md) (GS) and [Parabola §§2–3](parabola.md). The argument below is conditional on these proof candidates. It does not use the residue transfer in GS §§6–7.

At a fixed pin and length, each split prime gives an interval of possibilities for the first order of a displacement after adjusting for small excesses. Among any three targets two must agree on a substantial part of the total interval widths, measured by the shortfall of their gaps from the widths. If the target steps differ greatly in opposite directions, use the pin and one target as the two inputs. Otherwise use **both targets as inputs** and recover the pin. In the latter count the shortfall forces divisibility conditions involving only primes on a known input. This addresses the missing free digit in GS §8 when both steps are nonunits.

## 2. Selecting arms with controlled orders

Assign each site to one containing piece. Retain pieces with at least $\delta M^2/2$ assigned sites, keeping at least $n/2$ sites. We keep the original $n,m$ in estimates. Write $x,y,z$ for sites and also use these subscripts for their assigned pieces, for example $e_{xh}$ and $E_y$. A positive arm is an ordered pair of distinct sites $x,y$ with $x$ the pin. Put
$$
             l_{yh}=\min(e_{xh},e_{yh}),\qquad
             f_{yh}=v_h(y-x)-l_{yh}\ge0.                                 \tag{4}
$$
The notation suppresses $x,p$. The inequality follows from (1). The same notation applies to a second target $z$.

Choose a small constant $\kappa>0$ with $12\kappa<1$. Take $X=M^\theta$ for sufficiently small fixed $\theta<\kappa/2$, and a sufficiently large fixed $H$ depending also on (2). We work for sufficiently large $M$ throughout. For bounded $M$, even when $m$ is unrestricted, the bounded-height version has only boundedly many possible sites in the given normalization.

### Sieve estimates

For $H<p\le X$ split and $p\notin E_x\cup E_y$, require $v_1(y-x)=0$. This excludes one affine congruence on the two index vectors, with a unit coefficient on **each** vector, by (1). Use
$$
                 \Omega=\prod_{H<p\le X,\ p\ {\rm split}}(1-1/p)
                              \asymp_H 1/\sqrt{\log(2M)}
$$
by Mertens' theorem in the two reduced classes modulo four. Omitting primes of $E_x\cup E_y$ changes this product by a bounded factor tending uniformly to one with $H$, by (2). ST (15) gives at least $c_\delta\Omega M^4$ passing pairs of assigned sites per pair of retained pieces. Coincidences cost at most $M^2$ pairs. The upper bound on full boxes is $O(\Omega M^4)$. These estimates hold for the local congruences regardless of the sizes of the shifts, since only their local residues enter the sieve.

We record the upper versions used below for any two input pieces. Impose one affine exclusion modulo each split $H<p\le X$ off the union of their supports, with arbitrary constant terms and a unit coefficient in each block. At primes outside this sieve allow also affine congruences on the two Gaussian indices with combined probability $1/N$ under uniform residues. Here $N$ is a product of Gaussian prime norms with multiplicity, counting a congruence through $j$ digits on one side of $p$ as $p^j$. We use systems with one primitive congruence on each specified side, independent because the two split projections are independent over Gaussian indices. For $N\le M^\kappa$ the full-box count is
$$
                              O(\Omega M^4/N).                            \tag{5}
$$
Indeed take the nonnegative upper polynomial of ST §5 with frequency denominators at most $M^\kappa$. Multiply by the indicator of these extra conditions. The mean is $O(\Omega/N)$ by coprimality, bounding all Fourier coefficients by nonnegativity. There are $O(M^{10\kappa})$ rational four-coordinate frequencies of common denominator at most $M^{2\kappa}$, and a nonzero one sums to $O(M^{3+2\kappa})$ on the full box. This proves (5). If $N>M^\kappa$, relax one digit at a time to obtain a subproduct between $M^{\kappa/2}$ and $M^\kappa$, unless some prime exceeds $M^{\kappa/2}$. In that event keep just one digit at that prime and drop all tests. Fix one input and vary the other with unit coefficient on the chosen side. One coset of a Gaussian prime of norm $p$ costs $O(1+M^2/p)$ indices by spacing. Thus in either event the count for $N>M^\kappa$ is
$$
                            O(M^{4-\kappa/2}).                            \tag{6}
$$

### Removing excesses

For every $p>H$ in $E_x\cup E_y$ require $f_{y1}=f_{y2}=0$. Indeed $f_{yh}\ge j$ is one primitive affine congruence of probability $p^{-j}$ after dividing on that side by $p^{l_{yh}}$, since a step attains that minimum. For $j=1$ the sum of (5) over these primes and sides costs an arbitrarily small multiple of $\Omega M^4$ per pair by (2). The larger primes cost $o(\Omega M^4)$ by (6), since each support has size $O_A(\log M)$. Take $H$ sufficiently large for the lower bound to survive.

For split primes $p\le H$, keep both $f_{yh}$ below a sufficiently large fixed integer $F$ by (5) with $j=F$. This still leaves $\gg\Omega n^2$ arms. Record the exact two excesses at these finitely many primes at cost $O_{H,F}(1)$ groups per pin and length. All further groupings refine these records.

## 3. Which order differences can occur?

We want only boundedly many groups at each pin and length, with the following property for each two targets $y,z$ in a group at $x$ and every split prime:
$$
                f_{yh}=f_{zh}\quad(h=1,2).                               \tag{7}
$$
For $p\le H$ this is already recorded. For $p>H$ meeting the support of at least one of the three steps, if both arms meet a step support there, (7) follows from §2. If just one meets a support then the pin and the other target have zero step orders on both sides. The arm meeting a support has both displacement orders zero, by §2. Their sum is the order of the common squared length, so by integrality the other arm also has both zero. If none meets a support and $H<p\le X$, the first order is zero by the sieve on both arms, and the common length fixes the second.

For displacements of Gaussian height $\le M^B$ with fixed $B$, the squared length has height $M^{O_B(1)}$. At split $p>X$ the two orders of an arm are nonnegative and their sum is determined by the squared length. Thus the total of these orders over all such $p$ is bounded. Recording their allocation between the two sides costs a bounded number of groups per pin and length and gives (7) by the preceding cases. This completes the grouping if every shift has polynomial height, taking $B$ large in terms of $A$.

### Larger displacements

Here use $m\le M^{2-\epsilon}$. Separate arms above the height threshold $M^B$ from the others, with $B$ large enough in terms of $A$. We explain how to treat the high arms while losing only a small fraction of the total reserve.

Use GS (3) at each pin with $\sigma=\epsilon/2$ on these arms. This is the rational rank and conic calculation with the two vector indices multiplied by their respective steps. The deletion costs
$$
                        O_{\epsilon,\delta,A}(n M^{-\epsilon/2})
$$
per pin. Every remaining comparison at the pin can be made by an orthogonal map of height $M^{O_A(1)}$ independently of $B$. In each nonempty group choose a reference target, attach one such map from it to each target and separate by determinant sign. Hence direct rotations between displacements in one part have height $M^{O_A(1)}$ independently of $B$.

For given ordered pieces of $x,y,z$, there is at most one direct rotation $u=(z-x)/(y-x)$ across all these high comparisons within parts, even allowing different pins and lengths. Indeed
$$
     (a_z-a_x)-u(a_y-a_x)=(1-u)g_x s+u g_y t-g_z w
$$
for the three index vectors $s,t,w$. Subtract two such equations with different rotations to obtain a bound of height $M^{O_A(1)}$ on $a_y-a_x$, hence on $y-x$, a contradiction on taking $B$ large.

Set $Z=M^{2-\epsilon/2}$. Delete first arms of high comparisons in these parts having an order change at a split $p>Z$ off the three supports. For each ordered triple of pieces, one such prime, if any, can be fixed from its unique rotation. On its expanding side $v_h(u)<0$, so $v_h(y-x)\ge1$ by integrality of $z-x$. The two input steps are units there and the cost in input pairs is $O(M^2+M^4/Z)$ by spacing. Each pair specifies $z$. Over all piece triples the deletion is
$$
                        O(m^3(M^2+M^4/Z))\ll_\delta n^2 M^{-\epsilon/2}.
$$

Finally bound the total of the two orders at $X<p\le Z$ on the high arms by a large fixed constant, at an arbitrarily small relative cost. Indeed the minima from (4) have bounded sum by the step heights. At primes meeting a support the excesses vanished. Elsewhere a positive order costs $O(\Omega M^4/p)$ per piece pair. To see this, split both input boxes into classes modulo the Gaussian prime on the specified side. The condition holds on a fraction $1/p$ of the class pairs. In each class use enclosing translated boxes in the new Gaussian indices of side comparable to $M/\sqrt p\ge M^{\epsilon/4}$. The upper sieve applies there since the new steps have unchanged unit status at the test primes and $\theta$ can be taken sufficiently small in terms of $\epsilon$. Summing the bounds and using $\sum_{X<p\le Z}1/p=O_\theta(1)$ permits Markov's inequality. Orders at least two off the supports can be discarded altogether, at cost $O(M^4(1/X+Z/M^2))$ per piece pair by spacing $p$ on fixing one input, even dropping the sieve. Record the allocations at these primes as on the low arms. For $p>Z$ meeting a step support, (7) already follows from the first paragraph of this section even if $r_p=|v_1(u)|$ is positive. Off all three supports the high comparison deletion prevents any change at $p>Z$. This proves (7) also on the high arms. In all cases there remain $\gg\Omega n^2$ arms, in a bounded number of groups per pin and length.

## 4. The two intervals

Fix a group and suppress $p$. By (7) the integer
$$
                          c=l_{y1}+l_{y2}
$$
is fixed throughout this group. Since $0\le l_{yh}\le e_{xh}$, we have
$$
      \max(0,c-e_{x2})\le l_{y1}\le\min(c,e_{x1}),\qquad
      a_p=\min(c,e_{x1},e_{x2},e_{x1}+e_{x2}-c)                           \tag{8}
$$
where $a_p$ is the width of this interval. The interval depends just on the step data of $x,y$, and within the group is independent of which target $y$ is used. If $a_p>0$, then $p\in E_x\cap E_y$ since $c>0$.

For two distinct targets $y,z$ in the group write $u=(z-x)/(y-x)$ and
$$
         r_p=|v_1(u)|=|l_{z1}-l_{y1}|=|l_{z2}-l_{y2}|.
$$
The two signed differences are opposite. In particular $r_p\le a_p$. There is also an interval of possible signed orders determined by **just the two target pieces**. Namely put
$$
   b_p=
   \begin{cases}
    \min(|e_{y1}-e_{z1}|,|e_{y2}-e_{z2}|),
       &(e_{y1}-e_{z1})(e_{y2}-e_{z2})<0,\\
    0,&\text{otherwise}.
   \end{cases}                                                           \tag{9}
$$
Then $r_p\le b_p$ and if $r_p>0$ the sign of $v_h(u)$ is the sign of $e_{zh}-e_{yh}$. Indeed taking the minimum with a fixed order preserves weak inequalities and cannot enlarge gaps. If $b_p>0$ then $p\in E_y\cap E_z$.

Introduce weights
$$
        \gamma_p=\begin{cases}1/2,&p\le H,\\100,&p>H,\end{cases}
        \qquad
        T=\sum_p\gamma_p a_p,\quad D=\sum_p\gamma_p b_p,\quad
        R=\sum_p\gamma_p r_p.                                           \tag{10}
$$
All these sums are over split primes. We increase $H$ if necessary so $H>2e^{100}$. These large fixed choices are only to simplify counting. $T$ is common to the group, while $D,R$ concern a pair.

Given the pieces of $x,y$, there are at most $4\prod_p(1+a_p)$ possible rotations. Indeed $l_{y1}$ is known and (8) gives the list of $l_{z1}$. Given instead the pieces of $y,z$ there are at most $4\prod_p(1+b_p)$ rotations by (9). A norm-one Gaussian rational is determined up to four units by the signed split orders, since its nonsplit orders vanish. In particular these two list bounds are respectively
$$
                         O_H(e^{T/50}),\qquad O_H(e^{D/50}).               \tag{11}
$$
For $p>H$ use $1+j\le e^j$ and absorb fixed constants per prime through $H$ from $(1+j)e^{-j/100}\ll1$.

We shall count just comparisons satisfying
$$
                                  R\le 2T/3.                              \tag{12}
$$
Every three distinct targets in one group contain such a pair. At each prime the sum of the three pairwise absolute differences of the first orders is twice their range and at most $2a_p$. Sum with the weights (10) and take the least of the three totals. This use of a shortfall from the **whole available interval** avoids specifying the primes in advance on which two targets agree.

## 5. Divisibility with two different input choices

We bound the number of ordered comparisons satisfying (12) by $O(\Omega n^2)$. Every count below fixes two input pieces and a candidate $u\ne1$. It then counts the two input sites. The output site is uniquely specified by these data. No sum over its possible piece is allowed or needed.

### The sieve on input sites

For inputs $x,y$ use the original sieve. For inputs $y,z$ use, at each split $H<p\le X$ off $E_y\cup E_z$, the fact that $v_1(y-x)=0$. If $p\in E_x$, this follows from (4) and the removal of excesses, since the target step is a unit. Otherwise it is exactly the original test. Hence
$$
                         v_1(z-y)=v_1(1-u)\ge0
$$
by $z-y=(u-1)(y-x)$ and integrality. If this order is zero, exclude $z-y\equiv0$ on side one. If it is positive, exclude $z-y\equiv1$ on that side. The choice depends only on $u$ and the prime. Both input steps are units at all these test primes. Consequently (5) applies in this order too. There is no loss involving the prime factors of $1-u$.

### Inputs $x,y$ when $D\ge2T$

Recover $z=(1-u)x+uy$. For every $p$ with $b_p>r_p$ choose the side $h$ where $e_{zh}>e_{yh}$. By (9) $v_h(u)=r_p$, also when $r_p=0$. The necessary condition
$$
                    v_h((1-u)x+uy)\ge e_{yh}+b_p
$$
follows from (1) on $z$. In the $y$ index the coefficient has order exactly $e_{yh}+r_p$. Fixing $x$ therefore forces $b_p-r_p$ digits in this input. The prime belongs to $E_y$. We may impose this as one primitive congruence on both inputs of probability at most $p^{-(b_p-r_p)}$. More explicitly, divide the affine form in the indices by a power of $p$ of order the smaller of the two variable coefficient orders, at most $e_{yh}+r_p$. If the constant is nonintegral after division the condition is impossible. Otherwise keep the first $b_p-r_p$ required digits of the resulting primitive form. Knowing these digits' number and side suffices to specify the condition with the two input pieces and $u$.

The total number of required digits weighted by $\gamma_p$ is $D-R\ge T$ in this case. We will sum over all choices of such digits on $E_y$, using only the bound from below by $T$.

### Inputs $y,z$ when $D<2T$

Here $x=(z-u y)/(1-u)$. At a prime with $a_p>r_p$ use the two nonnegative numbers
$$
                j_h=e_{xh}-\max(l_{yh},l_{zh}),\quad h=1,2 .
$$
Since the two orders move in opposite directions by $r_p$,
$$
                   j_1+j_2=e_{x1}+e_{x2}-c-r_p\ge a_p-r_p.               \tag{13}
$$
On a side with $j_h>0$ both minima are strictly below $e_{xh}$. Therefore $l_{yh}=e_{yh}$ and $l_{zh}=e_{zh}$. Put $s=v_h(u)=l_{zh}-l_{yh}$. The relation $z-u y=(1-u)x$ implies
$$
 \begin{aligned}
             v_h(z-u y)&\ge e_{xh}+\min(0,s)\\
                        &=e_{zh}+j_h .                                    \tag{14}
 \end{aligned}
$$
The equality follows by considering which of $e_{zh},e_{yh}$ is larger. Both input coefficients in $z-u y$ have order $e_{zh}$, so (14) gives $j_h$ digits of a primitive congruence. In particular the order of $1-u$ at an unchanged prime can only help. The condition, given $j_h$, uses only the inputs and $u$, even though $e_{xh}$ is unknown. The two sides are independent on full Gaussian residue classes.

By (12)–(13) the resulting weighted digit count is at least $T-R\ge T/3>D/6$. All these primes are in $E_y$ by (8).

### Paying for unspecified digits

In each case the fixed input data determine the sieve, and each extra prescription consists of two numbers $j_{p,1},j_{p,2}\ge0$ per $p\in E_y$, selecting the indicated depths of the primitive forms above. Zero means no condition. We can allow all such choices in the small-modulus estimate, omitting prescriptions inconsistent with the relevant case. In particular the new primes never occur in the sieve on the inputs. Put
$$
               N=\prod_{p\in E_y}p^{j_{p,1}+j_{p,2}},\qquad
               W=\sum_{p\in E_y}\gamma_p(j_{p,1}+j_{p,2}).
$$
For $N\le M^\kappa$ the total in (5) over prescriptions with $W\ge L$ is at most
$$
   O(\Omega M^4)e^{-L}
             \prod_{p\in E_y}(1-e^{\gamma_p}/p)^{-2}
                                      \ll_H \Omega M^4 e^{-L}.             \tag{15}
$$
The product is bounded by (2) and $H>2e^{100}$, with a finite constant for $p\le H$ since the smallest split prime is 5. Take $L=T$ in the first case or $D/6$ in the second. These quantities are known on the respective input pieces. They pay for (11), leaving $O(\Omega M^4)$ in each case per ordered pair of input pieces.

For (6) one needs a finite count of prescriptions. For the actual depths just used, and for the rotation lists in (11), every vector of nonnegative digits or absolute orders has log norm $O_A(\log M)$. Indeed $a_p$ and the digits in (13) are bounded by the pin step orders in total at that prime. The $b_p$ are at most the sum of the target step orders. Each step has $\sum_p(e_{i1}+e_{i2})\log p=O_A(\log M)$ by rational height. These observations hold even when the bounding step belongs to the unknown output. Every list or prescription is supported on $E_y$, with only boundedly many copies of the prime set needed for sides or signs. Uniformly $|E_y|=o(\log M)$ since its distinct primes have product $M^{O_A(1)}$. For any fixed $\sigma>0$ the count of vectors on two copies of $E_y$ of log norm $\le C_A\log M$ is at most
$$
                    M^{\sigma C_A}
                    \prod_{p\in E_y}(1-p^{-\sigma})^{-2}
                          =M^{\sigma C_A+o(1)}.
$$
Letting $\sigma$ decrease proves a bound $M^{o(1)}$, also for the two lists times the prescriptions. Thus (6) costs $o(\Omega M^4)$ per input piece pair even without the exponential saving in (15). Summing over at most $m^2$ choices in either input order proves the comparison bound.

## 6. Completion and limits

For a group of size $g\ge3$ let $l$ be the number of unordered pairs satisfying (12). Every triple contains such a pair, so $l(g-2)\ge\binom g3$. Thus $g^2\ll l+g$, also for smaller groups. The total number of passing arms is $O(\Omega n^2)$ by the full-box upper sieve. Section 5 now gives $\sum g^2\ll\Omega n^2$, whereas $\sum g\gg\Omega n^2$. The bounded number of groups per pin and length and Cauchy–Schwarz give $\sum_x D_x\gg\Omega n^2$, proving (3).

The argument is complementary to GS. For example take the same large set of split primes above $c\log M$ for many pieces, varying which Gaussian factors over them divide the different steps and allowing arbitrary powers within the height budget. With shifts in the respective step lattices, the proof uses neither a common tiling nor a two-color separation. Condition (1) on shifts matters. For a shifted coset with unrelated residue at a step prime, the congruence (14) can have an unknown right side depending on the output piece. Also (2) is used to remove both excesses on all large step primes before counting. Can one replace these removals by a sieve that retains the shortfall estimate (13) with moving residue centers? The unrestricted planar problem remains open here.

The [exact finite check](check_step_intervals.py) tests the interval and digit inequalities, the two input orders on split residue classes, the whole-triple selection and the nonzero exclusion when $1-u$ is singular. See the [recorded output](step-intervals-results.txt). It does not establish the asymptotic sieve or rank reductions.
