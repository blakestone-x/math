# Explicit limiting left-trim law and an exact rare-state deficit in the leading drift

Use the [microscopic-to-macroscopic slope theorem](theorem.md) for either stationary lattice law, with \(L=\log_2N\), physical additive weights \(2^x\) and \(\kappa=\pi^2/2\). Let \(R_N\) be the fraction of present additive mass discarded in the next selection, \(S_N\) the selected mass ratio, \(\mathcal C_N\) the present cloud, and
\[
 D_N=-L^2 E[\log S_N\mid \mathcal C_N].
\]
These are stationary random observables. The following identifies the **limiting law**, and the part of the mean leading slowdown lost under ordinary weak convergence.

**Theorem.** Both \(L^2R_N\) and \(D_N\) converge in law to the same random variable \(Y\), for both laws, with density
\[
 f_Y(y)=\frac1{2\log 2}
 \left(\frac1y+\frac1{\kappa-y}\right),
 \qquad \kappa/3<y<2\kappa/3,
\]
and zero elsewhere. In particular \(E Y=\kappa/2=\pi^2/4\). But \(E D_N\to\kappa\): for every fixed \(C>2\kappa/3\),
\[
 P(D_N>C)\to0,\qquad E[D_N\,\mathbf1_{\{D_N>C\}}]\longrightarrow\kappa/2.
\]
Thus exactly half the leading expected slowdown is carried by a sequence of atypical states whose stationary probability tends to zero, in this conditional drift observable. This does not attribute that missing expectation wholly to either trim or offspring-mass variance, does not imply the expectations of \(L^2R_N\) converge, and does not compute the fine stationary speed.

## From local wave to the scaled trim

Use the notation of [4345](../4345-stationary-left-wave-dichotomy/theorem.md) for the deterministic mean-candidate trim \(r_N\), normalized weights \(\alpha_j\), and quadratic participation \(P_2=\sum_j\alpha_j^2\). In the mass frame the exact tail identity gives
\[
 L^2r_N=\frac1{2\xi}\sum_{x\in\mathbb Z}(Pu(x)-2^x)_+ .
\]
This is a continuous functional along convergence to any proper mass-centered local profile, in the following sense. On the far negative tail the deterministic loss is bounded by \(2^x/4\), a summable uniform bound. For the far positive tail, choose \(M\) with limiting \(H(M)<4/5\). For all convergent tails sufficiently close at \(M\), their mean offspring upper tail at \(x\ge M+1\) is at most \(5H(M)/4<1\), so the positive loss vanishes identically there. Finite-coordinate continuity gives convergence of the remaining terms. Consequently joint local convergence in distribution implies convergence of this summed functional (one may use a common almost-sure representation of the countable compact coordinate space). The uniform finite-\(N\) trim estimate of 4345 gives \(E|R_N-r_N|=O(\sqrt{\log N/N})\), hence \(L^2(R_N-r_N)\to0\) in probability. No uniform integrability of the scaled trim is used.

For the canonical smaller-minimum phase in 4342, the retained count at its lowest level is \(E_0=1/2-B/6\), where \(B\) denotes the affine count parameter in the slope theorem. The two exact one-step deterministic raw weighted trims per particle in the canonical left frame are
\[
 E_0/2+2(1/4-E_0)=(B-1)/4,\qquad 1/4.
\]
In the actual mass frame these are multiplied by \(2^m/\xi=2\pi^2/B\). Thus the limiting scaled trim values conditional on \(B\) are
\[
 \kappa(1-1/B),\qquad \kappa/B,
\]
each with probability one half. Since \(s=\pi^2\xi\) and the parameter is obtained by taking its dyadic phase in the half-open slope tile, Haar \(\log_2 \xi\) implies \(\log_2 B\) uniform on \([\log_2(3/2),\log_2 3]\). It follows that \(\kappa/B\) is log-uniform on \([\kappa/3,2\kappa/3]\), with density \(1/(y\log 2)\). Mixing it with its reflection in \(\kappa/2\) gives the displayed density, and the reflection forces mean \(\kappa/2\).

## The rare-state contribution

By [4345](../4345-stationary-left-wave-dichotomy/theorem.md), uniformly in the cloud,
\[
 E[\log S_N\mid\mathcal C_N]=\log(1-r_N)
 -\frac{3P_2}{4(1-r_N)^2}+O(P_2^{3/2}+\sqrt{\log N/N}).
\]
That theorem and the earlier stationary sine and compact mass laws also give \(L^2P_2\to0\) in probability: in the rightmost frame, split the weighted participation at depth \(\varepsilon L\); the near-tip weighted fraction tends to the vanishing sine endpoint integral as \(\varepsilon\downarrow0\), whereas each far weight is at most \(2^{-\varepsilon L}\) times the largest weight. Reciprocal compactness of \(W/L^2\) gives the stated probability limit. Because \(L^2r_N\) converges in law, it is tight. Hence the expansion gives \(D_N-L^2r_N\to0\) in probability, and \(D_N\Rightarrow Y\).

The inequality \(S_N\le U_N\) for the full additive offspring ratio and \(E[U_N\mid\mathcal C_N]=1\) implies \(D_N\ge0\) by concavity of logarithm. The stationary expected log increment equals the physical log-weight speed by telescoping the stationary relative log mass. The leading speed law in [4285](../4285-first-moment-speed/theorem.md), in this integer-coordinate model with tilt \(\log 2\) and diffusive time \(L^2\), gives \(-L^2v_N\to\kappa\), so \(E D_N\to\kappa\). For \(C>2\kappa/3\), the random variable \(Y\) is strictly below \(C\) almost surely. Weak convergence implies \(P(D_N>C)\to0\) and convergence of the bounded truncated mean \(E[D_N\mathbf1_{\{D_N\le C\}}]\to E Y=\kappa/2\) (the single discontinuity at \(C\) has zero limiting mass). Subtracting from the full expected drift gives precisely the claimed rare-state deficit.

These statements concern actual stationarity. The rare contribution formula is about \(D_N\), not a count of distinct high entrances or a regenerative process. No prelimit mean trim limit, speed separation, higher-order correction or publication-priority claim is made. The local tail-to-loss map, phase density, drift Taylor reduction and truncated expectation argument passed independent cold checks.
