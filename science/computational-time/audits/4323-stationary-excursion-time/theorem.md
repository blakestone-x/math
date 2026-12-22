# First-passage time at the stationary diffusive scale

Use either [4311 lattice law](../4311-finite-height-boundary-barrier/theorem.md), with offset and displacement units \(d=\log2\). Set \(L=\log_2N\). Start a capped cloud of at most \(N\) initial particles at positions \(-j_v\), \(j_v\ge0\) integers, with at least one particle at zero. Let \(W=\sum_v2^{-j_v}\), \(p_v=2^{-j_v}/W\), \(S=2^{-k}W\), and \(\tau_k\) be the first time a selected particle reaches \(k\). Define \(H(x)=(1-x)_+\) for \(x\ge0\), and for \(b>0\) define
\[
 G_b(x)=(1-x)-(T_b H)(x),\qquad 0\le x\le1,
\]
where \(T_b\) is the standard Brownian killed heat semigroup on \((0,1)\), extended continuously to the endpoints as zero for \(b>0\). Extend \(G_b\) by zero for \(x>1\). Equivalently \(G_b(x)\) is the probability to exit through zero by time \(b\) for Brownian motion in \((0,1)\). In particular \(G_b(0)=1\) and \(G_b(1)=0\). Set \(H_{b,N}=\sum_vp_v G_b(j_v/L)\).

**Theorem.** For \(k\to\infty\), \(k=o(L)\), and \(t=\lfloor bL^2\rfloor\) with \(b>0\) fixed:
\[
 \frac{\Pr(\tau_k\le t)}{S}=C_i H_{b,N}+o(1)\qquad(S\to0),
\]
and, uniformly when \(S\) stays bounded,
\[
 \Pr(\tau_k\le t)=1-\exp(-C_i S H_{b,N})+o(S).
\tag{1}
\]
For a stationary starting cloud, the sine shape gives
\[
 H_{b,N}\ \longrightarrow\ \tfrac12(1-e^{-\pi^2 b/2})
\quad\text{in stationary probability}.
\tag{2}
\]
In the rare regime (for example \(k-2\log_2L\to\infty\) with the sharp stationary mass bounds), conditional on the stationary starting cloud and on \(\tau_k<\infty\), \(\tau_k/L^2\) thus converges to \(\operatorname{Exp}(\pi^2/2)\) in probability over those clouds. If \(M_{N,b}\) is the maximum through time \(\lfloor bL^2\rfloor\), the stationary phase law and (1) give the unconditional CDF
\[
 \Pr(M_{N,b}-\log_2 W\le y)
 \ \longrightarrow\
 \int_0^1 \exp\!\left[-\frac{C_i}{2}(1-e^{-\pi^2 b/2})2^{-y-1+u}\right]\,du .
\tag{3}
\]
This theorem controls one future hitting-time law from the initial cloud. It does not construct a renewal process or determine the stationary fine speed.

## Time-dependent nonlinear strip matching

Let the upper and lower walls have lattice separation \(K\), and use position \(r\) measured as distance down from the upper wall. Denote by \(u_{r,s}\) the chance that a single unselected initial line hits the upper wall by \(s\) without an ancestral lower-wall hit. Put \(f_{r,s}=2^r u_{r,s}\). Boundary values are \(f_{0,s}=1,f_{K,s}=0\), and \(f_{r,0}=0\) for \(0<r<K\). For \(s\ge1\), \(0<r<K\), the independent-child union estimate gives
\[
 f_{r,s}=\tfrac12(f_{r-1,s-1}+f_{r+1,s-1})-e_{r,s},\qquad
 0\le e_{r,s}\le112\,2^{-r}.
\tag{4}
\]
To check the constant: each child has chance at most \(2^{-(r-1)}\) by the unrestricted first-hit bound, at most eight children are possible, and the union-versus-sum correction is at most \(\binom82 2^{-2(r-1)}\); multiply by \(2^r\). The tilted expected bright and dark weights are each \(1/2\).

Fix an integer \(B\ge1\). On \([B,K]\) let \(\sigma\) be the tilted simple walk's first wall hit; write \(U_{r,t}=\Pr_r(\sigma\le t,X_\sigma=B)\). At boundary \(B\), \(f_{B,s}\le f_B^\infty:=2^B p_i(B)\), the scaled all-time unrestricted probability. Given any \(\varepsilon>0\), choose fixed \(s_0\) with unrestricted success by \(s_0\) giving scaled chance at least \(f_B^\infty-\varepsilon\). For \(K-B>s_0\), the lower wall cannot matter in those \(s_0\) steps. Thus \(f_{B,s}\ge f_B^\infty-\varepsilon\) for every \(s\ge s_0\), and \(f_{B,s}\ge0\) at all times. Unroll (4) until either wall hit or time zero. For \(B<r<K\),
\[
 (f_B^\infty-\varepsilon)U_{r,t-s_0}-448\,2^{-B}
 \ \le f_{r,t}\le f_B^\infty U_{r,t}
\tag{5}
\]
for \(t\ge s_0\). The accumulated source error is bounded by its infinite-time Green sum. The simple symmetric walk's Green kernel killed at endpoints on \([B,K]\) is twice the discrete Laplacian inverse
\(2(\min(r,\ell)-B)(K-\max(r,\ell))/(K-B)\), at most \(2(\ell-B)\). Hence the error is at most \(224\sum_{\ell>B}(\ell-B)2^{-\ell}=448\,2^{-B}\).

For clarity, the uniform limit of \(U_{r,t}\) can be proved directly without first-hitting invariance principles. Put \(M=K-B\), \(q=(r-B)/M\), and \(h_M(s)=1-s/M\) for \(1\le s<M\). Gambler's ruin and the stopped harmonic function give \(U_{r,t}=1-q-(P_M^t h_M)(r-B)\), where \(P_M\) is the symmetric walk kernel killed at \(0,M\). The coefficient of the \(k'\)-th sine mode of \(h_M\) is \(M^{-1}\cot(k'\pi/(2M))\) for every \(1\le k'<M\). Indeed \((I-P_M)h_M=e_1/2\) and orthogonal sine coordinates give \(M^{-1}\sin(k'\pi/M)/(1-\cos(k'\pi/M))\). For \(k'\le M/2\) this coefficient is \(O(1/k')\), and for \(k'>M/2\) it is \(O((M-k')/M^2)\). The corresponding eigenvalue powers decay in absolute value as \(\exp[-ct\min(k',M-k')^2/M^2]\). Hence when \(t/M^2\to b>0\) the reflected-parity modes vanish uniformly and the fixed low modes yield the Brownian series with coefficients \(2/(\pi k')\) and factors \(\exp[-\pi^2 b(k')^2/2]\). Thus \(U_{r,t}\to G_b(q)\) uniformly in \(r\), and the same holds for \(t-s_0\).

Now take \(K=a+k\) with \(a/L\to1\), so \(K/L\to1\). Each relevant initial seed has \(r=k+j_v\ge k>B\) and \(q\) differs from \(j_v/L\) by \(o(1)\) uniformly in the strip. A seed outside the strip contributes zero; if it is just left of \(x=1\) on the scaled profile, its \(G_b\) value is uniformly small by continuity at \(1\). In (5), first take \(N\to\infty\), then \(\varepsilon\downarrow0\), then \(B\to\infty\) so \(f_B^\infty\to C_i\) and the Green error vanishes. The resulting uniform estimate is
\[
 2^{k+j_v} u_{k+j_v,t}=C_i G_b(j_v/L)+o(1).
\tag{6}
\]
The estimate is absolute for the scaled values even for seeds whose limiting \(G_b\) vanishes.

## From the strip to the selected cloud

Because the unselected initial lineages are independent, (6) gives the strip union chance \(1-\exp[-S(C_i H_{b,N}+o(1))]\) (each single-line chance is at most \(2^{-k}\)); after division by \(S\) its rare expansion is \(C_iH_{b,N}+o(1)\). For a lower bound on selected probability use \(a_-=\lfloor L-k-\sqrt L\rfloor\) and lower-killed rank coupling until overflow, exactly as in the [deterministic all-time theorem](../4321-stationary-maximum-and-mass/theorem.md). The cap loss divided by \(S\) is at most \(2^{a_-+k}/N\le2^{-\sqrt L}\). For an upper bound use \(a_+=\lceil L+6\log_2L\rceil\). A selected hit before \(t\) rooted in an ancestral first selected lower-wall crossing, including an initial vertex below that wall, has total probability at most \((t+1)N2^{-a_+-k}\) by the crossing count and unrestricted future hit bound. Dividing by \(S\) costs at most \(O_b(L^{-4})\). Every remaining selected hit through \(t\) is in the lower-killed unselected forest. The identical uniform asymptotic (6) for both wall choices yields (1).

The sine density is a left eigenmeasure for \(T_b\), eigenvalue \(e^{-\pi^2 b/2}\), by self-adjointness; its mean of \(H\) is \(1/2\). This proves (2). Dividing the rare finite-time formula by the [previously obtained rare all-time formula](../4321-stationary-maximum-and-mass/theorem.md) gives the quenched hitting-time limit. To get (3) choose \(k=\lfloor\log_2W+y\rfloor+1\), so \(S\) is bounded, and average as in the [all-time excursion theorem](../4322-stationary-excursion-law/theorem.md) using uniform limiting phase modulo one. The shape statements on random starts use the deterministic uniform errors and bounded convergence (or the subsequence principle for convergence in probability).

**Scope and audit.** The one-window proof and an independent stopping-line argument passed internal review. The [joint-window extension](windows.md) addresses a finite set of deterministic times. Neither result gives regeneration at random record times, excursion rewards, or a fine stationary speed correction.