# Odd fence stress at flat return cores and infinite actual itineraries

**Theorem.** Use the ordered fence stress setup of batches 3745, 3752 and 4186: \(F\) is the orientation-preserving smooth extension, \(w\in L^\infty\) is nonnegative and vanishes a.e. off the closed actual outgoing set, \(p\) is Lipschitz and strictly positive, and \(w+F_*w=p\). For an odd marked cycle with flat multiplier-one return defect, fix a phase, and on either punctured side suppose the return is identity, or has no other fixed point and its attracting direction in distance coordinate \(u>0\) is \(G(u)=u-\delta(u)\) with smooth positive displacement flat at zero and
\[
 u\sup_{0<v\le u}\delta(v)/\delta(u)\longrightarrow0.
\]
Then \(w\) has a continuous representative near every phase. In particular the at-least-half outgoing intervals, genuine two-step successor, and strict alternating-sum tests of 4186 all extend to these flat cores. The condition includes quasi-monotone displacement, such as \(\delta(u)=e^{-1/u^2}\), with no sign assumption on \(G''\).

If all phase sums are positive, a full one-sided base interval has infinitely iterable genuine minimizing partners in the chosen attracting direction (or either direction for an identity return). This last conclusion also applies to the all-positive hyperbolic and nonflat neutral cases in 4186. No global successor or full fence conjecture follows.

**Proof.** Phase conjugacies are smooth and have derivative bounded above and away from zero locally. Their new displacement is within fixed positive multiples of the old by the mean-value theorem, and their coordinate \(u\) is likewise comparable. Thus the condition transports. Odd substitution gives \(w(u)+G'(u)w(G(u))=b(u)\) a.e. for Lipschitz \(b\), as in 4186. For identity return this directly gives \(w=b/2\).

For a nonidentity side, let \(u_n=G^n(u)\), \(\ell_n=u_n-u_{n+1}=\delta(u_n)\), and \(D_n=(G^n)'(u)\). The decreasing iterates tend to zero as there is no other fixed point. For \(z\in[G(u),u]\), bounded logarithmic derivative \(M=\operatorname{Lip}(\log G')\) and the chain rule give
\[
 |\log(G^n)'(z)-\log D_n|\le M\sum_{j<n}\ell_j\le Mu.
\]
The mean-value theorem on that fundamental interval then gives \(D_n\le e^{Mu}\ell_n/\ell_0\). In particular \(D_n\to0\) and with \(B=e^{Mu}\sup_{v\le u}\delta(v)/\delta(u)\),
\[
 D_n\le B,\qquad \sum_{n\ge N}D_n\delta(u_n)\le B u_N.
\]

Extend the nonnegative displacement by zero across zero using flatness and cut it off nonnegatively beyond the neighborhood under study. If \(L\) bounds its second derivative, Taylor's upper bound at step \(-\delta'/L\) and nonnegativity give the Glaeser estimate \((\delta')^2\le 2L\delta\) (the zero \(L\) case is trivial). With \(d_n=D_n-D_{n+1}=D_n\delta'(u_n)\) we have
\[
 |d_n-d_{n+1}|\le D_n\big((\delta'(u_n))^2+\|G'\|_\infty L\delta(u_n)\big).
\]
Thus \(\sum_{n\ge N}|d_n-d_{n+1}|=O(Bu_N)\). Put \(a_n=D_n b(u_n)\), \(c_n=d_n b(u_n)\), \(e_n=D_{n+1}[b(u_n)-b(u_{n+1})]\), so \(a_n-a_{n+1}=c_n+e_n\). Lipschitz continuity gives \(\sum_{n\ge N}|e_n|=O(Bu_N)\). Also \(\sum_{n\ge N}|c_n-c_{n+1}|=O(Bu_N)\) by the bound for \(d_n\) differences, boundedness of \(b\), and \(|d_{n+1}|\le \|\delta'\|_\infty\|G'\|_\infty D_n\).

For \(z_n\to0\) use the finite alternating-summation identity and its limit:
\[
 2\sum_{n\ge N}(-1)^{n-N}z_n=z_N+\sum_{n\ge N}(-1)^{n-N}(z_n-z_{n+1}),
\]
whenever the right series converges. Apply first to \(c_n\) and then to \(a_n\). The resulting series for \(a_n\) represents \(w\) a.e. by iteration and bounded terminal residual \(D_Nw(u_N)\to0\). It converges locally uniformly on any compact punctured interval since \(B\) is bounded there, \(u_N\to0\) uniformly by monotonicity in \(u\) and increasing \(G\), and the distortion bound gives \(D_N\to0\) uniformly. Moreover
\[
 \left|2\sum_{n\ge0}(-1)^n a_n-b(u)\right|=O(|\delta'(u)|+Bu)\to0.
\]
Hence continuity extends to the phase with value \(b(0)/2\). The forward and inverse formulas for \(b(0)\) agree by cyclic reindexing using odd period and multiplier one as in 4186.

The 4186 stress-equation argument gives the phase positivity conclusions. If all phases are positive, choose the base interval so the first \(m\) edges in the chosen direction are genuine: for inverse direction use the images under \(F\) of outgoing intervals. The signed return maps the one-sided interval into itself by attraction, or is identity. Induction gives genuine partners at every iteration in that chosen direction.

**Limits and provenance.** The distortion estimate is elementary and Glaeser is proved above. The 4186 argument instead uses monotone first differences for nonflat parabolic returns. Flat displacement with unrestricted deep dips, or with additional fixed points accumulating on one side, is not covered in this statement. Bogosel–Oudet (IFB 2022, DOI 10.4171/ifb/468), Wang–Wang (arXiv:2104.04954) and arXiv:1011.6248 are context, not sources of this local stress theorem. No external review or priority claim.

**An oscillating example.** For \(0<u<1/2\) take \(\delta(u)=e^{-1/u^2}(1+u\sin(u^{-4}))\). It is smoothly flat and lies between \(\tfrac12 e^{-1/u^2}\) and \(\tfrac32 e^{-1/u^2}\), so its relative supremum ratio is at most three. Since \(\delta(u)=o(u)\) and \(\delta'(u)=o(1)\), its \(G=u-\delta\) is an increasing attracting germ. At \(u^{-4}=j\pi\), the derivative divided by \(e^{-1/u^2}\) equals \(2u^{-3}-4u^{-4}(-1)^j\), with alternating signs for all sufficiently large \(j\). Thus neither \(\delta\) nor \(G'\!-\!1\) meets the old monotonicity conditions on a punctured neighborhood. This example concerns the dynamical criterion, not existence of an actual fence geometry realizing the germ.

**Independent internal audit.** A separate referee reconstructed the distortion and alternating-difference argument, verified the compact-uniform tail, and checked the inverse and invariant-interval claims against 4186. No external peer review.
