# Half-plane half-comb range: exact occupation-time limit, all moments, and the reflected planar trace law

Mathematical companion to the finite-comb range theorem, independently cold-audited three times internally. It addresses the remaining half-plane half-comb portion of Question 12 in E. Csáki and A. Földes, *Some Open Questions About the Anisotropic Random Walks*, Entropy 26 (2024),1082, DOI 10.3390/e26121082, §5, https://www.mdpi.com/1099-4300/26/12/1082. The model and Brownian clock are classical: E. Csáki, M. Csörgő, A. Földes and P. Révész, *Random walk on half-plane half-comb structure*, Ann. Math. Inform. 39 (2012),29–44, Theorem 1.1 and Section 2, https://publikacio.uni-eszterhazy.hu/3219/1/AMI_39_from29to44.pdf. The standard oscillating Brownian occupation law is also prior (Keilson–Wellner, 1978, Theorem 3), and is derived here only to normalize the new range law. The 2012 paper §3 already proves a stronger almost-sure time-clock coupling. Its printed Lemma 4.2 inverse-time density appears to omit a normalization factor t/v, as is independently noted in the source audit; this is not an accepted erratum and the present derivation uses the classical arcsine inverse event rather than that display. Dvoretzky–Erdős classical planar range/return results are prior. Adjacent older G. H. Weiss et al., *Number of sites visited by random walk* p489, Eq32, studies a trapping (absorbing) line and n^(1/2)/log n law, not this reflecting trace. Conventional exact model/range and reflected half-plane searches found no equal theorem, but priority is not settled. Live GitHub exact DOI, HPHC range and half-plane half-comb range commit searches had no hits at freeze. No external edits.

## 1. Main theorem

Use the exact source HPHC graph: nearest-neighbor square lattice on y≥0, with only vertical edges below y=0. The walk is simple random walk on the resulting graph, so each direction has probability 1/4 on y≥0 and vertical directions each 1/2 on y<0. Start at the origin; denote R_n its range. Let B be standard Brownian motion, set

    A(u)=∫_0^u 1{B_s≥0}ds,   C(u)=u+A(u),   v(t)=C^{-1}(t),
    F(t)=2A(v(t)).

Then

    (log n/n)R_floor(nt) ⇒ π F(t)                               (1)

as processes on compact time intervals, in uniform topology after interpolation or J1 for steps. The limiting path is continuous nondecreasing, 0≤F(t)≤t. For t=1, F=F(1) has CDF and density

    P(F≤x) = (2/π) arctan sqrt[x/(2(1−x))],
    f_F(x)=√2/[π(2−x)√(x(1−x))],  0<x<1.                        (2)

All positive real moments converge. In particular

    E R_n ~ π [√2/(1+√2)] n/log n.                              (3)

The normalized range has a nondegenerate limit, so a deterministic almost-sure law at the mean scale is impossible. No almost-sure envelope beyond this conclusion is asserted. The proof first establishes an independent reflected half-plane range theorem, and then identifies the exact random trace clock. The result together with the finite-comb companion gives explicit first-order range laws for both models posed in Question 12, and a pathwise result for Question 11.

## 2. A range lemma for the reflected lattice

Let Z_j be SSRW on the graph H=Z×Z_{≥0} with nearest-neighbor edges within H; its degree is 4 at y>0 and 3 at y=0. Its range r_m satisfies, uniformly over each fixed starting point,

    r_m/(m/log m) → π in probability and in every L^p, p<∞.       (4)

Here convergence in L^p is to the deterministic constant, on the probability space of the walk. Moreover for each fixed T,

    sup_{0≤t≤T}|(log m/m)r_floor(mt)−πt|→0 in probability.        (5)

Proof follows.

### 2.1. Uniform kernel estimates

For this graph, for all vertices x,y and t≥0,

    P^t(x,y)≤C/(t+1),
    G_L(x,x)=Σ_{t=0}^L P^t(x,x)≥c log(L+2).                    (6)

The vertical coordinate Y_j separately is a Markov chain with up/down probabilities 1/4 and hold1/2 except at zero where up1/3, hold2/3, with reversible weights 4 at positive sites and 3 at zero. It has a uniform heat bound

    P(Y_t=j | Y_0=i) ≤ C/√(t+1).                               (7)

We detail an elementary Nash proof to avoid assuming the boundary's heat behavior. For the d-dimensional full lattice (d=1,2), the Fourier transform and nearest-neighbor energy split the Plancherel integral into frequencies |θ|≤r and complement: for 0<r≤1,

    ||g||_2² ≤ C_d r^d ||g||_1² + C_d r^(−2) E(g,g).

Choose r proportional to (||g||_2²/||g||_1²)^(1/d), small enough to absorb the first term, which is ≤1 for lattice counting measure. Rearrangement yields the Nash inequality ||g||_2^(2+4/d)≤C E(g,g)||g||_1^(4/d). By extending f evenly in the boundary coordinate to the full lattice, the norms and energies are comparable up to fixed factors to the norms and graph energies on H (d=2) or the half-line (d=1). This gives the same Nash inequalities in the degree-weighted spaces. The vertical chain's reversible energy is a constant times the half-line edge energy.

For a reversible lazy walk Q with spectrum [0,1] and invariant weights between fixed positive constants, apply Nash to Q^t δ_x (normalized as a density). Its L¹ norm is one. With u_t=||Q^t δ_x||²_2, one has u_t−u_{t+1}≥E_Q(Q^tδ_x,Q^tδ_x)≥c u_t^(1+2/d). The first inequality is spectral, 1−λ²≥1−λ. The recursion implies u_t≤C(t+1)^(-d/2) (if u_t>0 apply convexity to u_t^(−2/d), increments bounded below). Symmetry plus Cauchy–Schwarz via kernel composition proves the uniform all-pair bound for Q. This applies directly to the vertical chain (holding at least1/2). For H use Q=(I+P)/2. The original P is bipartite, so conjugating by parity signs sends P to −P and the diagonal spectral measures are symmetric. For even times 2t, |λ|^(2t)≤[(1+λ)/2]^(2t)+[(1−λ)/2]^(2t), hence P^(2t)(x,x)≤2 Q^(2t)(x,x). Reversible Cauchy–Schwarz splitting at floor(t/2),ceil(t/2) gives the uniform all-time all-pair bound for P, with constants covering small times.

For the lower bound in (6), Euclidean squared displacement from x=(x1,x2) has one-step conditional expected increment ≤1: inside H each coordinate has zero drift; at y=0 the vertical contribution includes a nonpositive drift term −2x2/3. Thus E_x |Z_t−x|²≤t. At least half the mass lies in a Euclidean ball of radius √(2t+2), with at most C(t+1) sites. By reversibility and Cauchy–Schwarz,

    P^(2t)(x,x)=Σ_z P^t(x,z)^2 deg(x)/deg(z) ≥ c/(t+1).

Sum even times to obtain (6). In particular the probability e_L(x) of no return to x in the next L steps started at x obeys uniform

    e_L(x)≤ C/log(L+2).                                        (8)

Indeed last-return decomposition gives 1=Σ_{t=0}^L P^t(x,x)e_{L−t}(x)≥G_L(x,x)e_L(x). This is valid in the transient case too, and no boundary return constant is needed.

### 2.2. Short-window last visits and the sharp bulk constant

For m large choose L=floor(m/(log m)^b) with any fixed b>8. For the bulk height threshold choose h=ceil(√L log m). On starting at height >h, the H walk can be coupled to ordinary planar SSRW until it first reaches height zero; before time L that has probability ≤2 exp(−c h²/L) by a bounded-increment martingale maximal inequality on the free vertical coordinate. Therefore, uniformly over such starting vertices,

    e_L(x) = (π+o(1))/log m,                                   (9)

and the same holds with L replaced by floor(L/2). The planar no-return asymptotic e_L~π/log L follows from the usual 2D SSRW last-return identity and the planar Green constant P(S_(2k)=0)~1/(π k), or the classical Dvoretzky–Erdős result. The parity factor is already built into π; there is no boundary doubling in the bulk. Here log L/log m→1. Equation (7) yields the expected number of boundary-near observation times among 0,...,m bounded by

    C(h+1)Σ_{i=0}^m (i+1)^(-1/2) ≤ C(h+1)√(m+1).

This is o(m/log m), since h/√m=O(log^(1−b/2)m).

For i≤m, define U_i=1{Z_{i+j}≠Z_i for every 1≤j≤L}, using the infinite path, and let W_i=U_i−e_L(Z_i). With natural filtration F_i, E(W_i|F_i)=0, and W_i is F_(i+L)-measurable. Thus E W_i W_j=0 for j≥i+L by conditioning on F_j, and |W_i|≤1. The variance of Σ W_i is O(m L). Hence

    (log m/m)Σ_{i=0}^m W_i →0 in L²

since L log² m/m→0. Equations (8)–(9) and the boundary expected count, or simply bounding each atypical term by one, imply

    (log m/m)Σ_{i=0}^m U_i →π in probability.                   (10)

### 2.3. Controlling all returns beyond the short window

The true range r_m=Σ_{i=0}^m 1{no return to Z_i by time m}. For i>m−L at most L discrepancy terms occur. For i≤m−L, U_i dominates the true last indicator; the difference occurs when no return in the next L steps but a return subsequently by m.

For any starting x, put L0=floor(L/2) and condition at time L0 on the event of no return through L0. Given the state there, the expected number of visits to x from time L through time m+L is bounded by (6) applied after L0, at most C log((m+L+1)/(L−L0)) ≤ C(1+log(m/L)). On the event of a first visit to x at some time in (L,m], its expected subsequent visits in the following L steps (including that hit) are at least c log(L+2) by the strong Markov property and (6). Those visits are all in the window just counted. We have therefore proved, uniformly over the state at time L0,

    P(visit x in times L+1,...,m | F_L0)
          ≤ C(1+log(m/L))/log(L+2).

Consequently the probability of no return through L and a return after L by m, starting at x, is bounded by

    e_L0(x) C(1+log(m/L))/log(L+2)
      ≤ C(1+log(m/L))/log²(L+2).                               (11)

The first factor is essential; simply bounding the probability of a late return by a heat sum would not suffice. Apply this bound at time i using the Markov property and the remaining horizon at most m. The expected difference between Σ U_i and r_m in absolute value is ≤L+C m log log m/log² m=o(m/log m), since b>8. Thus (10) proves (4) in probability.

### 2.4. Moment bounds and functional law

For any positive integer p choose b>max(8,p+3) in the preceding proof. We have r_m≤L+Σ_{i=0}^m U_i. In the expansion of (Σ U_i)^p, tuples of observation times with two times at distance <L number O_p((m+1)^(p−1)L), repeated indices included. Their contribution is at most that number. For all other tuples the windows are disjoint in chronological order. Condition on the last starting time and use the uniform bound (8) to bound the expectation of the product of their indicators by [C/log(L+2)]^p, inductively backward over windows. Thus

    E (Σ U_i)^p ≤ C_p[(m+1)^p/log^p(L+2)+(m+1)^(p−1)L].

After normalization by (m/log m)^p the expression is bounded. As p is arbitrary, UI proves every L^p convergence in (4). For (5), apply (4) to each of finitely many fixed positive grid times, and monotonicity of r_m and continuity of the limit πt to extend to the full interval; no independent-increments or random-time assumption enters. This completes the proof of the reflected range lemma.

## 3. Exact positive trace and negligible negative teeth

In the original HPHC path, erase each vertical excursion from (x,0) to below zero returning to the same vertex; if the final excursion is unfinished erase its observed segment. Erase repeated endpoints of these erased segments. The remaining path on H is precisely the SSRW Z above. To see this at the boundary, the next original direction is uniform among left, right, up, down. A downward step is a vertical excursion returning a.s. to the same vertex, by recurrence of one-dimensional SSRW. On repeated returns the next direction is freshly uniform by strong Markov. The first non-down direction is therefore uniformly distributed over left, right, up. In the interior all directions remain uniform. This argument is about the exact infinite erased trace, not an approximation. Let m_n be the number of surviving actual H steps by physical time n. The positive-region range through n equals r_{m_n} exactly.

The negative-region range is negligible. Use the embedded SSRW vertical path S. Its completed negative excursions have iid maximal depths M_i with P(M_i≥h)=1/h; their count K_n is bounded by L_0^S(n+1). All its positive integer moments satisfy E K_n^q=O_q(n^(q/2)), by the ordered-time Markov expansion and the one-dimensional return bound O((t+1)^−1/2). No independence of count and heights is assumed.

The negative range is at most the sum of completed excursion depths plus the partial depth. The maximal actual depth is bounded by M_n^*=max_{i≤n}|S_i|, with ∥M_n^*∥_q=O_q(√n) by SSRW martingale maximal bounds. Set b=floor√n≥1, Z_i=min(M_i,b), I_i=1{M_i>b}. Then the negative range is bounded by Σ_{i≤K_n} Z_i + M_n^*(1+Σ_{i≤K_n} I_i). Here E Z_i≤C log n, E Z_i^a≤C_a b^(a−1) for a≥2, and E I_i≤1/b. Expanding independent p-th moments of deterministic prefixes up to 2^j b shows

    ||Σ Z_i||_p ≤ C_p (1+2^j)b log n,
    ||Σ I_i||_p ≤ C_p(1+2^j).

Indeed a term with d distinct indices has total at most C_p (2^j b)^d b^(p−d) log^d n in the first case or C_p (2^j)^d in the second. Split the random prefix at K_n≤b or 2^(j−1)b<K_n≤2^j b. Hölder bounds its restricted L^p norm by the deterministic prefix L^(2p) norm times P(K_n>2^(j−1)b)^(1/(2p)), which decays at arbitrary polynomial rate in 2^j by the K moment bound. Summing and applying Hölder again to M_n^* gives negative range L^p norm O_p(√n log n) for every p<∞. Thus negative range divided by n/log n→0 in all moments; by monotonicity uniformly on each compact scaled interval. This is the same elementary mark truncation as in the finite-comb companion and does not require a horizontal collision bound for HPHC.

## 4. The trace clock and limiting range process

The model admits the standard source horizontal-run construction. Let S be vertical SSRW and H_n,V_n the numbers of horizontal and vertical physical steps through n. At each S_j≥0, insert an iid geometric number G of horizontal steps before the next vertical step, with P(G=k)=2^(−k−1) and mean1. At S_j<0 insert none. The run variables are independent of S. Write A^S(v)=Σ_{j=0}^{v−1}1{S_j≥0}. The physical epoch of the v-th vertical step is v+Σ_{i=1}^{A^S(v)}G_i. Uniformly for v≤nT,

    (1/n)|Σ_{i≤A^S(v)}G_i−A^S(v)|→0 a.s.

by the ordinary SLLN uniformly over all prefix lengths ≤nT, and the maximum individual G_i over that number is o(n) a.s. By Donsker, (S_floor(nu)/√n,A^S(floor(nu))/n)⇒(B_u,A(u)) jointly on compact intervals with interpolation; the occupation-time integral is continuous at continuous paths whose zero set has zero Lebesgue measure, as Brownian paths do a.s. Consequently the scaled vertical epoch process converges to C(u)=u+A(u), continuous strictly increasing with increments ≥u increments. Its inverse shows V_floor(nt)/n⇒v(t) locally uniformly; partial final runs cost o(n). The horizontal clock satisfies H_floor(nt)/n⇒A(v(t)).

All horizontal steps survive erasure. Vertical departures from nonnegative levels that remain in H have count A^S(V_n) minus the number of negative departures from zero through V_n, and the latter is ≤L_0^S(n+1)=O_P(√n), uniformly on compact intervals in scaled time. Vertical returns from y=−1 to0 do not survive and were not counted in A^S. Thus

    m_n = H_n + A^S(V_n) − (#negative departures through n),

and m_floor(nt)/n⇒2A(v(t)) locally uniformly. This equation is exact with the specified erased-step convention even when n lies in an unfinished negative excursion.

Now m_n≤n. Apply (5) with deterministic horizon nT to the common infinite upper trace path. The estimate is uniform in its own clock, so it can be evaluated at the correlated random index m_n without independence. It gives

    sup_{t≤T}|(log n/n) r_(m_floor(nt)) − π m_floor(nt)/n|→0

in probability. Combined with the clock convergence and negligible negative range this proves (1). The moments in (4) bound those of r_(m_n) by monotonicity and m_n≤n; together with the negative moment estimate, this proves UI of every power of the normalized original range. No hard conditioning on the positive trace length is needed.

## 5. Explicit fixed-time occupation distribution

For completeness derive the standard occupation fraction of this oscillating diffusion in our normalization. Brownian scaling gives F(t) in law tF(1) for every t>0, since A(cu) has law cA(u) jointly as processes, and likewise for the inverse clock. For s>0,z≥0, by self-similarity and a change of variables t=C(u),

    E[1/(s+zF(1))]
      = E∫_0∞ exp(−st−zF(t))dt
      = E_0∫_0∞ exp(−∫_0^u [s(1+1{B_w≥0})+2z1{B_w≥0}]dw)
                         (1+1{B_u≥0})du.

The right side is a Brownian Feynman–Kac resolvent with potential 2(s+z) on the positive half-line and s on the negative, and reward 2 and 1 respectively. Its bounded solution U with matching continuous value/derivative at0 has the form

    U(x)=1/(s+z)+(U(0)−1/(s+z)) exp(−2√(s+z)x)   x≥0,
    U(x)=1/s+(U(0)−1/s) exp(√(2s)x)               x≤0.

Matching derivative gives

    U(0)=[√2/√(s+z)+1/√s]/[√2√(s+z)+√s].                     (12)

This Feynman–Kac identity also follows directly by applying the piecewise C² Itô formula (continuous derivative removes the local time term) to the bounded candidate U with exponential discount and integrating to infinite time.

The probability density in (2) integrates to one under t=√(x/(1−x)): its measure becomes (2√2/π)dt/(2+t²), t≥0. Therefore its transform ∫(s+zx)^−1 f_F(x)dx is the integral of

    (2√2/π)(1+t²)/[(2+t²)(s+(s+z)t²)] dt

over t≥0. Partial fractions and ∫_0∞ (t²+a²)^−1dt=π/(2a) yield (12), including the coincident-root case by continuity. E.g. writing a=√(s/(s+z)), the ratio simplifies to (1+√2 a)/[(s+z)a(√2+a)], identical to (12). Stieltjes transforms determine a probability law on [0,1] (expand at |z|<s to recover all moments). Integrating the transformed half-Cauchy density gives the stated CDF. Differentiating (12) at z=0, s=1 gives E F=√2/(1+√2). This proves (2)–(3).

The occupation process and its distribution are classical in themselves. The additional theorem is that the original range, after its exact normalization, follows that process with planar coefficient π, despite the one-dimensional teeth and correlated trace clock. The previously known origin return probability for HPHC, which has a distinct constant, is not a substitute for the bulk last-visit calculation. In particular this result does not infer the range from a uniform origin return kernel assumption or a homogeneous approximation of the entire graph.