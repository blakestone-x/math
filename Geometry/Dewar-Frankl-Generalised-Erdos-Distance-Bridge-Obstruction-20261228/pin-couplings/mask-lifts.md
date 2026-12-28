# A sparse subset of a periodic pattern with arbitrary prime powers

**28 December 2026 · AI-assisted proposed proof for independent review**

[Grid guide](README.md) · [Earlier result](thin-masks.md) · [Sieve](spread-sieve.md) · [Checks](check_mask_lifts.py) · [Output](mask-lifts-results.txt)

## 1. Result

Use $[m]=\{0,\ldots,m-1\}$ and let $D_x(P)$ count the positive distances from $x$ into $P$. Fix $A>0$, $0<\epsilon<1$. Let $Q_0\le m^{1-\epsilon}$ be a positive integer and $S$ any nonempty subset of $(\mathbb Z/Q_0)^2$. Put $B_0=\{x\in[m]^2:x\bmod Q_0\in S\}$. For $P\subseteq B_0$, $n=|P|\ge2$, we propose
$$
       \boxed{\quad n\ge |B_0|\exp(-A(\log(2m))^{1/8})\quad
          \Longrightarrow\quad
                 \sum_x D_x(P)\gg_{A,\epsilon} n^2/\sqrt{\log(2n)} .\quad}  \tag{1}
$$
There is no condition on the transitions between residue digits. In particular the pattern can be much sparser in the original square than the threshold of [Longer lifts](long-lifts.md) (LL).

As in [Thin masks §1](thin-masks.md) (TM), we prove a result for translated squares in an imaginary quadratic field. Fix $C\ge1$, put $L=\log(2M)$ and use TM's coordinates in the standard integral basis, with absolute field discriminant $\Delta\le L^C$. With shifts $a_j$ in the field of height at most $M^C$ after common translation, assume
$$
        P\subseteq\bigcup_{j=1}^s (a_j+[M]^2),\qquad
                   \delta=n/(sM^2)\ge \exp(-A L^{1/8}) .
$$
Use either a least common integer denominator $Q_0\le M^C$ or $s\le M^{2-\epsilon}$. We propose the conclusion of (1) with dependence also on $C$. The periodic statement follows as in TM by dividing by the period and taking $M=\lceil m/Q_0\rceil$, increasing $A,C$ for comparability of the volumes and logs. The reduction also holds in the indicated integral basis when $\Delta\le(\log(2m))^{O(1)}$. The height bound gives $\log(2n)\asymp L$. Assign sites uniquely to pieces.

We use TM and its dependencies as proposed proof inputs, with the same abbreviations AP, MC, TS, TL, AT, QR and TH as there. We use the new [spread sieve](spread-sieve.md) (SS), whose one-band argument derives from [Price](https://hexagonmath.org/2612.03581v1). Here are the main changes.

* A displacement may have a **negative** order, even when its other order is positive. A rotation can therefore require many additional digits just to locate the output in the original pattern. We first handle denominators up to $\exp(O(T^2))$ where $T=(A+1)L^{1/8}$. We supply a block of digits at each prime with at least $T^{2.1}$ units of log modulus.
* For each class of targets SS exposes exceptional primes. We now fix **whole blocks** at those primes. If the source distribution concentrates too often on **any one list** of blocks, we add the entire list to the labels and recompute. The entropy budget controls this refinement. On the eventual free primes a prescribed difference of input digits then costs the full reciprocal modulus, up to a bounded factor, even in the presence of the sieve.
* The remaining denominators use TM's crude bound. Its loss can be exponential in $T$, so we give the cutoffs for this transfer explicitly.

## 2. A block version of the spread sieve

Put
$$
             B=T^{4.4},\qquad \nu_p=\lceil T^{2.1}/\log p\rceil,\qquad
             X=M^\theta ,
$$
with $\theta$ sufficiently small. Consider any list of free primes in $(B,X]$. Work on two integer boxes of side lengths at least $M^{1/2}$, with relative densities of $E,F$ at least $e^{-2T}$. A test at $p$ forbids one scalar affine congruence between $x\in E$ and $y\in F$, primitive on both inputs as in SS. Take the product $W$ of any subset of these tests and use $\Omega_f$ for the product of their independent pass probabilities $1-1/p$.

### Target extraction

Partition $F$ as in SS §2, up to $|F|/100$ sites, maximizing
$$
                   l^{2-T^{-4.1}}\Pr_{F_0}(C_l)
$$
over products $l\le\exp(T^{7.5})$ of **distinct blocks** $p^{\nu_p}$ of free primes and full raw index vectors modulo $l$. Here $F_0$ is the remaining set. The empty product is allowed. Since the index box gives $\Pr_{F_0}(C_l)\le200e^{2T}/l^2$, each extracted $F'=F_0\cap C_l$ has
$$
              \log l\le 3T^{5.1},\qquad |J|\le 3T^3,\qquad
                  \text{density of }F'\ge\exp(-8T^{5.1})                  \tag{2}
$$
where $J=J(F')$ consists of the primes dividing $l$. The partition uses neither the test list nor the affine forms.

For any $d\le\exp(110T^{5.1})$ on free primes outside $J$ with exponents at most $\nu_p$, pad its powers to full blocks, giving $d'$. Then $\log d'\le(1+T^{2.1}/\log B)\log d=O(T^{7.2})$. Thus comparison with $ld'$ is allowed. Any prescribed scalar residue per exact prime power of $d$ gives a union of $(d')^2/d$ full raw residue vectors modulo $d'$ by primitivity. Consequently
$$
       \Pr_{F'}(\text{these residues})\le d^{-1}(d')^{T^{-4.1}}
                                              \le d^{-1+2/T^2}.             \tag{3}
$$

### An event on the source

Write $W_0$ for $W$ off $J$. For any event $D$ on the source alone, $v=\Pr_E(D)$, we have
$$
             \mathbb E_{E,F'} W_0 1_D\ \ge\
                        \Omega_f(0.9v-O(T^{-0.18})).                       \tag{4}
$$
Also take $t\le\exp(C_*T^2)$ on free primes outside $J$, for arbitrary fixed $C_*$. Let $A_t$ prescribe one primitive scalar difference of the two inputs modulo each exact prime power of $t$. Then for $h=\lceil T^{2.01}\rceil$,
$$
    \mathbb E_{E,F'} W_0 1_D A_t
       \ll_{C_*} \frac{\Omega_f}{t}
                        \left(v^{1-1/(2h)}+\exp(-30T^{5.1})\right).         \tag{5}
$$
We allow different observations in these prescriptions and in the tests. For the upper bound simply drop all tests on $t$. The changes to independent products from $J$ and $t$ are factors $1+o(1)$ by their sizes and the lower cutoff $B$.

To verify the estimates use SS §§3–4 with the following parameters. Use its lower polynomial for (4) with $t=1$ and its upper polynomial for (5). Above support product $\exp(90T^{5.1})$ the maximum Fourier coefficient after multiplication by $A_t$ is $O(\Omega_f\exp(-45T^{5.1})/t)$. The Gram estimate including the source indicator and (2) give error $O(\Omega_f\exp(-30T^{5.1})/t)$. At smaller supports the products with $t$ fit (3), including the exponent constraint since $C_*T^2<T^{2.1}$. The fixed-size moment count with the factorial divisor in SS §4 has base
$$
                O(h B^{-1/2+2/T^2})=O(T^{-0.19}) .
$$
The number of monomials, their sup norm bound after removing the factor $t^{-2h(1-2/T^2)}$, and each modulus are all at most $\exp(O(T^{7.11}))=M^{o(1)}$. Thus the normalized nonconstant small supports after averaging in $F'$ have $2h$ norm on $E$ at most $O(T^{-0.18}t^{-1+2/T^2})$. Hölder supplies the factor $v^{1-1/(2h)}$. The constant support in (5) costs $O(\Omega_f v t^{-1+2/T^2})$ by (3), and $t^{2/T^2}=O_{C_*}(1)$. This proves both estimates.

### Supplying arbitrary differences

For a given $F'$ let $D_{\rm bad}$ consist of those $x\in E$ whose raw residue vector modulo $l$ has probability greater than $4/l^2$ under the uniform law on $E$. Put $w_E(J)=\Pr_E(D_{\rm bad})$. On the complement, all source events modulo $l$ have mass at most four times uniform, **without renormalization**. Write $\widetilde W=W1_{D_{\rm bad}^c}$. The conclusions are
$$
 \begin{aligned}
       \mathbb E\widetilde W&\ge\Omega_f(1/2-w_E(J)),\\
       \mathbb E\widetilde W A_q&\ll_{C_*}\Omega_f/q
                     \qquad(1\le q\le\exp(C_*T^2)) .                      \tag{6}
 \end{aligned}
$$
Here $q$ is supported on free primes, including any primes of $J$, with the same convention for $A_q$ as in (5). For the first inequality include in $D$ in (4) the requirements that the source be good and that the tests on $J$ pass. The latter are source conditions because the target is fixed there. The additional cost is at most $4|J|/B=o(1)$, and both this and the error in (4) are absorbed in the lower constant. For the second inequality write $q=q_J t$ with $q_J$ the part supported on $J$. We have $q_J\mid l$. Include in $D$ the good restriction and the prescribed differences at $J$, now again conditions on the source alone. This gives $v\le4/q_J$ by primitivity, so (5) suffices since $q_J^{1/(2h)}\le e^{C_*/2}$.

## 3. Refining with whole lists of primes

Only split primes are used for free digits and added blocks. Begin with $\mathcal B$ consisting of all split primes through $B$. Put
$$
                     D_r=\prod_{p\in\mathcal B}p^{r\nu_p}.
$$
Use TM §3's index classes and relative entropy at modulus $D_r$. That is, record the assigned piece and **both** free indices modulo $D_r$, using the uniform piece and independent uniform indices for the reference. As in LL §3 the actual law of a uniform site has relative entropy at most $T+\log2$ for $\log D_r=o(L)$. At other primes the remaining index coordinates have been reparametrized by a unit, so full residue probabilities there do not change except for a permutation of their indexing.

Take $\lceil T\rceil$ successive refinements from $k$ to $k+1$ starting at one. At the new depth, for every list $J$ of split primes outside $\mathcal B$ through $X$ of total block log weight $\sum_{p\in J}\nu_p\log p\le3T^{5.1}$ form
$$
                  w(J)=\sum_E (|E|/n)w_E(J)
$$
using all current classes of assigned density at least $\delta/8$ in their free boxes. Here $w_E(J)$ is defined just by the list as in §2. If $w(J)>T^{-0.7}$ add the entire list at the current depth, then repeat with the new classes. Keep all additions.

Indeed, conditional on an old class in the sum, the reference probability of its bad event is at most a quarter of the actual probability. Projecting onto this event charges at least $(\log4-1)w_E(J)$ in conditional relative entropy. The chain rule gives at most $O(T^{1.7})$ additions in total. To see the modulus room even up to a hypothetical first $\lceil T^{1.75}\rceil$ additions, we have
$$
            \log D_r\ll T(B T^{2.1}+T^{1.75}T^{5.1})=o(L).
$$
Here the initial block weight uses $\nu_p\log p\le T^{2.1}+\log p$. This verifies the entropy budget throughout. The fine index boxes have side lengths $M^{1-o(1)}$.

Take a refinement with entropy increment at most two. As in LL use the final prime set for this refinement at **both** depths $k,k+1$. The increment can only decrease, and at the finer depth
$$
                 w(J)\le T^{-0.7}\quad\text{for every eligible list}.       \tag{7}
$$
Discard classes of assigned density below $\delta/8$ and fine classes with conditional likelihood ratio given the coarse class above a sufficiently large absolute constant. This costs at most $n/8+n/16$ as in TM. With $Q_0$ the least common denominator use
$$
               Q=Q_0D_k,\qquad c(x)=Q_0x\bmod Q\mathcal O ,
$$
and use the original label law $\mu$. Keep labels $T_0$ retaining at least half their original population, so $\mu(T_0)>1/2$. Conditional on each original label the retained law is a subprobability dominated on the next $\nu_p$ digits simultaneously at all $p\in\mathcal B$ by a constant times independent uniform digits. This follows first at each coarse index class by the likelihood bound and invertibility of the two split projections, then by mixing. As in TM, lifts refer to digits of the **scaled** points.

Write $e_p=v_p(Q_0)$ and $k_p=v_p(Q)$. Delete arms having any unscaled order at least $k\nu_p$ at $p\in\mathcal B$. On each side the event requires congruence on the free indices when the shift difference is integral on that side, and is impossible otherwise. The modulus is $M^{o(1)}$. Fixing one endpoint gives a total loss in units of $n^2$ of
$$
             O(\delta^{-1}|\mathcal B|\exp(-T^{2.1}))=o(L^{-3}).           \tag{8}
$$
Do this last when estimating reserves. Both scaled orders at these primes are now strictly below $k_p$.

## 4. Reserve

Take the label tests and selection of TM §4, with all split prime powers in $Q$ through $X$ as the profile primes, including the untested ones. In particular use AP §2 with $\lambda$ small and $H$ large, revealing first the nonsplit part and the split factors above $X$, then these profile primes in decreasing order. Use
$$
  Y=\begin{cases}
       \max(\Delta^a,\exp(R^{0.19})) &\text{in the interval case},\\
       \max(\Delta^a,H) &\text{in the fixed case},
     \end{cases}
$$
with $a>0$ sufficiently small for AT and $aC<1/4$. No rounding up of $Y$ is needed. In particular $Y<B$ in the fixed case. In the interval case let $\eta=R^{-0.04}$, and otherwise $\eta=1$.

TM's bound $R^{0.66}\log R\ll L$ still holds. Indeed a given label can have nonzero split symbols only at primes of $\mathcal B$ or of the individual denominator of the shift, of total log weight $O(L)$. Apply TS §4. Hence $\log Y\ll L^{0.29}$. As usual put
$$
          \Omega=\prod_{Y<p\le X,\ p\ {\rm split}}(1-1/p)
                           \gg_a\sqrt{\log Y/L}.
$$
Use MC test 1 wherever eligible in this product and write $\mathcal K$ for the product of its weights normalized by $1-1/p$ there. This kernel satisfies MC (6), including for initial products. Moreover $\mathcal K\ll\log L$ even when $Q_0$ is enormous. Indeed any passing test 1 requires at least one nonzero symbol. The two label supports have total log weight $O(L)$, so use Mertens through $L$ and direct counting above it. Use constant $1-1/p$ at primes of $\mathcal B$ when test 1 is ineligible, as allowed by (8). At all other tested primes when test 1 is ineligible use MC test 2, imposing exact order $k_p=e_p$ on the first side whose scaled order is at least $k_p$, or giving constant weight $1-1/p$ if neither side qualifies.

Given two fine classes, each nonconstant test 2 is one affine exclusion on the free indices with both observations primitive. The choice of side is determined by the labels. This uses that divisibility of $Q_0(y-x)$ through $p^{e_p}$ on the indicated side is already visible there. Let $w$ be the resulting product of weights, with arms failing further requirements assigned zero.

### Small and large testing thresholds

Call the case $\log Y\le bT$ small and the rest large, with $b>10$ a fixed constant chosen in §6.

* In the small case take all split primes through $X$ outside $\mathcal B$ as free primes in §2. In each target fine class $F$ retain its extracted subclasses and for each source fine class $E$ impose the additional good restriction of (6). Thus before (8) the mean arm weight on $E\times F'$ is at most $O(\Omega\mathcal K)$ and at least $\Omega\mathcal K(1/2-w_E(J(F')))$. By fixing $F'$ first and using (7), the total subtracted term in units of $\Omega n^2$ is $O(T^{-0.7}\log L)=o(\eta^2)$ since $\eta^2\gg_b T^{-0.08/0.19}$. This remains true after any additional label weights between zero and one.
* In the large case skip the target extraction and good restriction. All nonconstant test 2 primes exceed $e^{bT}$. On every fine-class pair TH (4) gives mean weight between constant multiples of $\Omega\mathcal K$, with relative Gram error $O(e^{2T-bT})$.

Either way the main term dominates a fixed multiple of $\Omega\mathcal K\,d\mu^2$ on $T_0^2$, using the retained fractions and at most $1/100$ target loss in each class. Thus TM §4 gives the same reserve. In the fixed case weight $\gg\Omega n^2$ remains after reference selection, orientation and list pruning. In the interval case use the cut or far witnesses on the designated ball, with far orientation $\mu(c_x)\le\mu(c_y)$, and require success fraction at least $a_0=c_0\eta^2$. The sum of weights times success fractions is $\gg\eta^2\Omega n^2$. The uniform losses in (8) and below are harmless since $\eta^2\Omega\gg L^{-1/2}$.

## 5. The rotation estimates

### Size of the denominator

Remove zero arms. Above $X$ remove arms with a strictly positive and a strictly negative unscaled order at the same split prime. Then group by pin, length and both orders above $X$. TM §6 gives boundedly many groups per pin and length, and its loss $O(n^2\delta^{-2} L(1/X+1/M))$ is negligible. There is no middle-prime record needed here.

We check the short product used for the denominator list of TM §6. Put $D_*=\max(Y,e^{bT})$. For the sum of positive unscaled orders with log prime weights through $D_*$ on either side, delete arms with sum above $L^{0.95}$. Indeed ignore pieces with density below $\delta L^{-4}$, then use the argument of LL §2 on each pair. An order can be positive only on a side with integral shift difference. Use the moment estimate of TH §2 (via Sparse pins) through powers $e^{8T}$ at log inverse density at most $2T$, with products $\exp(O(T^2))=M^{o(1)}$. For higher powers up to the caps $\lceil 2\log D_*/\log p\rceil$, the nonconstant coefficients cost $O((\log D_*)e^{-8T})$ each by geometric summation and the Gram loss is at most $O(e^{2T})$. The independent mean here is $O(\log D_*)$ and the chance of any cap hit is $O(e^{2T}/D_*)$ by one free input, using $D_*^{3}=M^{o(1)}$. Thus the loss is
$$
            O\left(n^2(L^{-4}+L^{-0.95}\log D_*)\right)=o(n^2 L^{-1/2}).
$$

In a comparison $z=x+u(y-x)$ within a group write $q=q(u)$ for the denominator ideal norm as in QR. This is at most $M^{O_C(1)}$. At $p^r\Vert q$ the orders change by $r$ in opposite directions. On the support of the two unscaled displacement denominators the signed choices cost $M^{o(1)}$ for a fixed triple of pieces, or globally when $Q_0\le M^C$, exactly as in TM §6. Off this support all orders are nonnegative in unscaled units.

* Through $D_*$ off the support the changed product is at most $\exp(L^{0.95})$ by the short product, giving $M^{o(1)}$ signed choices.
* Above $D_*$ off the support and outside $\mathcal B$ the first unscaled order is fixed at zero in the tested range, and both orders are fixed above $X$. Indeed test 1 cannot pass when both labels agree at the prime, and test 2 requires the first order zero in unscaled units.
* For primes of $\mathcal B$ above $D_*$ off the support the order gap is strictly below $k\nu_p$ by (8), so count the signed choices **separately** at cost $\exp(O(\log D_k))=M^{o(1)}$. No assumption that the added primes are small is needed.

Thus the list has the required size. Use the two deletions of TM §6. For $Q_0\le M^C$ remove base arms with a comparison of $q>M^{1/2}$ in original groups of size at least four. The two-rotation bound there applies since $Q_0P$ has polynomial diameter, $\log n\asymp L$ and the list is global. Groups originally smaller already have bounded contribution per group. For $s\le M^{2-\epsilon}$ remove base arms with a comparison of $q>M^{2-\epsilon/2}$. The packing count there costs at most $s^2 M^{\epsilon/2+o(1)}$ per pin, which is $nM^{-\epsilon/2+o(1)}$ or less since $\delta^{-1}=M^{o(1)}$. Both losses are negligible.

### Comparison integrals at two costs

For each remaining rotation use the integral $I_u$ of TM §7. It takes independent labels with law $\mu$, uses the first arm's normalized label kernel and supplies independent uniform lift digits beyond each label, requiring integrality and the correct allowed label on the scaled output $Q_0z$. Necessary conditions on labels may be retained. All counts below weight comparisons by the product of the two arm weights and use units of $\Omega n^2$. As in TM one can reverse on physical counts and use $I_{u^{-1}}$. The output index has no multiplicity.

1. **All remaining denominators.** The crude estimate of TM §7 costs at most $\exp(C_1 T)$ times the integral for a fixed $C_1$, with the same bounded factors per changed prime allowed in TM. Indeed each surviving coarse class has density $\gg\delta L^{-4}$ after discarding negligible classes, at cost $O(nL^{-4})$ sites. Enlarging each to the full coarse box therefore costs $O(e^T L^4)$ per input. The step after scaling is $Q$ and the coarse side is $M^{1-o(1)}$. The lift lattice argument of TM at either denominator cutoff costs at most $O(\Delta)$ extra per input and gives boxes of side at least $M^{\epsilon/5}$, sufficient for the upper sieve at unchanged primes. Here $\theta$ was chosen sufficiently small in terms of $\epsilon$. At changed primes drop free tests as in TM. We can forget all source restrictions for this upper bound.
2. **Small case, $\log q\le C_*T^2$.** The cost is an absolute constant times the integral for sufficiently large $M$ at any fixed $C_*$. At each change $p^r\Vert q$ only the expanding side needs extra digits, $r\le\nu_p$. At primes of $\mathcal B$ the fine classes give these. Elsewhere the change is through $X$ and the required information is a **difference** of the free digits on that side. More precisely, for fixed input labels and any particular output symbol allowed at this prime, in the identity
$$
                        Q_0 z=Q_0 x+u Q_0(y-x)
$$
   the first term is known modulo $p^{e_p}$, and the expanding coefficient has order $-r$. Thus the condition on the second term specifies $Q_0(y-x)$ modulo $p^{e_p+r}$ on this side. Its first $e_p$ digits are already known. If compatible, the remaining requirement is one primitive affine difference modulo $p^r$ on the two free index pairs. This includes $e_p=0$, when we require only integrality. On the contracting side the labels suffice. The possible output conditions correspond to disjoint prescriptions on the required differences. Equivalently partition by those differences first, then check the output label.

   For every fixed $E,F'$ apply (6) to the product of the free changed powers in $q$. This charges the independent uniform probability of each prescribed difference, times $\Omega_f$ and a constant. Summing gives the required integral bound at these primes, since uniform differences give the same output as independent uniform lifts. The bound is independent of the choice of target subclass. Sum over subclasses, then use the conditional domination in §3 on the remaining fine digits at $\mathcal B$, once per input. This proves the estimate, with the free tests at unchanged primes retained throughout. For uniformity in $C_*$, use the actual exponent loss $T^{-4.1}(1+T^{2.1}/\log B)=o(T^{-2})$ from (3) in the proof of (5). Also $q_J^{1/(2h)}=1+o(1)$. Thus increasing $C_*$ only changes the threshold for sufficiently large $M$.

In particular the conditional domination is applied **after** the count on each pair of fine classes. Requiring the source digits to be uniform conditional on passing the sieve would need a different estimate.

## 6. Summation

We give the transfer from TM §8. In particular the tails used here are estimates for **integrals**, before either cost of §5.

* At a tested prime the first-side scaled order is at most $k_p$. When test 1 does not apply and that order is below $k_p$, the second-side order is at most $k_p$ as well. These are the actual consequences of test 2, with (8) at the added levels. At an untested profile prime in the fixed case, both orders are visible because $Y<B$ and (8) applies. Thus the first-power argument of AP §5 at missed tests uses the known agreement through one more digit than the smaller order. There are no untested primes outside the label modulus in this fixed case. In the interval case only the small-variation and symmetric estimates are needed, with no test implication at primes through $Y$.
* Write $U$ for the dyadic magnitude of the largest changed prime, $V=R_*(c_x,c_y)+R_*(c_x,c_z)$ as in TM, and $D$ for TL's pair total. Above $Y$ with $V\le0.001\log(2U)$, the prefix estimate gives $O(U^{-0.006})$. This applies throughout the interval case for largest change above $Y$. In the fixed case the remaining estimates of TM §8 item 2 give bounded total outside a graph of bounded clique number, with tail $O(F_0^{-\gamma})$ at largest prime above $F_0>H$ and $O(e^{-\gamma d_0})$ in decaying bins with $D\ge d_0$. Here $\gamma>0$ is fixed, and $D\gg\lambda V$ in these bins. The separate low-variation nonreal estimate using QR (4) has $V\le0.001\log\Delta$. The bounded factors per changed prime allowed for the crude estimate are precisely those of TM.
* In the interval case for largest change through $Y$, use TM §8 item 3, with no enlargement of $Y$. If $Y=\Delta^a>\exp(R^{0.19})$, the sum on nonreal rotations is $o(\eta^2)$ as $H$ grows. Otherwise drop $\log q>R^{0.42}$ at cost $\exp(O(R^{0.04}+\log R)-cR^{0.23})$. For the rest join distinct arms sharing at least $a_0^2/2$ of the witnesses for cuts, or all distinct arms for far successes. For cuts, too many primes would divide $qN(1-u)\le4q$. For far successes reverse on the physical count so the first endpoint has smaller label mass. The far orientation supplies the symmetric comparison of masses on complete paths, and the joined cost is $\exp(-cR^{0.52}+O(R^{0.42}))$ by MC §5. In the discriminant alternative join nonreal comparisons.

For the **large case** we always have $Y=\exp(R^{0.19})$, since $\log\Delta\ll\log L$. The cost $e^{C_1 T}$ is absorbed in both exponential estimates since $R^{0.19}>bT$. For largest changes above $Y$ take $0.006b>C_1+2$. This gives $o(\eta^2)$ after the crude cost.

For the **small case** also impose $b\gamma>C_1+2$. Pay the crude cost on largest changes above $e^{bT}$ and in decaying bins with $D>bT$. Their totals are exponentially small in $T$. For the remaining comparisons to be estimated (in the fixed case only nonreal nonedges) $V\le C_2 T$ for some fixed $C_2$, since in the interval case $V\le 8R^{0.04}$ and in the fixed case the preceding small-variation bounds or the control by $D$ apply. For $\log q>C_*T^2$ the one-label estimate and QR (1), with Rankin exponent $1/(bT)$, now give at most
$$
                   T^{O(1)}\exp((C_1+2C_2-C_*/b)T)
$$
including the crude cost. Indeed all primes are at most $e^{bT}$, so insertion of $q^{1/(bT)}$ in the Euler sum with local weights $C_3/p^r$ at $p^r\Vert q$ costs at most a fixed power of $T$. Take $C_*$ sufficiently large. These errors are $o(\eta^2)$. For everything left apply the second estimate of §5 and use the original integral bounds at constant cost. In particular $\lambda,a,H$ can be chosen as in TM with the fixed domination and sieve constants, before $b,C_*$. The stated estimates apply on both orientations using the same ranges.

The last step is TM §8. In the fixed case TL §7 puts a fixed fraction of squared group weight on nonedges, including the diagonal. Diagonal and real costs are bounded by twice total arm weight. Thus squared group weights sum to $O(\Omega n^2)$ and Cauchy–Schwarz gives (1). In the interval case sample arms independently with probabilities $w$ and delete one arm per surviving joined comparison, including the discarded ranges. The expected remaining sum of success fractions is $\gg\eta^2\Omega n^2$. Each group contributes at most a constant by the shared-success estimate for cuts, or by the absence of nonreal comparisons otherwise. Now $\eta^2\sqrt{\log Y}\ge R^{0.015}$, proving (1) again.

## 7. Limits and reproducibility

Any fixed fraction of the original sites still satisfies the density condition on increasing $A$, so all but an arbitrarily small fixed fraction of pins have $\gg n/\sqrt{\log(2n)}$ distances, allowing dependence on that fraction. The results require polynomial control of individual shift heights and the two alternatives on piece counts or common denominators in §1. They give no sharp unrestricted bound for [Erdős 604](https://www.erdosproblems.com/604). The fourth and higher powers of $T$ in the block and list sizes are costly. Can the same source bound be obtained by exposing only the part of a block needed for a particular comparison?

The [diagnostic](check_mask_lifts.py) and [output](mask-lifts-results.txt) check padding, joint source truncation, signed displacement orders and the arithmetic of the exponent choices. See also the [spread sieve diagnostic](check_spread_sieve.py). These finite tests cannot verify the asymptotic transfers or their dependencies.
