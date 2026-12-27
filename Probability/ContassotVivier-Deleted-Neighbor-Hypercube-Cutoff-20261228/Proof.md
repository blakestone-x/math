# Hypercube walks with deleted directed Hamilton cycles retain the exact cutoff location

Internally audited theorem.  An all-neighbor-permutation result extending the existing 2018 mixing-order theorem, not a first solution of the older order conjecture.

## 1. Exact sources and priority

S. Contassot-Vivier, J.-F. Couchot, C. Guyeux, P.-C. Héam, arXiv:1702.02533, https://arxiv.org/pdf/1702.02533, p.21 (index p20 lines1443–1447), proposed that the lazy walk on the N-cube with a directed balanced Hamiltonian cycle removed mixes in order N log N, improving their coarser bound. The source explicitly mentions the one-incoming and one-outgoing removed arc constraint, while its motivating class has Hamilton cycles.

IMPORTANT earlier solution of the upper order: S. Contassot-Vivier, J.-F. Couchot and P.-C. Héam, *Gray Codes Generation Algorithm and Theoretical Evaluation of Random Walks in N-Cubes*, Mathematics 6(6), 98 (2018), https://doi.org/10.3390/math6060098 and full text https://www.mdpi.com/2227-7390/6/6/98, §§4.1–4.3, Proposition1 and Eq4, already establishes upper mixing order O(N log N) using a coupling to a birth–death chain. The abstract and §1 expressly present this as the earlier anticipated order. Section4.1 gives exactly the transition probabilities used below and the blocked-coordinate refresh representation. We do NOT claim their order question is newly solved. The present stronger theorem gives the sharp leading constant, total-variation cutoff and a uniform O(N) window, no balancing assumption, with potentially many permutation cycles. The ordinary lazy cube cutoff at (N/2)log N and its standard Walsh expansion are classical; we reproduce the requisite estimates rather than claiming these as new.

Direct searches on the author names, source ID, exact title, deleted directed Hamilton cycle, Gray-code random walk cutoff, and indexed recent specialist registries/direct live repository searches found the 2018 order theorem but no matching exact cutoff theorem. Priority remains provisional. This is a purely mathematical result on the specified chain, not a security or pseudorandomness certification.

## 2. The uniform theorem

For N≥2 let Ω={0,1}^N, let h:Ω→Ω be any bijection with Hamming distance d(x,h(x))=1 for all x and h(h(x))≠x for all x. Write b(x) for the unique coordinate where h(x) differs. Bijection ensures precisely one removed incoming and outgoing arc at each vertex, and the no-two-cycle condition excludes removal of both orientations of a single cube edge. Every directed Hamilton cycle satisfies this condition, and h can instead consist of any collection of directed cycles of length at least4. Define P_h by

    P_h(x,x)=1/2+1/(2N),
    P_h(x,x⊕e_j)=1/(2N) for j≠b(x),
    P_h(x,h(x))=0.

All other entries vanish. Its stationary law π is uniform, and the chain is irreducible and aperiodic. Set D_h(t)=max_x ||P_h^t(x,·)−π||_TV and t_N=(N/2)log N (natural logarithm). For every ε∈(0,1) and every sufficiently large N,

    t_mix,h(ε)=t_N+O_ε(N),

where the O constant is uniform in h. More explicitly, with integer rounding understood,

    lim_{c→∞} limsup_{N→∞} sup_h D_h(t_N+cN)=0,
    lim_{c→∞} liminf_{N→∞} inf_h D_h(t_N−cN)=1.

Thus every sequence of these walks exhibits total-variation cutoff at the ordinary cube location with a window of order at most N. We do not claim its exact limiting profile or a sharp lower bound on the minimum possible window.

Proof follows. In fact π stationarity follows at once: for each x there are N−1 incoming off-diagonal transitions, each 1/(2N), and the stated diagonal. Laziness ensures aperiodicity; irreducibility also follows from the finite coalescence bound below and uniqueness of π, rather than invoking an unverified geometry of deleted cycles.

## 3. The perturbed walk remains within expected Hamming distance 1/2 of the standard walk

Represent one step by a uniform coordinate J and independent fair bit B. Ordinary lazy cube Q replaces the bit in coordinate J by B. The modified walk does exactly the same except that if J=b(x) it does nothing. These update rules give exactly the probabilities above.

Run X by P_h and U by Q with the same fresh independent (J,B) each step. Write d=d(X,U). If the coordinate selected is not blocked in X, a differing bit is repaired and an equal bit stays equal. If J=b(X) and the bits differ, after the ordinary refresh their disagreement has probability 1/2 rather than the zero that unblocked synchronous refresh would produce. If J=b(X) and the bits agree, the disagreement has probability 1/2 rather than zero. So in every case the blocked coordinate adds precisely 1/(2N) to the otherwise standard drift. Conditional on the full pair,

    E[d_next | X,U]=(1−1/N)d+1/(2N).

Therefore from X_0=U_0=x,

    E d(X_t,U_t)=(1/2)[1−(1−1/N)^t]≤1/2,

uniformly in every start, h and time. This estimate is exact, not a stationarity or independence approximation. It is valid even without the bijection/no-two-cycle assumptions; those enter elsewhere.

## 4. Repairing a bounded number of residual discrepancies takes O(N) expected steps

Now run X,Y both by P_h using the same independent refresh pair (J,B). If X=Y they remain equal. For d=d(X,Y)>0, compare to fully synchronous ordinary cube refresh, with expected drift −d/N. If their blocked coordinates differ, at each of the two blocked coordinates one chain does not refresh and the other does, adding exactly 1/(2N) correction to the distance expectation, regardless of whether that coordinate initially agrees. Thus total drift is −(d−1)/N. If the blocked coordinates coincide, the only correction occurs if that coordinate differs, in which case the correction is 1/N. Consequently uniformly

    E[d_next−d | X,Y]≤−(d−1)/N.

For d=1 let i denote the sole differing coordinate. Both chains cannot block i: that would imply h(X)=Y and h(Y)=X, excluded. Thus if i is selected, the two bits become equal with probability at least 1/2 (indeed probability1 if neither blocks it). The coalescence probability at the next step is at least 1/(2N).

Define V(0)=0 and V(d)=d+2 for d>0. For d≥2, the displayed drift is at most −1/N, and the indicator of d>0 cannot increase. For d=1, the displayed drift is at most zero, and the extra indicator term has expected drift at most −2/(2N). Hence for all d>0,

    E[V(d_next)−V(d) | X,Y]≤−1/N.

Let τ be first equality. Applied up to τ and telescoping through deterministic t, nonnegativity yields E[min(τ,t)]≤NV(d_initial); monotone convergence gives

    E τ≤N[d_initial+2·1_(d_initial>0)].

It holds from arbitrary pair states and after arbitrary initialization independent of future fresh refresh randomness. This elementary drift bound does not assume the Hamming distance itself is Markov.

For completeness, couple any initial x to independent Y_0∼π. The expected meeting time is finite, so the coupling inequality yields convergence to π from each x. A finite Markov chain with a strictly positive stationary law and that convergence is irreducible: any proper closed class would prevent convergence to positive mass outside it. Its positive holding probabilities give aperiodicity.

## 5. Upper cutoff bound

Take integer time s=⌊t_N+(c/2)N⌋ for c>0 fixed, and run the modified and ordinary pair from any x up to s as in §3. For ordinary refresh Q, Walsh characters χ_A(x)=(-1)^(Σ_{i∈A} x_i) form an orthonormal basis under uniform π and have eigenvalue 1−|A|/N. Consequently from any start,

    χ²(Q^s(x,·),π)
       =Σ_{j=1}^N binom(N,j)(1−j/N)^(2s)
       ≤(1+exp(−2s/N))^N−1.

Cauchy–Schwarz gives total variation at most half the square root. At this s, exp(−2s/N)=N^-1 exp(−c+O(1/N)), so limsup ordinary TV ≤(1/2)sqrt(exp(e^-c)−1), uniformly in start.

Extend joint (X_s,U_s) with Y_s∼π coupled maximally to U_s. This is possible by using the conditional distribution of the stationary member in any maximal coupling of Q^s(x,·) and π, given the already generated U_s. In particular, no dependence structure of (X_s,U_s) has been altered. Let E={U_s=Y_s}. Its complement probability is ordinary TV. On E the initial repair potential is V(d(X_s,Y_s))=V(d(X_s,U_s)), whence

    E[V(d(X_s,Y_s)) 1_E] ≤ E d(X_s,U_s)+2≤5/2.

From s onward run X,Y by the coupled modified refresh process §4, independent of the initial triple conditional on their states. Y remains marginally stationary because π is invariant and its transition given the past pair is P_h. At t=⌊t_N+cN⌋ with t−s=(c/2)N+O(1), conditional Markov inequality and §4 imply

    P(X_t≠Y_t)≤P(E^c) + N E[V(d(X_s,Y_s))1_E]/(t−s).

We charge the entire bad maximal-coupling event E^c, not its potentially unbounded discrepancy. Uniformly in h and x,

    limsup_{N→∞} D_h(⌊t_N+cN⌋)
       ≤ (1/2)sqrt(exp(e^-c)−1)+5/c.

Sending c→∞ proves the required upper limit. This yields an O_ε(N) fixed-epsilon excess without needing a sharp coalescence-time tail.

## 6. Lower cutoff bound

Initialize U,X at all-zero vector and define F(x)=Σ_i (-1)^{x_i}. For ordinary U at t=⌊t_N−cN⌋ with c>0 fixed, the Walsh eigenvalue identity gives mean M=N(1−1/N)^t∼sqrt(N)e^c. For i≠j the product sign expectation is (1−2/N)^t≤(1−1/N)^(2t), so all pairwise sign covariances are nonpositive and Var(F(U_t))≤N. Stationary F has mean0 and variance N.

By §3 and |F(X_t)−F(U_t)|≤2d(X_t,U_t),

    E|F(X_t)−F(U_t)|≤1.

Take event A={F≥M/2}. If F(U_t)≥3M/4 and |F(X_t)−F(U_t)|≤M/4 then X_t∈A. Thus by Chebyshev and Markov,

    P(X_t∉A)≤16N/M²+4/M,
    π(A)≤4N/M².

This proves

    liminf_{N→∞} inf_h D_h(⌊t_N−cN⌋)≥1−20e^-2c.

The starting state need not have any symmetry under h; the error estimate was uniform. Sending c→∞ proves the lower cutoff, and together with the upper bound gives t_mix=t_N+O_ε(N). Integer time rounding is absorbed in O(N), and total variation monotonically decreases by stationarity.

## 7. Scope and essential assumptions

All directed Hamilton cycles, balanced or not, are included for N≥2. More generally, unions of disjoint nonreciprocal neighbor permutation cycles are included, even with no Hamiltonian structure. Stationary uniformity depends on deletion balance; the proof of §3 and drift away from distance1 are more general, but no uniform stationary assertion is made for arbitrary nonbijective outgoing deletion. The no-two-cycle assumption is essential for a blanket unrestricted theorem: if h flips the same fixed coordinate for every vertex then h is an involution, the deleted edges disconnect the cube into two invariant halves, and uniform mixing fails. We make no claim of classification for all possible permutations with some two-cycles.

No exact cutoff profile is deduced merely from bounded expected Hamming defects: nearby configurations can still be singularly distributed. Instead the second, modified–modified coupling explicitly repairs defects during an O(N) interval. The resulting all-sequence cutoff theorem is a stronger order refinement, with classical ordinary cube cutoff and the authors' 2018 deleted-cycle O(N log N) theorem credited in full. An independent worker and coordinating mathematical review passed.
