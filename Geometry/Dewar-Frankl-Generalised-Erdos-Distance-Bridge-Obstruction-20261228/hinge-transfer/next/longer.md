# A smaller logarithmic loss for every longer path of bridges

**27 December 2026 · Conditional follow-up.** The [parallel long-path note](../../separated-bridges/long-path.md) at [11fddfd](https://github.com/blakestone-x/math/commit/11fddfd2de24db02f216b60014dbc4a338abd739) proposes $(4k-3)/5$ as the denominator exponent for a path of $k$ bridges. Combining the repeated-component argument with [three-bridge compression](pathcompression.md) and [grouped comparisons](pathmarks.md) gives the following proposed improvement, under the intermediate estimates specified here.

Fix $0<\lambda\le1$. For any fixed connected simple graph on $v$ vertices whose contracted tree is a path of $k\ge4$ bridges, write $L=\log(2n)$ and

$$
 p_k=\frac{2(k-1)}{3}+\frac{\lambda k}{18}.
$$

Then for arbitrary planar $n$-point sets the proposed bound is

$$
 \frac{L^{p_k}|\mathcal D_G(P)|}{n^{v-1}}\longrightarrow\infty
 \quad\text{uniformly as }n\longrightarrow\infty . \tag{1}
$$

Equivalently the lower bound holds with exponent $2(k-1)/3+\epsilon$ for every fixed $\epsilon>0$. For four bridges the predicted exponent is $2$, and this reaches every fixed exponent strictly above $2$. The bound with exponent exactly $2$ does not follow. For $k>4$ the limiting exponent exceeds $k/2$ by $(k-4)/6$. Constants and thresholds may depend on $G$ and $\lambda$. For three bridges use the separate [endpoint argument](three.md).

We assume the same drawing, incidence and compression inputs as in this directory through the production of the first passing family, including the intermediate arguments of [Price v1](https://hexagonmath.org/pdf/2612.03581v1) through §21.5 and §§23–25, with the changes below. No iteration of boxes or small-parameter endpoint argument is required. We detail the numerical changes because an incidence factor $L$ must still use the actual logarithm even when the other parameters are smaller.

## 1. The repeated list with a kernel on each arm

Use the [reduction to chains](README.md) at all $k+1$ components. The retained graph $J$ has $k$ arms and a list of $k-1$ connectors $C_j$, each a singleton or a chain with distinct terminals. Set $d=\sum_j(w_j-1)$ for their sizes $w_j$. Write $H=|\mathcal D_J(P)|/n^d$. A sequence contradicting (1) gives after restriction and relabeling

$$
                          H\ll n^k L^{-p_k}. \tag{2}
$$

Take any directed family with $\alpha n^2$ edges, $\alpha\ge L^{-1}$, normalized energy $q$ and a kernel from [path marks §1](pathmarks.md) of comparison norm at most $nf$. For a directed family transport the kernel under reversal. We have

$$
 H\gg \frac{n^k\alpha^{2.002k}}{qf^{k-1}},\qquad
 H\gg \frac{n^k\alpha^{2.002k}}{f^k}. \tag{3}
$$

We give the argument with the $O(n/s)$ terminal multiplicity of [the two-terminal lemma](coredomains.md). Make the ordinary rectangle selection of [AW §2](alternating.md) with $\theta=\lambda/2000$. Write $\delta=\lambda/1000$. Since $\theta/(1-\theta)\le\delta$, we obtain $m\gg\alpha^{1+\delta}n^2$ edges with the stated upper degree bounds, whose constants can now depend on $\lambda$. In particular (3) holds also with $2.002$ replaced by $2+2\delta$. Use the deletion and lower degree pruning of [the two-connector argument](three.md), §1, for all nonsingleton connectors on **both** sides, with error small in terms of $k$ and the degree constant. More than a fixed fraction remains. Alternate directions, repeating the list of connectors in its given order with period $k-1$. For even $k$ the starting direction of a period switches. The graph support is the same in either direction. Require injectivity in each period together with its two boundary arms.

Each nonsingleton step has $\gg m n^{w_j-2}$ options given the past and restores the $O(1/m)$ marginal upper bound on the next edge. A singleton step has $\gg m/s$ options on its current side of size $s$, and increases the edge-mass bound by at most a constant factor, using the upper degree bound there. This suffices uniformly when some connector is nonsingleton since there are at most $k-2$ consecutive singleton steps between resets. Begin with a uniform remaining edge. Over $t$ periods the input entropy is at least

$$
 (1+t(k-1))\log m + t(d-(k-1))\log n-O_G(t).
$$

The tensor comparison in [three.md](three.md) gives at most $n^2(nf)^{1+t(k-1)}(C_G n^d)^t$ equal-record pairs. Upper bound the output entropy by $t\log|\mathcal D_J(P)|$ minus the entropies of the $t-1$ shared arm lengths, each at least $\log(m^2/(n^3q))-O_G(1)$. Compare with twice the lower bound on input entropy minus the log pair bound, divide by $t$, and let $t\to\infty$. This gives the first estimate of (3). For the second, use just one period. Its $\gg m^k n^{d-(k-1)}$ drawings and the same pair bound suffice by Cauchy–Schwarz.

If all connectors are singletons, for the first estimate drop the avoidance of repetitions and take uniform steps on the selected edges, alternating orientations with a uniform first edge. Each marginal is exactly uniform in its phase since each incoming edge at a vertex is followed by a uniformly chosen outgoing edge. Each step has conditional entropy at least $\log(m/n)-O(1)$. In any period the chance of an unintended repetition is $O_G(n/m)$ by averaging inverse degrees. The entropy of its length word is thus at most $\log|\mathcal D_J(P)|+O_G(1)$ by splitting on that event. This suffices for the same first estimate, and the finite-period injective argument still gives the second.

## 2. The comparison bounds at a smaller scale

Set $S=L^\lambda$ and keep $W=\log L$. Then $L^{-\lambda k/18}=S^{-k/18}$. Use length equality in (3) with $f\ll \sqrt L+L^{2/3}q^{1/3}$ by the restricted incidence argument and reversal closure. Thus

$$
 \alpha^{2.002k}\ll S^{-k/18}\max(1,q)^{(k+2)/3}.
$$

For $t\ge\max(1,q)$, $(k+2)/(3k)\le5/9$. Consequently

$$
 \alpha\ll(S^{-0.1}t)^{1/p},\qquad p=3.6036. \tag{4}
$$

This holds trivially below the area cutoff. Hence for area $\gg S^{-u}$, $u<0.0277$, the comparison count is $\gg n^3 S^{0.1-pu}$. The event probability, reference and low-class bounds needed below follow from (4) alone.

* For at most $t n^3$ forbidden comparisons, $t\ge1$, choose a uniform reference at each length and mark its forbidden partners. If the marked sizes are $b_i$ at lengths with multiplicities $m_i$, then $\mathbb E\sum b_i^2\le\mathbb E\sum m_i b_i\le tn^3$. Apply (4) to the marked family and Jensen to $(1+q)^{1/p}$. This bounds the sum of the class means divided by $n^2$ by $O((S^{-0.1}t)^{1/p})$. Minimum-conflict references and the probability of the original comparison event obey the same bound, as in §3 of the parallel note.
* A family of segments with at most $n$ at each length has $q\le1$, hence area $O(S^{-0.0277})$. This suffices for all three uses of the low-class bound. In particular choose one representative per radius at each pin and delete pins seeing more than $nS^{-0.02}$ radii. The loss is $O(nS^{-0.0077})=o(n)$. Use the same pin cap after relabeling, up to a fixed constant. The other two uses are the deletions in §§8.7 and 18.2, both costing $O(S^{-0.0277})$.

## 3. The changes before §11

Use [path compression](pathcompression.md), §§2–4, with the losses of [the three-bridge extension](three.md), §2, measured in $S$. In particular apply (4) to budgets $n^3 S^v$ with the same exponents $v$ as in that extension. Use the actual $L$ for total comparison bounds, the law, entropy normalization, size ranges, dyadic counts and polynomial-in-$L$ label or degree bounds. We specify the scale changes below.

1. For subfield-line richness use $S^{0.02}$ and for generation use $\exp(S^{0.05})$. Constant area gives exponent $0.1$ in $S$. In §§2–8 use $K_0=\exp(S^{0.035})$, $Q=W$, $A_{\rm ent}=2W$, $V=S^{0.02}$. The error $L e^{A_{\rm ent}/2}K_0^{-1/16}$ vanishes, $Q^{30}\le V$, and $V^{1.5}=S^{0.03}=o(\log K_0)$. This is the same substitution inside Proposition 4.1. Fixed powers of $W$ remain negligible relative to any fixed positive power of $S$.
2. In §6.1 retain the original polynomial powers of $L$ in the witness lists, marks and shell sizes, giving the $O(n^3W)$ exclusion. In §6.2 use $v=\exp(-S^{0.03})$ with the same polynomial factors in $L$. The log label count $S^{0.03}+O(W)$ fits the middle cutoff. The lower bound on $\log M$ of the progression is now $S^{0.025}$, the fine indices run to $S^{0.019}$ and (6.2) holds to $H=S^{0.01}$ since the parent log count is $o(\log K_0)$. The polynomial losses in the grid and doubling estimates have logs $O(W)$ throughout. In particular all singleton terms with denominator $K_0$ and the $L e^{-cm/2}$ term at $m\gg W^3$ still fit.
3. In §§6.4–7 use $\epsilon=S^{-0.0075}$. The test at area $\gg\epsilon^2$ gives $S^{0.045946}$ in normalized comparisons against $O(S^{0.04})$ omissions. The grid loss $O(S^{-0.0165})$ and the $O(W^{O(1)}S^{-0.02})$ subfield deletion are smaller than $\epsilon^2$. Keep the $S^{-0.007}$ final point and probability loss and the fixed powers of $W$ in the word and determinant arguments.
4. In §8 use $Q_0=S^{0.0001}$, $\eta=S^{-0.006}$, the separated range $(S^{0.0003},S^{0.001})$ and the other range $(W^{3000},S^{0.00005})$. The log label bound $S^{0.0015}$ and total variation loss $O(S^{-0.0025})$ give $o(1)$ entropy error. Use $\epsilon=S^{-0.001}$ in §8.4, so $\epsilon^2$ exceeds that loss. In §8.5 probability bounded below gives $\gg n^3 S^{0.1}$ comparisons by the event bound. The final low-class deletion has the required smaller probability. Atom sizes still give (2.4) with the actual $L$. The scale bound $T\le S^{0.001}$ fits the new $V$.

5. Use §9 unchanged. In §10.2 narrow the middle range to $K_{\rm grid}=\exp(S^{0.085})$ at scales through $S^{0.08}$. Per-scale loss $O(S^{-0.0041})$ over $O(W)$ scales permits total loss $O(S^{-0.004})$. In §10.3 start the allowed $R$ range at $\exp(S^{0.04})$, and in §10.9 take the starting exponent $\lfloor S^{0.05}\rfloor$. This lies below the initial spread cutoff and above the sparse-grid minimum. In the sparse-grid argument retain the actual $L$ in multiplicity moments, the bounds involving $A_g$, the ratios of cell masses and the polynomial factors. In particular the $O(L)$ dyadic sum of errors saving a fixed power of $R$ remains negligible. The geometric comparison with $F=\exp(W^{6100})$ in §10 and the final projection argument still work since $\log R\ge S^{0.04}$ dominates every fixed power of $W$.
6. In §§10.5–10.9 use real-line richness $S^{0.02}$, costing $O(n^2 S^{-0.02})$ deleted segments. With $\log F=o(S^{0.02})$, (9.7) gives an exclusion cost $O(n^3 S^{0.02})$. The area and reference bounds from (4) cost $O(S^{-0.022})$. These suffice for the mass comparison and for the tests down to area $\gg W^{-10}$. There the lower bound $n^3S^{0.1}/W^{36.036}$ up to constants still dominates both the exclusions and any fixed polynomial in $W$ times $n^3$. The point-loss sum and the final spread scale $n^{-1/2}$ in §10.9 stay unchanged.

## 4. Local coordinates, heights and the first sieve

Here we separate the two parameters. In the unrestricted regime of Price §§11–17 use **$L$ for Price's polynomial parameter** (called $S$ there). In this note $S=L^\lambda$ continues to control the small area and point losses only. Thus the number of mass ranges per side in §15.1 stays $O_b(L)$, and the exponents $1004$ in (15.6) and $500$ in (15.4) keep their original meanings. Substituting $L^\lambda$ also in the polynomial costs could leave terms as large as $n^3 L^{1-2\lambda}$ and would not give this argument.

Use $H_{\rm loc}=S^{0.0005}$, $K_0=\exp(S^{0.015})$. At area at least $S^{-0.02}$ require $n^3 S^{0.024}$ comparisons. Equation (4) supplies exponent $0.027928>0.024$ in $S$. This costs a factor $L^{1-0.024\lambda}$ relative to the usual incidence normalization, at most one power of $L$. The ends cost $O(n^3S^{0.015})$. The following checks use the proof of [path compression](pathcompression.md), §§5–6, with this separation of parameters.

### §§11–12

Retain the $L^C$ bound on rectangle counts in Proposition 11.1 and the polynomial label and mass factors in $L$. For total input area require $S^{-0.002}$. In (2.6) with $J\le\exp(H_{\rm loc}^{19})$ use $\log(2J)=O(S^{0.0095})$ and $LJ^{3/2}(2JL)^{-4}=O(L^{-3})$. In §11.2 discard area at most $L^{-3}$ as before, and take $D=1000(C+10)$. All repeated-incidence costs there divided by $n^3L$ are $O(L^{2C-D/4})$, and $K_0$ absorbs $\exp(H_{\rm loc}^2)$ times any fixed power of $L$. A bad segment family must therefore have area below $S^{-0.02}$. Removing rectangles with bad fraction $>S^{-0.005}$ costs $O(S^{-0.015})$ in area. The two median comparisons retain the $L^{6D}$ factors in (11.2) with $O(S^{-0.005})$ exceptional fractions.

In §11.3 use total area $S^{-0.01}$ for the contradiction in setting 2. A fixed positive fraction of this still exceeds $S^{-0.02}$, while the child factor $\exp(-2H_{\rm loc})$ absorbs all polynomial costs in $L$. The setting 1 and joint depth arguments use $\log L=o(H_{\rm loc})$ and unchanged polynomial factors. In §11.4 retain the costs with powers $-D/4,-D,-77D/2+8D$ in $L$, and the negligible singleton terms with denominator $K_0$. The same bad-area cutoff gives the same losses $S^{-0.015}$ and $S^{-0.005}$. All total losses are $o(S^{-0.002})$. In §11.5 the remaining count after the additional restrictions is at least $\tfrac12 n^3 S^{0.024}$ at the indicated area. The extra division factor bounded by $L$ is absorbed in $L^{O_C(1)}$ in §12, including in the large-characteristic test and the joint-class estimate. The exponents there retain independence from list length, primes and degrees. The scale $\exp(\sqrt{H_{\rm loc}})$ exceeds every fixed power of $L$.

### §§13–16

Use $S^{-0.001}$ for the total exterior and total heavy-child mass tests of §13.1 (each heavy child still has mass above $L^{-D_*}$) and $S^{-0.0003}$ for the two simultaneous deletion thresholds in §§13.2–13.3. Individual light-shell and light-group cutoffs are still $L^{-100}$. Their costs relative to $n^3L$ are $O(L^{-25}+K_0^{-1/8})$. The inferred area loss $S^{-0.02}$ leaves at least $S^{-0.002}$ for the §13.1 contradiction when an exterior or heavy-child test fails. There are still at most $L^{100}$ other shells or $L^{D_*}$ heavy children. In §13.2 the other groups together cost $O(n^3L L^{-2})$ and in §13.3 the savings exceed $B+10$ powers of $L$ before summing over $L^B$ classes. Add the ends just once in each contradiction. A stop would give area $\gg S^{-0.0003}$, well above the threshold, with final remainder of size $(1-o(1))n$ since a last removal costs $O(nS^{-0.001})$.

Keep §§14 and 15.1–15.3 in the unrestricted range with $K_*=\sqrt n F^{50}$, all polynomial factors and prime cutoffs measured in $L$. For the §15.4 stopping test use $nS^{-0.006}$ points. The remaining area $\gg S^{-0.012}$ after the §10.9 deletions gives exponent $0.0567568$ against costs $O(S^{0.02}+\log L+LL^{-30})$ after dividing by $n^3$. In §16.1 use $L^A$ and the original powers of $L$ for hit and list counts. The extra exclusions use $L/F^5$, $LL^{-15}$ and $L/R^{0.1}$ with $R\ge L^A$, all negligible for large fixed $A$. The line and reference losses over $O(W)$ groups are $O(W S^{-0.02})$, still bounded by a negative power of $L$ whose exponent may now depend on $\lambda$ as well as $\theta$.

### §§17–21

Use the prime range $L^\epsilon\le p_{\rm prime}\le L^A$ with $\epsilon$ fixed after choosing the exponent in §18. In §17.1 replace the two area cutoffs $L^{-1/2000},L^{-1/1000}$ by $S^{-1/2000},S^{-1/1000}$. Keep the light vectors of mass at most $L^{-20}$ and hence cost $O(L^{-5}+K_0^{-1/8})$ in units of $n^3L$. The inferred $S^{-0.02}$ area loss on either side leaves area at least $S^{-0.002}$ across at most $L^{40}$ rectangles. Use the modified §12 with $C=40$ and take $b_2$ sufficiently large in terms of $\epsilon$. Choose $0<\eta<\epsilon/4$ with $2\eta b_2<\lambda/2000$. With $\alpha=L^{-\eta}$, intersections of area $\gg\alpha^{2b_2}$ exceed $S^{-1/2000}$. The same averaging over $L^{3\eta}$ primes and the coloring argument with the new cutoffs give (17.2) with losses $L^{-\eta}+S^{-1/2000}$ while preserving $L^{C_*}/q_J$ for class mass.

In §17.2 the bound for prescribed lists uses the unchanged factors $L^{C_*-\epsilon a/2}$ and $L^{2000}$, taking $\epsilon a/2>C_*+10000$ in that section's notation. In §§17.3–17.4 take $\beta=\min(\eta/10,10^{-5}\lambda)$. Thus $L^{-2\beta}$ dominates both losses in the modified (17.2). The sampled set still has at least $nL^{-2\beta}$ points and its retained area $\gg L^{-4\beta}$ exceeds $S^{-0.02}$. The recorded groups cost $O_a(L^{-50})$ in the middle, relative to $n^3L$, and the final remainder uses $O_a(L^{-50/4}+K_0^{-1/8})$. In §17.4 use the same $nL^{-\beta}$ stop, giving area $\gg L^{-\beta}$. There are at most $L^{Ab}$ removed classes, none larger in mass than $2L^{-\eta}$. The $O_b(L^{-10})$ repeated cost and the singleton costs with denominator $K_0$ suffice. The rectangle counts in both arguments fit $\exp(H_{\rm loc}^{20})$. Equation (17.6) thus retains its original polynomial factors.

Use the original units in §18. The §18.1 witness lists through $L^A$ cost $O_A(n^3W)$ comparisons, hence $o(1)$ area. In §18.2 the intermediate range satisfies $dA\log L<\sqrt{H_{\rm loc}}$ eventually. The losses $O(L^{-\beta}+L^{-3})$ remain negligible over $d$ applications. Delete low classes as in §2 before summing displacements. This gives (18.1) for each fixed exponent in the actual $L$. Use those units through the height argument, choosing the auxiliary $\xi$ in §21.3 additionally below $0.01\lambda$. For $\tau=\xi/4$ the cost $O(n^3(1+L^{3\tau}))$ gives loss $O(S^{-(0.1-3\tau/\lambda)/3.6036})=o(1)$. Reapply generation at $\exp(S^{0.05})$.

## 5. A contradiction after the first sieve

Take $a=10^{-5}\lambda$, $R=L^a$, $\eta=a/10^5$, $0<\rho<\eta/10^4$ in the actual logarithm. The coset argument in [path marks](pathmarks.md) works because $6a+\rho<0.05\lambda$. For the large-discriminant case (4) makes the $O(n^3 R^{0.09})$ forbidden comparisons cost $o(1)$ fraction for chosen references. For small discriminant, use the group kernel of path marks §2 on its restricted marks. Its norm divided by $n$ is at most $L^{u+o(1)}$, with

$$
 u=\log 2-1/2+10\eta\log 2+5.5a < 0.195,
 \qquad q\ll R^{0.09}.
$$

Using the first estimate in (3) gives area at most

$$
 L^{-(p_k-0.09a-(k-1)u)/(2.002k)+o(1)}=o(L^{-0.16})
$$

when the area is at least $L^{-1}$. Indeed even using $0.195$ in place of $u$ and dropping the positive $\lambda k/18$, the saving is greater than $0.17$ at $k=4$ and increases with $k$. Thus the [first sieve](../direct-sieve.md), §§1–3, gives a family of area $\gg\omega$, $\omega\gg\sqrt{R/L}$, at most $R^{0.04}$ labels per length and the rotation and product bounds of that note.

By the layer estimate in [the parallel long-path note](../../separated-bridges/long-path.md), §6, its same-color comparison norm is $O(n\omega R^{11/2})$. Take one group in the kernel so $f\ll\omega R^{5.54}$. The second part of (3) with the actual $\delta=\lambda/1000$ gives

$$
 H\gg n^k\omega^{(1+2\delta)k}R^{-5.54k}
 \gg n^k L^{-(1/2+\delta)k}R^{-5.04k}.
$$

This contradicts (2) since $p_k/k\ge1/2+\lambda/18>1/2+\delta+5.04a$. This proves the conditional claim. At $k=4$ the parameter $\lambda$ cannot be set to zero. All gains in (4) would vanish and the scales used for compression would cease to grow.

## Finite checks

Run `python3 -B check_longer.py` in this directory. The [checks](check_longer.py) use [the series utilities](check_series.py). They verify rational margins, alternating marginals on all 63 nonempty simple directed edge families on three labeled vertices without loops, and the matrix comparison in each starting direction on a four-bridge example with one triangle and two shared vertices. See the [recorded output](longer-results.txt). These finite checks do not establish the arithmetic inputs or the uniform asymptotic conclusion.
