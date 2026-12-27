# Leading digits and small rotation lists in sparse rectangles

27 December 2026 · Proposed proof for independent review

We use [Sparse pins](../pin-fibers/sparse-pins.md) (SP), [Two rotations](../pin-fibers/sparse-structure.md) (SA), [the denominator iteration](../pin-fibers/sparse-iteration.md) (SI), and [Intermediate primes](../pin-scales/sparse-middle.md) (SM). This argument needs their local arithmetic and sieve estimates. It is independent of the general ordinary-distance, inverse and polylogarithmic pinned preprint claims.

## 1. A condition complementary to low additive energy

Take any $n$ points $P$ in a planar arithmetic rectangle of $N=m_1m_2$ sites, with varying generators allowed as in SP. Put
$$
     T=\log(N/n),\quad L=\log(2n),\quad
     \mathcal D=\sum_{x\in P}D_x(P)
$$
with positive distances only. Assume $T,n$ sufficiently large and $T\le c\sqrt{\log N}$. Normalize the generators by a similarity to $1,z$. We consider the case of an imaginary quadratic field $K=\mathbb Q(z)$, of absolute discriminant $\Delta$. In all other cases each radius has at most four displacement vectors by SP. Put $\mathfrak a=\mathcal O_K+\mathcal O_K z$, and for a nonzero displacement $d=y-x$ let $J(d)=(d)\mathfrak a^{-1}$.

At any split rational prime $p$ choose one of the two prime ideals $\mathfrak p$ above it. Denote the two orders of $J(d)$ by $j_p(d),j'_p(d)$ with the chosen one first. Put $t_p(d)=j_p(d)+j'_p(d)$, fixed by the length of $d$. At the chosen side, identify $\mathfrak a$ locally with $\mathbb Z_p$ by dividing by a fixed local generator. Denote the image of $d$ by $d_p$. The **leading digit** is
$$
                     b_p(d)=p^{-j_p(d)}d_p\bmod p\ \in\mathbb F_p^* .
$$
The choice of local generator changes all these digits by a fixed nonzero multiplier, harmless below. In the integer square one may simply evaluate $a+bi$ at a chosen $p$-adic root of $-1$, then divide out the full power of $p$.

Fix $A\ge1$, $0<\epsilon<1/4$. There are an absolute $\kappa>0$ and a sufficiently small $\beta>0$ depending on $\epsilon$ with the following properties. The constant $c$ can depend on $A,\epsilon$. Use a scale
$$
                      T^{1-\kappa}\le Z\le T.
$$
Take any set $\mathcal P$ of split primes in $[\sqrt T,T^A]$ with
$$
                       M=\sum_{p\in\mathcal P}\log p\ge Z .
$$
For each $p$ fix a list $R_p\subset\mathbb F_p^*$ of cardinality $\le T^\beta$. For each $p$, pin $x$ and order sum $t$, allow a separate multiplier $\lambda_{p,x,t}\in\mathbb F_p^*$. Assume
$$
 \frac1{n^2 M}\sum_{x\ne y\in P}\ \sum_{p\in\mathcal P}
  (\log p)\,1_{\{b_p(y-x)\notin\lambda_{p,x,t_p(y-x)}R_p\}}
                        \le 10^{-6}.                              \tag{1}
$$

Then the proposed bounds are as follows.

* For arbitrary such lists,
$$
                        \mathcal D\gg_{A,\epsilon}
                             n^2 T^{-\epsilon}\sqrt{Z/L}.           \tag{2}
$$
* If all $R_p$ are contained in the reductions of one common list of at most $T^\beta$ nonzero rational numbers, each with numerator and denominator of absolute value $\le\exp(T^\beta)$, then
$$
                         \mathcal D\gg_A n^2\sqrt{Z/L} .             \tag{3}
$$
Only entries with invertible numerator and denominator at the prime are used. In (3) one can fix $\epsilon=1/8$ in the choice of parameters by taking the corresponding sufficiently small $\beta$.

Thus even (2) gains a power of $T$ over the sharp universal target, taking $\kappa<1/4$. These sufficient conditions allow both split orders to be highly concentrated at level one. They impose no additive energy bound, no product distribution of residues, and no relative density inside a congruence restriction. They do constrain the actual leading digits of typical displacements. We explain below how the allowance in (1) interacts with restriction to subsets.

## 2. Transfer through the sieve

In the short-side and bounded-multiplicity reductions of SP §1 use the linear conclusions there. By SM (1) we can also assume $\log\Delta< Z$, taking $\kappa<c_1$ of that statement. Use the first version of SM §§5–6, taking
$$
                        B=b Z
$$
for a small fixed $b>0$ to be chosen below. In particular $T^{1-\alpha/16}\le B\le T$ for large $T$ since we choose $\kappa<\alpha/16$ with the absolute $\alpha$ of SM. The sieve has high cutoff $N^\theta$, a high interval above $Y_0=e^{100T}$ and a middle interval above $e^B$ on the light primes of SM. Write $W$ for the passing indicator and $\Omega,\Omega_h$ for its product and the high product. We have
$$
           \Omega\gg_b \sqrt{Z/L},\qquad \Omega_h/\Omega\ll T       \tag{4}
$$
by the uniform prime estimate of SM (12), since $B\ge b\log\Delta$. All primes of $\mathcal P$ are untested. The passing count is at least $0.99\Omega n^2$ and all hits of the caps $H_p=\lceil100T/\log p\rceil$ on either side at $p\le Y_0$ cost $o(\Omega n^2)$ by SM. Discard also the diagonal.

We check carefully the transfer of (1), since the multiplier can vary with the pin. For fixed $p\in\mathcal P$, fixed orders $j,j'<H_p$, and fixed multiplier $\lambda$, take $X\subset P$ where $\lambda_{p,x,j+j'}=\lambda$. The corresponding failure indicator is $1_X(x)G(y-x)$ with $G$ requiring these orders and a leading digit outside $\lambda R_p$. It is periodic modulo $p^{H_p}$ in the coefficient differences. Indeed determining the chosen digit takes only $j+1$ powers, and the other exact order takes $j'+1$. Both local maps are reductions of linear forms on the coefficients, as in SP §1.

For any such indicator,
$$
   \mathbb E_{P^2} W\,1_X G
           \le 2\Omega\,\mathbb E_{P^2}1_X G
                    +O_D(\Omega_h T^{-D})                          \tag{5}
$$
for any prescribed fixed $D$, for sufficiently small $c$ and large $T$. Use SM §§3–4 with one bounded function on this single untested modulus. In the middle moment the rectangle comparison is immediate term by term since the auxiliary factors for $k$ shifts together have modulus at most $p^{H_p}\le e^{200T}$. Their product has independent-residue mean at most one for each tuple of shifts, independent of the tested primes. This is the bounded-weight step of SM (9), and the factor $1_X$ is allowed by the absolute first-moment bound there. The high Gram estimate of SM (11) applies directly to $G U_m$ for the middle upper polynomial $U_m$, since it is nonnegative, has mean at most $\mu(U_m)$ and frequency denominators at most $e^{O(T)}$. Thus choosing the moment error exponent sufficiently large gives (5). All choices are valid since $B/\log T\to\infty$.

There are $O(T^{2A+2})$ such terms over all primes, orders and multiplier values. Choose $D>2A+10$ and sum with weights $(\log p)/M$. By (1), (4) and Markov, passing arms with failures of log weight greater than $M/8$ cost at most $10^{-4}\Omega n^2$ after the caps. Discard them **before** grouping for comparisons.


## 3. Reaching heights below the supply of primes

Write $H(u)$ for the logarithm of the norm of the denominator ideal of a field rotation $u$. We give the order of choices in using SM. Suppose
$$
                         \mathcal D\le c_*n^2\sqrt{Z/L}
$$
with fixed $c_*$ small enough depending on $b,A,\epsilon$; otherwise we are done. Use the further score deletions of SM §5, losing at most $0.01\Omega n^2$ arms. The groups are at fixed pin, radius and split orders above $N^\theta$, with a bounded number of groups per pin and radius. Discard groups of size below five and freeze the remaining groups as comparison partners. Their initial mass is at least $0.9\Omega n^2$ by (4) and the choice of $c_*$. All the members of these groups obey our digit requirement.

As in SM (14), the height of all group ratios is at most $C_6T$ and the size of the common list at height $\le h$ is at most $\exp(C_8 B+2\alpha h)$. The additional digit deletions can only shrink the list. Here $C_6,C_8$ are independent of $b$. We recall the iteration. By [SI (4)](../pin-fibers/sparse-iteration.md), if distinct nonreal rotations $u,v$ occur simultaneously on at least $n^2 e^{-4s}$ base pairs with $s\to\infty$, $s=O(T)$, then their maximum height is at most $C_1s$, with absolute $C_1\ge1$. Occurrence means both $x+u(y-x)$ and $x+v(y-x)$ are in $P$. Take
$$
       h_0=C_6 T,\qquad s_i=C_8 B+2\alpha h_i,\qquad h_{i+1}=C_1s_i.
$$
Use the small $\alpha$ of SM giving $2\alpha C_1\le1/2$, $2\alpha C_6\le1/8$ and take $b$ small so $s_i\le T/2$. Delete base arms at step $i$ carrying a pair of distinct nonreal rotations of height $\le h_i$ to their frozen group with fewer than $n^2e^{-4s_i}$ simultaneous occurrences. The two-output upper estimate [SA (7)](../pin-fibers/sparse-structure.md), dropping the middle tests, gives loss at most
$$
             O\left(\Omega_h n^2 e^{2s_i}
                        (e^{-4s_i}+e^{-17T/4})\right).
$$
Each remaining base arm still has at least two nonreal comparisons in the frozen group. Pairing each such comparison with another implies that all have height $\le h_{i+1}$. The frozen partners are never required to survive as base arms. After $O(\log T)$ steps with negligible total loss the heights are at most $3C_1 C_8 B$. Choose $b$ in advance small enough that this is at most
$$
                            H_*=\frac{Z}{1000(A+1)} .
$$
The product lower constant and $c_*$ are chosen after this. No bounded energy assumption was used.

## 4. A list bound from randomly sampled residues

For each ratio $u=d'/d$ in a frozen group, both arms obey the predictor at a common set of primes of log weight at least $3M/4$. At these primes the multiplier is the same, since pin and total order agree. If $u$ is a unit there, its residue at the chosen side belongs to $R_p/R_p$. Indeed the first orders agree so the powers of $p$ cancel. If $H(u)\le h\le H_*$, loss of primes where $u$ is not a unit costs at most $h$ in log weight, since the two orders of a rotation sum to zero. Thus every such ratio has its residue in the prescribed quotient list on primes of log weight at least $3M/4-h$. These lists are independent of the pin and of the order sums.

Let $\mathcal V(h)$ consist of all these ratios at height $\le h$ across the frozen groups. For
$$
                          \log T\le h\le H_*,
$$
choose $k=\lceil 6h/\log T\rceil$ primes successively without replacement, with probabilities proportional to $\log p$ among those remaining. The weight removed during sampling is at most $k A\log T\le 7Ah<M/8$. Each fixed ratio in the list therefore has probability at least $2^{-k}$ of being a unit with the prescribed residue at every sample.

For a fixed sample, two distinct rotations $u,v$ passing all these requirements cannot share the same residues on the sample. If so, with $\mathfrak j_u,\mathfrak j_v$ their denominator ideals, the nonzero integral ideal $(u-v)\mathfrak j_u\mathfrak j_v$ would have norm at least the product of the sampled primes, whereas
$$
             N((u-v)\mathfrak j_u\mathfrak j_v)
                  \le4e^{2h}<e^{3h}\le \prod_{p\ {\rm sampled}}p .
$$
Here we used the imaginary quadratic field, $|u|=|v|=1$ and $p\ge\sqrt T$. At most $T^{2\beta k}$ ratios therefore pass for a fixed sample. Taking expectations gives
$$
             |\mathcal V(h)|\le (2 T^{2\beta})^k
                             \le \exp(21\beta h)                   \tag{6}
$$
for sufficiently large $T$. This argument records neither the varying multipliers nor the exceptional-prime set of each comparison.

## 5. Removing the remaining large ratios

Choose $D_0>10C_1$, and $\beta$ small so $84\beta<1/C_1$, $21 D_0\beta<\epsilon$, $\beta<1/10$. For dyadic ranges $(h,2h]$ starting at $h=D_0\log T$ and stopping at $H_*$, discard base arms with two distinct nonreal rotations to their group with maximum height in this range. The last interval can be truncated at $H_*$. By (6) there are at most $e^{84\beta h}$ ordered pairs to check. By SI (4) each pair has fewer than $n^2e^{-2h/C_1}$ simultaneous occurrences. The high sieve estimate of §3 gives loss at most
$$
            O\left(\Omega_h n^2 e^{84\beta h}
                          (e^{-2h/C_1}+e^{-17T/4})\right).
$$
This sums to $o(\Omega n^2)$ by (4), since $h\le T$ at every step. All comparisons of each remaining base arm now have height $\le D_0\log T$, by pairing with a second nonreal comparison. Real comparisons have height zero. By (6) any frozen group still having a base arm contains at most $T^\epsilon$ members, since the ratios to a fixed nonzero displacement are distinct. There are $\gg\Omega n^2$ remaining base arms and boundedly many groups per pin and radius. This gives (2).

In the common rational list case no nonreal rotation of such small height is possible. Indeed the residues on primes of log weight $\ge 3M/4-D_0\log T$ are reductions of at most $T^{2\beta}$ rational quotients $a/b$ of absolute numerator and denominator $\le\exp(2T^\beta)$. For a nonreal $u$ the integral ideal $(bu-a)\mathfrak j_u$ is nonzero and its norm has log at most
$$
                   D_0\log T +4 T^\beta +\log 4.
$$
Every prime giving the indicated residue divides that norm. The total log weight covered is $O(T^{3\beta})=o(Z)$, a contradiction. Hence no base arm could have survived in a frozen group of size at least five under the small-$\mathcal D$ assumption of §3. This proves (3).

A stronger error margin in (1) allows uniform applications on large subsets. For example on subsets of at least half size the left hand side increases by at most four, keeping the predictors and comparing all pairs to the original set. One can also run the sieve proof with the original cutoff $T$ and any fixed multiple of its density loss, as $T$ changes by only $O(1)$ and the estimates have fixed slack or an adjustable $c$. Condition (1) alone is not claimed to persist on every fixed positive fraction with the same tolerance.


## 6. A family with high energy, concentrated residues and dependence across primes

Take the split primes in $[X,2X]$ as $X\to\infty$. Write $s$ for their number and $Z=\sum\log p$, so $Z\asymp X$ and $s\asymp X/\log X$ by the prime number theorem in the fixed residue class. Use the Gaussian square, $A=2$, the parameters of (3), $D=2\lfloor X^{\beta/2}\rfloor$ and a fixed integer $k>6/\beta$. Put $Q=\prod p^k$, $m=Q\lceil e^{X^3}\rceil$, $N=m^2$. In both split coordinates at each $p$, restrict the first $k$ base-$p$ digits to $\{0,\ldots,D-1\}$. Impose also the single joint restriction that among the second projections at these $s$ primes, exactly $\lfloor s/2\rfloor$ of the first digits are odd. Let $P$ be all resulting sites in the square.

Since $Q\mid m$, the CRT gives exactly
$$
      \frac nN=\frac{\binom{s}{\lfloor s/2\rfloor}}{2^s}
                \prod_p(D/p)^{2k}.
$$
Each individual prime projection is still the full local allowed set for large $s$, and the density inside their product tends to zero like $s^{-1/2}$. We have $T\asymp_k Z$, $T\ge Z$ and $T=o(\sqrt{\log N})$. At each selected side the probability of a tie through $k$ digits is $D^{-k}$. Outside that event the leading digit of the difference lies in the common list $\{\pm1,\ldots,\pm(D-1)\}$, so (1) holds even with unit multipliers and the error tends to zero. The list size and height bounds hold for large $X$. Hence (3) gives $\mathcal D\gg_k n^2\sqrt{T/L}$.

Both first-digit distributions have support at most $D$ at every listed prime, so even the smaller one-sided collision probability, with diagonal removed, is $\ge 1/D-1/n$. Their sum through $2X$ is at least of order $X^{1-\beta/2}/\log X$. Moreover
$$
  |P-P|\le 4(m/Q)^2(2D-1)^{2ks}\ll n\sqrt s\,2^{2ks}.
$$
Indeed in each projection the number of residue differences is at most $(2D-1)^k$ by subtracting digit by digit. Each residue pair modulo $Q$ has at most $4(m/Q)^2$ lifts in the difference square. Thus $\log(n^3/E(P))\le\log(|P-P|/n)=O_k(T/\log T)$ by Cauchy–Schwarz. This demonstrates the distinction from the fixed power energy saving and from SM's $T^{1-c_1}$ sufficient threshold. We make no claim that every alternative sufficient condition in the project fails on this example.

[Finite checks](check_leading_digits.py) · [Output](leading-digits-results.txt)

