# Final audit of the analytic model, successive quotients and Schatten lower bound

28 December 2026. I checked the assembled sources `paper.tex`, `model.tex`, `quotients.tex`, `middle.tex`, `oscillation.tex` and the subsequently added `distance.tex`, including their uses of `scales.tex`, `shells.tex` and `cauchy.tex`. The proofs in these files pass. I checked the weighted inversion actually used in `middle.tex`, independently of the later distance formula. **One historical reference is especially close and worth adding.** Aleksandrov's 2013 paper treats exactly the family of individual squared resolvents which appear as the derivatives in the model. Its uniform sufficient hypothesis fails at the accumulation point in this construction. Details are below.

## The model

For \(f(z)=F(1-z)\) the actual atomic weights are \(-d_j t_j^2\) at \(1+t_j\). For \(f(z)=F(-iz)\) they are \(i d_jt_j^2\) at \(-it_j\), under the kernel convention \((\xi-z)^{-1}\). The measure of absolute values costs \(\sum |d_j|\) with equality for that particular representation by evaluation at the base point. The lower bound in the theorem concerns every representation, including the affine part. The pole proof of the variation lemma gives cost at most \(9M\) since \(|d|+t\le3|d+\gamma t|\) and \(|\gamma|\le1\). This also works for the closed upper half-plane. On the circle, applying the square estimate to the interior **denominator reciprocal** is necessary for the difference factorization. The updated `cauchy.tex` expressly includes it, so the estimate with common constant \(M\) follows.

The normal samples start at \(v_0=0.01\), in the allowed segment. Their consecutive differences have convolution kernel \(b\) as displayed. At \(R=10^4\), \(b(0)=99/101\) and the absolute row and column defects are at most \(4/101\), giving inverse bound \(101/97\). Compression to indices starting at one only reduces the off-diagonal sum. If a bounded \(d\) has jumps in \(\ell^1\), invert in \(\ell^1\) first and compare by uniqueness in \(\ell^\infty\). This justifies the assertion with infinite values allowed.

For \(z\ne0\), \(|t+z|^2\ge t^2+|z|^2\) gives total variation at most \(\pi/2\). The order exchange in the substitution formula is valid even before proving boundedness of \(S_n\). At fixed nonzero arguments the two rows of coefficients have exponentially decaying tails and \(|S_n|\le n\|d\|_\infty\). For a finite test containing repeated row and column labels, sampling the two lists independently and using phases gives the product of the two absolute row-sum costs. No distinction between scalar Schur norm and the needed operator estimate arises. Spectral rounding in the defining norm inequality is enough for general bounded normal operators. Points at zero are approached from points of the set away from zero. Thus the upper bound has constant at most \(\pi^2/4\).

For the reverse bound, all nonzero sampled points admit the actual complex derivative since each lies away from the accumulation of poles. One may approximate coincident lists by disjoint lists. The two pieces of the step estimate are \(|1-p_j(u_i)|\le |u_i|/t_j\) for \(j\le i\) and \(|p_j(u_i)|\le t_j/|u_i|\) otherwise. Therefore
\[
 \sum_n |T_{in}-\delta_{in}|\le
        \eta=\frac{8}{\sqrt R(1-R^{-1})}<0.081 .
\]
The same bound times \(\|d\|_\infty\) controls the diagonal discrepancy since \(|p_j|\le1\). Thus the minimum-index matrix has bounded entries before applying the inverse. The reverse Schur estimate has constant at most \((1-\eta)^{-2}\).

With the symmetric parity matrix as input, the paired multiplier test is exactly
\[
 \frac2m\sum_{i=1}^m(-1)^iD_i
       \sum_{\substack{1\le r\le m-i\\r\text{ odd}}}\frac1r.
\]
The odd harmonic weight doubled differs from \(\log(1+m-i)\) by a bounded term. The sum of the remaining absolute errors is bounded by \(m+m\log m-\log(m!)\le2m\). This argument includes complex slopes. Nonconvergence gives two different cluster points by boundedness, and alternating subsequences of even length contradict the test after choosing neighborhoods of radius less than one quarter of the separation. Abel summation on the derivative is uniform since \(\sum|p_j^2-p_{j+1}^2|\le\pi\), including zero where every term vanishes. The boundary derivative follows by uniform convergence of the derivatives of the rational partial sums and integration on line segments. The alternating monotone estimate is correct, including the sign \(S_i-S=(-1)^ic_i\), \(c_i+c_{i+1}=a_{i+1}\), and the separate first term.

## The three successive quotients

The triangle of subspaces and closures is correct. For the represented inclusion the factor between the two interior resolvents is \(B^*-A^*\). Cauchy–Schwarz over all poles jointly costs only \(M\), plus the affine cost. Finite Fourier approximations in the first part use uniform total variations bounded by \((1+1/n)^{n+1}\) for positive frequencies and \((1-1/(2n))^{1-n}\) for the negative ones. These are bounded, and the cost of each inverse square is at most \(4n^2\) times that variation. Smoothness gives summability. The exterior Cauchy formula indeed needs the reversed orientation for negative powers. In the dyadic block construction, \(2^k\) increments of size \(v_k/(k+1)\) give exactly the normalizing factor in \(QJ\). The initial endpoint \(T_0\) is defined, and the one block using it has no effect in the quotient.

For the analytic quotient the sampled slopes are divided by \(1-z_i\). A representing pole contributes \(-1/((\xi-1)(\xi-z_i))\) with that sign. Both error constants 2 in the two off-shell estimates follow immediately by the reverse triangle inequality. The central shells are disjoint since \(\delta_{i+1}/\delta_i\le4/R<1/4\). Thus the sequence is a sum of a bounded-variation sequence and an \(\ell^2\) sequence. No total variation claim is required for the original unaveraged samples. The alternating sums on even blocks are bounded by variation and by \(\sqrt m\|\cdot\|_2\) respectively.

The geometric offset comparison for the slope matrix uses
\[
 \frac{u_iQ_i-u_jQ_j}{u_i-u_j}-Q_i
       =\frac{u_j}{u_i-u_j}(Q_i-Q_j),\quad i<j.
\]
This costs at most \(4\cdot 2^{i-j}\|g\|_X\) on each fixed offset. The overall affine phase does not change the Schur norm. This applies to the radial restriction of an operator Lipschitz function on the disk as well.

For the weighted inverse in `middle.tex` put \(w_i=1+\log i\). The coefficient of \(|e_j|\) in the weighted error is at most \((1+|i-j|)+(1+|i-j+1|)\), using \(w_i/w_n\le1+|i-n|\). For \(j=i-r\) or \(i+1+r\), this equals \(2r+3\). It follows that the asserted upper bound on the row error is
\[
 \frac4{\sqrt R}\frac{3-R^{-1}}{(1-R^{-1})^2}
 =0.12002000280036\ldots <1/4 .
\]
Finite sequences map to sequences vanishing after weighting because each column decays exponentially at infinity. The invariant closed subspace is therefore preserved by the Neumann inverse too. The prescribed sequence belongs to the weighted space since \((1+\log i)/(1+\log m)\le1+\log2\) on one block. Summation by parts gives the exact, unaveraged identity \(Q_i(Jc)=q_i\) and hence \(LJ=I\). Truncating the sequence of partial sums gives represented rational data, with convergence by the weighted estimate for inputs in \(c_0\).

For the remaining quotient, write \(D=\lceil\sqrt{1+\log N}\rceil\). One has \(me\asymp N/D^2\asymp N/(1+\log N)\), \(e\log m\asymp\sqrt{\log N}\to\infty\). Cauchy–Schwarz on the Poisson lemma gives precisely the necessary bound on the total variation through \(2N\). Adjacent pairs of peaks use disjoint index intervals. The profile increments are bounded by \(2\|c\|_\infty/D^2\), and the partial sums tend to zero uniformly over all later blocks. For a disk depth \(s_j\), the imaginary Cayley height is \(s_j/(2-s_j)\), strictly between \(s_{j+1}\) and \(s_j\) at large indices. The leading factor \(1/(2-s_j)=1/2+O(s_j)\) accounts for the factor two in \(W\). The resulting error in \((WV c)_k\) is \(O(\|c\|_\infty/\sqrt{1+\log N})\). This proves the claimed middle quotient with \(C^1\) harmonic representatives. All maps used here are complex-linear by the complex-linear extension of the real shell formulas.

## The added distance formula

The estimate \(\tau(S)/2\le\operatorname{dist}(S,\mathcal S_0)\le\tau(S)\) is valid because replacing the tail by its limiting value changes only the quadrant with both indices on the tail. The line shift argument is valid for negative offsets as well as positive ones. Negative shifts amount to zero padding at the top and left. The sum over all Toeplitz coefficients of \(T-I\) is bounded by \(\eta\) above. One may take the increasing limit of the absolute row sums on the half-line.

For the circle the line-to-circle perturbation estimate uses \(|1-e^{iv}+iv|\le v^2/2\) and \(|t+u|\ge\sqrt{t^2+v^2}/2\), so even the stated more generous bound holds. The absolute row error is at most \(8v_i/(\sqrt R(1-R^{-1}))\). Passing from \(\ell^1\) to the minimum-index norm costs at most two. Thus the extra norm is at most
\[
 \frac{16}{R^2(1-R^{-1})^2}
 =1.6003200480\ldots\cdot 10^{-7}.
\]
The resulting operator and inverse preserve \(\mathcal S_0\), which gives the claimed left inverse. For the lower bound with decreasing magnitudes, group consecutive pairs on \([m,2m)\) for dyadic \(m\ge2\). Monotonicity captures the full limsup because \((1+\log(2m))/(1+\log m)\to1\). Neither the full projection argument nor the earlier quotient proof needs any density of finite sequences in \(\mathcal S\).

## All Schatten lower bounds in oscillation.tex

Use the original integer peak indices in the signs of both \(M\) and \(D\). The labels in the draft are consistent. Indeed \(x_{k+1}/x_k\le 2^{-2k}\) and the error \(O(1/K)\) is negligible relative to both amplitude choices, uniformly on \([K,2K]\). For odd \(m-l>0\), the sign of \(D_{lm}\) is \((-1)^l\). Consequently the trace pairing is bounded below by an absolute multiple of
\[
 \frac{2e_K}{q}\sum_{1\le r<q,\ r\text{ odd}}\frac{q-r}{r}
 \gtrsim e_K\log q .
\]
The zero-diagonal constant matrix \(B\) has trace norm exactly \(2(q-1)/q\). The other test has norm at most \(\pi\) as half the commutator of the parity diagonal with the sawtooth compression. The two trace pairings are equal by direct summation. Taking \(Y=D\) gives the operator norm lower bound and \(Y=B\) gives the trace norm lower bound. The skew generator recovers either input exactly and has \(\|J\|\le Cq/\min x_k\), since all nonzero denominators have modulus at least \(\min x_k\) for the stated spacing. The derivative test on arbitrarily small terminal subintervals follows since \(e_K\log K\to\infty\) for the decaying amplitude.

For \(K=\lfloor\sqrt L/10\rfloor\), the smallest depth in the list is at least \(2^{-4K^2}\ge e^{-0.04L\log2}\ge s^{1/2}\) for large \(L\). The cap \(q\le e^{p_*}\) gives \(q^{1/p}\le e\) for \(p\ge2\) and \(q^{1/p'}\le e\) otherwise. These are exactly the losses in passing from the two endpoint tests to \(S_p\), including \(p=1,\infty\). For unbounded target factor one has \(\log q\asymp\min(p_*,1+\log N,1+\log L)\) despite the floor functions. Bounded target factors are covered by the scalar argument using the same profile after normalization.

For finite \(N\), \(a=\lfloor N/q\rfloor\ge N/(2q)\) and \(t=c_0h/a^{1/p}\le2c_0s q^{1/p}\). Hence \(t\|J\|\le Cc_0\sqrt{s}\,q^2\to0\) uniformly in the parameters since \(q^2\le L/100\). The integral remainder bound follows from \(\|[J,[J,Z]]\|_p\le2\|J\|\|[J,Z]\|_p\) and the second integration contributes a factor \(1/2\). Taking \(c_0\le1/(\pi e)\) and \(s_0\) sufficiently small meets the input budget and keeps at least half the linear output. The repeated blocks multiply both norms by \(a^{1/p}\). For arbitrary Hilbert spaces only \(p=\infty\) is claimed, so one finite block suffices. All conclusions agree with the normalization in the abstract theorem.

## Independent checks and limitations

I ran the manuscript's `verify.py` and reproduced all four lines in `checks.txt`. I separately checked the three Neumann bounds above by rational arithmetic. I also sampled the weighted row sums in ordinary floating point for 40 interior, line and circle samples with four additional columns, evaluating \(1-e^{iv}=2\sin^2(v/2)-i\sin v\) to avoid cancellation. The largest partial sums were about \(0.04456\), \(0.02520\) and \(0.02520\) respectively. These small finite checks supplement the infinite estimates, which are the actual proofs.

## Historical comparison and recommended reference

**Add A. B. Aleksandrov, Operator Lipschitz Functions and Model Spaces**, Zap. Nauchn. Sem. POMI **416** (2013), 5–58, [Russian original](http://ftp.pdmi.ras.ru/pub/publicat/znsl/v416/p005.pdf), English translation J. Math. Sci. **202** (2014), 485–518, [DOI 10.1007/s10958-014-2057-y](https://doi.org/10.1007/s10958-014-2057-y). I checked the relevant pages of the original directly.

* Theorem 3.2 on p. 18 is the original sufficient modified Cauchy condition. Theorem 4.3 on p. 25 states its squared-resolvent formulation for derivatives in the upper half-plane. Taking the point masses corresponding to this draft's series gives the \(\ell^1\) sufficient direction. The converse about **all** representations requires another argument.
* Theorems 4.8–4.9 on p. 29 include at exponent two the sums \(\sum \lambda_j(\operatorname{Im}a_j)^2/[i(\bar a_j-z)]^2\). With \(a_j=i t_j\) and \(\lambda_j=-i d_j\), this is exactly \((F(-iz))'\). Their sufficient uniform hypothesis is \(\sup_{x\in\mathbb R}\sum (\operatorname{Im}a_j)^2/|a_j-x|^2<\infty\). At \(x=0\) each summand here equals one, so the hypothesis fails. The model criterion uses cancellation between coefficients on this common normal ray.
* Theorem 10.1 on pp. 51–53 separates the represented derivative class from the Arazy–Barton–Friedman condition using squared resolvents whose poles move tangentially. This is a different separation. Theorem 10.2 on pp. 53–54 gives a useful antecedent for the normal variation bound when a function \(H\) already has a representation on the closed upper half-plane. Applied to \(H'\) at base point zero, it gives \(\int_{\operatorname{Im}w>0}(\operatorname{Im}w)^{1+\delta}|H''(w)|/|w|^{2+\delta}\,dA(w)<\infty\). Averaging \(|H''|\) over disks centered at \(iy\) of radius \(y/2\) and integrating in \(y\) implies \(\int_0^\infty|H''(iy)|\,dy<\infty\). Indeed the disks lie in \(|\operatorname{Re} w|\le\operatorname{Im}w\) and the integrated averaging weight is bounded by \(C/(\operatorname{Im}w)\) there. This implies variation of normal slopes by \((H(it)-H(0))/t=i\int_0^1 H'(ist)\,ds\). The direct proof here also handles boundary representations supported on both sides.

Suggested compact wording for the manuscript follows.

> Aleksandrov's Theorems 4.3 and 4.8–4.9 treat related sums of squared resolvents in the derivative class. For the present poles the unweighted uniform square-sum hypothesis fails at zero. His Theorem 10.2 gives a related integral constraint for functions represented on the closed half-plane.

Other relevant precedents are Potapov and Sukochev, [arXiv:0808.2856v1](https://arxiv.org/abs/0808.2856), Propositions 4.2–4.3, for the use of a discrete Hilbert matrix on geometric spectral lists and trace norm duality with a decaying even cusp, and Aleksandrov and Peller, [Analytic Schur multipliers](https://arxiv.org/abs/2506.15173), for general analytic factorizations. Neither paper gives the analytic model or the harmonic quotients here.

I screened OpenAlex records referring to the 2013/2014 paper and the analytic continuation paper, and searched combinations of analytic and operator Lipschitz functions with poles, lacunarity, Blaschke products, geometric progressions, triangular Schur multipliers and minimum-index kernels. The Batty–Gomilko–Tomilov article [arXiv:2101.05083](https://arxiv.org/abs/2101.05083) cites the 2013 paper for a related integral representation, not for a minimum-index characterization. I found no earlier proof of the two-sided model, the distance formula or the successive complemented quotients in the material examined. Some additional search requests were rate-limited and the searches cannot establish priority globally.
