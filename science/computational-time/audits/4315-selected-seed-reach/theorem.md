# Seeded branching selection retains two different reach constants

Use either bounded-jump model in [4311](https://github.com/blakestone-x/math/blob/3085eff215298e0b3bb1b9ef9a64874cdce4bff5/science/computational-time/audits/4311-finite-height-boundary-barrier/theorem.md), with lattice step \(d=\log 2\). Start from one ancestor at zero. At each generation retain all children if there are at most \(N\), and otherwise keep the \(N\) rightmost. Write \(p_{i,N}(k)\) for its probability of ever reaching \(kd\), and \(p_i(k)\) for the unrestricted probability. The [unselected theorem 4313](https://github.com/blakestone-x/math/blob/09caa55bd9eb90add4f4394205aaf3aa0d03540d/science/computational-time/audits/4313-identical-marks-distinct-reach/theorem.md) proves \(2^kp_i(k)\to C_i\) with \(0<C_B<C_A\).

**Theorem.** If \(k\to\infty\) and \(k=o(\log N)\), then \(2^kp_{i,N}(k)\to C_i\). If \(k/\log_2 N\to\gamma\in(0,1)\), then
\[
(1-\gamma) C_i
 \le \liminf 2^kp_{i,N}(k)
 \le \limsup 2^kp_{i,N}(k)\le C_i .
\]
In particular the capped models have strictly different normalized selected reach when \(k/\log_2N\to\gamma\in[0,1/25]\) and \(k\to\infty\): the liminf of \(2^k(p_{A,N}(k)-p_{B,N}(k))\) is positive. For \(\gamma=0\) its limit is \(C_A-C_B\). More generally the proof gives strict separation whenever \(\gamma<1-C_B/C_A\). Suffices for strictness to use the [audited rational enclosures](reach-constants.md), which imply the coarse bounds \(C_A>0.28983402\) and \(C_B<0.27791658\), since \((24/25)0.28983402-0.27791658>0.000324\).

## Coupling and crude loss estimate

Fix \(a,k\ge1\) integers. Start an unselected tree and kill a lineage when it first reaches \(-ad\); denote by \(p_i^{[-a,k]}(0)\) its chance of ever reaching \(kd\). In the ordinary unselected tree let \(Z_t=\sum_{|u|=t}e^{X_u}\), a nonnegative martingale with \(Z_0=1\). If the killed copy ever has more than \(N\) live particles then \(Z_t>N2^{-a}\) for some \(t\); its probability is at most \(2^a/N\) by Doob. Couple the killed copy and capped process by ordered rank until the former first exceeds \(N\) live particles. Each killed particle is matched to a distinct capped particle no lower than it, using the same random displacement family for the matched pair. Drop the killed children at the barrier. As long as their surviving count is at most \(N\), the capped rightmost selection dominates them in rank. Other reproduction is drawn independently, including the unused lineages of the full unselected tree for purposes of bounding \(\sup Z_t\). After the first violation, the coupled processes can use fresh independent randomness. Thus
\[
p_i^{[-a,k]}(0)-2^a/N\le p_{i,N}(k)\le p_i(k).
\]
The upper bound embeds capped reproduction into its own unselected genealogy by retaining the chosen particles; it does not require that this is the same unselected tree used for the lower bound.

A first-crossing many-to-one calculation also gives
\[
0\le p_i(k)-p_i^{[-a,k]}(0)\le 2^{-k}\frac{k}{k+a}.
\]
Indeed, any missed upper hit supplies a vertex first on its ancestral line to reach \(kd\), after that line first hit \(-ad\). Sum expected numbers of such first-upper-hit vertices generation by generation; the path weight transformation converts this to \(2^{-k}\) times the tilted walk probability of the lower hit before the upper one. The tilted walk is simple symmetric on the \(d\)-lattice, so gambler's ruin gives \(k/(k+a)\). For \(k=o(\log N)\), take \(a=\lfloor\frac12\log_2N\rfloor\), and both errors are \(o(2^{-k})\).

## Sharp nonlinear strip matching

Set \(K=k+a\). For an initial particle at distance \(jd\) below the upper wall, let \(r_j^{(K)}\) be \(2^j\) times the probability of reaching the upper wall before its ancestry crosses the lower wall, with absorbing boundaries \(r_0^{(K)}=1\), \(r_K^{(K)}=0\). Equivalently stop each child line upon first hitting either wall. For \(1\le j<K\), the two-displacement recursion and pair-loss estimate of 4313 give
\[
0\le\Delta^2 r_j^{(K)}\le224\,2^{-j}.
\]
In fact, the upper hit probability at \(j\) is at most the unrestricted \(2^{-j}\), and the branch means are \(1/4\) bright, \(1\) dark. The union error is at most \(\binom82 2^{-2(j-1)}\), as in 4313, including the absorbing inputs if \(j\) is next to a wall.

For a fixed integer \(b\ge1\) and \(b<j<K\), subtract \(r^{(K)}\) from its affine interpolant on \([b,K]\). The difference solves a zero-boundary Poisson equation for \(-\Delta^2\) with nonnegative forcing \(\Delta^2r_\ell^{(K)}\). The exact Green kernel is
\[
G(j,\ell)=
\frac{(\min(j,\ell)-b)(K-\max(j,\ell))}{K-b}
\le
(\ell-b)\frac{K-j}{K-b}.
\]
Thus
\[
r_b^{(K)}-448\,2^{-b}
\le \frac{r_j^{(K)}}{(K-j)/(K-b)}
\le r_b^{(K)}.
\]
For each fixed \(b\), \(r_b^{(K)}\uparrow2^bp_i(b)\): any successful ancestral path reaches the upper wall in finite time and has finite minimum before reaching it. Let \(K\to\infty\), \(j\to\infty\), \(j<K\), then \(b\to\infty\). Since \((K-j)/(K-b)\) divided by \(1-j/K\) is \(K/(K-b)\), this proves
\[
 \frac{r_j^{(K)}}{1-j/K}\longrightarrow C_i
\]
uniformly along every such sequence, including \(K-j\) bounded and positive. Take \(j=k\) and \(a/\log_2N\to1-\gamma-\epsilon>0\). The cap loss multiplied by \(2^k\) goes to zero, because \(2^{a+k}/N=N^{-\epsilon+o(1)}\). Thus \(\liminf2^kp_{i,N}(k)\ge C_i(1-\gamma-\epsilon)/(1-\epsilon)\); let \(\epsilon\downarrow0\).

## Fixed-N initialized with one advanced seed

The same reach bounds and strict separation hold for the exact fixed-\(N\) selected process initialized with one particle at zero and the other \(N-1\) particles at \(-b_Nd\), whenever \(N2^{-b_N}\to0\). The lower rank coupling starts from the zero seed and ignores the other particles. The upper bound is at most \(p_i(k)+(N-1)2^{-(k+b_N)}\) by the unrestricted union bound over starting ancestors. Neither this highly dispersed initial state nor the grow-from-one process is the stationary selected cloud, and an ever-reach probability gives no selected-speed offset without an additional argument.

Scope and literature: [Bérard–Gouéré, arXiv:0811.2782](https://arxiv.org/abs/0811.2782) is the selection/rank-coupling precedent, [Aïdékon–Hu–Zindy, arXiv:1102.5536](https://arxiv.org/abs/1102.5536) covers killed BRW phenomena, [Mallein, arXiv:1503.03762](https://arxiv.org/abs/1503.03762) covers selected leading speed in its regimes, and [Madaule, arXiv:1606.03211](https://arxiv.org/abs/1606.03211) is global unselected reach context. The precise two-model selected reach comparison above uses the common martingale and different audited nonlinear constants. No external priority claim, no selected stationary speed comparison or remainder convergence.

A separate internal audit checked the killed-tree coupling, the finite-strip Green bound including bounded distance from the lower wall, and the exact fixed-population initialization. No external peer review.