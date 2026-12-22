# Strict small-log ordering for the true whole-packet derivative amplitude

Use the two critical lattice twins of 4311. Write \(p_i(h)\sim C_i2^{-h}\) for the one-root probability of ever reaching integer height \(h\). Write \(\mathscr D_i\) for the finite, nonnegative unrestricted integer-coordinate derivative limit of 4327/4331 (not the terminal-hit constant \(D_i\) of 4324). For a root at zero let \(B_{i,h}\) denote the derivative martingale limit killed on first reaching upper wall \(h\), normalized with finite-time weight \(2^x(h-x)\) for live particles at \(x<h\). Thus \(\mathbb E B_{i,h}=h\) and \(\mathbb E B_{i,h}^2\le h^2+C2^h\) by the tilted Green calculation of 4331. Let \(T_{i,h}\) and \(\mathcal D_{i,h}\) be the total count and shifted multitime decoration of first ancestral \(h\)-arrivals, conditional on at least one hit. Let \(A_i=A_i(\mathsf P_i)\) be the whole winning-root packet amplitude in the sibling-packet theorem: the sum of independent derivative innovations weighted \(2^{-d}\) over **all** live particles at the unrestricted root's first \(h\)-hit, in the \(h\to\infty\) conditional limit.

**Theorem.** There is a nonnegative \(H_i\), jointly defined with the 4335 decoration and its total count \(T_i\), such that
\[
 (2^{-h}B_{i,h},\mathcal D_{i,h})\ \Rightarrow\ (H_i,\mathcal D_i)
 \quad\text{under the one-root high-hit condition},
 \qquad \mathbb E H_i^2<\infty.
\]
Moreover
\[
 A_i\ \stackrel d=\ H_i+\sum_{j=1}^{T_i}\mathscr D_{i,j},
\]
where the derivative innovations are independent of the stopped-tree marks, including \(H_i,T_i\). Put \(\lambda_i=C_i\mathbb E H_i\). Then \(\lambda_A>\lambda_B\). In particular, with \(\theta=\log_2(1/s)\) and the log-phase functions \(\gamma_i\) of 4331,
\[
 C_i\,\mathbb E\log(1+s A_i)=s\theta+s[\gamma_i(\theta)+\lambda_i]+O(s^2(1+\theta)^2)
 \quad(s\downarrow0).
\]
The order-\(s\) coefficient for A is thus uniformly strictly larger than for B, even for the **whole** winning initial root rather than just the simultaneous arrivals or the independent zero-remainder kernel in 4335. This is a comparison at common input scale, not a sign claim for selected speed.

## Exact stop decomposition and the nonzero remainder mark

On the full tree, the first-\(h\) stopping line has finitely many vertices almost surely: its expected number from a root at zero is \(2^{-h}\) by stopped-line many-to-one. At finite time, split the unrestricted derivative sum into branches killed before reaching the wall and the descendants of the finitely many first-stop vertices seen so far. The killed part at time \(n\) equals its harmonic derivative sum \(B_{i,h,n}\) minus \(h\) times the killed additive sum. The latter nonnegative supermartingale has expectation tending to zero by tilted half-line survival, hence converges to zero almost surely. For each stopped vertex, its full additive martingale also tends to zero, and the displacement shift in the derivative sum therefore vanishes. Passing to limits gives the samplewise identity
\[
 \mathscr D_i=B_{i,h}+2^h\sum_{v\text{ first stops at }h}\mathscr D_{i,v}.
 \tag{S}
\]
The innovations \(\mathscr D_{i,v}\) are independent fresh copies conditional on the entire stopped tree, including the branches which are never stopped and the measurable limit \(B_{i,h}\). This follows by independent reproduction and the branching property of the stopping line, or by exposing all parents until they first reach the wall without ever exposing their future subtrees. Likewise, at the first-hit generation itself (a finite ordinary stopping time on success), the unrestricted smoothing formula gives \(2^{-h}\mathscr D_i\) as the weighted sum of independent fresh derivative innovations over its entire live packet. The weighted packet convergence and the tail-continuity argument of the actual winning-family reward identify its conditional limit as \(A_i\).

For the mark convergence in (S), fix seam radius \(r<h\) and split at the \(h-r\) first stopping line. As in 4334/4335, conditional on a hit of \(h\), multiple successful seam branches have probability \(O(2^{-r})\), uniformly in \(h>r\). On unique success, the entire shifted arrival decoration comes from the one successful continuation; its killed derivative contribution, after scaling by \(2^{-h}\), has exactly the law of \(2^{-r}B_{i,r}\) conditional on hit. To see the smallness of the rest of \(B_{i,h}\), choose any one exit at \(h\) in the winning continuation. Every branch outside its seam subtree splits from that exit's ancestry at a parent \(x=h-z\) with \(z\ge r\). At such a split, condition on the family, use one child for the hit continuation and another for the outside harmonic derivative. The first child has expected stop count at most \(2^{x+1-h}\); the second has expected upper-killed derivative at most \(2^{x+1}(z+1)\) in the original frame. Their future trees are independent. Tilted Green bounds the expected number of visits by possible parents at \(x\) from the initial root by \(2^{-x}2z\). Summing this ordered-pair estimate over \(z\ge r\) and at most \(M(M-1)\) child choices bounds the unconditional B-mass charged across all possible exits by \(C\sum_{z\ge r}2^{-z}z(z+1)\). The decomposition of outside harmonic mass along a finite ancestral path is exact in the limit, by the branching property at each finite ancestor and the nonnegative upper-killed martingale convergence; no moment of unrestricted derivative is used. After multiplying by \(2^{-h}\) and dividing by \(p_i(h)\), the conditional mean omitted scaled mass has the same bound up to a fixed constant. This proves a bounded-Wasserstein Cauchy coupling for the real remainder and countable discrete decoration together (on multiple success use bounded metric, and on unique success use the ordered-pair bound). Also,
\[
 \mathbb E[(2^{-h}B_{i,h})^2\mid \text{hit }h]
 \le \frac{2^{-2h}(h^2+C2^h)}{p_i(h)}\le C .
\]
Thus the limiting \(H_i\) has finite second moment and uniform integrability gives convergence of first moments. Taking conditional laws in (S) and using convergence of the discrete total count yields the asserted representation of \(A_i\), with independent derivative innovations.

## The mean killed remainder is strictly larger in A after first-hit scaling

Define \(J_i(r)=\mathbb E[B_{i,r};\text{no hit of }r]\), with \(J_i(0)=0\). At \(r\ge1\) write \(u_i=1-p_i(r-1)\) and \(z_i=1-p_i(r+1)\); \(p_i(0)=1\). Let \(F_i(u,z)=\mathbb E_i[u^{B}z^{D}]\) be the family failure generating operator (bright and dark counts). Conditional on no hit, every child subtree avoids its own upper wall. Carrying the killed derivative contribution of one child and the failure factors of the others gives the exact recursion
\[
 J_i(r)=(\mathcal T_i J_i)(r)
 =2\partial_u F_i(u_i,z_i)J_i(r-1)
 +\tfrac12\partial_z F_i(u_i,z_i)J_i(r+1).
 \tag{J}
\]
The coefficients are in \([0,1/2]\) by the critical tilted means. Hence \(J_A\) is discretely convex. Also \(r-J_i(r)=\mathbb E[B_{i,r};\text{hit}]\), bounded by Cauchy–Schwarz, the above second moment and \(p_i(r)\le 2^{-r}\). By the convergence of the conditional remainder mark and its uniform integrability,
\[
 r-J_i(r)= 2^r p_i(r)\,\mathbb E[2^{-r}B_{i,r}\mid\text{hit}]\longrightarrow C_i\mathbb E H_i=\lambda_i .
\]
In particular \(J_A(r+1)>0\) for large \(r\), and for all \(r\ge1\) by (J) and the strictly positive singleton-dark contribution. Convexity and \(J_A(0)=0\) give \(J_A(r-1)/J_A(r+1)\le(r-1)/(r+1)\).

The exact operator identity is
\[
 F_B(u,z)-F_A(u,z)=(u-z^4)^2/56 .
\]
Also \(p_A(k)\ge p_B(k)\) by the increasing success-operator iteration (start with the same upper boundary and finite time); hence A's own failure coordinates are at most B's and its generating derivatives, which are coordinatewise nondecreasing, increase if evaluated at B's coordinates. At these common B coordinates the difference of the two linearized operators applied to \(J_A\) is
\[
 \frac1{14}(u_B-z_B^4)\,[J_A(r-1)-z_B^3 J_A(r+1)]>0 .
\]
Both factors are strictly negative: the bounded convex normalized reach sequence \(2^r p_B(r)\) is decreasing, so \(p_B(r-1)\ge4p_B(r+1)>0\) and \(1-4p_B(r+1)<(1-p_B(r+1))^4\). Also \(z_B^3\ge1-3\cdot2^{-r-1}>(r-1)/(r+1)\) for \(r\ge1\). Consequently \(J_A<\mathcal T_B J_A\).

Let \(\Delta=J_B-J_A\). It is bounded, vanishes at zero, and \(\Delta>\mathcal T_B\Delta\). Interpret \(\mathcal T_B\) as simple symmetric walk with additional killing (each coefficient is at most \(1/2\)). Iterating the weak inequality, its possibly negative part at time \(n\) is bounded by \(\|\Delta\|_\infty\Pr_r(\tau_0^{RW}>n)\to0\); hence \(\Delta\ge0\) and the strict residual gives \(\Delta(r)>0\) for all positive \(r\). For \(r>R\) with fixed sufficiently large \(R\), both coefficients are at least \((1-C2^{-r})/2\), since the derivative contributions contain at most seven other failure factors, each at least \(1-2^{-(r-1)}\). Stop at \(R\); the same half-line Green bound and product lower inequality of 4331 give
\[
 \Delta(r)\ge\Delta(R)\,\mathbb E_r\prod_{j<\tau_R}(1-C2^{-S_j})
 \ge \tfrac12\Delta(R)
\]
uniformly for \(r>R\), after choosing \(R\) large. Therefore \(\lambda_A-\lambda_B=\lim_r\Delta(r)>0\).

## Small-log expansion for the true amplitude

Let \(U_i=\sum_{j=1}^{T_i}\mathscr D_{i,j}\). The 4335 independent-kernel result gives \(C_i\mathbb E\log(1+sU_i)=s\theta+s\gamma_i(\theta)+O(s^2(1+\theta)^2)\), since \(C_i\mathbb E T_i=1\) and \(\mathbb ET_i^2<\infty\). Also \(\Pr(U_i>x)\le C/x\): conditional on \(T_i=q\), the event forces at least one summand \(>x/q\), hence is bounded by \(Cq^2/x\) using the derivative tail (extend the bound trivially at small arguments). Now
\[
 \log(1+s(U_i+H_i))-\log(1+sU_i)
 =\log\!\left(1+\frac{sH_i}{1+sU_i}\right).
\]
Its mean differs from \(s\mathbb EH_i\) by at most
\[
 s\,\mathbb E[H_i\min(1,sU_i)]+\tfrac12s^2\mathbb E H_i^2 = O(s^{3/2}),
\]
by Cauchy–Schwarz and integrating \(\Pr(U_i>x)\le C/x\) to get \(\mathbb E\min(1,sU_i)^2=O(s)\). No independence of \(H_i\) and \(T_i\) is assumed. This gives an intermediate error bound; the following direct packet proof gives the stated sharper bound. The strict \(\gamma_A-\gamma_B\) from 4331 and strict \(\lambda_A-\lambda_B\) just proved add rather than cancel. Neither this sign at a common scale nor the identity for a one-root high hit determines the actual rate and reward of repeated selected excursions.


## Short direct packet expansion, improving the error to \(O(s^2(1+\theta)^2)\)

The packet proof alone gives the expectation coefficients and a stronger quantitative error, without needing the joint remainder decomposition for this part. Let
\[
 V_h=\sum_{d\ge0}(d+1)2^{-d}\mathcal P_h(d).
\]
At the global first \(h\)-hit, no earlier line has touched \(h+1\); hence \(2^h V_h\) equals the upper-\((h+1)\)-killed linear harmonic martingale at this time, even including the current exits at \(h\). Its terminal second moment is at most \((h+1)^2+C2^{h+1}\). Uniform \(L^2\) optional stopping at the bounded times \(\tau_h\wedge n\), then Fatou on the hit event, yields
\[
 \mathbb E[V_h^2\mid\text{hit}]\le
 \frac{(h+1)^2+C2^{h+1}}{2^{2h}p_i(h)}=O(1).
\]
This \(L^2\) bound makes the linear weighted functions uniformly integrable for the weighted packet convergence. Indeed the two needed functions are continuous and nonnegative, bounded by \(V_h\).

For the unrestricted additive martingale stopped at \(\tau_h\wedge n\), the no-hit-at-\(n\) contribution has expectation at most the upper-\(h\)-killed expected additive sum, tending to zero. Therefore \(\mathbb E[W_{\tau_h};\text{hit}]=1\) exactly. For the upper-\(h\)-killed linear harmonic limit, its conditional expectation at the first \(h\)-hit is \(\sum 2^x(h-x)\) over all live vertices there, with zero weight at current exits, by its \(L^2\) martingale property and optional sampling on finite \(\tau_h\). Taking expectations and passing to the packet limit gives
\[
 C_i\,\mathbb E \sum_d2^{-d}\mathsf P_i(d)=1,\qquad
 C_i\,\mathbb E \sum_d d2^{-d}\mathsf P_i(d)=\lambda_i,\qquad
 \mathbb EV^2<\infty
\]
for \(V=\sum_d(d+1)2^{-d}\mathsf P_i(d)\). The second follows since the left expectation before passage to the limit equals \((h-J_i(h))/(2^hp_i(h))\); the first has the same denominator and numerator \(1\). In this approach existence of \(\lambda_i\) also follows directly: (J) gives convex \(J_i\) and \(J_i(r)=r-O(1)\), so its increments increase to one and \(r-J_i(r)\) increases to a finite limit. Its strict sign ordering still follows as above.

Condition on a packet. For one depth-\(d\) innovation write \(p_d=1-\phi_i(s2^{-d})\). The 4331 expansion and integer \(d\) give
\[
 p_d=s2^{-d}[\theta+d+\beta_i(\theta)]+O(s^24^{-d}(1+\theta+d)^2).
\]
Here the phase is identical at every depth by one-periodicity; \(p_d\le Cs(1+\theta)(d+1)2^{-d}\) for small \(s\). In the compound Laplace transform the sum of single-innovation terms minus \(1-\prod_d(1-p_d)^{\mathsf P_i(d)}\) is nonnegative and at most half the square of their sum, by passing the second Bonferroni bound through finite truncations. The sum of individual remainder bounds is at most \(Cs^2(1+\theta)^2 V\), since \((1+d)2^{-d}\le1\). Thus averaging and using the preceding identities gives
\[
 C_i(1-\mathbb E e^{-sA_i})
 =s[\theta+\beta_i(\theta)+\lambda_i]+O(s^2(1+\theta)^2).
\]
Integrating against \(e^{-v}dv/v\) at \(sv\), with the usual exponentially small large-\(sv\) tail, proves the asserted log formula with the stronger error \(O(s^2(1+\theta)^2)\). This also proves the same strict uniform leading remainder gap without passing through the separate decomposition \(H_i+\sum_{j\le T_i}\mathscr D_{i,j}\).
