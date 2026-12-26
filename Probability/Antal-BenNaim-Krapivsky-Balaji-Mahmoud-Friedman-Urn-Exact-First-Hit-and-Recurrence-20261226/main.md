# Friedman opposite-reinforcement urn: exact first-passage formulas, sharp lattice mass, and finite expected return of the urn-driven walk

**Review status:** Internally audited mathematics; original frozen source SHA256 `d0c1914fb8851be3e180351c872e95f43de0fba4cdb46cfb30633a4b6b905a9a`. No external peer review or settled priority.

Internally audited proof, 26 December 2026.

## Primary sources and prior scope

T. Antal, E. Ben-Naim, P. L. Krapivsky, *First passage properties of the Pólya urn process*, J. Stat. Mech. (2010) P07009, DOI10.1088/1742-5468/2010/07/P07009, arXiv:1005.0867, §7 explicitly proposes studying first passage in the opposite-reinforcement Friedman urn, adding the opposite color after each draw. This note gives exact finite-horizon formulas and asymptotic first-passage laws for arbitrary fixed initial composition. The 2010 source's comparison with simple random walk is informal; our statement is the precise tail exponent and finite mean, not a disproof of an imprecise comparative phrase.

S. Balaji and H. Mahmoud, *Urn-driven random walks*, Discrete Math. Theor. Comput. Sci. 28:2 #24 (2026), direct PDF https://dmtcs.episciences.org/articles/18015/download, §5 pp9–10, explicitly conjectures finite average first hitting time in their one-dimensional Friedman-driven walk, based on simulation. Their walk starts with one white ball and counts the difference in numbers of white/blue draws; this is **not** the urn count difference itself, because the one initial ball creates a unit offset. We prove their concrete finite expected first return to the origin in their actual model. The appropriate statement is finite mean first return of the time-inhomogeneous walk; we do not infer positive recurrence or stationary distribution of a homogeneous chain from this. Their higher-dimensional question is not addressed.

Important prior: J. Bertoin, *Counting the zeros of an elephant random walk*, arXiv:2105.09569, Thm4.1 explicitly proves exact tail asymptotics for first returns after balanced starts, including p=0 opposite reinforcement (k≥2), and footnote2 already gives second-return tail \(2\sqrt{6/\pi}\,n^{-3/2}\) for the untrained p=0 walk. This is prior for the gap-one excursions from a balanced time and for the exponent and constants in that special case. Their Brownian embedding is different and could be adapted to arbitrary fixed gaps; do not claim novelty for that general persistence mechanism. Our candidate contributions are the elementary exact finite reflection/adjacent-coupling identities, the general all-composition first-hit point-mass asymptotic with exact constant from Fourier cancellation, and the concrete shifted-level finite mean in Balaji–Mahmoud's different draw-count model. Their own cited Flajolet et al. analytic Eulerian counts and Giladi–Keller Eulerian central asymptotics are also credited; the real-rooted polynomial/local CLT method is standard in Eulerian probability but derived here for the required general compositions and difference order.

Exact initial source arXiv ID search of private math repository was empty. Conventional exact source/author/first-passage searches returned these works; comprehensive specialist priority is not settled. No external acceptance claimed.

## 1. Model and theorem

Let b>w≥1 be integer initial black and white counts, s=b+w, d=b−w. At total urn count N≥s, let B_N be the black count and D_N=2B_N−N. In the Friedman model a black ball is added with probability (N−B_N)/N, a white with probability B_N/N. Thus
\[
 \Pr(D_{N+1}=D_N+1\mid D_N)=(1-D_N/N)/2,\quad
 \Pr(D_{N+1}=D_N-1\mid D_N)=(1+D_N/N)/2.
 \tag{1}
\]
Define \(\tau=\inf\{N\ge s:D_N=0\}\) in total-count time, and \(p^{a,j}_M(r)=\Pr(B_M=r\mid B_a=j)\) for the unrestricted same urn with initial total a. The following exact formula holds for every N≥s:
\[
 \Pr_{s,b}(\tau>N)=\frac{s-1}{N-1}
  \sum_{j=w}^{b-1}p^{s-1,j}_{N-1}(\lfloor N/2\rfloor).
 \tag{2}
\]
For even N>s,
\[
 \Pr_{s,b}(\tau=N)=
 \frac{N(s-1)}{2(N-1)(N-2)}
 \sum_{j=w}^{b-1}
 \left[p^{s-1,j}_{N-2}(N/2-1)-p^{s-1,j}_{N-2}(N/2)\right],
 \tag{3}
\]
with zero mass at odd N. In particular, for fixed b,w,
\[
 \Pr(\tau>N)\sim (s-1)d\sqrt{\frac6\pi}\,N^{-3/2},
 \qquad
 \Pr(\tau=N)\sim3(s-1)d\sqrt{\frac6\pi}\,N^{-5/2}
 \quad(N\text{ even}).
 \tag{4}
\]
Thus a tie occurs almost surely, its expected elapsed time is finite, and \(E(\tau-s)^q<\infty\) exactly when \(0<q<3/2\). Reflect colors for w>b; a balanced initial state has immediate tie by definition. We keep initial both positive, as in the source question. In addition the proof yields an estimate uniform in odd s≥3 when |D_s|=1:
\[
 E_{s,|D_s|=1}(\tau-s)\le C\sqrt s.
 \tag{5}
\]

## 2. Exact reflection and adjacent-start coupling

The transition probabilities (1) are invariant under simultaneous sign reversal D→−D and step reversal, at every fixed total time. For endpoint r>N/2 in black-count coordinates, the trajectories from b to r that have hit the tie are in probability-preserving bijection with all trajectories from w to r: reflect the prefix through the first tie, interchanging colors, and leave the remainder unchanged. Starting from the other side and ending strictly above zero guarantees a tie because increments are ±1. Thus for r>N/2,
\[
 \Pr_{s,b}(B_N=r,\tau>N)=p^{s,b}_N(r)-p^{s,w}_N(r).
 \tag{6}
\]
This is an exact time-inhomogeneous reflection, not an assumption of exchangeability of full step sequences.

For two starts j and j+1 at the same total s, use a common independent uniform variable at each step. If the two black counts are currently k,k+1 at total m, then both increase with probability (m−k−1)/m, only the lower increases with probability 1/m (coalescence), and neither increases with probability k/m. Once their counts agree they evolve identically. Hence the chance of still differing at total N is the telescoping product
\[
 \prod_{m=s}^{N-1}(1-1/m)=\frac{s-1}{N-1}.
\]
Conditional on not coalescing at this step, the lower count increases with probability (m−k−1)/(m−1), exactly the Friedman transition at total m−1 with black count k. Since the survival probability 1−1/m is independent of k, conditioning on *all* noncoalescence steps through time N gives the exact lower process law of the smaller-total urn initialized at (s−1,j). More explicitly the path probability of a prescribed noncoalescing lower trajectory is the smaller-total path weight times the constant \(\prod(1−1/m)\). Therefore
\[
 p^{s,j+1}_N(r)-p^{s,j}_N(r)
 =\frac{s-1}{N-1}\left[
 p^{s-1,j}_{N-1}(r-1)-p^{s-1,j}_{N-1}(r)\right].
 \tag{7}
\]
Summing (7) over j=w,...,b−1 telescopes the left side to (6); summing over integers r>N/2 telescopes the right side in r to its value at floor(N/2), yielding (2).

A first tie at even total N>s must have D_{N−1}=1 with no previous tie, then D_N=0. At total N−1 the probability of this down step is \((1+1/(N−1))/2=N/[2(N−1)]\). Put r=N/2 in (6) at previous total N−1, use (7), and multiply by this final-step probability. This gives (3) exactly.

## 3. Unrestricted count laws are Poisson-binomial up to a shift

For fixed positive initial counts and total m, let \(P_m(z)=E z^{B_m}\). Direct conditioning on B_m gives
\[
 P_{m+1}(z)=zP_m(z)+\frac{z(1-z)}{m}P_m'(z).
 \tag{8}
\]
We show all roots are real nonpositive. Initially the polynomial is a positive power of z. At each step the smallest possible black count remains a fixed positive integer a (the original count), and the degree is ≤m−1 (at least one original white ball persists). Write \(P_m=z^a R(z)\), where by induction R has negative real roots, positive leading and constant coefficients. Then
\[
 P_{m+1}/z^a=\left(\frac a m+(1-a/m)z\right)R+\frac{z(1-z)}m R'.
\]
If R has simple negative roots, at each negative root r the expression has sign opposite to R'(r). At zero it is positive. At negative infinity its sign is \((-1)^{\deg R+1}\), because the leading coefficient is that of R times \(1-\deg(P_m)/m>0\). These signs alternate across the intervals separated by the ordered negative roots, including the outer intervals to negative infinity and zero. The intermediate value theorem gives exactly deg R+1 negative roots. This argument includes degree zero directly (one negative root). If R has repeated negative roots, approximate by polynomials with simple negative roots and the same degree/positive leading coefficient. The transformed coefficients converge and the nonzero leading coefficient stays positive; roots converge as multisets, so all roots remain real nonpositive. The constant term of the transformed R is (a/m)R(0)>0, excluding zero roots. This proves the induction.

Since P_m(1)=1, factorization represents its law exactly as an integer shift a plus a sum of independent Bernoulli variables (parameters depend on m and initial condition). We do not assert independence of chronological urn increments, only this one-time distributional representation. This applies to every smaller-total initial j in (2)–(3), since w≥1 and b−1≤s−2.

Moment recurrences from (1) give, for initial total a≥2, initial imbalance e=2j−a,
\[
 E D_M=e(a-1)/(M-1),
 \qquad
 E D_{M+1}^2=(1-2/M)E D_M^2+1.
 \tag{9}
\]
The latter has particular solution M/3; its homogeneous multiplier from any initial a≥3 to M is \((a-2)(a-1)/[(M-2)(M-1)]\). For a=2 the multiplier becomes zero at the first next step. Thus for every fixed initial state in use \(EB_M=M/2+O(1/M)\) and \(V_M:=\operatorname{Var} B_M=M/12+O(M^{-2})\).

We state and prove the local estimates needed from the independent Bernoulli representation. A centered Bernoulli variable of variance v has characteristic function modulus squared \(1-4v\sin²(t/2)\); hence the centered sum of variance V has modulus at most \(\exp(-2V\sin²(t/2))\le e^{-cVt²}\) for |t|≤π. Its scaled characteristic function at t=u/√V converges to exp(−u²/2) as V→∞: expansion of each centered factor has second term −v t²/2 and remainder at most C v |t|³ because \(E|\xi-E\xi|³≤v\); log expansion has summed remainder O(V|t|³+Vt⁴), and the scaling gives o(1). Fourier inversion on [−π,π], scaled by √V with the displayed Gaussian domination, now implies
\[
 p^{a,j}_M(r)\sim(2\pi V_M)^{-1/2}
 \sim\sqrt{6/\pi}\,M^{-1/2}
 \quad \text{if }r-M/2=O(1)
 \tag{10}
\]
for each fixed positive starting composition. Also uniformly for any such initial total/composition with variance V we have \(\sup_r p_M(r)\le C/\sqrt{1+V}\) directly by integrating the characteristic upper bound (also trivial if V≤1). No uniform initial-state asymptotic is used here.

For the difference of adjacent masses in (3), aggregate the smaller-total laws symmetrically. At even total M=N−2, let \(\widetilde p_M=\frac1d\sum_{j=w}^{b-1}p^{s-1,j}_M\). Reflection j↦(s−1)−j maps the summed index interval onto itself, so this mixture is exactly symmetric about M/2, an integer. Its centered characteristic function \(\widetilde\phi_M(t)\) is real and even. For fixed u,
\(\widetilde\phi_M(u/\sqrt{M/12})\to e^{-u²/2}\) by (9) and the Bernoulli CLT argument; finitely many members of the mixture have asymptotic variance M/12 and mean shift O(1/M). Uniform modulus bound for each member gives \(|\widetilde\phi_M(t)|\le e^{-c M t²}\) for |t|≤π and large M. Consequently exact Fourier inversion yields
\[
 \widetilde p_M(M/2)-\widetilde p_M(M/2+1)
 =\frac1{2\pi}\int_{-\pi}^\pi(1-\cos t)\widetilde\phi_M(t)\,dt
 \sim 6\sqrt{6/\pi}\,M^{-3/2}.
 \tag{11}
\]
Indeed with V=M/12 scale t=u/√V; the factor V(1−cos(u/√V))→u²/2, bounded by u²/2 and dominated against exp(−c'u²), so V^{3/2} times the integral tends to \(1/(2\sqrt{2\pi})\). This proves the small adjacent difference without subtracting uncontrolled local CLT errors. Substitution of (10) into (2) gives the tail constant in (4); substitution of (11) into (3) gives its first-hit lattice mass constant. In particular their constants agree with differentiating the tail with lattice span two, but that formal differentiation was not used. The moment criterion follows from the standard tail identity for nonnegative integer random variables, or summation by parts.

## 4. Uniform gap-one elapsed-time bound

When s≥3 is odd and initial |D_s|=1, color symmetry lets b=(s+1)/2. Then the sum in (2) has precisely one j=(s−1)/2, so the smaller-total initial urn is balanced with even total a=s−1. In (9) its mean remains zero. Writing q_M=ED_M², q_a=0 and \(q_{M+1}=(1-2/M)q_M+1\), one has q_M≥c(M−a) uniformly M≥a≥2. For completeness q_M is the sum of one term 1 per preceding step, multiplied by later factors (1−2/l). For l≥2 these factors are nonnegative; the last min(M−a, floor(M/2)) terms have accumulated products bounded below by a fixed constant for M≥6. This follows exactly from the product \(\prod_{l=j+1}^{M-1}(1-2/l)=(j-1)j/[(M-2)(M-1)]\) for j≥2, and for j≥M/2−1 the ratio is bounded below by a positive absolute constant when M≥8; adjusting the finite M≤7 cases gives the bound. The number of such terms is at least (M−a)/2 up to a harmless rounding, with q_a=0 and q_{a+1}=1. Thus variance B_M=q_M/4≥c'(M−a). The uniform Bernoulli local upper bound just proved and (2) now give
\[
 \Pr_{s,|D_s|=1}(\tau>s+t)
 \le C\frac{s-1}{s+t-1}(1+t)^{-1/2},\quad t\ge0.
\]
Sum over integer t: for t≤s bound by C(1+t)^{-1/2}, summing O(√s); for t>s bound by Cs t^{-3/2}, also O(√s). This proves (5). (Bertoin's general uniform balanced-return theorem is adjacent prior; we use this independent elementary bound for the shifted-level application.)

## 5. The 2026 draw-count return problem is a shifted level, not a tie

In Balaji–Mahmoud's DMTCS2026 §4–5 model the urn initially has one white ball, zero blue; at each draw add the opposite color. Let W_t be number of white draws and B_t^{draw} number of blue draws after t draws. The associated walk position is \(X_t=W_t-B_t^{draw}\). The actual urn composition is \((1+B_t^{draw},W_t)\) in white/blue order, and its white-minus-blue difference is \(D_{1+t}=1-X_t\). Thus returning to the origin X=0 means hitting the urn difference level +1, not hitting level zero. The first draw is white deterministically, leaving total two and D_2=0. The stated finite-mean-first-return question reduces to expected time from D_2=0 to hit level +1, plus the first draw.

At a time with D=0 and even total n≥2, the next move is +1 with conditional probability 1/2, immediately completing the hit. Otherwise the next move is −1. In this case the trajectory must hit zero before any +1, by nearest-neighbor increments; (5) and almost-sure tie give a finite expected waiting time at most C√(n+1) after that move to return to zero. Then repeat. The time-augmented Markov property supplies the same conditional probability 1/2 at every attempted step, irrespective of all previous excursion durations. For clarity let N_j be the random total count at the jth zero trial (index j=0 at total2), on the event A_j of the first j attempts failing. Then P(A_j)=2^{-j}. Conditioning on A_{j+1} does not change the distribution of N_j under A_j because the failure probability is the constant 1/2. With \(M_j=E[N_j\mid A_j]\), (5) and Jensen yield
\[
 M_{j+1}\le M_j+1+C\sqrt{M_j+1}.
\]
By induction \(M_j\le C_1(j+1)^2\) for a sufficiently large constant C_1 (or apply the square-root increment bound). Therefore, conditional on reaching trial j, its expected duration until success or the next trial is at most \(1+(C/2)E[\sqrt{N_j+1}\mid A_j]\le C_2(j+1)\). Summing over trials by Tonelli gives
\[
 E(\text{time from total2 to level+1})
 \le C_2\sum_{j\ge0}2^{-j}(j+1)<\infty.
\]
Every failed excursion ends a.s. by (5), and chance of infinitely many failures is zero. The original first return time of X to zero consequently has finite expectation. This proves the concrete 2026 source conjecture in its actual initialization and time convention; a homogeneous-chain recurrence label is not needed. Because initial memory and elapsed count affect future return laws, no stationary probability or uniformly bounded mean return time from all calendar times is claimed.

Source p9 pseudocode probability (B^{draw}+1)/(B^{draw}+W^{draw}+1) for a white draw is exactly the white-fraction law under the single initial white ball, agreeing with our model. Our result does not rely on their simulation estimate, or on their use of a homogeneous-chain recurrence criterion for other claims.

## Conclusions

The fixed-composition tie problem has an exact finite formula and sharp tail/mass asymptotics; the shifted-level first-return conjecture of 2026 follows with finite mean by the separate trial argument. Balanced-return tail special cases in the elephant walk are prior and are explicitly distinguished. No claim of priority for the general exponent, no multidimensional recurrence assertion, no exact numerical mean for the shifted first return, and no external review.
