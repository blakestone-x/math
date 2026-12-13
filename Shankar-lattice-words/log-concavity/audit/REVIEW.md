# Audit of the quantitative three-letter descent theorem

**12 December 2026 · Pass for the stated partial result.** I found no mathematical gap in the quantitative ranges. The result leaves most intermediate row sizes unproved. It does not settle Shankar’s all-row conjecture.

## Attribution and scope

[Shankar, equation (7.4) and Conjecture 9.3](https://arxiv.org/html/2608.30002v2#S9.SS2) concerns the coefficients of the descent polynomial on all three-letter lattice words avoiding 321, for every common multiplicity. The conjectured inequality uses ordinary log-concavity. The proposal proves a stronger inequality after division by the degree-$D$ binomial coefficients, on specified ranges only. **The remark following (7.4) already reports a nonreal pair at $k=11$.** The exact Sturm count reproduces that observation.

I verified [Schubr’s edition 3](https://research.luminaryoddities.org/LO-2026-0306/v/3) against its [paper](https://research.luminaryoddities.org/LO-2026-0306/v/3/files/Shankar_Ballot_Word_Descent_Log_Concavity_Edition_3.pdf). It reports ordinary strict log-concavity for all sufficiently large rows and checks through 192, as well as conditional ultra-log-concavity, a lower-edge recurrence and invariant cones. The present contribution builds on this repository’s earlier eventual result for binomial normalization. It gives explicit sufficient ranges, including a uniform cutoff. No independent priority claim is made.

## Combinatorial and analytic checks

1. For a nonseparated word the first three and final one enclose only ones and threes. The forbidden subsequence excludes every intervening two. The central runs start in three and end in one. The left and reversed, relabeled right parts impose the two ballot restrictions at opposite ends. The two binary descent counts, the positive factorization of $f$, and the six binomial subscripts give total occupancy $2j+\epsilon+\delta$. The fixed-parameter polynomial degree and support arguments use the vanishing endpoint terms and the displayed positive tuples.
2. I recovered the fixed tilt $p=2j/(3k)$, changed entries 3 and 6 and the weights $p^{2-\epsilon-\delta}q^{\epsilon+\delta}$. On writing $z=x/k$, $h=m^{-1/2}$, the identity $z=1/2+wqh/2$ controls the two sizes. The bound $h(1+100\sqrt{\log m})^3<10^{-10}$ holds at $10^{40}$ and decreases thereafter. On central cells the counts and complements are at least $m/4$. The two probability ratios follow by cancelling factorials. Their combined logarithm has main term $-4h^2$, while the half sum of their squared logarithms contributes $4Z^2h^2$. This recovers $4Z^2-3$ in the curvature test. The constants in (3) and (4) accommodate the log remainders with room to spare.
3. The lattice is partitioned first by $w$, then by the two horizontally translated $s,t$ grids for that value of $x$. Endpoints for $U,V$ are the positive upper endpoints of their cells. This gives volume $2ph^5$ and controls all six deviations within $4h$. Dividing by volume after scaling produces $UV/(4z(1-z))$. The denominator, quadratic exponent and polynomial vary within the bound (5). Its integral is at most $10^{10}10^{-20}\cdot1000\cdot220=0.000022$. The determinant for the five retained coordinates is $1/2$. In the final variables the inverse determinant is $1/4$, and the two-dimensional precision matrix has diagonal 2 and off-diagonal 1. Thus $Z$ has variance $2/3$, giving a strictly negative main integral below $-1/3$.
4. In balanced shells the factor $p$ from the prefactor cancels the $1/p$ in the lattice count. The remaining factor is bounded by $10^{10}m^4$ times the stated series. For $l\ge\lfloor L\rfloor$, the residual geometric series starts at most at $\exp(-(L-1)L/40)$, absorbing $m^4$. At unbalanced cuts the two size biases change each mean by at most one. The deviation $kp/20$ and variance at most $kp$ suffice for the displayed exponent. Up to an absolute constant the unbalanced prefactor is $(kp)^3\sqrt m$, and the separated one is $(kp)^2p\sqrt m$, so no power of $1/p$ escapes. The Gaussian tail and the other three tails each cost less than 0.001. AM–GM applied to the positive tilted neighbors gives the required strict inequality against the binomial ratio, including odd $k$.

## Edge bounds and cutoff

The upper-edge vacancy equations have parity fixed by $k$ and $r$. When $k\ge r+4$ all algebraic tuples have positive sizes and $b\ge1$. Overfilled vacancy bins contribute zero. Removing one leading factor from each of the two larger vacancy factorial products gives degree $r-\epsilon-\delta$. The convolution and the density from the cosine integral give the stated estimates for $H_r$. I checked the factorial conversion from $H_r$ to (6), using $(t+1)/t\le(r+1)/(r-1)$. For the growing upper band the largest correction $k/(k-3r-6)$ is at most $256/244<21/20$. The total cost coefficient divided by $r^2/k$ is at most $2+4+9/4+12(21/20)<24$.

For the lower edge the beta integral gives the two meander factors. The correction uses the two simultaneous small poles $u=v=t$ and the Jacobian $1-(t/(1-3t))^2$. The differential certificate uses pivots $2jH(0,z)$ and consistency of a polynomial system. The augmented minors have degree at most 294, less than the 300 distinct evaluations. The two recurrence reductions require at most eleven degree-nine factors in their denominators, giving degree at most 105, below the 110 evaluations. I also checked the transformation of five differences and the induction of the lower-edge margin. The normalization is $c_n=(a_n-d_n)/(2n+1)!$. The sequence proved strictly log-concave is $n!c_n$.

The falling-factorial lower comparison in (7) follows using $(x-i)_{\underline a}/x_{\underline a}\le1-i/x$ when $a>0$ and $x\ge a+i$. Outside this range the zero factors or the case $a=i=0$ suffice. In each interval $[x,x+1]$ both continuous factors in the upper integral dominate the corresponding discrete ones. For $n\ge2$ and $k\ge32n^3$ the lower-band correction is at most $17n^2/k<3/(4n)$. Position one uses the finite differences.

Finally $p\le1/2$ implies $j\le3m$, and $p>1/2$ implies $r\le6m$. Hence the noncentral part with $m<10^{40}$ requires at most $32(6\cdot10^{40})^3=6.912\cdot10^{123}<10^{124}$ in the growing-band condition.

## Exact replays

All four proposed checks reproduced their expected outputs. Run the independent programs below from the review directory. The first uses only the standard library. The second reads the three supplied coefficient arrays from the manuscript directory.

```sh
python3 -B audit.py | diff -u audit.txt -
python3 -B recurrence.py PATH_TO_MANUSCRIPT_DIRECTORY | diff -u recurrence.txt -
```

- [Word and Sturm check](audit.py) · [Results](audit.txt). A five-state automaton keeps the last letter and whether 32 has appeared, working by total word length. Integer packing is safe since $3^{3n}<2^{5n}$. It proves all 19,927 interior signs through 164 by direct enumeration of counts and checks 2,516 lower and 1,050 upper Newton coefficients by inverse binomial transforms. Imposing the cut at the final one gives the three weighted coefficients and a log-concavity deficit of 3,164,239,406,134. A primitive integer Sturm chain ends at a constant with variations 14 and 1, so the degree-15 polynomial has 13 distinct real roots.
- [Recurrence check](recurrence.py) · [Results](recurrence.txt). Direct path products and exclusions through 40 satisfy the two recurrences and the original differential operator on all available shifts. Exact shifted Newton coefficients independently establish all 30 entries’ signs and the five cone margins. The tested polynomials have degrees at most 14. The 15 evaluations used for each are sufficient. The manuscript’s differential certificate supplies the all-index identity.

These are AI-assisted checks. No formal verification or external expert review is claimed.
