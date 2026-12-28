# Audit and strengthenings of the analytic Cauchy separation

28 December 2026. I checked the draft `Harmonic/cauchy.tex` against Aleksandrov–Peller arXiv:1611.01593v1 pp. 69–72. **The proposed proof is valid.** The two kinds of pole must be handled simultaneously on the circle, and the sublinear-growth argument on the line is needed if one uses normal quotients of the Poisson extension. Both details are present. The estimate on the Schur tails proves convergence in the norm, including convergence of the derivatives uniformly on the closed half-plane. Consequently the displayed analytic counterexample belongs to the closure of the represented functions.

There are considerably stronger statements available.

* For every bounded coefficient sequence in the model, the represented class is exactly \(\ell^1\), with equivalent norms. The commutator Lipschitz class is exactly a discrete minimum-index Schur condition, also with equivalent norms. For alternating decreasing magnitudes \(a_n\), the latter norm is equivalent to \(\sup_n (1+\log n)a_n\).
* Analytic \(C^1\) witnesses can lie at positive distance from the whole represented class, including measures supported on both sides. In fact analytic \(C^1\) representatives give a complemented \(\ell^\infty/c_0\) in the quotient by the closure on each of the circle, line, closed disk and closed upper half-plane.
* For the current three subspaces in `Harmonic/quotients.tex`, **every successive pair of their closures** has quotient containing a complemented \(\ell^\infty/c_0\). The middle separation has representatives whose Poisson extensions are \(C^1\) on the entire closed disk. The current theorem on quotients by each closure individually follows from just the last separation and does not by itself imply the two earlier ones.

## 1. The normal variation lemma and sharp represented class

Write \(t_j=R^{-j}\), \(R\ge10^4\), \(v_n=R^{-n-1/2}\), \(j\ge1\), \(n\ge0\). Take **any** \(d\in\ell^\infty\). Set
\[
 F(z)=\sum_{j\ge1} d_j z p_j(z),\qquad p_j(z)=\frac{t_j}{t_j+z},
 \qquad \Re z\ge0.
\]
Uniform convergence follows from \(|z p_j(z)|\le t_j\). Use \(f(z)=F(1-z)\) on the disk and circle and \(f(z)=F(-iz)\) on the upper half-plane and line. Put \(S_0=0, S_n=\sum_{j\le n}d_j\). The normal quotient \(q_n=F(v_n)/v_n\) satisfies
\[
 q_n-q_{n-1}=\sum_{j\ge1} b_{n-j}d_j,\quad
 a_l=(1+R^{-l-1/2})^{-1},\quad b_l=a_l-a_{l-1}.
\]
Here \(b_l\ge0,\ \sum_{l\in\mathbb Z}b_l=1,\ b_0=1-2/(1+\sqrt R)\). Thus the compressed convolution \(B=(b_{n-j})_{n,j\ge1}\) differs from the identity by at most \(4/(1+\sqrt R)<1\) in both maximum absolute row and column sums. The Neumann inverses on \(\ell^1\) and \(\ell^\infty\) agree on \(\ell^1\). Hence
\[
 \sum_{n\ge1}|q_n-q_{n-1}|\asymp\sum_{j\ge1}|d_j|
\]
with infinite values allowed. In particular, if the left side is finite, applying the inverse in \(\ell^1\) recovers the original bounded \(d\) by uniqueness in \(\ell^\infty\).

The draft variation lemma bounds the left side by \(CM\) for every representation. The same proof works directly on the closed upper half-plane where only lower poles occur. On the other hand the representation with masses \(-d_j t_j^2\) at \(1+t_j\) on the disk or \(i d_j t_j^2\) at \(-it_j\) on the half-plane costs at most \(\sum |d_j|\), with the constant adjusted. This proves the assertion even if one takes the infimum only of the measure cost \(M\) while permitting a free affine part. This statement is specific to the model. The variations annihilate affine parts.

The same calculation applies to every finite truncation. For the draft \(d_j=(-1)^j/j\), the represented costs through \(N\) are comparable to \(\log(N+1)\) whereas the commutator Lipschitz norms stay bounded and the sequence converges in that norm. One minor simplification of the sample estimate in the draft is to invert the convolution as above. The elementary bound \(4/(n\sqrt R)\) in the draft is correct as written.

## 2. Exact discrete characterization of commutator Lipschitzness

For bounded \(d\) one has on all four sets
\[
 \|f\|_{\rm CL}\asymp\|(S_{\min(m,n)})_{m,n\ge1}\|_{\mathfrak M}.
 \tag{1}
\]
The Schur norm here is the supremum on finite lists. One can also take the closed right half-plane with \(f=F\).

For the forward construction suppose that the minimum-index matrix \(K\) has finite Schur norm. In particular \(S_n\) is bounded. Write
\[
 p_j(z)=\sum_{n\ge j}\lambda_z(n),\qquad
 \lambda_z(n)=p_n(z)-p_{n+1}(z)\quad (z\ne0).
\]
The measures have variation at most \(\pi/2\), since for \(\Re z\ge0\)
\[
 \int_0^\infty\left|\frac{d}{dt}\frac{t}{t+z}\right|dt
 \le\int_0^\infty\frac{|z|}{|z|^2+t^2}\,dt=\pi/2.
\]
It follows that
\[
 (DF)(z,w)=\sum_{m,n\ge1}\lambda_z(m)K_{mn}\lambda_w(n).
 \tag{2}
\]
This is first an identity off zero, using the series for \(DF\) and absolute convergence, since for fixed nonzero \(z,w\) the tails in \(m,n\) decay geometrically. If \(K_{mn}=\langle u_m,v_n\rangle\) is a Schur factorization, integrate the two vector families separately, with conjugation on the appropriate side. The norm costs at most \((\pi/2)^2\|K\|_{\mathfrak M}\). Equivalently, any row and column substitutions with uniformly absolutely summable coefficients preserve the Schur bound up to the two row-sum costs. This latter assertion also follows by random selection of one index independently in each row and column, incorporating phases. Points at zero follow by continuity of the off-diagonal divided differences, or finite approximation of the spectra avoiding zero.

For the converse take samples \(u_i\) in the right half-plane with \(v_i/2\le |u_i|\le 2v_i\), \(i\ge1\). Use \(u_i=v_i\) on the two closed domains, \(u_i=-iv_i\) on the line and \(u_i=1-e^{iv_i}\) on the circle. Sample the divided difference of \(F\), including its diagonal values. It has Schur norm bounded by \(\|f\|_{\rm CL}\), by the usual disjoint-list test and perturbing a coincident list along the given set. No boundary derivative at zero is used. Since
\[
 |p_j(u_i)-{\bf1}_{j\le i}|
 \le 2R^{-1/2} R^{-\operatorname{dist}(j,\{i,i+1\})},
 \tag{3}
\]
the diagonal sample differs from \(S_i\) by \(O(\|d\|_\infty/\sqrt R)\). Hence \(K\) is a bounded-entry matrix. By (2) the sample matrix is \(TKT^{\mathsf T}\), \(T_{in}=\lambda_{u_i}(n)\). The absolute row-sum norm of \(T-I\) is below \(1/4\) by (3). Invert \(T\) by Neumann series in this matrix norm and use the same substitution property to recover (1). All double sums here pair bounded entries with absolutely summable rows.

A bounded minimum-index Schur matrix forces \(S_n\) to converge. Otherwise select an arbitrarily long subsequence alternating between neighborhoods of two distinct cluster points. After rotating and subtracting the midpoint of these points, its real parts have alternating signs and magnitude at least a fixed \(\delta>0\). Apply the Hilbert matrix test below on this sublist to force norm \(\gtrsim\delta\log N\). Consequently every commutator Lipschitz function in this model is \(C^1\) up to the boundary. Indeed, when \(S_n\) converges the series for the derivative \(\sum_j d_jp_j(z)^2\) is uniformly Cauchy by Abel summation, using \(\sup |p_j|\le1\) and the above uniform variation bound. This does not assert convergence in the commutator Lipschitz norm.

## 3. Explicit logarithmic characterization and distance

Let \(w_n=1+\log n\). Whenever \(S_n\to S\) and \(A=\sup_n w_n|S_n-S|<\infty\), the Schur norm in (1) is \(O(|S|+A)\). Indeed the residual on \(i\le j\) is \((S_i-S){\bf1}_{i\le j}\). The same dyadic block argument as in `shells.tex` applies. Within a group \([2^k,2^{k+1})\) the triangular cost \(O(k+1)\) cancels the residual size. Across groups \(k<l\) use the vectors \((k+1)(S_i-S)e_k\), \(\sum_{q<l}e_q/(q+1)\). Use transposition on the strict reverse triangle.

For a sequence \(D_i\) let \(K_{ij}=D_{\min(i,j)}\), and let a consecutive list have length \(m\). On this list put \(\sigma_i=(-1)^i\) and use the real symmetric matrix
\[
 H_{ij}=\frac{\sigma_i-\sigma_j}{2(j-i)}\quad(i\ne j),\qquad H_{ii}=0.
\]
It has norm at most \(\pi\). Testing \(K\circ H\) on the normalized constant vector gives
\[
 \left|\frac{2}{m}\sum_{i=1}^m\sigma_i D_i h_{m-i}\right|
 \le\pi\|K\|_{\mathfrak M},\qquad h_l=\sum_{1\le r\le l,\ r\ \rm odd}\frac1r.
 \tag{4}
\]
One can replace \(2h_{m-i}\) by \(\log m\) with error \(O(\sup|D_i|)\), since the sum of the absolute weight errors is \(O(m)\).

For \(d_j=(-1)^j a_j\) with \(a_j\ge0\) nonincreasing, one now has
\[
 \|f\|_{\rm CL}\asymp \sup_{n\ge1} w_n a_n.
 \tag{5}
\]
If the left side is finite then \(S_n\) converges, so \(a_n\to0\). By alternation \(D_i=S_i-S=(-1)^i c_i\) with \(c_i\ge0\) and \(c_i+c_{i+1}=a_{i+1}\). In (4), \(\sum_{i\le m} c_i\ge \lfloor m/2\rfloor a_m\), proving necessity. Sufficiency follows from the preceding upper bound and \(c_i\le a_{i+1}\). This also proves that rational truncations converge in \(\rm CL\) whenever \(w_n a_n\to0\): the tail starting at index \(N\) has limiting sum at most \(a_N\), with residual bounded by \(a_N\) on \(i<N\) and by \(a_{i+1}\) later. The converse follows by applying the lower test to consecutive blocks.

## 4. Complemented separation already by analytic representatives

Here use **boundary samples** to work on the full boundary norm, allowing cancellation between arbitrary interior and exterior representing poles. This is helpful for the stronger quotient claim. For the quotient solely within the analytic subspace one can just use normal samples and the variation lemma.

Let \(E=\mathbb T\) or \(\mathbb R\). Fix a nonnegative smooth \(\varphi\) supported strictly inside \((1,2)\) with integral one. Write
\[
 \gamma(r)=\frac{1+ir/2}{1-ir/2},\quad u(r)=1-\gamma(r)
 \quad\text{on the circle},\qquad
 \gamma(r)=r,\quad u(r)=-ir\quad\text{on the line}.
\]
For \(i\ge1\) define the averaged quotient
\[
 Q_i(g)=\int\varphi(s)\frac{g(\gamma(v_i s))-g(\gamma(0))}{u(v_i s)}\,ds .
\]
It depends boundedly on \(g\) in \(\rm CL\), annihilating constants. For \(I_k=[2^k,2^{k+1})\cap\mathbb N\), \(m=2^k\), \(k\ge1\), put
\[
 (Lg)_k=\frac{1+\log m}{m}\sum_{i\in I_k}(-1)^i Q_i(g).
 \tag{6}
\]
Then \(L:\mathrm{CL}(E)\to\ell^\infty\) is bounded. Indeed for fixed \(s\), write \(Q_i(s)\) for the unaveraged quotient, \(u_i=u(v_i s)\). On the list the divided difference
\[
 \frac{u_i Q_i(s)-u_j Q_j(s)}{u_i-u_j}
     =Q_i(s)+O(R^{i-j}\|g\|_{\rm CL}),\qquad i<j,
\]
has off-diagonal Schur cost at most \(2\|g\|_{\rm CL}\) since \(u\) is an affine isometry of the boundary coordinates. Apply (4), noting the geometrically decaying error costs a bounded amount, replace the odd harmonic weights by \(\log m\) and integrate. This gives (6).

For every represented \(g\), the sequence \(Q_i(g)\) has finite total variation. To verify this directly, let \(\xi\) be a pole off \(E\). On the line its contribution to the quotient is
\[
 i\xi^{-2}\int\varphi(s)(1-v_i s/\xi)^{-1}\,ds.
\]
On the circle it is
\[
 -(\xi-1)^{-2}\int\varphi(s)\frac{1-iv_i s/2}{1-\beta v_i s}\,ds,
 \qquad \beta=\frac{i(\xi+1)}{2(\xi-1)}.
\]
These identities hold for the modified transform since the constant cancels. At each \(i\) Fubini follows by Cauchy–Schwarz from the two reciprocal square integrals in (3.8.1). For a fixed smooth compactly supported \(\chi\) in \((1,2)\), the sequence \(A_i=\int\chi(s)/(1-\beta v_i s)\,ds\) has uniformly bounded supremum and total variation whenever the denominators have no poles on the integration interval. In fact for \(|\beta v_i|\le1/4\) it equals \(\int\chi+O(|\beta v_i|)\), while for \(|\beta v_i|\ge2\) it is \(O(|\beta v_i|^{-1})\). At most one intermediate index occurs. Its bound follows from uniform boundedness of the Cauchy transform of \(\chi\), proved by subtracting \(\chi(x)\) on \([x-1,x+1]\) at the real part \(x\) of the pole, integrating the constant term symmetrically and bounding the rest by \(\|\chi'\|_\infty\). Use this estimate for \(\chi=\varphi\) and \(s\varphi(s)\). The scalar factor \(v_i\) in the numerator is itself bounded with bounded variation. This proves the polewise bound \(C|\xi-\gamma(0)|^{-2}\) on variation. Integrate in \(|\mu|\). An affine part contributes a constant sequence. Thus \(Lg\in c_0\), by pairing adjacent signs in the even blocks. Continuity gives the same conclusion for the whole closure of the represented class.

To construct a right inverse, for a sequence \(S\) with \(S_0=0\) put \(d_j=S_j-S_{j-1}\) and form the analytic function above. Then
\[
 Q_i(f)=\sum_{n\ge1}T_{in}S_n,\qquad
 T_{in}=\int\varphi(s)\big(p_n(u_i)-p_{n+1}(u_i)\big)ds.
\]
The estimates (3) apply uniformly for \(1<s<2\). In particular
\[
 |T_{ii}-1|\le 4/\sqrt R,\qquad
 |T_{in}|\le (3/\sqrt R)R^{1-|i-n|}\quad(i\ne n).
\]
As \(w_i/w_n\le1+|i-n|\), the operator \(T-I\) has norm below \(1/4\) on the space \(\|S\|_w=\sup w_n|S_n|\). It preserves the subspace where \(w_nS_n\to0\), by finite sequence approximation and the exponential columns. The inverse of \(T\) also preserves that subspace.

Given \(c\in\ell^\infty\), prescribe \(q_1=0\) and \(q_i=(-1)^i c_k/(1+\log m)\) for \(i\in I_k\). Use \(S=T^{-1}q\) and the analytic model to define \(Jc=f\). Then \(J\) is bounded by Sections 2 and 3, \(LJ=I\) exactly, and all representatives are analytic \(C^1\) up to the boundary since \(S_n\to0\). If \(c\in c_0\), then \(w_n S_n\to0\) so approximating \(S\) by sequences of finite support shows \(Jc\) is in the closure of represented functions. This proves the complemented quotient assertion for the full spaces on the circle and line. For the disk and upper half-plane simply compose \(L\) with restriction to the boundary and use the same analytic \(J\). The same argument works in the analytic subspace of each boundary space.

There is also a simple explicit witness with no inversion. Set \(S_n=(-1)^n/(1+\log n)\) for \(n\ge1\). Then \(\|TS-S\|_w<1/4\), so \(\liminf |(Lf)_k|\ge 3/4\). It follows that \(f\) lies at positive distance from every represented function. Its coefficients for \(j\ge2\) are \((-1)^j(w_j^{-1}+w_{j-1}^{-1})\).

A real-valued witness on the boundary can be taken as \(\operatorname{Im}f\) for this last choice. Indeed \(F(u_i)/u_i=S_i+O_i\) with \(w_i|O_i|<1/4\) pointwise by the same bound before averaging. Since \(u_i/|u_i|=-i+O(v_i)\), the quotient for \(\operatorname{Im}f\) differs from \(iS_i\) by at most \((1/4+O(v_i))/w_i\). This boundary function belongs to \(\rm CL\) by the equality with \(\rm OL\) on the circle or line. Taking imaginary parts of the analytic representatives is not claimed to preserve analyticity.

## 5. Successive separation of all three closures in the draft

Use the present notation of `Harmonic/quotients.tex`. Let \(Y_1,Y_2,Y_3\) be the closures of the represented, harmonic operator Lipschitz and harmonic scalar Lipschitz classes in \(X=\mathrm{OL}(\mathbb T)\) modulo constants. Then every successive quotient
\[
             Y_2/Y_1,\qquad Y_3/Y_2,\qquad X/Y_3
\]
contains a complemented copy of \(\ell^\infty/c_0\). Section 4 proves the first since its \(J\) has range in \(Y_2\), and the draft already proves the last. Here is the middle argument, using only estimates already in `scales.tex` and `shells.tex`.

Write \(a_j(f)=(Pf(1-s_j)-f(1))/s_j\), \(s_j=2^{-j}\). The Poisson lemma and Cauchy–Schwarz give
\[
 \sum_{j=1}^{2N}|a_j-a_{j-1}|
       \lesssim \frac{N}{1+\log N}\|f\|_X.
 \tag{7}
\]
For dyadic \(N=2^k\) large, let \(D=\lceil\sqrt{1+\log N}\rceil\), \(e=D^{-1}\). Choose an even number \(m\asymp N/D\) of equally spaced peak indices \(n_l\) of spacing \(D\) inside \([5N/4,7N/4]\). Put
\[
       (Wf)_k=\frac{2}{c_\psi m e}
               \sum_{l=1}^m(-1)^l a_{n_l}(f).
\]
This map is bounded \(X\to\ell^\infty\) by (7) and pairing adjacent peaks since \(me\asymp N/(1+\log N)\).

If \(Pf\) is operator Lipschitz on the disk, restriction to the radius gives Schur control of its divided differences. The sampled slopes \(a_{n_l}\) are bounded by \(\|Pf\|_{\rm OL}\), and each entry for \(l<j\) differs from \(a_{n_l}\) by \(O(2^{-D(j-l)}\|Pf\|_{\rm OL})\) up to an overall sign. Apply (4) on the peak list and flatten its weights. The alternating average is \(O(\|Pf\|_{\rm OL}/\log m)\), so \((Wf)_k\to0\) because \(e\log m\to\infty\). By continuity \(W(Y_2)\subseteq c_0\).

For \(c\in\ell^\infty\), construct the shells of the draft with partial sums \(S_N=S_{2N}=0\) and \(S_{n_l}=(-1)^l e c_k\), interpolating linearly at the integer indices. Set early unused values to zero. The shell coefficients are bounded by \(2e\|c\|_\infty/D\lesssim\|c\|_\infty/(1+\log N)\). This gives a bounded linear map \(V:\ell^\infty\to X\). Since \(S_n\to0\), every Poisson extension is \(C^1\) on the whole closed disk. Finite sequences give smooth boundary functions, so \(V(c_0)\subset Y_1\). For the indicated depth \(s_j\), the Cayley variable is \(i s_j/(2-s_j)\), whose magnitude belongs to \((s_{j+1},s_j]\). The shell estimate therefore yields
\[
       a_{n_l}(Vc)=\tfrac12 c_\psi (-1)^l e c_k
                      +O(\|c\|_\infty/(1+\log N)).
\]
Consequently \(WV c-c\in c_0\). The induced maps on \(Y_3/Y_2\) and \(\ell^\infty/c_0\) have composite the identity, proving the middle separation.

In fact the very same proof works with any spacing \(1\ll D\ll1+\log N\), setting \(e=D/(1+\log N)\). The square root gives a simple concrete profile.

## 6. Complete distance formula and a complementary projection

There is a more general form of Section 4 which gives a sharp classification of the entire analytic model **including distance to the closure**. It can replace the weighted inversion argument there.

Let \(\mathcal S\) be the Banach space of sequences with norm \(\|S\|_{\mathcal S}=\|(S_{\min(i,j)})_{i,j\ge1}\|_{\mathfrak M}\), and let \(\mathcal S_0\) be the closure of eventually constant sequences. Completeness follows from entrywise convergence and the finite tests. As proved in Section 2, all members of \(\mathcal S\) converge. Write \(S_*\) for the limit. Put
\[
 \tau(S)=\lim_{N\to\infty}
 \left\|\big(S_{\min(i,j)}-S_*\big)_{i,j\ge N}\right\|_{\mathfrak M}.
\]
The norms decrease with \(N\), and
\[
 \operatorname{dist}_{\mathcal S}(S,\mathcal S_0)
 \le\tau(S)\le2\operatorname{dist}_{\mathcal S}(S,\mathcal S_0).
\]
For the first inequality replace all \(S_n\) from \(N\) onwards by \(S_*\). For the second use that \(\tau\) vanishes on eventually constant sequences and \(|S_*|\le\|S\|_{\mathcal S}\).

Let \(A:\mathcal S\to\mathrm{CL}(E)\) be the original model with \(d_j=S_j-S_{j-1}\). This includes the two closed domains with the same linear changes of variable as above. The map \(Q\) of averaged boundary samples from Section 4 actually takes \(\mathrm{CL}(E)\) boundedly into \(\mathcal S\). To see this use the displayed approximation to the off-diagonal divided difference there. Its error is a Schur multiplier of bounded norm by summing \(O(R^{-|i-j|})\) over all nonzero offsets. The diagonal costs \(\sup|Q_i(s)|\). Integrate. For the two closed domains first restrict to the boundary. The variation argument shows \(Q\) sends every represented function into \(\mathcal S_0\), since a sequence of bounded variation is an absolutely convergent sum of step sequences, each with Schur norm one.

For the line \(QA=T\) with \(T\) the averaged matrix from Section 4. Its entries \(T_{in}\) depend only on \(n-i\), by geometric scaling. Every shift \(S_i\mapsto S_{i+k}\), with zero for indices below one, has norm at most one on \(\mathcal S\) by restricting or padding the minimum-index matrix. Shifts preserve \(\mathcal S_0\). Thus the estimates for \(T_{in}\) in Section 4 imply \(\|T-I\|_{\mathcal S\to\mathcal S}<1/4\). Both \(T\) and its inverse preserve \(\mathcal S_0\).

For the circle the analogous matrix differs from the line matrix by an operator taking bounded sequences into \(\ell^1\subset\mathcal S_0\) with tiny norm. Indeed \(u=-iv_i s/(1-iv_i s/2)\) and \(u^0=-iv_i s\) differ by at most \(2v_i^2\), giving
\[
 |p_j(u)-p_j(u^0)|\le
   \frac{4 t_j v_i^2}{t_j^2+v_i^2}
 \le 4v_i\min(t_j/v_i,v_i/t_j).
\]
The absolute sum over \(j\) is at most \(8v_i/(\sqrt R(1-R^{-1}))\). For the \(\lambda\)-differences double this. Finally \(\|a\|_{\mathcal S}\le2\|a\|_1\) by the step decomposition. Thus the perturbation on \(\mathcal S\) has norm at most \(32\sum_{i\ge1}v_i/(\sqrt R(1-R^{-1}))<1/10\). The inverse again exists and preserves \(\mathcal S_0\).

Consequently \(P=(QA)^{-1}Q\) is a bounded left inverse of \(A\), taking the represented closure into \(\mathcal S_0\). In the other direction \(A\mathcal S_0\) lies in that closure by rational approximation. Hence in all four cases
\[
 \boxed{\displaystyle
 \operatorname{dist}_{\rm CL}(AS,\overline{\widehat{\mathcal M}_\infty})
      \asymp \tau(S).}
\]
In particular \(\mathcal S/\mathcal S_0\) itself occurs complementedly in the quotient, represented by analytic \(C^1\) functions. Inside it one gets a complemented \(\ell^\infty/c_0\) by prescribing \(S_i=(-1)^i c_k/(1+\log m)\) on the dyadic blocks in Section 4, with the left inverse (6) using the sequence itself in place of \(Q_i(g)\). The left inverse is bounded by (4) and vanishes eventually on eventually constant sequences. This avoids any sequence inversion in the choice of the analytic representatives.

For alternating decreasing coefficients as in (5) the distance simplifies to
\[
 \operatorname{dist}_{\rm CL}(f,\overline{\widehat{\mathcal M}_\infty})
      \asymp \limsup_n (1+\log n)a_n .
\]
The upper bound follows by truncating as in Section 3. For the lower bound apply (4) on \([m,2m)\), \(m\) even, to \(D_i=S_i-S_*\), using the odd harmonic weights on the first half of this block and \(c_i+c_{i+1}=a_{i+1}\). This gives \(\gtrsim (1+\log m)a_{2m}\) for the norm of that block. Dyadic \(m\) captures the limsup by monotonicity. The concrete witnesses \(d_j=(-1)^j/j\) and \(d_j=(-1)^j/(1+\log j)\) therefore exhibit the two distinct forms of failure, respectively outside the represented class but in its closure, and outside its closure.

## 7. Shortest boundary proof for publication

The averaging in Sections 4 and 6 can be removed completely if the goal is the quotient or distance statement. I recommend this version. Replace \(Q_i(g)\) by the single sample \((g(\gamma(v_i))-g(\gamma(0)))/u(v_i)\). All the same operator estimates, matrix inversions and left inverses apply verbatim by fixing \(s=1\). One only needs that \(Q\) maps the represented class into \(\mathcal S_0\). For these single samples use the following argument in place of the polewise variation bound.

Write \(p=\gamma(0), z_i=\gamma(v_i)\). Since \(u(v_i)\) differs from \(z_i-p\) by a fixed unimodular factor, it suffices to study
\[
 \int\frac{d\mu(\xi)}{(\xi-z_i)(\xi-p)}.
\]
The main part \(\int_{a\ge4v_i}(\xi-p)^{-2}d\mu(\xi)\), with \(a=|\xi-p|\), has bounded variation by nestedness. On \(a\ge4v_i\) the residual integrand is bounded by \(Cv_i/a^3\). On \(a\le v_i/4\) the original integrand is bounded by \(C/(v_i a)\). For each pole the sum over those two ranges in \(i\) is at most \(C/a^2\) by geometric spacing, so these two error sequences lie in \(\ell^1\). On the intermediate annulus \(E_i=\{v_i/4<a<4v_i\}\), Cauchy–Schwarz gives
\[
 \left|\int_{E_i}\frac{d\mu(\xi)}{(\xi-z_i)(\xi-p)}\right|^2
     \le M\int_{E_i}\frac{d|\mu|(\xi)}{|\xi-p|^2}.
\]
The annuli are disjoint, so this last sequence belongs to \(\ell^2\). Finally \(\ell^2\subset\mathcal S_0\) since the minimum-index matrix of an \(\ell^2\) sequence has Schur norm at most twice its \(\ell^2\) norm by the two-triangle factorization already in `cauchy.tex`. The affine contribution is constant. This proves \(Q(\widehat{\mathcal M}_\infty)\subset\mathcal S_0\) on all four sets, directly handling poles on both sides without any smooth averaging. No finite-variation assertion is needed for unaveraged tangential samples.

For this proof one can use \(\gamma(r)=e^{ir}\) on the circle if desired. The estimate \(|u-u^0|\le 2v_i^2\) is still valid. The normal variation lemma remains useful for the exact \(\ell^1\) characterization of Section 1.
