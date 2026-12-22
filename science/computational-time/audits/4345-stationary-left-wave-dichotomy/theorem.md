# Uniform deterministic trim reduction for bounded-family lattice branching selection

Use the integer-coordinate twin laws of 4311. Let a configuration have \(N\) positions \(x_j\in\mathbb Z\), \(W=\sum_j2^{x_j}\), and normalized individual weights \(\alpha_j=2^{x_j}/W\). Both twin laws have conditional independent family marks \(B_j\in\{1/2,4\}\), probability \(6/7,1/7\), with mean 1 and variance \(3/2\). Define the random all-offspring mass ratio \(U=\sum_j\alpha_jB_j\). Let \(R\) be the mass of the discarded children divided by \(W\); the selected mass ratio is \(S=U-R\). Since every parent has at least one child, each child at least half the weight of its parent, the rightmost selection of \(N\) children retains at least \(W/2\); also \(U\le4\). Thus \(1/2\le S\le U\le4\).

For each integer \(x\), define candidate normalized upper tail \(H(x)=N^{-1}\#\{\text{children at levels }\ge x\}\) and its conditional mean \(h(x)=N^{-1}\sum_j[\frac14\,{\bf1}_{x_j+1\ge x}+{\bf1}_{x_j-1\ge x}]\). The deterministic mean-tail trim is
\[
r=\frac NW\sum_{x\in\mathbb Z}2^{x-1}(h(x)-1)_+.
\]
Both \(r\) and the conditional law of \(U\) coincide for A and B at the same given cloud. The exact identity
\[
R=\frac NW\sum_{x\in\mathbb Z}2^{x-1}(H(x)-1)_+
\]
holds because selection clips the candidate tail to \(\min(1,H(x))\), hence each discarded particle at \(y\) contributes \(\sum_{x\le y}2^{x-1}=2^y\).

**Theorem.** With \(\delta_N=C\sqrt{\log N/N}\), uniformly in every starting configuration and either law,
\[
\left|E[\log S\mid x_1,\ldots,x_N]-F_N(x_1,\ldots,x_N)\right|\le C'\delta_N,\qquad
F_N=E_B\log\max(1/2,U-r).
\]
Thus the conditional log-mass drifts of A and B on the same cloud differ by at most \(2C'\delta_N\). If \(\pi_i\) denotes a stationary law of the shape relative to its rightmost particle, physical speeds in natural log coordinates satisfy
\[
v_N(A)-v_N(B)=\int F_N\,d(\pi_A-\pi_B)+O(\delta_N).
\]
This reduction is valid outside all compact mass and bulk assumptions. It locates any inverse-log-order speed difference in stationary shape measures, not conditional log drift at a common shape. It does not compute these measures to the needed accuracy.

**Proof.** Conditional on the cloud, each threshold count is a sum of \(N\) independent variables in \([0,8]\). There are at most \(2N+1\) distinct threshold patterns, because candidate locations are among the fixed coordinates \(x_j\pm1\). Hoeffding and a union bound give uniform deviation at most \(\delta_N\) with probability \(\ge1-O(N^{-10})\) for sufficiently large constant \(C\) and \(N\ge2\). If \(H(x)>1\), the full candidate mass exceeds \(N2^x\) and is at most \(4W\). If \(h(x)>1\), use the deterministic candidate mass \(W\) instead. Hence all nonzero summands of either positive-part tail are at coordinates \(2^x\le4W/N\). On the deviation event the positive-part differences are at most \(\delta_N\), and the geometric sum up to such coordinate is at most \(4W/N\). Therefore \(|R-r|\le4\delta_N\) there. Always \(0\le R\le4\), \(0\le r\le1\); the exceptional probability yields \(E|R-r|^p=O(\delta_N^p)\), \(p\in[1,3]\). For \(u=U-r\) project onto \([1/2,\infty)\); since \(S\ge1/2\), \(|S-\max(1/2,u)|\le|R-r|\). The natural log is 2-Lipschitz on this interval, proving the first assertion. The original-frame log additive mass differs from the physical maximum by \(\log\sum_j2^{x_j-\max x}\in[0,\log N]\); in stationarity of shape its increment has zero expectation. Thus speed equals expected conditional log ratio in the stationary shape law, and the second assertion follows by integration. \(F_N\) is shift-invariant.

**Useful explicit second-order variant.** Put \(P_2=\sum_j\alpha_j^2\). Then uniformly
\[
E[\log S\mid \text{cloud}]=
\log(1-r)-\frac{3P_2}{4(1-r)^2}+O(P_2^{3/2}+\delta_N).
\]
Indeed the tail formula and concavity of the clipped-tail map give \(1-r=\frac NW\sum_x2^{x-1}\min(1,h(x))\ge E S\ge1/2\) by summation of Jensen's inequality (all sums are nonnegative and finite in weighted value). Put \(\mu=1-r\) and \(Z=U-1\). Both \(S,\mu\ge1/2\) so Taylor log at \(\mu\) has uniformly bounded third derivative throughout the range. \(E(S-\mu)=O(\delta_N)\), and \(E(S-\mu)^2=(3/2)P_2+O(\delta_N)\) by boundedness of both \(Z\) and \(R-r\). For bounded independent centered marks, expansion of the fourth moment gives \(E Z^4\le C[(\sum_j\alpha_j^2)^2+\sum_j\alpha_j^4]\le C'P_2^2\), hence \(E|Z|^3\le C P_2^{3/2}\) by Hölder. With the third-moment bound on \(R-r\), this gives the displayed Taylor remainder. Both formulas use the same deterministic mean obstacle map for the two different sibling structures. No sign or fine-speed claim follows without stationary profile control.


## Stationary moment and one-sided cutoff tightness

Write \(L=\log_2 N\). From \(S=U-R>0\), \(\log S\le\log U-R/U\le \log U-R/4\). The function \(-\log u\) has second derivative at least \(1/16\) on \([1/2,4]\), giving by Taylor lower bound
\[
 E[-\log U\mid \text{cloud}]\ge E(U-1)^2/32=3P_2/64.
\]
Thus in stationarity \(-v_N\ge3E_{\pi}P_2/64+E_{\pi}R/4\). The known leading speed bound \(v_N=-\Theta(L^{-2})\) implies
\[
 E_\pi P_2,\ E_\pi R,\ E_\pi r = O(L^{-2}),
\]
the last by the uniform deterministic trim approximation.

Normalize the maximum to zero and let \(m=\min_j x_j\). The deterministic mean candidate population has total mass in particle counts \(5N/4\), all at positions at least \(m-1\); trimming a total of \(N/4\) therefore costs weighted mass at least \((N/4)2^{m-1}\). Equivalently, for \(x\le m-1\) its upper-tail fraction is \(5/4\), so the part of the exact sum for \(r\) over \(x\le m-1\) already gives
\[
 r\ge N2^m/(8W).
\]
The established stationary upper tightness of \(W/L^2\), together with the mean bound on \(r\), gives upper tightness of \(N2^m\): for all \(M,K>0\),
\[
 \Pr(N2^m>K)\le \Pr(W>ML^2)+8ML^2 E_\pi r/K
 \le \Pr(W>ML^2)+ C M/K.
\]
In particular \(m+L\) is tight from above. This does not prove lower tightness, since the smallest retained particle can lie below the effective cutoff.

The weighted stationary sine profile and reciprocal-compact \(W/L^2\) also imply \(L^2P_2\to0\) in probability: in the tip frame, split \(\sum_j \alpha_j 2^{x_j}/W\) at \(x=-\epsilon L\), bounding it by \(W^{-1}(\nu_N([1-\epsilon,1])+2^{-\epsilon L})\), with \(\nu_N\) the weighted location measure in the length-\(L\) frame. Take \(\epsilon\downarrow0\), then expand the compact mass interval. This does not establish vanishing mean \(L^2E_\pi P_2\); a rare small-mass cloud could dominate it. The exact universal \(F_N\) representation avoids such an assumption entirely.


Related primary context: [Bérard–Gouéré](https://arxiv.org/abs/0811.2782), [Mallein](https://arxiv.org/abs/1503.03762), and [Bérard–Frénais](https://arxiv.org/abs/2311.12453). This uniform common-shape drift reduction passed an independent reconstruction; it is not a claim about novelty priority or a solved fine-speed asymptotic.