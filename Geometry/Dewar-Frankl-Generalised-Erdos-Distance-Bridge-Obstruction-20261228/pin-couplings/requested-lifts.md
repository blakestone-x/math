# Revealing only the digits requested by an arm

**28 December 2026 · AI-assisted proposed proof for independent review**

[Grid guide](README.md) · [Cube root](cube-root.md) · [Longer lifts](long-lifts.md) · [Checks](check_requested_lifts.py) · [Output](requested-lifts-results.txt)

## 1. A square root of the log volume

Let $P$ consist of $n\ge2$ sites in $v[m_1]+w[m_2]$ with $v,w$ any independent plane vectors, $[a]=\{0,\ldots,a-1\}$ and $N=m_1m_2$. Put $L=\log(2N)$. For $D_x(P)$ the number of positive distances from $x$ into $P$, we propose that for an absolute $c>0$,
$$
 \boxed{\quad n\ge N\exp(-c\sqrt L)
     \quad\Longrightarrow\quad
          \sum_{x\in P}D_x(P)\gg n^2/\sqrt{\log(2n)} .\quad}                 \tag{1}
$$
No energy hypothesis is needed. Under the many-rectangle hypotheses of [Longer lifts §1](long-lifts.md) (LL), with the density condition replaced by that of (1), the same conclusion holds with $c$ and the implied constant allowed to depend on $\beta,C$ there. As in LL §1 this gives the single-rectangle assertion by its short-side and height reductions, since $n=N^{1-o(1)}$.

We use [Cube root](cube-root.md) (CR), LL, [Spread sieve](spread-sieve.md) (SS) and their dependencies as proposed proof inputs. Use their abbreviations for the rotation estimates, including [All powers](all-powers.md) (AP), [Thin masks](thin-masks.md) (TM), [Quadratic rotations](../pinned-604-additive-sets/quadratic-rotations.md) (QR) and the eligible balls of [Popular powers §3](../pinned-604-additive-sets/popular-powers.md) (PP). The sieve and reciprocal-prime estimates use the arguments of Price cited in LL.

In CR the lift cost is controlled for a whole block of additional digits across every prime. A comparison of two arms at a pin only uses those extra digits at changes of order. For a change of size $l$ the two input sites must already agree on one side through $l$ digits. We use the probabilities of such agreements to decide **how frequently to advance the depth at each prime**. Another important point is that either one of the inputs can supply the random digits of a difference. This lets us bound the lost mass on each row before choosing the cutoff for the tests.

## 2. Parameters and digit counts

Work with the many rectangles of LL. Assign sites uniquely. Use
$$
          T=c_0\sqrt L,\quad W=\log T,\quad B=T^2,\quad V_0=W^{12},
                \qquad \delta=n/N\ge e^{-T}.
$$
Here $c_0>0$ will be sufficiently small. We prove the estimate at $c_0$, and can state (1) at $c=c_0/2$ so that the estimate passes to each fixed positive fraction at large $N$. All arguments take $N$ sufficiently large. Use only split primes below. As in LL §2 the observations of the index pair on either side are affine with a unit coefficient, and the two orders of the difference are nonnegative with sum fixed by length.

### Size of the boxes

We use the preliminary case of LL §2 to assume $\log\Delta\le C_1 T$, and SS with CR §2's moment estimate at the present $B$. We record how to interpret small-modulus arguments at this density.

* For every fixed $D$, log moduli bounded by $DT^2$ can be taken below $(\beta/100)L$ by requiring $Dc_0^2$ sufficiently small. In particular direct counting on boxes of side at least $N^{\beta/2}$ gives an upper factor two over uniform probabilities of residue events, and total variation error $O(N^{-\beta/2}\exp(DT^2))$. We require this only for finitely many fixed constants.
* In LL §2 the uses of [Sparse pins §2](../pin-fibers/sparse-pins.md) at $Z=e^{10T}$ use moments of order $O(T)$ and log moduli $O(T^2)$ with fixed constants. These fit by this convention. The larger powers use the unchanged Gram estimate. Thus the reduction in $\Delta$ applies.
* In SS §§2–3 the extraction moduli through $e^{200T^2}$ fit. When restricting extractions to primes through $X=N^\theta$, we may require $e^{200T^2}<X$. The Fourier denominators in the upper and lower polynomials are controlled by $\theta$ as before. In CR §2 the factorial count (2) works at $B=T^2$. The total log modulus, log number of terms and log upper bound on absolute monomials after factoring out the indicated common factors are each $O(T^2)$, since $hV=O(T^2)$ on all its bands. Here $h$ and $V$ refer to that calculation. Take $c_0$ small enough that the **sum** of these bounds is below $\beta L/4$. This makes the transfer error before taking roots exponentially small in $L$ in the normalized moments. The rest of CR §2, including restriction to the source, applies unchanged. In particular SS (1), (2), (7) hold, with $|J(F')|\ll T^2/W$ for each extracted subclass. The list reciprocal sum is $O(1/W)$.

The constants in the SS bounds can be fixed uniformly upon decreasing $c_0$. Choose $\theta$ first as in LL, then the preliminary discriminant constant $C_1$, then the SS estimate for log scores with $\log Y\le(C_1+1)T$, then the SS upper estimate for the resulting fixed multiple of $T$ in the log auxiliary modulus. In each step it suffices to reduce $c_0$ further.

### Amounts of agreement

Take the initial prime set through $B$, with possible additions from $(B,e^{3T}]$. Let $\mathcal B$ be any such set with total added log weight at most $100B$. Write $J_p$ for the first positive depth where agreement on either side (the union over the two sides) of two independent uniform sites has probability at most $T^{-2}$. It exists with $J_p\log p=O(T)$ by taking modulus at least $e^{2T}$ as in LL. For $1\le l\le J_p$ let $m_{p,l}$ be the maximum mass of a symbol on either side modulo $p^l$ under the original site law. Put $a_p=2\sum_{l=1}^{J_p}m_{p,l}$. Then
$$
 |\mathcal B|\ll B/W,\qquad
 \sum_{p\in\mathcal B}J_p\log p\ll B,\qquad
 \sum_{p\in\mathcal B}a_p\log p\ll T.                                     \tag{2}
$$

The first two bounds follow as in CR §3 with $\zeta=T^{-2}$. Explicitly, for $q_p=p^{J_p-1}>T^{10}$ some side has collision probability at least $T^{-2}/2$. Its symbols of mass at least $T^{-2}/4$ carry total mass $u\ge 1/(2T)$ and uniform mass at most $4T^2u/q_p$. This costs at least $u(\log(q_p/(4T^2))-1)\ge(\log q_p)/(4T)$ in relative entropy. Over independent reference observations these costs sum to at most $T+\log 2$, by direct counting and projection of the piece and full index data. If the sum of $\log q_p$ for such powers reached $10B$, take a first crossing. The last term is $O(T)$, so box counting applies and gives a contradiction. Smaller $q_p$ cost $O(B)$ by the prime count and the additions bound.

For the last bound in (2), choose one maximizing symbol at each depth, on its own maximizing side. Let $G_p$ be the number of these symbols hit by a site. Under independent reference index residues the deepest hit on this list is at $l$ with probability at most $p^{-l}$. No nesting is needed. Consequently
$$
     \mathbb E_{\rm ref}\exp\left(\tfrac14\sum_p G_p\log p\right)
                     \le\prod_p(1+C p^{-3/4})=\exp(O(T^{1/2})).
$$
Indeed $\sum_{p\le B}p^{-3/4}=O(B^{1/4})$ and the additions satisfy the same bound. The product estimate holds even conditional on the piece. By the second bound of (2), box counting and restriction to the sites cost at most $2e^T$ on this entire modulus. Jensen proves the last bound of (2).

## 3. A schedule and its entropy budget

Call primes through $\sqrt T$ low and the others high. Put
$$
       b_p=\begin{cases}
          \min(J_p,\lfloor V_0/\log p\rfloor)&p\text{ low},\\
          0&p\text{ high}.
          \end{cases}
$$
Use $m=\lceil T\rceil$ rounds. If $p$ enters the prime set at round $t_p$ (one for the initial primes), its coarse and fine depths in round $t\ge t_p$ are respectively
$$
       k_p(t)=J_p+\lfloor(t-t_p)(a_p+b_p)\rfloor,
          \qquad k_p(t)+J_p .                                             \tag{3}
$$
Each of the two kinds of data records the piece and both original index coordinates modulo the product of its prescribed powers. The reference chooses a piece by volume and then independent uniform residues. The log fine modulus is $O(T^2)$ uniformly by (2), since $\sum b_p\log p\le\sqrt T V_0=o(T)$. Thus the boxes after fixing any such data have sides at least $N^{\beta/2}$. The relative entropy of either law against its reference is at most $T+\log 2$. All refinements use consistent reference laws, including when a new prime is added.

In each round apply the addition rule of CR §3 to the **fine** classes. Use the original weights $|E|/n$ of classes $E$ of assigned density at least $\delta/8$. Add any candidate prime outside the current set where mass above the symbol threshold $T^{-3/2}$ on at least one side exceeds $1/T$, with the symbol probabilities measured in those classes. Recompute until no addition is called for. These choices are deterministic given the site set, with ties broken arbitrarily. Each added prime costs at least $(\log p)/(16T)$ in relative entropy for large $T$, by projection to the heavy symbols on a side carrying at least half their union mass, since $\log(p T^{-3/2})-1\ge(\log p)/8$. Thus the total added log weight cannot cross $50B$. Through any first crossing the budget of (2) holds, since one addition costs at most $3T$ in log prime weight. Fine data over all rounds form a refinement chain, so the entropy argument applies even with all earlier additions retained.

At the end of **each** round use CR (4), denoting its two masses, at thresholds $T^{-3/2}$ and $100/B$ respectively, by $u_p,v_p$. Thus over remaining candidates
$$
        \max u_p\le 1/T,\qquad \sum u_p\ll T/W,\qquad \sum v_p\ll T .        \tag{4}
$$
Indeed the factorial moment proof there uses log moduli $O(T^2)$ on the reindexed boxes. The bounds include SS extraction primes above $e^{3T}$ since the primitive full-box bound there is $O(e^{2T}/p)$ after restriction.

### The order in which digits enter the coarse data

Use a second chain, this time the chronological order of the **coarse** data, extending it at the end to the last fine data. Reveal the piece first. A digit here means a pair of raw index digits at the same prime and depth. At each transition from one coarse round to the next reveal the additional low digits first, then the high digits, including the newly added primes. Use increasing depth at each prime. In the final extension also reveal low digits first. This is one fixed order on the digits. For a digit $d$ let $I_d$ be the expected relative entropy of its conditional law given all preceding data against uniform on the $p^2$ digit pairs. By the chain rule
$$
                            \sum_d I_d\le T+\log 2 .                       \tag{5}
$$
The fine chain used to decide additions need not be a subsequence of this order.

For a site $x$ let $C_t(x)$ denote its full coarse data. In the coarse round $t$ the **label** $c_x$ is the vector of observations on both sides at all current primes through the respective depths $k_p(t)$, forgetting the piece and the full indices. Use law $\mu$ from all the sites. For two sites define
$$
 A_p(x,y)=\max\big\{0\le l\le J_p:
     \text{the two sites agree on at least one side modulo }p^l\big\}.
$$
These numbers are determined by the labels, since $k_p(t)\ge J_p$. Given $C_t(x)$, for an independent uniform $y$,
$$
                     \Pr(A_p(x,y)\ge l)\le 2m_{p,l}.                       \tag{6}
$$
For a set of primes we say that a site supplies the requested digits if we observe the first $A_p(x,y)$ raw digit pairs **after** $k_p(t)$ there. This is only a definition of the observations. It does not assume a uniform law.

## 4. The cost of the requested digits

For an ordered pair $(x,y)$ in round $t$ define three likelihood ratios on the **first** site. Each is its conditional probability of the indicated actual data divided by the uniform probability on the corresponding raw digits.

* $L_t(x)$ uses the next $b_p$ digits at all low primes, given $C_t(x)$.
* $H_t(x,y)$ uses the requested digits at the high primes, given $C_t(x)$ and the data of $L_t(x)$.
* $G_t(x,y)$ uses the requested digits at all primes, given $C_t(x)$.

In each of the last two definitions the set of digit positions is fixed by the coarse data of the two inputs before taking probabilities. In particular we may condition also on $C_t(y)$ by independence of the two draws. All ratios are functions of the two fine classes. The dependence of $H_t(x,y)$ on $y$ is only through its **high-prime label**.

We claim that in some round
$$
             \mathbb E[\log L_t+\log H_t+\log G_t]\ll 1,                   \tag{7}
$$
for independent uniform sites with no restrictions. Each of the three expectations is nonnegative.

To prove it, use the order of (5). All low digits of $L_t$ appear in the very next transition, by (3), or in the final extension. They precede every requested high digit after the current coarse data. They are disjoint over rounds, so the sum of the expectations of $\log L_t$ over $t$ is at most (5). Indeed, if some earlier digits in the transition are skipped, conditioning on them can only increase expected relative entropy against the uniform law.

For each of the other two ratios use the chain rule on the requested digits, in the same global order. Fix the current coarse data of both sites. For each requested digit $d$, its expected entropy charge is at most its charge with **every** earlier digit of the first site conditioned on, averaged given the first site's current coarse data. This is convexity of relative entropy, since the requested set is fixed in this calculation. In the case of $H_t$ the extra low data in the conditioning are all earlier than $d$ and are averaged in this bound. Independence makes the bound independent of the second site. Thus after averaging over both sites, digit $d$ at depth $k_p(t)+l$ costs at most
$$
                               2m_{p,l} I_d
$$
by (6). The bound applies to any digit that can be requested in this round, and zero is charged elsewhere.

For a fixed digit of depth $D$ at $p$, let $n_l$ count rounds after entry, including the entry round, with $D-k_p(t)=l$. For $1\le j\le J_p$,
$$
                     \sum_{l=1}^j n_l\le 1+j/(a_p+b_p).
$$
This is the number of integers possible in a half-open interval of length $j/(a_p+b_p)$ by (3). The sequence $m_{p,l}$ is decreasing in the weak sense. Summation by parts now bounds the total multiplier on $I_d$ for either of the two likelihoods by
$$
   \sum_{l=1}^{J_p}2m_{p,l} n_l
       \le 2m_{p,1}+\frac{a_p}{a_p+b_p}\le3 .
$$
This step allows many overlapping windows of future digits, including windows extending past the last coarse round. Summing by (5) and averaging over rounds proves (7).

Fix such a round. Omit its subscript. For each likelihood the mean negative part of its log is at most $1/e$ since it is a likelihood ratio on each conditioning event. Thus for $D>0$,
$$
      \Pr(\log L_t>D)+\Pr(\log H_t>D)+\Pr(\log G_t>D)\ll 1/D .             \tag{8}
$$

## 5. Row pruning and selection

Use CR §§4–5 with the label law of the chosen round. To recall the relevant bounds, let $K_p$ be the normalized test 1 kernel when eligible and one otherwise, from AP §2. For a common cutoff $Y\ge H_0$ put $\mathcal K_Y=\prod_{p>Y}K_p$ over the label set and $\mathcal K^*=\sup_{Y\ge H_0}\mathcal K_Y$. For large enough fixed $H_0$ after AP's $\lambda$, the following hold.
$$
 \begin{split}
   \mathcal K^*&\ll W,\\
   \prod_{p>\max(Y,\sqrt T)}K_p&\ll1,\\
   \int f(x)g(y)\mathcal K^*(c_x,c_y)\,d\mathbb P(x)d\mathbb P(y)
          &\ll(\log W)^2\|f\|_{1+1/W}\|g\|_{1+1/W} .                       \tag{9}
 \end{split}
$$
The first two bounds use $K_p\le(1-1/p)^{-1}$, Mertens through $B=T^2$ and (2) above $B$. The last is CR (5) for nonnegative functions on the original site law. Its proof needs only these conditional kernels and the prime count in (2).

### Marks common to CR

Take fine classes of density at least $\delta/8$, losing at most $n/8$ sites. Use SS to partition each such target class with the chosen label primes excluded from the search. As in CR §5 mark pairs of fine classes where agreement reaches $J_p$ on either side at any labelled prime, or where the mean unsieved loss from the exceptional lists in SS exceeds $1/100$ in either orientation. Use original masses throughout.

These marks have total mass $o(1)$ even weighted by $\mathcal K^*$. For the first marks, CR (6) bounds the cost at each prime by $O((\log W)^2/T^2)$ since each side has collision probability at most $T^{-2}$. Sum by (2). For the second marks use (4). The very light source contributions of CR §5 are $O(T^2/(BW))=o(1)$ uniformly per class pair and are subtracted from the threshold. Agreement on heavy sites at both ends costs
$$
    O\left((\log W)^2\sum_p u_p^{2/(1+1/W)}\right)
                       =O((\log W)^2/W)
$$
by (9). Medium or heavy against nonheavy, or medium against heavy, costs at most $O(W T^{-3/2}\sum_p(v_p+u_p))=o(1)$ by summing the subclasses back into their fine classes as in CR. This gives the assertion by weighted Markov.

### Additional marks

Mark a pair if $\log G_t>W^3$ in either input order. By (8) and (9) these marks too have $\mathcal K^*$-weighted mass $o(1)$. Discard fine classes whose row of the marks so far weighted by $\mathcal K^*$ exceeds the square root of an $o(1)$ bound for their total. This costs $o(n)$ sites.

Fix a large constant $D$ and discard fine classes with $\log L_t>D$. Also mark a pair if **both** $\log H_t(x,y)>D$ and $\log H_t(y,x)>D$. For the latter marks we need a row bound uniform in the choice of cutoff. For every fixed $x$, define
$$
                  r(x)=\Pr_y(\log H_t(x,y)>D).
$$
This is a function of its fine class. For every $Y\ge H_0$ the marked mass in this row weighted by $\mathcal K_Y$ is at most $C r(x)$ with $C$ absolute. Indeed the event on $y$ in this definition depends only on its high-prime label. For fixed $x$ and this high prefix the product of the remaining kernels has conditional mean at most one in $y$ by the local row bounds, applied backwards in the decreasing prime order. The high product is bounded by (9). This gives the claim for every cutoff without taking a pointwise supremum inside the low-prime integral. The same holds for columns by symmetry of the marks and kernels.

Discard fine classes with $r(x)>D^{-1/2}$. This and the preceding likelihood discard have total cost $O(D^{-1/2})$ in site probability by (8). Thus for $D$ large enough the set $T_0$ of labels retaining at least half their original mass, before SS subclass remainders, has mass greater than $1/2$. Between surviving classes require no mark. Their losses in any row with kernel $\mathcal K_Y$ are at most $C D^{-1/2}+o(1)$ against the original masses.

### Reserve

Use LL §4 with the eligible balls and either-far successes of CR §5. The entropy bound on the original coarse data gives LL (8), so $\log Y\le(C_1+1)T$ for large $N$. In an unmarked pair of retained classes, SS with its extra exclusions and the cap and log restrictions LL (10) gives mean arm weight between fixed multiples of $\Omega\mathcal K_Y$ before diagonal removal, by the proof of CR §5. Here $\Omega$ is the independent sieve product from LL (9), with $\Omega\gg_a\sqrt{\log Y/L}$ at the movable threshold parameter $a>0$ of AT.

For clarity, choose the small absolute eligibility mass $b_0$ of PP §3, then $D$ large enough in terms of it. In the interval case each success event contains a rectangle of larger mass at least $b_0/2$ and smaller mass $s\ge\eta$ in the witnessing ball. The kernel mass before class pruning is at least three quarters of the product mass for sufficiently large lower scale $H$, by MC (6) as in CR. Retention on $T_0$ keeps at least a quarter of that. The row losses on the rectangle are at most $s(CD^{-1/2}+o(1))$ by symmetry, hence small enough. The either-far orientation uses the symmetric class relation before the lower sieve. In the fixed case the six-cycle reference and removal of ineligible balls of PP cost as in CR §5, with an additional arbitrarily small fixed loss by the row bound. The other list and rare-agreement prunings are unchanged, since they use the original laws. We obtain the reserve
$$
                     \gg\eta^2\Omega n^2
$$
in arm weight, including the success fractions as multipliers in the interval case. Use $\eta=1$ in the fixed case. Diagonal removal costs at most $n$. All actual orders at labelled primes are strictly below $J_p$ by the first marks.

## 6. The lift integral

Group by pin, length and orders above $X$ as in LL §5, with boundedly many groups per pin and length. For a rotation $u\ne1$ with reduced denominator ideal of norm $q=q_b q_f$, use $q_b$ on the label primes and $q_f$ elsewhere. Then $q_f\le Y^{C_5}$ as in LL (13). At a labelled change $p^l\Vert q_b$ the expanding side of the input displacement $y-x$ must have order at least $l$, by integrality on the output arm. Thus
$$
                     l\le A_p(x,y)\le J_p .
$$
Impose the first inequality on the input labels, as well as all other necessary label restrictions. The output label and its local integrality are determined on fine classes since $l$ further digits suffice on the expanding side and none are needed on unchanged or contracting sides.

The comparison bound LL (14), including its external $1/q_f$, holds with one additional factor at most
$$
                \begin{cases}
                  2e^{2D}, & \log q\le V_0,\\
                  e^{W^3}, & \log q>V_0 .
                \end{cases}                                               \tag{10}
$$
Here the underlying integral still uses independent Haar lifts on either input. To prove this, first apply SS (2) on fine-class pairs and subclasses, bounding the second arm weight by one. This gives the free factor as in LL. Sum the upper bounds over subclasses. All marks and the likelihoods of §4 depend only on the fine classes. Fix the two coarse data and use the two independent original conditional site laws there, with restrictions as indicators.

If $\log q\le V_0$, at every low prime the next $b_p$ digit pairs suffice. Cover the unmarked pairs by the two alternatives in which the first or the second input has $\log H_t\le D$. In each alternative that input also has $\log L_t\le D$. Its subprobability on these low digits and the requested high digits is bounded by $e^{2D}$ times the uniform law. This follows by multiplying the two likelihoods, because the requested high positions are fixed by the two coarse data, without any conditioning on the other input's fine data. All further restrictions on the fine classes can be dropped, keeping restrictions on the labels, including the output. For $\log q>V_0$ use the first input's $G_t$ bound in the same way, now on all requested positions.

In either case one input supplies uniform extra digits up to the stated factor. These give independent uniform lifts on the expanding sides needed by this rotation, by primitivity and the Chinese remainder theorem. Even for fixed lifts of the other input, the resulting averages of the output conditions agree with the independent Haar averages. Indeed with coarse symbols fixed, local integrality and the output symbol in $z=x+u(y-x)$ need only the extra digits of the **difference** on each expanding side. Each such difference is uniform if either input supplies uniform lifts. This also follows by noting that both coefficients $u,1-u$ have order $-l$ there. The other input can now be averaged at cost one. Sum over the coarse data with their original weights. The count has no multiplicity for the output piece. This proves (10), and the same argument after reversing actual comparisons works also with $x,z$ as inputs.

## 7. Paying the larger cost on the tail

We give details because the condition $\log q>V_0$ does not force a single very large changed prime. The same integral and order implications as LL §6 and CR §6 are available. In particular the scales used for the prefix and first-power estimates have eligible balls as in PP. Keep the external factor $1/q_f$ in all estimates. We use the rotation estimates before charging (10). Set
$$
                            Z=V_0^{1/3}=W^4 .
$$
The one-label estimate AT (7) at variation $V\le C Z$, summed over $\log q>V_0$ with all changes through $e^Z$, costs
$$
                 \exp(O_C(Z+\log Z)-3 V_0/Z)                              \tag{11}
$$
by QR (1). This absorbs $e^{W^3}$. Here $V$ is the sum of the two arm variations through the pin as in LL §6.

### Fixed case

Use the slow graph, with bounded clique number, of LL §6. Its definition and the simultaneous failure argument of AP use the exponents of the integral estimates, independent of (10). Bound the nonedges. For $\log q\le V_0$ use LL with the fixed extra factor from (10). On the tail, nonedges with largest change above $e^Z$ have integral cost $O(e^{-c_1 Z})$ by TM §8 item 2 together with item 1, for fixed $c_1>0$, as in CR §6. More explicitly, above $Y$ small variation costs $O(U^{-0.006})$ per dyadic scale $U$. The small-variation nonreal discriminant bound through $\max(H,\Delta)$ in this range forces $\log\Delta>Z$ and saves a fixed power of $\Delta$. The remaining nonedge bins decay exponentially in the pair total which dominates a fixed multiple of the log largest prime, by AT §6.

For largest change through $e^Z$, the part with $V\le Z$ uses (11). At $V>Z$ the small-variation prefix range is impossible. The small-variation discriminant range requires $0.001\log\Delta>Z$, so again has exponential decay in $Z$. The remaining nonedge bins have pair total $\gg\lambda V$, and thus the same kind of decay, by TM §8 item 2. Restricting any of these sums to the indicated ranges is allowed since the tests are on labels and the rotation, and the individual bounds use indicators. In particular each sum absorbs $e^{W^3}$. The diagonal and real comparisons cost at most twice the total arm weight. As in TL §7 the weighted nonedge bound gives total squared group weight $O(\Omega n^2)$, proving (1) by Cauchy–Schwarz and the reserve.

### Interval case

Write $R$ for the largest witnessing scale, $\eta=R^{-0.04}$ and $Y=\max(\Delta^a,\exp(R^{0.19}))$. Use the joined pairs of LL and CR, with the tail cutoff $R^{0.42}$ of CR for $\log q$ on the exponential branch. For $\log q\le V_0$ the fixed factor in (10) is absorbed by taking $H$ large enough as in CR. Consider $\log q>V_0$.

* Above $Y$ all variations are in the prefix range. If the largest change exceeds $e^Z$ the loss $e^{W^3}$ still leaves dyadic decay $O(U^{-0.005})$, summing to $o(\eta^2)$ as $H$ increases. Otherwise $R^{0.19}\le Z$ and $V\le8R^{0.04}\ll Z$, so (11) suffices, even relative to $\eta^2$.
* Through $Y$, if $\log Y\le Z$, use (11) for the same reason. If $\log Y>Z$ and $Y=\Delta^a>\exp(R^{0.19})$, the nonreal bound with saving $\Delta^{-1/16}$ in CR §6 absorbs both $e^{W^3}$ and $\exp(16R^{0.04})(\log(2Y))^{O(1)}$. Otherwise $R^{0.19}>Z$. On $\log q>R^{0.42}$ the cost before (10) is $\exp(O(R^{0.04}+\log R)-c_2R^{0.23})$. Below that cutoff the shared cut argument rules out joined pairs for cut witnesses, while for either-far the symmetric bound costs $\exp(O(R^{0.42})-c_3 R^{0.52})$ after summation, as in CR §6. Here $c_2,c_3$ are fixed positive constants. All these estimates suffice since $W^3=Z^{3/4}$. The far argument uses the smaller pin label mass and reversal to order the endpoints, as in PP §5. Both costs in (10) are independent of this ordering.

Thus the same independent sampling and deletion of joined pairs as in CR leave expected sum of success fractions $\gg\eta^2\Omega n^2$, bounded per group. Since $\eta^2\sqrt{\log Y}\ge R^{0.015}$ this proves (1).

All thresholds can be taken in the order of CR §6, fixing the large likelihood threshold $D$ of §5 after the eligibility mass and before requiring $H$ large enough. The modulus and box conditions in §§2–3 require only fixed upper bounds on $c_0$, independent of $N$. The proof gives no arbitrary constant in front of $\sqrt L$.

## 8. Scope and checks

An obstruction to advancing every prime in every round is that even the first digits of all primes through $T^2$ together have log modulus of order $T^2$ in the Gaussian case. The schedule (3) replaces this rate by the much smaller sum of the agreement masses in (2). Using the same argument at larger inverse densities still faces both the $O(T^2)$ cost of the initial list and the product bound in SS. Can one choose the list using only large first-digit **joint** concentrations of a pair of inputs? Arbitrary polynomially sparse subsets and unrestricted [Erdős 604](https://www.erdosproblems.com/604) remain open here.

Run [the finite diagnostic](check_requested_lifts.py) and compare with [its output](requested-lifts-results.txt). It tests total charges in the overlapping schedule, projections of relative entropy on adaptive requests, conditional likelihood factorization, the row estimate for high-prefix events and the one-input difference calculation. It does not establish the asymptotic estimates or verify the internal proof inputs.
