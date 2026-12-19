# Near-round rigidity of every exact rational finite-order fence successor

**Theorem.** Fix relatively prime integers \(p,q\) with \(0<p/q<1/2\), and set \(\bar u=2\pi p/q\). On a smooth strictly convex wall with positive continuous radius, let a proper fixed-length chord-law successor satisfy \(f^q(\theta)=\theta+2\pi p\) on its normal-angle lift. There exists \(\delta_{p,q}>0\) such that if \(\|f-\mathrm{id}-\bar u\|_\infty<\delta_{p,q}\), then the wall is a disk. This conclusion also follows from sufficiently small relative radius oscillation \(R_{\max}/R_{\min}-1\), depending on \(p,q\). No parity or symmetry assumption is needed. Merely having rational rotation number and isolated periodic orbits does not suffice. The theorem does not rule out exact-order walls far from round or irrational nonround branches.

## Conjugacy and finite cycle system

Write \(X(f)-X=A(u,L)(n(f)-n)\) for the chord law, \(u=f-\theta\), and use the differentiated coefficients \(A,C,D\) of the [global branch theorem](../finitely-many-global-fence-successors-3986/theorem.md) and [scalar matching formulation](../central-fence-two-scalar-matching-3995/theorem.md). Here \(A=C+D\), \(D>0\), and \(A_u=-D\cot(u/2)\). A continuous proper successor is \(C^1\) with positive derivative by 3986. The length factor cancels from each equation below; one may use \(A/L,C/L,D/L\) to make all derivative constants depend only on \(p,q\).

Define the increasing \(C^1\) degree-one lift \(H(\theta)=q^{-1}\sum_{i=0}^{q-1}(f^i(\theta)-i\bar u)\). The exact iterate assumption gives \(H(f(\theta))=H(\theta)+\bar u\). Put \(v=H^{-1}\), \(v_i(s)=v(s+i\bar u)\), \(g_i(s)=v_i(s)-s-i\bar u\), \(r_i=v_i'\), and \(u_i=v_{i+1}-v_i\). All indexed vectors are cyclic of length \(q\); \(\sum_i g_i=0\) by the definition of \(H\). With \(T\) the forward cyclic shift, \(\delta=(u_i-\bar u)_i=(T-I)g\) and \(r=\mathbf1+g'\). Thus \(r_i>0\), \(\sum_i r_i=q\), and \(\delta_i(s+\bar u)=\delta_{i+1}(s)\) holds exactly. By comparing the first differentiated contact equation at \(v_i\) with the second at \(v_{i-1}\), we get the exact system \(M(\delta)r=0\):
\[
(M(\delta)r)_i=D(u_i)r_{i+1}-D(u_{i-1})r_{i-1}
+[C(u_i)-C(u_{i-1})]r_i .
\]
Its constant term is \(M_0=D(\bar u)(T-T^{-1})\), with kernel the constants if \(q\) is odd, and the constants plus the alternating vector \(e_i=(-1)^i\) if \(q\) is even. Let \(Q\) denote the orthogonal projection onto the other cyclic modes; \(M_0\) is invertible there.

## Compactness, including the even alternating mode

Suppose nonconstant advances converged uniformly to the constant one, and on each branch let \(\epsilon=\max_{s,i}|\delta_i(s)|>0\), tending to zero. Below all bounds are uniform in \(s\), with fixed \(p,q\). Let \(M_1(\delta)\) denote the linear term in the Taylor expansion of \(M(\delta)-M_0\); the remainder is \(O(\epsilon^2)\). The normalization makes \(r\) bounded, so \(w=Qr=O(\epsilon)\) by projecting the exact equation onto \(Q\) and inverting \(M_0\).

For even \(q\), write \(r=\mathbf1+\eta e+w\) with \(\eta\) bounded by positivity. The directly differentiated coefficients give
\[
M_1(\delta)\mathbf1=A_u(\bar u)(I-T^{-1})\delta,
\qquad
(M_1(\delta)e)_i=(C_u-D_u)(\bar u)(\delta_i-\delta_{i-1})e_i .
\]
The mean alternating projection of the second expression is zero by telescoping, whereas that of the first is \(2A_u(\bar u)\) times the alternating coefficient of \(\delta\). Projecting the exact equation onto \(e\), and using \(w=O(\epsilon)\) and \(A_u(\bar u)\ne0\), shows \(\delta_{\rm alt}=O(\epsilon^2)\), where \(\delta_{\rm alt}=q^{-1}\langle\delta,e\rangle\). Since \(\delta=(T-I)g\), the alternating coefficient \(g_{\rm alt}=-\delta_{\rm alt}/2=O(\epsilon^2)\), with \(g_{\rm alt}'=\eta\). For odd \(q\) there is no alternating mode and take \(\eta=0\).

Put \(t=Q\delta/\epsilon\). This differs from \(\delta/\epsilon\) by \(O(\epsilon)\) at even orders (and is equal to it at odd orders); its supremum norm tends to one. Project the equation to \(Q\) one order more accurately and use \(Q\delta'=(T-I)w\):
\[
t'=B t+\eta Kt+O(\epsilon),\qquad
B=\cot(\bar u/2)(T-I)(T+I)^{-1}\big|_{\operatorname{ran}Q},
\]
where \(K\) is a fixed matrix on \(\operatorname{ran}Q\) arising from \(-(T-I)(M_0|_Q)^{-1}Q M_1(t)e\) at even orders. In the first linear term the factor \(I-T^{-1}\) cancels from \(T-T^{-1}=(I-T^{-1})(T+I)\) on \(Q\). The bound on \(\eta\) shows \(t\) are uniformly Lipschitz. Crucially the alternating forcing vanishes in the integrated limit: on any subinterval of \([0,2\pi]\),
\(\int \eta Kt=[g_{\rm alt}Kt]-\int g_{\rm alt}Kt'=O(\epsilon^2)\)
by the uniform Lipschitz bound. Thus Arzelà–Ascoli and the integrated equation give a nonzero \(2\pi\)-periodic limit \(t_*\) of supremum norm one, taking values in \(Q\), with \(t_*'=Bt_*\). Its exact shift identity \(t_{*,i}(s+\bar u)=t_{*,i+1}(s)\) follows since \(Q\) commutes with \(T\).

## Two compatibility conditions eliminate all modes

At angular Fourier mode \(n\), the shift identity gives \(T\widehat t_*(n)=e^{in\bar u}\widehat t_*(n)\). Modes where this eigenvalue is \(1\) or \(-1\) vanish by the projection \(Q\). At any other nonzero mode the ODE gives \(n\tan(\bar u/2)=\tan(n\bar u/2)\). For \(|n|\ge2\) this is impossible by [Van Cyr's rational-angle theorem](https://arxiv.org/abs/1103.5072); the sign symmetry covers negative \(n\). The remaining \(n=\pm1\) are excluded by closing the actual wall polygon, not merely the transport system. Indeed the full chord law telescopes:
\[
\sum_i A(u_i,L)\bigl[n(v_{i+1})-n(v_i)\bigr]=0 .
\]
Divide by \(L\), subtract the telescoping constant \(a(\bar u)=A(\bar u,L)/L\), and divide by \(\epsilon\). We have \(g=O(\epsilon)\) because \(T-I\) is invertible on the mean-zero vectors, and \(\delta/\epsilon\to t_*\). Hence (identifying plane vectors with complex numbers) the limiting polygon condition is
\[
a'(\bar u)(e^{i\bar u}-1)e^{is}\sum_i t_{*,i}(s)e^{ii\bar u}=0 .
\]
In the final sum the angular Fourier coefficient at \(-1\) is \(q\widehat t_{*,0}(-1)\) by the shift identity, and therefore zero. Reality kills \(+1\) as well. This contradicts the limit's unit supremum norm. Finally a constant advance gives \(R=A\) constant by the differentiated contact identity.

**Relative-radius criterion.** The midpoint-tangent chord component is both \(2A(u,L)\sin(u/2)\) and \(\int_{-u/2}^{u/2}R(\theta+u/2+x)\cos x\,dx\). Dividing gives \(R_{\min}\le A(u,L)\le R_{\max}\). Each closed \(q\)-cycle has average advance \(\bar u\), so by monotonicity of \(a=A/L\), \(L a(\bar u)\) belongs to the same radius interval. Therefore \(a(u)/a(\bar u)\) lies in \([R_{\min}/R_{\max},R_{\max}/R_{\min}]\), which bounds the advance uniformly near \(\bar u\) as the ratio tends to one. No numerical neighborhood size is asserted. This is a local actual-compatibility exclusion for every exact rational order and every winding; no priority claim.


The new compatibility argument treats every exact rational order, including the alternating mode at even order. It uses [Van Cyr's rational angle theorem](https://arxiv.org/abs/1103.5072) only after reconstructing the necessary Fourier equation from the chord law; the theorem is not being invoked as an existing rigidity result for variable advances. A separate cold audit independently reconstructed the even projection and the limiting polygon identity. This is not a conclusion about branches of merely rational rotation number or about the general intermediate-share fence conjecture.
