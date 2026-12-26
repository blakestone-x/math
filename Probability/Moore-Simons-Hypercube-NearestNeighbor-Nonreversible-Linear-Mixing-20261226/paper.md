# nearest-neighbour nonreversible hypercube mixing in sharp linear time

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit input SHA256: 662511fc4a6925b6c7a68e31159f9db8753e9609c6ce43e001de043b791339b2. Priority remains provisional; no external peer review or full Lean formalization is claimed. A finite, time-homogeneous Markov chain on the original n-bit state space (no hidden extra coordinates), with a uniform invariant law, uses only single-bit moves plus laziness. It mixes in order n for each fixed total-variation accuracy, and in order n log(1/ε) uniformly in small accuracy. The same transition rule interpreted in continuous time jumps only along actual hypercube edges and gives the same order. The mechanism is a parity-addressed in-place systematic refresh, a Gray-code pointer and occasionally reflected pointer dynamics.

## 1. Source, priority and parity convention

The primary source is *Simons Workshop on Approximate Counting, Markov Chains and Phase Transitions: Open Problem Session*, 24 February 2016; scribes Antonio Blanca, Sarah Cannon and Yumeng Zhang; §10, Cris Moore, Open Question 10.2, printed/PDF p.5. Direct primary PDF https://simons.berkeley.edu/sites/default/files/docs/4458/openproblems.pdf . It asks if nonreversible chains supported on the n-dimensional hypercube can mix to uniformity in linear time, and emphasizes restricting transitions to nearest-neighbor Hamming moves rather than permitting occasional distance-two moves (the latter was known through Dani–Hayes–Moore, unpublished). Its benchmark reversible chain takes order n log n. The intended mixing interpretation must permit holding or continuous time: the literal discrete-time requirement of Hamming distance EXACTLY one at every step makes uniform mixing impossible, since the cube is bipartite. We give a positive mathematical solution in the usual lazy or continuous-time interpretation, and state the literal parity obstruction separately. This is not a claim of full mixing of a nonlazy discrete-time walk without removing periodicity, nor an answer to the arbitrary graph fastest-mixing problem 10.1.

Existing prior is important. David A. Levin and Chandan Tankala, *Fast mixing of a randomized shift-register Markov chain*, J. Appl. Prob. 60 (2023), 253–266, DOI10.1017/jpr.2022.37, arXiv:2109.05387, https://arxiv.org/abs/2109.05387 and https://www.cambridge.org/core/services/aop-cambridge-core/content/view/BFDCDCF101AE03E95895D8CDDD79F401/S0021900222000377a.pdf/div-class-title-fast-mixing-of-a-randomized-shift-register-markov-chain-div.pdf . This already obtains n(1+o(1)) mixing via a random move followed by an explicit linear shift-register bijection. It is not a nearest-neighbor kernel on the original cube, and its n(1+o(1)) leading constant/cutoff results are NOT being claimed as ours. The source also credits systematic scan, and general Chatterjee–Diaconis deterministic permutation mixing, as background. Our distinction is the spatial locality constraint and the entirely in-place mechanism, not just existence of a linear-time process on a set of 2^n states.

Fresh indexed searches (26 December 2026) for exact source question, Moore/Dani/Hayes, hypercube nearest-neighbor nonreversible linear mixing, and Gray-code pointer plus reflection returned source and the shift-register prior but no exact matching nearest-neighbor construction. Indexed aiXiv/TrueTuring/LeftToSolve search also did not reveal a matching record. Comprehensive independent priority remains provisional. Repo connector exact searches "Cris Moore hypercube" returned unrelated archived indexes, and "nonreversible hypercube mixing" returned no paths. No public edits.

## 2. Precise results

For all sufficiently large integers n, there is an explicit transition matrix P_n on exactly \(\{0,1\}^n\) such that:

1. P_n is doubly stochastic and nonreversible, with no distance-two or longer transitions.
2. Its lazy version \(L_n=(I+P_n)/2\) is irreducible, aperiodic and satisfies, for absolute constants c,C>0,
\[
\max_z \|L_n^t(z,\cdot)-U_n\|_{\rm TV}\le C e^{-ct/n},\qquad t\ge0.
\tag{1}
\]
Here \(U_n\) is uniform on all n-bit states. The time-homogeneous continuous-time chain with generator \(P_n-I\), unit total jump rate, obeys the same bound. Each actual continuous-time jump has Hamming distance one.
3. For 0<ε≤1/4 the total-variation worst-start mixing times of these two chains satisfy
\[
c n\log(1/\epsilon)\le t_{\rm mix}(\epsilon)\le C n\log(1/\epsilon).
\tag{2}
\]
For the finitely many small dimensions a usual lazy or continuous-time cube walk suffices for the upper-bound order; the claimed nonreversible construction is for n large (in fact n≥4 for the construction with data bits).
4. The exact nonlazy, nearest-edge P_n is periodic. Its law approaches exponentially the uniform distribution on one of four deterministic equal-sized classes, shifting cyclically at each active step. There is no claim that its raw discrete-time laws converge to U_n.

For the source question only the upper bound of order n at fixed positive accuracy is needed. The lower bound confirms sharp order, not sharp leading constant.

## 3. In-place construction

Assume n≥4. Let \(k=\lceil\log_2 n\rceil\), \(M=2^k\), and \(d=n-k-1\ge1\). Then \(n\le M<2n\), d≤M, and M is even. Break the actual n-bit vector into exactly k clock bits, d data bits, and one auxiliary bit a. This is a partition of the original coordinates, not an enlarged state space. The clock bits are the binary-reflected Gray encoding
\[
g(x)=x\mathbin{\rm xor}\lfloor x/2\rfloor,\qquad x\in\{0,\ldots,M-1\}.
\]
Write \(x\) for the decoded clock index, \(w\in\{0,1\}^d\) for the data, and define
\[
r=a\mathbin{\rm xor}\Big(\bigoplus_{i=0}^{d-1}w_i\Big)\mathbin{\rm xor}
      \Big(\bigoplus_{j=0}^{k-1}g_j(x)\Big)
\in\{0,1\}.
\tag{3}
\]
This is the parity of the full n-bit vector, not an additional bit of storage. In the coordinates \((x,w,r)\), a is uniquely determined by (3); thus these coordinates are in exact bijection with all original cube states. Uniformity of \((x,w,r)\) is equivalent to uniformity of the actual bit vector, with no auxiliary correlations omitted.

An **active step** of P_n is defined as follows, with fresh independent coins at different steps.

* If r=0, use the current pointer x to choose data coordinate \(i(x)=x\bmod d\). With probability 1/2 flip the data bit \(w_{i(x)}\); with probability 1/2 instead flip the auxiliary bit a. Both choices are genuine single-bit flips. They leave x fixed, change r to 1, and make the chosen data bit independent fair regardless of its old value.
* If r=1, leave w and a fixed. With probability \(1-p\), move the clock index to \(A(x)=x+1\bmod M\); with probability \(p=1/M\), move to \(B(x)=M-1-x\). These maps both change exactly one Gray clock bit, as proved below, and therefore change r to 0. The pointer choice is independent of w.

The auxiliary bit is not treated as independently randomized at each update: the phase r tracks it exactly. This is why the scheme can refresh a data bit in one nearest-neighbor step without a distance-two simultaneous clock update. In the decoded \((x,w,r)\) representation the rule is especially transparent:
\[
(x,w,0)\ \longmapsto\ (x,\mathop{\rm refresh}_{i(x)}w,1),
\]
\[
(x,w,1)\ \longmapsto\ (A(x),w,0)\text{ or }(B(x),w,0).
\tag{4}
\]
The notation refresh means independent fair replacement of that data bit. In the physical binary coordinates, a flip-versus-hold of the selected data bit is implemented by flipping the auxiliary coordinate on the hold branch. This implements (4) exactly while moving along one real cube edge every active step.

### 3.1. Locality and uniform invariance

Successive x and x+1 in cyclic binary-reflected Gray order differ in exactly one bit. For 0≤x<M−1 this follows by inspecting the trailing run of ones in x: in \(\Delta=x\mathbin{\rm xor}(x+1)\) the nonzero bits form an initial string of ones, so \(\Delta\mathbin{\rm xor}(\Delta\gg1)\) has exactly one nonzero bit. The wrap \(g(M-1)\to g(0)\) also flips only the top bit, since \(g(M-1)=M/2\). For the reflection, \(B(x)=x\mathbin{\rm xor}(M-1)\), and linearity of the Gray transform over binary XOR gives
\[
g(B(x))=g(x)\mathbin{\rm xor}g(M-1)=g(x)\mathbin{\rm xor}(M/2).
\]
Thus reflection always flips the top physical clock bit. A and B are both permutations, and because M is even each changes the parity of the integer x. No distance-two transitions are used.

Each r=0 row of (4) has two r=1 successors of weight 1/2, and each r=1 state has exactly the two r=0 predecessors corresponding to the two original values of the selected data bit (same x and remaining data). The incoming probabilities total one. Similarly, each r=0 state has total incoming one from the r=1 pointer step, since A and B are permutations. Consequently P_n is doubly stochastic, as are its lazy and time-continuous versions. It is nonreversible: when r=0 a data/auxiliary update has a positive transition to r=1 with x unchanged; its direct reverse is impossible because an r=1 active step changes x. Uniformity is not obtained by an approximation or Metropolis correction.

### 3.2. Four classes of the nonlazy chain

At each active step r toggles, and at each second active step the parity \(\chi=x\bmod2\) toggles. More exactly if the starting phase is r_0 and \(\ell\) active steps have occurred, the number of pointer moves is
\[
m=\big\lfloor(\ell+r_0)/2\big\rfloor,
\quad r_\ell=r_0+\ell\pmod2,
\quad\chi_\ell=\chi_0+m\pmod2.
\tag{5}
\]
Both class coordinates are deterministic at an active time. As \(\ell\bmod4\) varies, these four pairs take all four possibilities in cyclic order. Each class (fixed r and χ) contains \(2^{n-2}\) actual states. Denote uniformity on the resulting class at time \(\ell\) by \(U_{\ell,z}\).

Among any block of M consecutive pointer moves, the two important events are

* no reflection at all, probability \(a_M=(1-1/M)^M\);
* exactly one reflection, probability \(b_M=M(1/M)(1-1/M)^{M-1}\).

Both are bounded below by absolute positive constants for M≥2; for instance \(a_M\ge1/4\), \(b_M\ge1/4\). These events depend only on the independent pointer coins, not on the data, clock starting index, or any data-refresh coins.

## 4. Exact block refresh and pointer parity-uniformization

### 4.1. Full systematic data refresh during an unreflected sweep

An active r=0 step refreshes precisely the indicated data coordinate, and each r=1 step leaves all data unchanged. Conditional on the pointer history the update coins remain independent fair coins. More formally, the pointer history and phase are independent of the refresh coins in (4), so a data trajectory is exactly the deterministic schedule of independent fair coordinate replacements dictated by that history.

Ignore the first pointer move in order to guarantee that every subsequent pointer move is immediately preceded by a data-refresh active step, regardless of initial phase. If a block of M consecutive subsequent pointer moves has no reflection, the M refreshes preceding those moves use the M successive clock indices in cyclic Gray order, beginning with the block's initial pointer value. Every data coordinate is covered by \(x\bmod d\) among these indices since d≤M. Thus at the end of this block the entire d-bit word is uniform and independent of the conditional pointer history, including its starting value and all future pointer coins: for each coordinate its last refresh uses its own independent fair coin. Conditioning on any event determined only by the pointer coins does not change this argument. Subsequent coordinate refreshes preserve uniformity exactly, conditional on their selected coordinates, while pointer moves do not act on data.

In the first h disjoint blocks of M pointer moves after the ignored move, the probability that no such complete sweep occurs is at most \((1-a_M)^h\le(3/4)^h\). On its complementary success event, the data word is exactly uniform conditional on the entire pointer history up to the final time, and on any subsequent pointer coin events.

### 4.2. One reflected block uniformly randomizes the clock parity class

Consider a block of M pointer moves, starting from an arbitrary decoded index x. Condition on exactly one reflection in the block. Its position u∈{1,\ldots,M\} is exactly uniform by iid Bernoulli pointer coins. Advance occurs at all other steps. The index immediately before reflection is x+u−1 modulo M, and after reflection it is \(-1-(x+u-1)\pmod M\). Advancing M−u further steps gives the final index
\[
x_{\rm end}=M-2u-x\pmod M .
\tag{6}
\]
For u uniform on all M integers, since M is even the expression \(M-2u-x\) runs through the M/2 indices of parity x exactly twice each. Thus the final pointer is precisely uniform on its parity class. It is independent of the block's starting pointer value conditional on that value's parity; indeed the resulting uniform law is the same for every starting x of that parity. No approximate distribution of an arrival or hitting time is used.

Subsequent pointer moves preserve parity-uniformity while toggling parity, since both A and B are permutations between the two parity classes. A data refresh does not affect the pointer.

In the next h disjoint blocks of M pointer moves, conditional on all the first h blocks and their outcomes, the chance of no one-reflection block is at most \((1-b_M)^h\le(3/4)^h\). Conditional on any prescribed block success/failure pattern, take the first successful single-reflection block: conditional on its starting pointer and the fact of exactly one reflection, the position of that reflection remains uniform and is not revealed by the success/failure pattern. At its end (6) gives uniformity on the correct class. Future pointer block success/failure conditioning preserves this uniformity, because every specific later sequence of A and B is a bijection of the corresponding parity classes, and the later coins are independent of this pointer. A possible trailing partial block similarly preserves uniformity after conditioning on its coin sequence.

On success in both groups, conditional on the success pattern, the final pointer is parity-uniform and the final data independent uniform by §4.1. The final phase r is deterministic. Therefore the full state, including the physical auxiliary bit via the bijection (3), is exactly \(U_{\ell,z}\) on this conditional success event. This establishes exact conditional uniformity, not merely separate unconditional marginal convergence.

### 4.3. Active-step bound

If the number of pointer moves m in (5) is at least \(1+2hM\), then enough complete blocks are available for the preceding argument, with any remaining active steps simply preserving class-uniformity. Consequently
\[
\|P_n^\ell(z,\cdot)-U_{\ell,z}\|_{\rm TV}
 \le (1-a_M)^h+(1-b_M)^h\le 2(3/4)^h .
\tag{7}
\]
In particular, after increasing constants to cover \(\ell<8M\), taking
\(h=\max\{0,\lfloor(\ell-2)/(4M)\rfloor\}\)
ensures \(m\ge1+2hM\) for h≥1 and r_0 arbitrary. We obtain a bound uniform over starting states and active times
\[
\|P_n^\ell(z,\cdot)-U_{\ell,z}\|_{\rm TV}\le C_0 e^{-c_0\ell/M}.
\tag{8}
\]
For h=0 a trivial TV≤1 suffices. Equation (8) implies every state in every cyclic class has positive probability eventually at appropriate active times (take the error smaller than the uniform mass of a point), hence P_n is irreducible. Its period is actually four: any return requires class cycle length divisible by four, and sufficiently large every multiple of four has positive return probability by (8).

## 5. Removing periodicity: standard lazy discrete time and continuous time

For the lazy chain \(L_n=(I+P_n)/2\), after t integer ticks the number N_t of active steps is \({\rm Bin}(t,1/2)\), independent of active-step coins. In continuous time with generator \(P_n-I\), the corresponding N_t is \({\rm Poisson}(t)\). Conditional on \(N_t=\ell\) the active law is exactly \(P_n^\ell(z,\cdot)\). Define the mixture \(\nu_t=\sum_\ell\Pr(N_t=\ell) U_{\ell,z}\). Since the four classes are disjoint with equal size and the map from \(\ell\bmod4\) to the class is bijective, 
\[
\|\nu_t-U_n\|_{\rm TV}
=\|\mathcal L(N_t\bmod4)-{\rm Uniform}(\mathbb Z/4\mathbb Z)\|_{\rm TV}.
\]
By the discrete Fourier transform on \(\mathbb Z/4\mathbb Z\), for binomial N_t the characteristic functions at the three nontrivial fourth roots of unity are \(((1+i)/2)^t,0^t,((1-i)/2)^t\). For t≥1 this bounds the last TV by \(2^{-t/2}\). For Poisson N_t they are \(e^{t(i-1)},e^{-2t},e^{t(-i-1)}\), giving at most \(e^{-t}+\tfrac12 e^{-2t}\). The t=0 bound is trivial.

By triangle inequality and (8),
\[
\begin{aligned}
\|\mathcal L_z(Z_t)-U_n\|_{\rm TV}
&\le C_0\mathbb E e^{-c_0N_t/M}+\|\nu_t-U_n\|_{\rm TV}\\
&\le C_0\exp(-c_1t/M)+C_2e^{-c_2t}.
\end{aligned}
\]
In the last step use the exact binomial identity
\(\mathbb E e^{-u N_t}=[(1+e^{-u})/2]^t\)
or the Poisson identity
\(\mathbb E e^{-uN_t}=\exp(t(e^{-u}-1))\),
and \(1-e^{-c_0/M}\ge c_3/M\) uniformly in M≥2. Since n≤M<2n this proves (1) and the upper bound in (2). All holding probabilities in lazy time are ordinary self-loops; in continuous time the rate-one jumps are the exact nearest-edge active moves. The literal source no-holding discrete-time variant has negative answer by parity in any stationary-uniform chain on the bipartite cube; no construction can evade that elementary obstruction.

## 6. Lower bounds and sharp scale

At fixed accuracy, any nearest-neighbor chain starting at a vertex can reach only a Hamming ball of radius t after t discrete ticks (allowing holding cannot enlarge it). For \(\epsilon\le1/4\) and t≤n/4, the uniform mass of the ball is exponentially small by the binomial tail bound, yielding the universal lower order Ω(n). The continuous-time unit-rate variant likewise takes Ω(n) since the number of jumps by t≤n/8 exceeds n/4 with exponentially small probability. This already answers source sharp order at fixed accuracy.

For the constructed chain an even stronger spectral lower bound gives the entire dependence on small ε. For all sufficiently large n (M≥8), consider the pointer kernel
\[
(R f)(x)=(1-p)f(x+1)+pf(-1-x),\quad p=1/M.
\]
On the span of the two nonconstant Fourier functions \(f_\pm(x)=e^{\pm 2\pi i x/M}\), write \(\theta=2\pi/M\). In the ordered basis \(f_+,f_-\) the matrix has diagonal \((1-p)e^{i\theta},(1-p)e^{-i\theta}\) and off-diagonal \(pe^{i\theta},pe^{-i\theta}\), with characteristic polynomial
\[
\lambda^2-2(1-p)\cos\theta\,\lambda+(1-2p).
\]
The discriminant is negative: \((1-p)\sin\theta>p\), for M≥8 by \(\sin(2\pi/M)\ge4/M\). Its two eigenvalues are conjugates, of modulus \(\sqrt{1-2p}\), with
\[
\lambda=(1-p)\cos\theta\ \pm i\sqrt{(1-p)^2\sin^2\theta-p^2}.
\]
In particular \(|1-\lambda|=O(M^{-1})\). Choose the square root \(\mu\) of one such λ with positive real part; then \(|1-\mu|=|1-\lambda|/|1+\mu|=O(M^{-1})\).

If g is the associated eigenfunction of R, define f on all chain states, independently of w, by f(x,w,0)=g(x), f(x,w,1)=\mu g(x). Direct substitution into (4) gives \(P_nf=\mu f\); the r=0 update leaves x unchanged, and the r=1 update applies R to g giving \(\lambda g=\mu^2g\). Mean of f under U_n is zero because the Fourier functions have zero mean on the clock. The lazy chain has eigenvalue \(\nu=(1+\mu)/2\), thus \(|\nu|\ge1-C/M\). The continuous-time semigroup has eigenvalue \(e^{t(\mu-1)}\), of modulus at least \(e^{-Ct/M}\). Normalize f so its sup modulus is one and start at a point z where the modulus is one. The standard inequality for a bounded complex test function, \(|\mathbb E_\rho f-\mathbb E_\pi f|\le2\|\rho-\pi\|_{\rm TV}\), yields for all t
\[
\max_z\|L_n^t(z,\cdot)-U_n\|_{\rm TV}\ge \tfrac12|\nu|^t,
\]
and analogously \(\ge\tfrac12 e^{-Ct/M}\) in continuous time. For M sufficiently large, \(-\log(1-C/M)\le 2C/M\); hence any t giving TV≤ε requires \(t\ge cM\log(1/(2\epsilon))\). When ε≤1/4 this is at least \(c' n\log(1/\epsilon)\). This proves (2). We do not claim a sharp leading coefficient or cutoff for this chain.

## 7. Source-level conclusion and audit checklist

The proof gives an explicit O(n) worst-start sampler with uniform invariant law under the source's ordinary spatial-locality interpretation (lazy or continuous-time nearest-neighbor), using no memory outside the original n-bit point. The auxiliary parity encoding is crucial: the branch where a refreshed data bit stays equal to its old value still traverses a real cube edge by flipping a. The clock uses only two permutations that each act by a legal single-bit move; the rare top-bit reflection randomizes the clock in linear time without the diffusion cost of a symmetric pointer walk. The two block events are exactly quantifiable, and the residual deterministic four-cycle is removed by a benign ordinary laziness or Poissonization.

Audit targets: source's literal Hamming-distance wording vs conventional self-loops and actual rate-one continuous-time variant; verify exact bijective coordinates and doubly stochastic column sums, no hidden extra bit, Gray reflection/advance wrap, initial-phase pointer count m and ignored first move, all-data conditional independence after successful sweep, exact conditional uniformity of the one-reflection clock modulo its parity class, preservation under conditioning on later pointer-block success patterns, fourth-root-of-unity time mixture, and the spectral lower-bound eigenfunction on the full state. Existing prior shift-register theorem and other nearest-neighbor construction priority should be checked independently. Two cold internal audits passed; no first-solve claim, external acceptance or theorem about arbitrary graphs.
