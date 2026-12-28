# Sharp pin sums on many thin affine grids

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Recovering steps](thin-steps.md) · [Thin masks](../pin-couplings/thin-masks.md) · [Checks](check_thin_grids.py) · [Output](thin-grids-results.txt)

## 1. Two results

Use $[M]=\{0,\ldots,M-1\}$. Let $P$ be a set of $n\ge2$ distinct sites in the plane with
$$
         P\subseteq\bigcup_{j=1}^m(a_j+A_j[M]^2),\qquad
                    n\ge m M^2(\log(2M))^{-A} .                            \tag{1}
$$
Here $A\ge1$ is fixed, the $a_j$ are arbitrary real plane vectors and the $A_j$ arbitrary invertible real matrices. Overlap and arbitrary choices of the occupied sites are allowed. Write $D_x$ for the number of distinct positive distances from $x$ to $P$.

**Claim.** For some $c_A>0$, with $\ell_1=\log(2n)$ and $\ell_{i+1}=\log(2\ell_i)$,
$$
 \log m\le c_A\frac{\sqrt{\ell_1\ell_2}}{\ell_3^{1/4}}
       \quad\Longrightarrow\quad
         \sum_{x\in P}D_x\gg_A n^2/\sqrt{\log(2n)} .              \tag{2}
$$
We also propose the same estimate for $m\le M^{1-\epsilon}$ for fixed $\epsilon>0$ in either case of [Affine translates](affine-translates.md) (AT), with dependence on $A,\epsilon$. That is, **a common matrix** suffices. So do **common split minima**, meaning that after one similarity all columns belong to one imaginary quadratic field and at each split prime ideal the minimum of the two column orders is independent of the piece. No field is specified in the common-matrix case.

Both results are at inverse logarithmic density in the sum of the covering volumes. The range in (2) matches the fixed-density range of [Kernel averages](kernel-rectangles.md) (KR).

### Short proof for $m$ at most a fixed power of $\log(2M)$

Assume a failure sequence, so $M\to\infty$ and the ratio of the sum to $n^2/\sqrt{\log(2n)}$ tends to zero. Assign sites to pieces. By [Recovering steps §5](thin-steps.md) (RS) retain whole pieces carrying at least half the sites with step heights and field discriminant at most $(\log(2M))^{O(1)}$ and individual origin heights at most $M^{O(1)}$. Use the standard integral basis of the field, a change with bounded rational coefficients. In piece $j$ let $l_j$ be the product of the four step entry denominators. Split the two indices modulo $l_j$. Each class now has integral differences and lies in a translate of $[M']^2$ in that basis for a common $M'=M(\log(2M))^{O(1)}$, rounding up. Indeed the range of each basis coordinate is bounded by twice $M$ times the maximum entry height. An integer displacement from any one site in the class gives an origin of polynomial height.

There are at most $\sum_j l_j^2=(\log(2M))^{O(1)}$ translates. Their total volume is at most the retained population times a fixed power of $\log(2M')$. The second alternative of [Thin masks §1](../pin-couplings/thin-masks.md) (TM) now contradicts failure. No least common multiple over the pieces occurs.

### Plan for the larger ranges

The proof below uses estimates inside RS, TM, AT and [Popular powers](popular-powers.md) (PP), with their dependencies, as proof candidates. In particular use [Thin rectangles](../pin-couplings/thin-squares.md) (TR), [Translated squares](translated-squares.md) (TS), [Quadratic rotations](quadratic-rotations.md) (QR), [Moving cosets](../pin-couplings/prime-square.md) (MC), [Three labels](../pin-couplings/three-labels.md) (TL) and [All powers](../pin-couplings/all-powers.md) (AP).

There are three extra costs relative to TM. The shifts can have log height of order $\log^3 M$, only one piece may supply uniform digits at a prime, and the discriminant can be polynomial in $M$. We use [Middle avoidance](middle-avoidance.md) (MA) to control cancellations, charge changes at primes with a missing input before estimating Fourier errors, and separate the large-discriminant argument.

## 2. Preparing the families

Assume failure along a sequence. For (2) take the proposed constant $c_A$ and the lower bound constant tending to zero together. Then $n\to\infty$, $\log n\sim 2\log M$ by (1), and with $L_0=\log(2M)$
$$
       h=\log(2mL_0)=o\left(\sqrt{L_0\log L_0}/(\log\log L_0)^{1/4}\right).
$$
For the two AT cases just take the lower bound constant tending to zero. We describe two preparations and then give the common argument. Constants in bounds may depend on the fixed parameters of the relevant claim.

* For common split minima or a common matrix apply RS §5, retaining at least half the sites in whole pieces after one similarity. We have an imaginary quadratic field $K$ with discriminant of absolute value $\Delta\le M^{O(1)}$, polynomial step heights and shifts of log height $O((\log M)^3)$. The common split minima hold for these new coordinates by AT §2, since the relative ratio of two columns generates the same field and the common multiplier shifts all orders equally. There is no need for this last observation when the matrices coincide.
* For (2) with arbitrary matrices apply RS §5 as before. Use the reference coordinates there. The matrices $C_j$ in reference coordinates, their inverses and the discriminant are bounded in height by $\exp(O(h))$. As in PP §2 take $l_j$ of log size $O(h)$ with $l_j C_j^{-1}$ integral. Form $D$ by taking the maximum order in these integers at every prime through $\sqrt{\log M}$, and the maximum order attained or exceeded by a fraction at least $C_1 h/\log M$ at other primes. **Use pieces weighted by their assigned populations.** Also include at least $\lceil L_0^{1/8}\rceil$ layers at each prime through $L_0^{3/4}$, taking the maximum of the prescriptions. Then $\log D\le(\log M)/32$ for large fixed $C_1$. Indeed the small maxima cost $O(h\sqrt{L_0}/\log L_0)=o(L_0)$ by Chebyshev, the popular layers cost at most the weighted mean log size divided by the threshold, and the additional layers cost $O(L_0^{7/8})$. The purpose of these additional layers is to retain a fixed positive moment in §7.

In the latter preparation put $r_j=l_j/\gcd(D,l_j)$. Use the tiling of PP §2 with integer step $D r_j$ in reference coordinates and side $\lfloor M^{1-1/16}\rfloor$. Use **all** tiles meeting the assigned sites. The full volume of the tiles per original piece is $O(M^2)$ since their points pull back into a fixed enlargement of the original index box. The tiles within each piece are disjoint. Thus each inherits its parent's $r_j$ with total population for that parent unchanged. The new steps have a common matrix multiplied by $r_j$, and the origins still have log height $O((\log M)^3)$ by the index bound. Use $r_j=1$ for all pieces in the first preparation.

Rename the side $M$, counts $n,m$ and origins $a_j$. We have for fixed $A_1\ge1$, $\epsilon_1>0$,
$$
  L=\log(2M),\quad W=\log L,\quad
  \delta=n/(mM^2)\ge L^{-A_1},\qquad m\le M^{1-\epsilon_1}.
$$
Indeed in the tiled case the new count is $O(m_{\rm old} M_{\rm old}^{1/8})$. All powers of $\log M$ can be increased by fixed amounts. The sum on the retained sites still fails. Write $E_j$ for the prime support of $r_j$. Uniformly in $j$, for some fixed $\nu>0$,
$$
 \min E_j\gg L^{1/2},\qquad |E_j|\ll h/W=O(\sqrt L),\qquad
 \sum_{p\in E_j}p^{-7/8}\ll L^{-\nu},\qquad
       \Pr_i(p\in E_i)\ll h/L .                                            \tag{3}
$$
The random piece $i$ is sampled by a uniform site. For the sum, each surviving prime through $L_0^{3/4}$ required more than $L_0^{1/8}$ layers in the original $l_j$. Thus these terms cost $O(h L_0^{-1/8-7/16})$. Larger primes cost $O(h L_0^{-21/32})$. This proves (3), since $L_0\asymp L$. In the AT cases all supports are empty and we use $h=1$ for these bounds.

Use AT §2 with baseline $c_{\mathfrak p}$ the common minimum at split prime ideal $\mathfrak p$ **after dividing each step by its own $r_j$**. This is a minimum on the two columns and the same for all pieces. The absolute log cost $\sum_{\mathfrak p}|c_{\mathfrak p}|\log N\mathfrak p$ is $O(L)$ by the reference heights. Subtract the baseline from orders by using fixed local generators as in AT. Call these the unscaled orders. The two at $p$ sum to a number determined by the length. The variable index forms are integral and have a unit coefficient on each side when $p\notin E_j$. Call a pair allowed when the two supports are disjoint. We estimate the loss from disallowed pairs on rectangles in §3.

## 3. Classes, labels and tests

All local tests and orders below are at split primes. Write $X=M^\theta$ with $\theta$ sufficiently small, $U_0=M^{1-\epsilon_1/2}$, and
$$
                   B=L^{4/5},\qquad Z=L^b,\qquad
     e_p=\max(0,\max_{j,\mathfrak p\mid p}(c_{\mathfrak p}-v_{\mathfrak p}(a_j))).
$$
Use TM §§2–3 on the original **free index vectors of the pieces after §2**. Start with the split primes through $B$, beginning depth at $\lceil W^3+(10+2A_1)W\rceil$, doubling through $L^{1/15}$ and adding tuples in $(B,Z]$ exactly as in TM. Fix constants $b,J,d,\tau$ later. We use $\alpha=4/5$ in the estimates of TM, independent of its choice for the original avoidance argument. All the proofs of its (2)–(4) and the entropy refinement still apply, using $O(W^{20})$ added tuples and $O(k(B+W^{21}))=o(L)$ log modulus through the last depth. Write $\mathcal B$ for the final enlarged prime set, $\mathcal I=(B,Z]\setminus\mathcal B$ on split primes, and use the selected depths $k,2k$.

Use just the split labels of AT, increasing precision to
$$
                     k_p=e_p+k\,1_{p\in\mathcal B}.
$$
In local generator coordinates the label records $p^{e_p}x$ through $k_p$ digits on each side (the local scalars may equally be taken from a common integer with those orders). Scaled orders add $e_p$ to unscaled ones. This label is determined by the piece and the indices modulo $D_k=\prod_{p\in\mathcal B} p^k$. The fine classes use $D_{2k}$. Keep the original label law $\mu$ from a uniform site. Make the density and likelihood deletions of TM §3, keeping labels $T_0$ with at least half their original mass retained. Then $\mu(T_0)>1/2$ and the retained law of fine classes conditional on the coarse class is dominated by $C_0$ times the uniform lift law on the indices, with $C_0$ depending only on $A_1$. Each surviving fine class has density at least $\delta/8$. We can require on allowed arms
$$
          \text{both unscaled orders}<k \quad(p\in\mathcal B),             \tag{4}
$$
at loss $o(n^2 L^{-3})$ by a union bound on the original boxes, using one unit in either input, with cost $O(\delta^{-2}\sum_{p\in\mathcal B}p^{-k})$ relative to $n^2$. Apply this deletion last.

Use the profiles and label choices of AT §4 and TM §4, through $U_0$ as in AT (this includes primes of possible changes above $X$). Reveal any split labels above $U_0$ initially with kernel one. Each label has total $\log p$ on its nonzero symbols $O(L^3)$ by the individual origin heights, baseline and $\mathcal B$. Thus the largest witnessing scale $R$ in the interval case has $R^{0.66}\log R\ll L^3$ by TS §4.

With $T=\Delta^a$ use $Y=\max(T,\exp(R^{0.19}))$, $\eta=R^{-0.04}$ in that case. In the fixed case use $Y=\max(H,T)$, $\eta=1$. We will arrange $T<B$ or $T\ge Z$ in §8. Increase $Y$ to $Z$ if $B\le Y<Z$. Then $Y<X$, since $R^{0.19}\ll L^{0.87}$ and $a$ can be taken sufficiently small.

Use test 1 whenever prescribed in AT. For $Y<p\le X$ where test 2 applies, use its free exclusion only when $p>Z$ and neither piece has $p$ in its support $E_j$. Otherwise take its constant $1-1/p$. Above $X$ use AT's label tests or constants through $U_0$. Write $w,\mathcal K,\Omega$ for the physical weight, normalized label kernel and product of test means. We have
$$
         \Omega\gg_a\sqrt{\log Y/L},\qquad
                        \eta^2\Omega\gg_a L^{-1/2},                        \tag{5}
$$
by AT (6). The bound TM (6) on each pair of fine classes holds with both constants absolute, as does the estimate TM (7) on subsets. At free test primes there is a unit coefficient on both inputs and the index modulus is coprime to those primes.

We apply the label selections of TM §4 with the following modification. Restrict to allowed pairs. We still have $\mathcal K\ll_a\sqrt W$ by PP §3, using the nonzero symbol bound and the split-prime estimate. To control the disallowed pairs use KR (9) on the **original site law** lifted from the label kernel. The events $F_p$ are membership in pieces with $p\in E_i$. By (3) their maximum incidence per site times their maximum probability is
$$
                       O(h^2/(LW))=o((\log W)^{-1/2}).
$$
The assumptions of KR §2 hold since the normalized kernel still uses the original conditional laws and the tests begin above $\Delta^a$. Thus on every rectangle of smaller mass $s\ge L^{-1}$ the disallowed kernel mass is $o(s)$, by summing KR (3) on intersections with $F_p\times F_p$ as there. In the AT cases there is no loss.

Use PP §3 with eligible balls of mass at least a fixed $b_0$ measured in $T_0$, and far successes requiring **at least one** far input. The full kernel uses $\mu$. In the interval case every cut rectangle or far-pins rectangle in the eligible ball has smaller mass $s\ge\eta$ and larger mass at least $b_0/2$. Its kernel mass is $\gg s b_0$ by MC (6). Retention in $T_0$ costs at most a factor four and disallowed pairs lose $o(s)$ since $s\ge R^{-0.04}\ge L^{-1}$ by the bound on $R$. In the far case orient the symmetric event by smaller pin label mass. The reserve with success fraction follows as in PP. In the fixed case use the six-cycle argument on $T_0$ before removing disallowed pairs at cost $o(1)$ by the whole-space bound. Removing pairs in ineligible balls about the chosen reference loses at most $b_0$ by nesting, as in PP. Thus the reference, first and second lists, pruning and largest-change estimates remain available. The either-far deficit is the one in PP §5. This gives the reserve $\gg\eta^2\Omega n^2$, weighted also by the success fraction in the interval case. Delete zero arms at cost at most $n$.

## 4. Middle primes and one-sided steps

We use TM §2 records on fine classes. Remove both of the following types of arms whenever $Y<B$ or we are in the fixed case.

* A shared record on a tuple $S\subseteq\mathcal I$ of size at most $d$.
* A record on $S$ for one input, with $S$ meeting the other piece's step support $E_j$.

Also remove small observation densities as in TM §5. The shared cost is $o(\eta^2\Omega n^2)$ by TM §5, since here $\eta^2\gg W^{-1}$. For the second cost, fix the record input including its fine class and actual index vector. The original population fraction on the other side meeting that tuple is $O(dh/L)$ by (3).

Integrate and sum using TM (3) and $\mathcal K\ll_a\sqrt W$ for the main term of TM (7). For its square-root error, combine in each fixed class the record events meeting the opposite support into **one union** and use (7) once per class pair. This proves the required negligible loss.

At any $p>Z$ in either step support require both unscaled orders nonpositive. There are $O(L^{1/2})$ such primes per pair. Each positive order costs $O(\delta^{-2}(1/p+1/M))$ on full boxes relative to the population scale, using the one unit side of an allowed pair. For sufficiently large $b$ the global cost is negligible even without the free sieve. For $p\in\mathcal I$ in a step support impose the same restriction when $Y<B$ or in the fixed case. The opposite input has no singleton record there, so on this light part the probability of matching any prescribed scalar residue is $\le L^\tau/p$. Apply TM (7) to this subset of the opposite class, as the residue from the defective piece is constant modulo $p$. Summing over these primes gives $o(1)$ relative cost per class pair, since $\tau<1/10$ and $B=L^{4/5}$. At primes in $\mathcal B$ use (4).

For $Y<B$ consider the remaining primes in $\mathcal I$. On a fixed fine class pair the negative parts of both unscaled orders are fixed. When exactly one side is negative, require the other side to have order zero. This amounts to avoiding **one** affine equality per such prime. The set of these primes has sum of log primes $O(L^3)$ by §3, hence size at most $L^4$ and reciprocal sum at most four for large $M$. Indeed use Mertens through $L^3$ and the count $O(L^3/W)$ above it. Use MA (2) with the free sieve on the fine boxes. Its shared-heavy error is covered by the global shared record estimate. Thus we keep a fixed positive fraction of the lower bound TM (6), before the global losses.

When both orders are nonnegative, their total over these primes is bounded after arbitrarily small relative loss by TM §5. This uses TR (3)–(4) with the two affine primitive observations and $\log B=(4/5)W$. Group by their allocations whenever the sum is positive, with boundedly many choices per length. In fact at **every** prime of $\mathcal I$ in this regime an arm with positive sum has both orders nonnegative and we record them. All other arms have both orders nonpositive there. Thus any change within such a group has both scaled orders on both arms at most $k_p$. All losses per class pair can be taken small compared with the absolute surviving fraction in MA (2). Label selections and success fractions are constant on these pairs. The additional global losses can be taken last.

### Positive orders for the denominator count

On the fixed case or interval case require
$$
  \sum_{p\le\max(Y,Z)}\sum_{h'=1,2}
           (\text{unscaled order on side }h')_+\log p
                   \ \le\ L^{0.96}+C_2\log(2Y).                           \tag{6}
$$
Here $C_2$ can be fixed independently of $a,\lambda,H,b$ for large $M$ (the size threshold can depend on them). Through $Z$ repeat the **unweighted** estimate of TM §6 on original pieces, omitting pieces of density below $\delta L^{-4}$. On primes with two primitive inputs the expected cost before truncation at $L^{0.96}/2$ is $O_b(W)$ after discarding caps of negligible probability, by TR (3) and the geometric Fourier tail as in TM. At primes with only one primitive input there are $O(L^{1/2})$ possible contributors. Cap each at the first power at least $L^{10(A_1+b+10)}$, losing $o(L^{-3})$ on full boxes after the two density losses. Together these cost $O_b(L^{1/2}W)$. This proves the assertion there by Markov and (5).

If $Y\ge Z$ use the following additional bound relative to each pair of fine classes. From $B$ through $Y$ omit $\mathcal B$ and the two step supports. The expected positive log sum on passing arms in units of TM (6) is $O_{A_1}(\log Y)$ after a negligible deletion. This follows exactly as in RS (5), applying TR (3) only through $L^{10(A_1+3)}$ and the two-block geometric tail thereafter. Here $b>10(A_1+3)$, $Y^2$ is below the required small power of the class side by choosing $a$ small, and every order event when possible is agreement of two primitive maps. No prime in $\mathcal B$ exceeds $Z$. This proves (6) using Markov for arbitrarily small fixed relative loss.

In the fixed case when $T\ge Z$ also apply AT §6 marking at $H<p\le T$ outside $\mathcal B$. Require marked log weight at most $C_3\log T$. For missed test 1 agreements use AT's $O(1/p)$ conditional estimate on the original label law, since the kernel is one at these levels. For positive unscaled orders use the preceding fine-class bound and the step exclusions. Thus $C_3$ can be fixed independently of small $a,\lambda$ as in AT, with these extra constants depending on $A_1$. In $\mathcal B$ no marking is needed, since the orders are strictly visible by (4). When $T<B$ all levels through $T$ are of this latter kind.

## 5. Orders above the free sieve

Separate high and low displacements at height $M^{C_4}$ as in PP §4. For high arms apply the interpolation, conic and index matrix deletion there with cutoff $U_0$. The losses of $O(m^2(M^{1+\epsilon_1/2}+M^2/U_0))$ arms at a pin absorb the new density cost by the power margin. Use its two determinant parts, so physical rotations within a high part have polynomial height independent of $C_4$.

Above $X$, exclude opposite strictly nonzero signs as in PP. There are $O(L^3)$ candidate primes per piece pair and one primitive input suffices for the negligible full-box bound. Record both orders there on low arms. On high arms record both orders at the primes $X<p\le U_0$ with positive sum. For low arms the bounded record count follows by polynomial heights including the baseline. Here are the sparse details needed on high arms.

In the latter range the event of order at least two costs $O(\delta^{-2}(1/X+U_0/M))$ in total on full boxes relative to $n^2$, by summing $1/p^2+1/M$. For order one the step-prime exclusions already suffice on the two supports. At all other primes each possible hit is one primitive affine equality on both index boxes. We claim the hit count has mean $O_\theta(1)$ in units of TM (6) on every fine pair.

Use the upper sieve polynomial on the free tests through $X$, with frequency denominators at most $M^{\lambda_0}$, $\lambda_0<\min(10^{-4},\epsilon_1/100)$. Its coefficient sum in absolute value is $O(\Omega_f M^{5\lambda_0})$ by nonnegativity and counting frequencies, where $\Omega_f$ is the product for these tests only. The residue means $1/p$ sum to $O_\theta(1)$. Through $M^{1/40}$ combine the centered equalities with the polynomial by the two injective projections of TR (4). The products have denominators $\le M^{1/40+\lambda_0}$ and nonconstant coefficients of size $O(\Omega_f/X)$ since every centered frequency has a unique prime above $X$. Thus the normalized error is $O(\Omega_f/(\delta X))$.

On a dyadic range $P_0<p\le2P_0$ above $M^{1/40}$ fix one sieve frequency. Partition the primes by a choice of one nonzero coordinate of the equality on each input. The added frequencies $r/p$ times that coefficient, $1\le r<p$, are distinct on that coordinate with spacing at least $1/(4P_0^2)$, even after the common frequency translation. On a box of side lengths $M^{1-o(1)}$ the character Gram matrix normalized by the volume therefore has absolute row sums
$$
                     O(1+P_0^2 M^{-1+o(1)})
$$
by geometric summation and the harmonic sum, ignoring the other coordinate. Apply Cauchy–Schwarz to the two input projections as in TR (4), using coefficient size at most $1/P_0$. After summing the sieve coefficients the error relative to $\Omega_f$ is
$$
            O\left(\delta^{-1} M^{5\lambda_0}
                     (P_0^{-1}+P_0 M^{-1+o(1)})\right).
$$
This saves a power of $M$ uniformly through $U_0$. This proves the mean bound. Thus a fixed bound on the total positive orders in this range costs arbitrarily little of TM (6), giving boundedly many records per length. At any remaining high change in this range both arms have nonpositive unscaled orders on both sides.

### Bounding $q$

Within the resulting parts count direct rotations $u$ over **all pins** of three fixed pieces, with denominator norm $q$ as in QR. The high comparisons have at most one rotation by PP (7), choosing $C_4$ beyond the fixed height bounds from two such identities. This applies even before the order records. Low comparisons have at most
$$
                   M^{o(1)}\exp(2 C_2\log(2Y))
$$
rotations by PP §4. Indeed the negative parts are fixed by the pieces and their support has product of polynomial size if any such comparison occurs.

The powers and signs on this support cost $M^{o(1)}$ by TS §5. Off it there is no change above $\max(Y,Z)$ by the records and tests, including the step exclusions. The remaining signed powers cost at most the square of the exponential of (6), and at most six units remain. Decrease $a$ so the displayed bound is $\le M^{\epsilon_1/4}$ for large $M$. This is possible since $\log\Delta=O(L)$ and $R^{0.19}=o(L)$.

At $q>U_0$ use PP's lattice count $O(M^3+M^4/q)$ on both input vectors together. At each prime of $q$ at least one of the two input forms has a unit on the expanding side by the allowed condition. Thus integrality in the output module cuts the four indices by one coset of index $q$, even at a step prime. Summing costs
$$
                O(m^3 M^{\epsilon_1/4}(M^3+M^4/U_0))
                       = o(n^2 L^{-1/2}).
$$
Delete these comparisons by removing first arms. All remaining changes occur through $U_0$.

## 6. Lifts on the two input pieces

Use the upper integral $I_u$ of TM §7 on the split factors only, with the baseline of §2 and independent label law $\mu$. This retains necessary conditions on labels, including group and bin conditions when visible, and uses independent Haar lifts for the required output symbol or integrality. At changes only the extra digits of a **difference** on the expanding side enter. A physical output is unique for fixed actual inputs and $u$.

The crude cost for this integral in units of $\Omega n^2$ is $L^{C_7}$ for a fixed $C_7$ depending only on $A_1$. Indeed omit sites of coarse classes of density below $\delta L^{-4}$ at cost $O(nL^{-4})$. Replace each remaining coarse class by its whole index box as in TM §7.

Split both new index vectors modulo the **integer** $q$, with $M^{\epsilon_1/2-o(1)}$ or more indices on every side. Apply the full-box upper sieve at unchanged free primes. Drop tests at changes at the usual divisor cost. As in PP §5, a uniform choice of the two residues gives uniform required difference digits by one primitive input per prime and the Chinese remainder theorem. The factor $D_k$ in the step of a coarse class exactly accounts for the extra depth in $k_p$. Thus we may remove the allowed restriction **after averaging the lifts**, giving the claimed cost, say $C_7=4A_1+30$. We may retain a restriction on either original piece alone as an extra mark on its input label, distributed conditionally on that label. There is no discriminant loss.

Suppose now $Y<B$. Use the sharper range of TM §7,
$$
        p\mid q\Rightarrow p\le Z,\quad \log q\le C_8W^2,\quad
      v_p(q)\le J\ (p\in\mathcal I),\qquad V\le C_9W,                        \tag{7}
$$
where $V$ is the sum of the two variations in MC (7). On $\mathcal B$ all powers needed from the coarse inputs are within the extra $k$ digits. On $R_u=\{p\in\mathcal I:p\mid q\}$ use the observations of TM §7, with the free sieve Gram error estimated on the reindexed observation boxes. It is bounded at constant cost by the uniform lift integral. The main term uses the observation densities $f,g$ on two fine classes. Split each into its low Fourier supports through $d$ and remainder $\Gamma$ as there.

### Two low supports

We obtain a version of TM (9) against independent uniform lifts, with **no extra cost** if $R_u$ is empty apart from fixed constants. Here is the needed change to the convolution proof. Fix the required difference data on the expanding sides in $R_u$. At a prime the condition on the two observed vectors is a prescribed affine scalar difference to a given depth, with at least one unit block.

Bound the two low terms in absolute value by sums of nonnegative marginal densities $f_S,g_T$ with $|S|,|T|\le d$, as in TM. On the retained observations, whenever $S$ meets the second step support, the second record deletion in §4 implies
$$
                  f_S\le L^\tau \sum_{S'\subsetneq S} f_{S'} .
$$
Repeat until $S$ avoids this support. Do the same for $T$ and the first support. The total factor so far is $O_d(L^{2d\tau})$. Under the uniform law conditional on the prescribed data, on $S\setminus T$ the first observation alone still has its uniform law, since the second block is primitive. Similarly on $T\setminus S$. Thus keep only restrictions on $S\cap T$ and marginalize to that intersection. There both blocks are primitive. The proof of TM (4) works for the prescribed scalar differences since either vector separately has uniform marginal and different primes remain independent. Equivalently complete each primitive linear form to an invertible matrix modulo $p^J$ and sum the full difference bound over the unused data. This costs at most $O_d(L^{d\tau})$. In fact each use of $L^\tau$ removes at least one index from the two current sets, so the exponent can be bounded by $2d\tau$ throughout. For convenience **use the weaker bound $W^{O(1)}L^{3d\tau}$ in place of TM (9)**.

This bound holds for every requested difference, hence for all integrality and output label tests. Average next on $\mathcal B$ using $C_0$ domination per input and the primitive difference law as for the crude integral. This proves the bound with (7), with only the label consequences retained. The same proof works for the reversed orientation on the actual comparisons before dropping restrictions.

## 7. The missing primitive input in the Fourier remainder

For a marked piece $i$ put
$$
                   Q_i(u)=\prod_{p\in E_i}p^{v_p(q)} .
$$
First dispose of comparisons in (7) where $Q_i(u)>L^F$ for either input in either orientation, i.e. for any of the three sites. Use the crude integral retaining just this mark on that input. The one-label estimate AT (7) is uniform after fixing this label and its Haar lifts. At cost $L^{C_7+2C_9}$ we therefore need the tail of $C^{\omega(q)}/q$ summed over rotations with primes through $Z$ for a **fixed** $E_i$. By QR (1) and (3),
$$
           \sum_{u}\frac{C^{\omega(q)}}q Q_i(u)^{1/8}
                  \ll W^{O(1)}
                       \exp\left(O_C\left(\sum_{p\in E_i}p^{-7/8}
                              \right)\right)\ll W^{O(1)} .
$$
Here and below rotation sums in this section are restricted to primes through $Z$, and $\omega(q)$ is the number of distinct factors. The inequality follows by changing just the indicated geometric series at those primes, counting at most six generators of a signed ideal. Average over marks only after applying the tail bound. Choose $F$ with $F/8>C_7+2C_9+10$. This costs $O(L^{-9})$ in units of $\Omega n^2$. With all supports empty no such deletion is needed.

Consider now the term with error $\Gamma_{E,u}$ on the first fine class $E$ in TM (10). Freeze that input including its lifts, and charge $W^{O(1)}L^{A_1}$ to replace the other observation density or its low part by uniform. For the other input use the fine-class domination on $\mathcal B$. On primes with primitive second block this gives uniform digits on the expanding side even with the first actual input fixed.

On primes with nonprimitive second block replace the difference law by uniform digits with the trivial cost $p^{v_p(q)}$ per prime. This is valid pointwise on the output tests after fixing both coarse classes, since there are that many digit strings. Their product is at most $L^F$. We can then drop the restriction on the second piece. This restores the one-label estimate uniformly on the frozen input. Interchange inputs for the other error term. The Fourier and Gram calculation TM (11) uses only the free index classes and is unchanged. Thus for the sum of all remainder terms we have
$$
        O\left(W^{O(1)}
             L^{3A_1/2+2C_9+F-(4/5)(d+1)/2}\right)
$$
in the same units. Choose $d$ large and then $\tau$ sufficiently small. The two costs depend on $F$ only through the indicated power in the remainder estimate and the consequent choice of $d$. This is why it suffices to control missing input factors by a large fixed power of $L$.

## 8. Applying the normalized rotation bounds

We specify the parameter choices and check the hypotheses of TM §8. Work throughout in units of $\Omega n^2$.

* The integral $I_u$ has the split label structure of AT §5. Its original transition laws are unchanged by the selections. At $p>Y$ all order implications used by PP §5 hold. On $\mathcal B$ use strict visibility (4), on $\mathcal I$ above $Y$ use the two-sided bound in §4, above $Z$ at a step prime use the extra exclusion, and otherwise use AT's ordinary tests through $X$. Above $X$ use §5. Test 1 is always applied where eligible. In particular when it is precluded by the score gap, the agreement consequence on the second side at a first power in AP §5 is available as in PP. In the fixed case through $T$ use the marking estimate of §4 or (4). In the case $T\ge Z$ this restores AT's loss $O(1/D_*+a/\lambda)$ for pair total $D_*$ in TL §3, so take $a\le\lambda^2$ with $C_3a\le\lambda^2$.

* Use PP §3 for the eligible balls in the prefix and first-power arguments and PP §5 for the either-far version of the symmetric saving. In that integral order the two endpoint labels by mass as in TM §8, retaining the smaller pin mass on both arms. The initial split factors above $U_0$ are included with kernel one. There is no determinant charge at omitted nonsplit factors. The shared-cut argument uses $qN(1-u)\le4q$ unchanged.
* Consequently items 1–3 of TM §8 hold for the normalized integral with a bounded-clique slow graph in the fixed case. In particular at largest changes in $[U,2U)$ above $Y$ the prefix range costs $O(U^{-0.006})$. Remaining fixed-case nonedges outside the small-discriminant-variation sum of AT §6 have exponential tails $O(\exp(-\gamma D_*))$ after shrinking $\gamma>0$, and $D_*\gg\lambda V$ and $D_*\gg\lambda\log(2U)$ there when the largest change exceeds $Y$. The separate nonreal sum through $\max(H,\Delta)$ with $V\le0.001\log\Delta$ costs $O(\Delta^{-1/16+0.002}(\log(2H\Delta))^{O(1)})$. The real and diagonal terms in the fixed case are counted directly. All these statements refer to the appropriate nonedges or joined pairs, as in TM. Any bounds combined in two orientations can include the errors of §7 once in each orientation on the union of their paths, by the minimum inequality in TM §8.

### Large discriminant

First treat $\Delta\ge L^{C_*}$ for a sufficiently large fixed $C_*$. Choose $\lambda,a,H$ as in AT, with the additional smallness constraints on $a$ in §§3–5 and the marked loss above. Choose $b$ large for the sieve and record estimates. Take $C_*$ large **afterwards**, so $T=\Delta^a\ge Z$ and the following costs absorb $L^{C_7}$ from the crude integral. We need only that integral here.

In the fixed case the prefix sum above $Y$ saves a power of $\Delta$, as does the separate nonreal sum. On the other required nonedges $D_*\gg\lambda\log\Delta$ by AT §6. Thus the crude cost still gives a bounded total. In the interval case the prefix sum above $Y$ is $O(Y^{-0.006})$. If $T$ dominates, the QR (4) bound through $Y=T$ is
$$
                      \ll e^{16R^{0.04}}\Delta^{-1/16}
                                  (\log(2T))^{O(1)},
$$
also saving a fixed power of $\Delta$, since $R^{0.19}\le a\log\Delta$. Otherwise use TM item 3, whose two exponential bounds have saving exponents $R^{0.23}$ and $R^{0.52}$ against costs in the exponents of orders $R^{0.04}+\log R$ and $R^{0.42}$ respectively. Here $R^{0.19}\ge a\log\Delta$. Thus after the crude cost the joined terms are $o(\eta^2)$, since $\eta^{-2}$ grows only polynomially in $R$ and $\log Y\ge R^{0.19}$.

### Smaller discriminant

If $\Delta<L^{C_*}$, take fresh AT parameters with $aC_*<1/4$, so $T<B$. Choose $H$ allowing for the fixed lift cost $C_0^2$ and the fixed surviving fraction of MA. Take $b$ large after these choices as in TM §8 and MA §3. In the interval case with $Y\ge Z$ only the exponential branch could cause this, and $\exp(R^{0.19})\ge B$. Thus $\log Y\ll_b R^{0.19}$ even after the increase to $Z$. The same comparison of exponents pays for the crude cost on joined pairs, and the prefix above $Y$ pays for it since $b$ is sufficiently large.

For $Y<B$ use TM §8 in its stated parameter order. In brief the crude cost handles largest changes above $Z$ and the tail $D_*\ge C_{12}W$ of the exponentially decaying bins. Take $b,C_{12}$ large enough that the corresponding errors are $O(L^{-9})$. Thus the remaining estimates have $V\le C_9 W$ for some fixed $C_9$. This includes the separate small-variation sum since $\log\Delta\le C_*W$. The one-label bound with QR (1) pays the crude cost on $\log q>C_8 W^2$ and on any exponent exceeding $J$ at a prime in $\mathcal I$, for sufficiently large $C_8,J$. Now (7) holds. Use §7 to choose $F,d$, then take $\tau$ so small that $3d\tau<(4/5)\gamma_0/4$ where $\gamma_0>0$ is the largest-change decay exponent in TM §8. Every required comparison with $R_u$ nonempty has largest change above $B$, so this decay absorbs the new cost in §6 with room for $o(W^{-1})$. If $R_u$ is empty the unchanged estimates of TM apply with only fixed lift costs. All choices are fixed before the entropy refinement, and increasing the large-$M$ threshold absorbs the extra fixed tuples there.

As in TM §8 the bounded clique number gives a positive fraction of squared group weight on nonedges including the diagonal in the fixed case. Thus the total squared weight is $O(\Omega n^2)$, while the total weight is $\gg\Omega n^2$. In the interval case keep arms independently with probabilities $w$ and remove one per surviving joined pair on the required ranges as there. The retained expected sum of success fractions is $\gg\eta^2\Omega n^2$, with bounded contribution per group by the cut or far argument. Since the number of groups per pin and length is bounded, Cauchy–Schwarz in the first case and direct counting in the second now contradict failure by (5).

## 9. Limitations and checks

Both arguments work on any subset of fixed positive relative size by increasing $A$. Thus all but any given fixed fraction of the pins satisfy the sharp bound with the corresponding change of constant. There is no known reduction here of an unrestricted hypothetical failure of [Erdős 604](https://www.erdosproblems.com/604) to either type of cover.

The additional layers of §2 allow a fixed moment of $Q_i$ in §7 without shrinking the range from KR. The obstruction in KR §4 still applies to the abstract disallowed-pair estimate. To go farther, can one control comparisons at shared step primes by their actual output constraints, in place of deleting every pair of pieces that shares one of those primes?

Run [the diagnostic](check_thin_grids.py) against [its output](thin-grids-results.txt), as well as the RS, MA, TM and PP checks. It tests the asymmetric convolution and the cost of fixing one lift, the distinction between a population and a piece count, and frequency separation for the large primes. These finite checks do not certify the uniform estimates, the many dependent arguments, or unrestricted #604.
