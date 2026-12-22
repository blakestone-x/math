# Uniform integrability of stationary scaled left trim

Use the integer-coordinate twins and the notation of the [uniform drift reduction](../4345-stationary-left-wave-dichotomy/theorem.md): \(W_s=\sum_{j=1}^N2^{x_j(s)}\) in a single absolute frame, \(S_s=W_{s+1}/W_s\in[1/2,4]\), actual trim \(R_s\) divided by \(W_s\), \(r_s\) its deterministic mean-tail counterpart. Let \(L=\log_2N\). The conditional approximation \(E|R_s-r_s|\le O(\sqrt{\log N/N})\) is uniform in the cloud. Let \(P_{2,s}=\sum_j(2^{x_j(s)}/W_s)^2\). Assume the known previous stationary raw fixed-time theorem \(W_{\lfloor bL^2\rfloor}/W_0\to e^{-\kappa b}\) in probability, \(\kappa=\pi^2/2\), and stationary leading speed \(v_NL^2\to-\kappa\), with \(v_N\) measured in natural log units. Use also the existing uniform-in-time positive sine projection bound on compact typical starts, and reciprocal tight stationary mass in the frame of the initial maximum. We prove
\[
 \{L^2r_0\}_N,\quad \{L^2R_0\}_N \text{ are uniformly integrable in stationary shape.}
\]
Combined with the [independently established stationary microscopic trim law](../4349-exact-stationary-wave-law/trim-law.md), whose limiting mean is \(\kappa/2\), this gives \(L^2E r_0,L^2E R_0\to\kappa/2\).

## 1. Integrated drift uniform integrability

Fix \(T=\lfloor bL^2\rfloor\). Set \(X_t=-\log(W_t/W_0)\). Then \(EX_T=-Tv_N\to\kappa b\) by stationarity of shape, because log additive mass and physical maximum differ by a bounded stationary offset in \([0,\log N]\). Also \(X_T\to\kappa b\) in probability by the raw ratio theorem. \(W_t\) is a nonnegative supermartingale, being selected from full candidate mass whose conditional expectation equals \(W_{t-1}\). Thus conditional on the initial state, Ville's bound gives \(P(\sup_{t\le T}(-X_t)>u)\le e^{-u}\). The negative parts of \(X_T\) are uniformly integrable, and the positive parts converge in expectation to the mean of their probability limit. Hence \(X_T\to\kappa b\) in \(L^1\) and the terminal values are uniformly integrable.

The full bounded-horizon log range is uniformly integrable as well. At the first \(\tau\le T\) with \(W_\tau/W_0<e^{-u}\), the nonnegative supermartingale gives \(E[W_T/W_0\mid\mathcal F_\tau]\le W_\tau/W_0\) on this event (use \(\tau\wedge T\)). Consequently the chance of recovering to at least \(e^{-u/2}\) on such an event is at most \(e^{-u/2}\). Therefore
\[
 P(\sup_{t\le T}X_t>u)\le P(X_T>u/2)+e^{-u/2}.
\]
Integrate this tail, including \(K P(\sup X>K)\), and use terminal UI. Along with the negative-range Ville bound this proves UI of \(\sup_{t\le T}|X_t|\).

Define \(D_t=E[X_{t+1}-X_t\mid\mathcal F_t]\) and predictable \(A_t=\sum_{s<t}D_s\). Jensen gives \(D_t\ge0\), and \(D_t\le\log 2\). The uniform drift reduction proves \(D_t\ge(3/64)P_{2,t}+(1/4)E[R_t\mid\mathcal F_t]\). To prove UI of \(A_T\), stop at the first \(t\le T\) with \(A_t>K\), or \(T\) if none; write \(E_K\) for a crossing, an event measurable at this bounded stopping time. Since \(EA_T=O(1)\), \(P(E_K)\le C/K\), and on \(E_K\) the first crossed value is at most \(K+\log2\). The bounded-horizon martingale \(X_t-A_t\) gives
\[
 E[(A_T-A_\tau)1_{E_K}]
 =E[(X_T-X_\tau)1_{E_K}]
 \le 2E[\sup_{t\le T}|X_t|1_{E_K}]=o_K(1)
\]
uniformly in \(N\). On \(A_T>2(K+\log2)\), at least half of \(A_T\) is \(A_T-A_\tau\). Hence \(A_T\) is UI. In particular \(\sum_{s<T}r_s\) is UI, as \(\sum_s r_s\le4 A_T+O(T\sqrt{\log N/N})\).

## 2. Uniform control of the deterministic trim over a typical diffusive window

Take \(0<b<B<\infty\). Start from stationary shape with initial maximum zero and initial additive mass \(W=W_0\) in a reciprocal compact range \(q_-L^2\le W\le q_+L^2\). Assume the typical profile condition used in the earlier uniform sine projection theorem. Define
\[
 c=\left\lfloor \log_2(W/N)-2\log_2 L\right\rfloor,\qquad \xi=W/(N2^cL^2)\in[1,2),
\]
so \(N2^c\asymp1\) on compact mass ranges. Use this fixed old frame throughout the block, with empirical normalized upper count \(H_t(v)=N^{-1}\#\{j:x_j(t)-c\ge v\}\) and tilted tail \(u_t(v)=2^vH_t(v)\). Choose a fixed negative integer lower \(A\) in this frame and choose an old-tip upper level \(K=\lfloor(3-\epsilon)\log_2L\rfloor\), \(0<\epsilon<1\), corresponding to upper \(J=K-c\) in the center frame. By Ville on the full unselected forest, the probability of any descendant reaching \(K\) is at most \(W2^{-K}=O(L^{-1+\epsilon})\). On its complement \(u_t(J)=0\) throughout the block, and always \(u_t(A)\le2^A\).

With \(P\) the symmetric neighbor average, the common mean-tail map and exact count noise give at interior sites
\[
 u_{t+1}(v)=\min(2^v,Pu_t(v)+\eta_t(v)),
\]
where \(\eta_t(v)=2^v\) times the centered difference between the actual candidate upper tail and its conditional mean. Write \(P_{A,J}\) for simple walk killed at \(A,J\). For any fixed integer \(x>A\) and terminal \(s\in[bL^2,BL^2]\), iterating the upper bound from this recursion gives on no upper hit
\[
 u_s(x)\le 2^A+(P_{A,J}^s u_0)(x)+M_s,\qquad
 M_s=\sum_{t<s}\sum_{v=A+1}^{J-1}p^{A,J}_{s-t-1}(x,v)\eta_t(v).
\]
The factor \(2^A\) is the comparison for the lower boundary with bounded constant incoming value and is no larger than \(2^A\) by killed walk stopping. The deterministic heat term is bounded by \(C_b(x-A)\), uniformly in the stated window: the one-wall kernel is bounded by \(C(x-A)/(s+1)\), and \(\sum_vu_0(v)=2W/(N2^c)\le4L^2\).

We next prove that \(M_s\le1\) simultaneously at all such terminal times with probability tending to one. For fixed \(s\), expose parent families one by one at each generation, stopping future increments after a selected particle has first hit the upper level. The centered noises in this sum are then martingale differences on the parent-level filtration. For a parent at old-tip coordinate \(y<K\), put \(d=K-y\). Its absolute per-family increment is bounded by
\[
 C_{x,A}\frac{2^y}{N2^c}
 \begin{cases}(d+1)/L^3,&d\le (J-A)/4,\\1,&d>(J-A)/4.\end{cases}\tag{*}
\]
Indeed each child at old coordinate \(y\pm1\) contributes to the heat-weighted candidate-tail count through \(\sum_{A<v<J,\ v\le y\pm1-c}p_{s-t-1}(x,v)2^v/N\). For \(v\) close to the upper boundary, the two-wall kernel is uniformly bounded by \(C(x-A)(J-v)/L^3\) for every time (proved below). The geometric sum up to the child position gives the first bound: levels more than \((J-A)/3\) away from the upper wall are exponentially downweighted when \(d\le(J-A)/4\). For the second bound use the trivial kernel bound 1 and the geometric sum. There are at most eight children, and centering changes the constant only. The increment bound is \(O(L^{-\epsilon})\) uniformly: the near part uses \(2^K/L^3=O(L^{-\epsilon})\) and \(\sup_{d\ge1}2^{-d}(d+1)<\infty\); the far part is exponentially smaller.

For all \(s\) the predictable quadratic variations are bounded by the common random variable \(V\) formed by summing the squares of (*) over all selected parents through \(\lfloor BL^2\rfloor\) before the upper hit. The selected parents before this stop belong to the corresponding full upper-killed forest. For each old-tip level \(y=K-d\), integrated expected number of visits in that forest is at most \(2d W2^{-y}\) by tilted nearest-neighbor half-line Green's function. Therefore conditional on the initial state,
\[
 EV\le C_{x,A}\frac{W2^K}{(N2^c)^2 L^6}
 \sum_{d\ge1}2^{-d}d(d+1)^2+\text{exponentially small}
 =O(L^{-1-\epsilon}).
\]
The far range is bounded by \(CW2^K/(N2^c)^2\sum_{d>(J-A)/4} d2^{-d}\), exponentially small. Markov gives \(V\le L^{-\epsilon/2}\) with probability tending to one. [Freedman's bounded-increment martingale inequality (1975)](https://gwern.net/doc/statistics/probability/1975-freedman.pdf) gives, for each terminal \(s\),
\[
 P(M_s>1,\ V\le L^{-\epsilon/2})\le
 \exp[-c/(L^{-\epsilon/2}+CL^{-\epsilon})].
\]
Here the martingale is the stopped parent-level construction, and \(V\) bounds its predictable quadratic variation. It is unnecessary that the martingale constructions for different terminal times be independent; a union bound over \(O(L^2)\) terminal times suffices. Together with the common variance event and the no-upper-hit event, this proves the simultaneous bound. Hence \(u_s(x)\le2^A+C_b(x-A)+1\) throughout the window with high probability.

### Two-wall kernel estimate used above

Shift the strip to \([0,D]\), \(D\asymp L\), start at \(a=x-A\) fixed positive and finish at \(D-d\) with \(d\le D/3\). Their displacement is at least a fixed positive multiple of \(D\) for large \(N\). For \(t\ge6\) split its killed transition into three segments of lengths comparable to \(t\). Endpoint killed survival sums are bounded by \(Ca/\sqrt t\) and \(Cd/\sqrt t\), and middle transition point masses by \(C/\sqrt t\). In every summand at least one of the three segment displacements has absolute value at least a fixed multiple of \(D\). If it is the middle one, the ordinary Gaussian bound adds a factor \(e^{-cD^2/t}\). If it is an endpoint segment, its half-line killed survival sum restricted to displacement at least \(c_0D\) satisfies \(C(a/\sqrt t)e^{-cD^2/t}\), analogously at the upper end with \(d\). To see this for initial endpoint distance \(a_0\ge\sqrt t\) use the ordinary Gaussian tail. For \(a_0<\sqrt t\), use the reflection formula \(p_t(z-a_0)-p_t(z+a_0)\) and telescope \(a_0\) adjacent parity differences. The exact binomial ratio for \(k\ge0\) is \(p_t(k+2)/p_t(k)=(t-k)/(t+k+2)\); Gaussian point bounds and symmetry give \(|p_t(k+2)-p_t(k)|\le C/t\exp(-c k^2/t)\). Since telescoping shifts are at most \(2\sqrt t\), the point bound becomes \(Ca_0/t\exp(-c'(z-a_0)^2/t)\), whose distant sum is the claimed bound. Thus
\[
 p_t^{[0,D]}(a,D-d)\le C ad\,t^{-3/2}e^{-cD^2/t}\le C' ad/D^3.
\]
Times \(t<6\) cannot connect these positions for large \(D\). This proves the uniform kernel estimate, including either parity.

## 3. From the window to the one-step UI

Fix compact mass bounds and choose a fixed integer \(x\) large enough that \([2^A+C_b(x-A)+1]2^{-x}<4/5\). The simultaneous bound above gives \(H_s(x)<4/5\) throughout \([bL^2,BL^2]\) with probability tending to one. Since the empirical tail is nonincreasing, its mean candidate upper tail satisfies \(h_s(v)<1\) for \(v\ge x+1\), and \(h_s(v)\le5/4\) everywhere. Thus the deterministic trim sum has no terms at \(v\ge x+1\); the exact geometric identity gives
\[
 r_s=\frac{N2^c}{W_s}\sum_v 2^{v-1}(h_s(v)-1)_+
 \le\frac{N2^c\,2^x}{4W_s}.
\]
The prior uniform-in-time sine-projection bound gives \(W_s/W_0\ge c_B>0\) throughout this window on typical compact starts, except on an additional event of probability tending to zero (the sine projection is bounded above by raw mass). Hence \(L^2r_s\le C_{b,B}\) simultaneously in the window outside a bad event. For any desired error probability, choose compact initial masses by stationary reciprocal tightness and the usual typical-start condition; for those fixed cutoffs the remaining bad event tends to zero. Constants may depend on the compact cutoffs.

By stationary shape and nonnegative integrands,
\[
 E[L^2r_0\,1_{L^2r_0>M}]
 =\frac{L^2}{\# I_N}E\sum_{s\in I_N}r_s\,1_{L^2r_s>M},
 \qquad I_N=[\lceil bL^2\rceil,\lfloor BL^2\rfloor]\cap\mathbb Z.
\]
On the simultaneous good event this sum is zero for \(M>C_{b,B}\), and on the bad event it is bounded by \(\sum_{s\le BL^2} r_s\), already UI by part 1 (extend the horizon by one if required). First make the bad event probability arbitrarily small via compact cutoffs and sufficiently large \(N\); then make \(M\) exceed the resulting constant. Uniform integrability makes the right side arbitrarily small; finitely many small \(N\) cause no problem. This proves one-step UI. Finally \(L^2E|R_0-r_0|=O(L^2\sqrt{\log N/N})\to0\), so the same UI and expectation conclusion apply to the actual scaled discarded mass.

## 4. Exact leading split of stationary log speed

Since \(R_0\) scaled is UI and has limiting-law mean \(\kappa/2\), \(L^2 E R_0\to\kappa/2\). The one-step marked mass ratio is \(U_0=\sum_j\alpha_jB_j\) and actual selected ratio \(S_0=U_0-R_0\). The earlier stationarity bound \(E P_{2,0}=O(L^{-2})\) and conditional variance \(E[(U_0-1)^2\mid\mathcal F_0]=(3/2)P_{2,0}\) imply \(U_0\to1\) in probability; also \(R_0\to0\). Uniformly on \(1/2\le S_0\le U_0\le4\), Taylor or integration of \(1/x\) gives
\[
 |\log U_0-\log S_0-R_0|\le C R_0(|U_0-1|+R_0).
\]
The final bounded factor tends to zero in probability and \(L^2R_0\) is UI, hence its expected product tends to zero. With the stationary speed identity, this proves
\[
 L^2E(\log U_0-\log S_0)\longrightarrow\kappa/2,\qquad
 L^2E[-\log U_0]\longrightarrow\kappa/2.
\]
Thus the common leading log-speed deficit splits exactly into equal expected contributions from lower trim and the conditional Jensen loss in the marked-family mass. In contrast to trim, the Jensen loss is concentrated on rare stationary shapes: the conditional loss is bounded by \(CP_{2,0}\) using bounded curvature of \(-\log\) on \([1/2,4]\), while \(L^2P_{2,0}\to0\) in probability by the established stationary sine shape and reciprocal mass compactness. This conditional Jensen loss, scaled by \(L^2\), has positive limiting expectation but tends to zero in probability; it is non-UI. No third-order coefficient follows.

In part 3 the lower bound on \(W_s/W_0\) can alternatively be obtained directly from part 1: the uniform tightness of \(\sup_{s\le BL^2}X_s\) ensures it exceeds a fixed positive constant simultaneously with arbitrarily high probability. This avoids any dependence on the uniform sine projection for denominator control.

The optional stopping and integrated UI, stopped parent-family martingale filtration, killed halfline Green count, two-wall kernel bound, simultaneous Freedman control, and stationarity transfer of UI were independently reconstructed. This establishes the exact leading expectation split, not an additional-order expansion or a model-specific fine-speed separation.