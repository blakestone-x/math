# Exact semiclassical minimum-modulus limits at discontinuous potential interfaces

January 2, 2027. Mathematical manuscript.

## Abstract

Krejčiřík's 2015 AIM question asks how semiclassical pseudomode constructions extend from smooth to discontinuous complex potentials. We determine the exact fixed-spectral-parameter semiclassical minimum-modulus limit for bounded regulated potentials on the line with limits at infinity, and in arbitrary dimension for bounded complex potentials continuous on the two sides of finitely many disjoint compact smooth interfaces. The limiting quantity is the minimum of the local constant-model and frozen flat-interface minimum moduli, not merely the distance from the pointwise symbol range. This yields an exact extended resolvent-norm limit, locally uniform at the minimum-modulus level. Outside the union of the essential value rays, the limit is strictly positive; on that union there are vanishing-residual quasimodes. At a frozen step, a four-by-four quartic transmission determinant computes the smallest singular modulus, with at most one eigenvalue strictly below the constant-model threshold. Under uniformly Hölder one-sided data the convergence has an explicit power rate. As a corollary, at high real energies in a fixed gap of the essential imaginary values, the limiting norm grows linearly precisely when an interface straddles that gap, with its exact coefficient obtained by maximizing the known single-step coefficient over interfaces. We credit Henry–Krejčiřík and Nguyen Duc for the single-step spectral and high-energy resolvent results; the new scope is the frozen-interface semiclassical limit, arbitrary allowed interfaces, and quantitative localization, not exponential Dencker–Sjöstrand–Zworski pseudomode theory.

## 1. Setting and main theorems

Let
\[
 P_h=-h^2\Delta+V,\qquad D(P_h)=H^2(\mathbb R^d),\quad 0<h\leq1,
 \tag{1}
\]
on complex \(L^2(\mathbb R^d)\), where \(V\in L^\infty\) is complex-valued. For a closed densely defined operator \(T\), use
\[
 m(T)=\inf_{u\in D(T),\,\|u\|=1}\|Tu\| .
\]
In this manuscript, resolvent norm is extended to \(+\infty\) at noninvertible points. The operator in (1), like all frozen models below, is complex symmetric under coordinatewise conjugation: \((P_h-z)^*=C(P_h-z)C\). Thus \(m(P_h-z)=m((P_h-z)^*)\). A positive value of \(m(P_h-z)\) implies a closed range and trivial kernel; the same for its adjoint implies dense range, hence surjectivity. Accordingly
\[
 \|(P_h-z)^{-1}\|_{\mathrm{ext}}=m(P_h-z)^{-1}
 \tag{2}
\]
with \(1/0=+\infty\). We will prove an exact limit for the right side.

We use two potential classes.

**Class A (regulated line).** Let \(d=1\). Assume that \(V\) has finite one-sided limits \(V(x-)\) and \(V(x+)\) at every finite \(x\), and limits \(V(-\infty),V(+\infty)\). Values assigned at individual discontinuities do not matter. This can be formulated in terms of essential one-sided uniform limits; all estimates are insensitive to null changes.

**Class B (smooth disjoint interfaces).** Let \(d\geq1\). Assume that the discontinuity set is contained in a finite union \(\Gamma\) of pairwise disjoint compact \(C^2\) embedded hypersurfaces without boundary. In \(d=1\), these mean finitely many points. Locally each hypersurface has precisely two sides. On each open connected component of \(\mathbb R^d\setminus\Gamma\), the potential is continuous and extends continuously to the closure of that component, giving potentially distinct traces \(V_\pm(x)\) on the two sides of a hypersurface point. Assume also \(V(x)\to V_\infty\) as \(|x|\to\infty\). No corners, transverse crossings, or higher junctions are included; their frozen models would be different.

Define the **local collection of models** \(\mathcal M(V)\) as follows:
* Constant models \(-\Delta+v\) for interior values and limits at infinity.
* At a finite point of Class A, the one-jump model
\[
   A_{v_-,v_+}=-\frac{d^2}{dy^2}+
      \begin{cases}v_-,&y<0,\\v_+,&y>0,\end{cases}\quad D(A)=H^2(\mathbb R),
  \tag{3}
\]
where \(v_\pm=V(x\pm)\), including the constant case \(v_-=v_+\).
* At an interface point of Class B, the full-space planar step model
\[
   A^{(d)}_{v_-,v_+}=-\Delta_y+
      \begin{cases}v_-,&y_d<0,\\v_+,&y_d>0,\end{cases}
     ,\qquad D(A^{(d)})=H^2(\mathbb R^d),
  \tag{4}
\]
with \(v_\pm=V_\pm(x)\). The chosen normal direction and interchange of sides do not change its minimum modulus.

There is a minor convention for Class A: no spurious constant models are added at isolated assigned values, only at continuity points, one-sided limits and infinity. Adding the constant models of the two one-sided values does not change the infimum below, because the corresponding step model already has minimum modulus no larger than either of them; this is shown in §5.

Put
\[
 m_*(z)=\inf_{A\in\mathcal M(V)}m(A-z),\qquad
 \mathcal R(V)=\overline{\operatorname{ess\,ran}(V)+[0,\infty)} .
 \tag{5}
\]
The closure in the definition of \(\mathcal R(V)\) is harmless for bounded \(V\); we keep it for transparency.

**Theorem 1 (exact frozen-interface limit).** For Class A or Class B,
\[
 \lim_{h\downarrow0}m(P_h-z)=m_*(z)
       \quad\text{locally uniformly for }z\in\mathbb C .
 \tag{6}
\]
Consequently, pointwise everywhere in the extended real numbers,
\[
 \lim_{h\downarrow0}\|(P_h-z)^{-1}\|_{\mathrm{ext}}
       =\sup_{A\in\mathcal M(V)}\|(A-z)^{-1}\|_{\mathrm{ext}} .
 \tag{7}
\]
The limit in (7) is finite and strictly positive for \(z\notin\mathcal R(V)\), and infinite for \(z\in\mathcal R(V)\). On every compact subset of \(\mathbb C\setminus\mathcal R(V)\) the unextended resolvent exists for sufficiently small \(h\) and converges uniformly in norm value to the right side of (7). For every \(z\in\mathcal R(V)\), normalized compactly supported quasimodes can be chosen with residual \(o(1)\) as \(h\downarrow0\). Away from the closed value rays there are no such quasimodes.

The assertion concerns fixed bounded spectral-parameter sets before taking \(h\to0\), not high-energy parameter paths growing with \(h^{-1}\), nor superpolynomial/exponential pseudomodes inside smooth potential regions.

**Theorem 2 (quantitative Hölder variant).** In Class B, assume furthermore that for some \(0<\alpha\leq1\) the potential extends with a uniform Hölder-\(\alpha\) constant on the closure of every component. Then for every compact \(K\subset\mathbb C\), there are \(C_K,h_K>0\) such that
\[
     \sup_{z\in K}|m(P_h-z)-m_*(z)|
          \leq C_K h^{\alpha/(1+\alpha)},\quad 0<h<h_K .
 \tag{8}
\]
In particular the extended norm limit away from the rays has the same power rate on compact subsets there, by taking reciprocals with a uniform positive denominator.

**Theorem 3 (exact local step computation).** Given \(v_\pm,z\in\mathbb C\), write \(q_\pm=v_\pm-z\), and set
\[
 E(q)=\inf_{k\in\mathbb R}|k^2+q|^2
   =(\operatorname{Im}q)^2+\bigl(\max\{\operatorname{Re}q,0\}\bigr)^2,\qquad
 E_0=\min\{E(q_+),E(q_-)\}.
 \tag{9}
\]
For \(A=A_{v_-,v_+}\) of (3), \(m(A-z)^2\leq E_0\). If \(E_0=0\), equality holds. If \(E_0>0\), there is at most one eigenvalue, counted with multiplicity, of \((A-z)^*(A-z)\) strictly below \(E_0\); denote it by \(\sigma\) when it exists. The exact value of \(m(A-z)^2\) is \(\sigma\) if it exists, otherwise \(E_0\). The below-threshold eigenvalue condition is a four-by-four transmission determinant in the roots described in §6, with an explicit prescription also at double roots. For (4) the squared minimum modulus is the infimum of the one-dimensional squared moduli at \(z-\rho\), \(\rho\geq0\) (with \(\rho=0\) only in \(d=1\)). Thus the limit (6) has an exact local one-dimensional characterization in every dimension in Class B.

**Theorem 4 (high-energy coefficient of the semiclassical limit).** Suppose \(t\in\mathbb R\) satisfies
\[
  \operatorname{dist}(t,\operatorname{ess\,ran}(\operatorname{Im} V))>0.
 \tag{10}
\]
Let \(L(E,t)=\lim_{h\downarrow0}\|(P_h-(E+it))^{-1}\|\), which is finite by Theorem 1. Consider those actual one-sided jumps or interfaces for which the two imaginary values strictly straddle \(t\). For such a pair write \(b_\pm=\operatorname{Im}v_\pm\), and define
\[
 \mathfrak c(v_-,v_+;t)=
  \frac{2|b_+-b_-|}
       {|v_+-v_-|\,|b_+-t|\,|b_--t|}.
 \tag{11}
\]
Then
\[
 \lim_{E\to+\infty}\frac{L(E,t)}E
       =\sup_{\text{such straddling pairs}}\mathfrak c(v_-,v_+;t)
 \tag{12}
\]
where the supremum of the empty set is zero. If there are no straddling pairs, \(L(E,t)\) is uniformly bounded for all real \(E\). Formula (12) concerns this iterated limit, not a claim about joint \(E(h)\to\infty\).

The known high-energy coefficient for one isolated step, (11), is exactly Nguyen Duc's theorem [ND, Theorem 2.7]. We give a uniform elementary rank-one derivation to pass to varying local traces; no priority is claimed for the one-step coefficient.

## 2. Elementary estimates and local scaling

Write \(T_h=P_h-z\). For a normalized vector \(u\in H^2\), uniformly for \(z\) on a compact set,
\[
  \|h^2D^2 u\|_{2,\mathrm{all\ indices}}
       =\|h^2\Delta u\|_2
       \leq\|T_hu\|_2+C\|u\|_2,
 \quad
  \|h\nabla u\|_2^2\leq
       \|u\|_2\|h^2\Delta u\|_2.
 \tag{13}
\]
These are Plancherel and integration by parts. For near-minimizing normalized vectors, all the right sides are bounded uniformly in \(h\in(0,1]\) and \(z\) in compact sets, since testing \(m(T_h)\) with one fixed normalized compact smooth vector gives a uniform upper bound.

For a finite or locally finite smooth real quadratic partition \(\sum_j\chi_j^2=1\), multiplication by \(\chi_j\) gives
\[
    T_h(\chi_j u)
       =\chi_j T_hu-h^2(2\nabla\chi_j\cdot\nabla u+(\Delta\chi_j)u).
 \tag{14}
\]
Thus, if its gradient and Laplacian square sums are bounded by \(C_1^2,C_2^2\),
\[
 \left(\sum_j\|T_h\chi_ju\|_2^2\right)^{1/2}
      \leq\|T_hu\|_2+2C_1h\|h\nabla u\|_2+C_2h^2\|u\|_2 .
 \tag{15}
\]
All estimates use the direct-sum Hilbert norm; there is no cancellation assumption about cross terms.

The scaled frozen operator
\(-h^2\Delta+v\), or the planar step with discontinuity through a fixed point, is unitarily equivalent to its \(h=1\) local model by dilation centered at that point. Accordingly its minimum modulus equals that of the corresponding \(A-z\) appearing in (5).

For upper estimates we may approximate the minimum modulus of any frozen operator on \(C_c^\infty\) test functions: this is dense in \(H^2(\mathbb R^d)\), and the potential is bounded. A step discontinuity does not change this graph core.

## 3. Exact limit on the regulated line

We first show the lower bound. Let \(\varepsilon>0\). At each finite \(x\), by the one-sided limit assumption there is an open interval about \(x\) on whose negative and positive portions \(V\) is \(\varepsilon\)-close (essentially uniformly) to \(v_-=V(x-)\) and \(v_+=V(x+)\), respectively. At \(\pm\infty\) select half-rays where \(V\) is \(\varepsilon\)-close to the corresponding constant limit. A finite subcover of the remaining compact interval, together with the two half-rays, gives a finite smooth quadratic partition subordinate to these local neighborhoods. Such a partition is obtained from smooth nonnegative bump functions covering the compact portion plus the smooth triggers near the two infinities, divided by the square root of their square sum. Its first and second derivatives are bounded by constants depending on the chosen \(\varepsilon\)-cover but not on \(h\).

On support of \(\chi_j\), the frozen one-dimensional \(h\)-step operator or constant differs from \(P_h\) by a bounded multiplication of norm at most \(\varepsilon\). Therefore
\[
   \|T_h\chi_j u\|_2\geq (m_*(z)-\varepsilon)_+\|\chi_j u\|_2 .
\]
Taking the direct-sum norm and using the partition identity and (15), we obtain for normalized near-minimizers, by (13),
\[
  (m_*(z)-\varepsilon)_+
      \leq \|T_hu\|_2+C_\varepsilon h .
\]
Taking the infimum along those near-minimizers and then the lower limit as \(h\downarrow0\) proves \(\liminf m(T_h)\geq m_*(z)-\varepsilon\). Finally let \(\varepsilon\downarrow0\).

For the upper bound fix a finite point \(x_0\) and normalized compact smooth test \(\phi\) for its frozen model \(A\). The normalized dilation
\[
       u_h(x)=h^{-1/2}\phi((x-x_0)/h)
\]
satisfies
\[
 \|T_hu_h\|_2\longrightarrow\|(A-z)\phi\|_2 .
 \tag{16}
\]
Indeed the Laplacian rescales exactly, and on each of the two bounded support portions \(V(x_0+hy)\to V(x_0\pm)\) essentially uniformly, except for the single origin which is immaterial. A continuity point uses the same argument with equal values. For a constant model at infinity, move the center of the test far enough into its half-ray as \(h\downarrow0\), or choose a sufficiently large fixed center for any specified approximation error and then let that error tend to zero. These yield (16) in the limiting upper-bound sense. Infimizing over the graph-core tests and local models proves \(\limsup m(T_h)\leq m_*(z)\), which finishes pointwise (6) in Class A.

## 4. Curved interfaces: exact local flattening and the power rate

### 4.1. Qualitative limit

Near a smooth interface point, translate and rotate coordinates so that the point is the origin and the tangent hyperplane is \(x_d=0\); locally the interface is the graph \(x_d=g(x')\) of a \(C^2\) function with \(g(0)=0\) and \(\nabla g(0)=0\). Flatten it by the shear
\[
       x' = y',\qquad x_d=y_d+g(y') .
 \tag{17}
\]
This map has Jacobian exactly one, so its pullback is unitary on the local \(L^2\) spaces. If a function is supported strictly inside the coordinate patch its pullback, extended by zero, belongs to the global \(H^2\) space. The standard Sobolev chain rule follows for this graph chart by smooth approximation (the first and second derivatives of the chart and inverse are bounded on the compact subpatch). The pulled-back differential expression is exactly
\[
  -\Delta_x
   =-\Delta_y+2\sum_{i<d}g_i(y')\partial_{y_i}\partial_{y_d}
            -|\nabla g(y')|^2\partial_{y_d}^2
            +(\Delta g)(y')\partial_{y_d}.
 \tag{18}
\]
This follows by squaring
\(\partial_{x_i}=\partial_{y_i}-g_i(y')\partial_{y_d}\) for \(i<d\) and \(\partial_{x_d}=\partial_{y_d}\). The absence of any Jacobian weight is useful here.

Choose the coordinate patch sufficiently small that its principal-coefficient deviations in (18) have supremum at most \(\varepsilon\), and its pulled-back potential differs from the appropriate trace \(v_\pm\) by at most \(\varepsilon\) on \(y_d\gtrless0\). The first-order coefficients \(\Delta g\) remain bounded on this patch. Then, for \(f\) supported strictly inside it and \(\tilde f=f\circ\Phi\),
\[
 \|\widetilde{T_hf}-(A^{(d)}_{v_-,v_+,h}-z)\tilde f\|_2
 \leq C_d\varepsilon\|h^2D^2\tilde f\|_2
       +C h\|h\nabla\tilde f\|_2
       +\varepsilon\|\tilde f\|_2 .
 \tag{19}
\]
Here the \(h\)-step is the one in (4) with differential part \(-h^2\Delta\).

For a qualitative limit choose a finite collection of such patches covering the compact interfaces and sufficiently small constant-freezing patches in all remaining bounded regions, plus the exterior where \(V\) is close to \(V_\infty\). Compactness and the stipulated one-sided continuity give such a finite cover. Choose a finite smooth quadratic partition subordinate to it, supported in strict chart subpatches. As the principal slopes at an interface vanish at the center, the charts can be chosen with uniformly bounded first and second derivatives independent of further shrinking (and with a common choice over each compact interface). For this fixed partition, the direct-sum norms of the transformed local second derivatives are bounded as follows on normalized near-minimizers:
\[
 \begin{split}
 \left(\sum_j\|h^2D^2(\widetilde{\chi_j u})\|_2^2\right)^{1/2}
 &\leq C\|h^2D^2 u\|_2+C_\varepsilon h\|h\nabla u\|_2
                                      +C_\varepsilon h^2\|u\|_2,\\
 \left(\sum_j\|h\nabla(\widetilde{\chi_j u})\|_2^2\right)^{1/2}
 &\leq C\|h\nabla u\|_2+C_\varepsilon h\|u\|_2 .
 \end{split}
 \tag{20}
\]
Here untilded terms may be used in constant patches; (20) follows from the chain and product rules in each graph chart, the uniform chart derivatives, and \(\sum_j\chi_j^2=1\). The constants multiplying the highest derivatives are independent of the number or sizes of patches: their square sum uses the partition identity and the uniform chart Jacobian and derivative bounds. Derivatives of the fixed partitions contribute only to the lower-order \(C_\varepsilon\) terms.

The frozen minimum modulus and (19) give
\[
 \begin{split}
 m_*(z)\|u\|_2
 &\leq \left(\sum_j\|T_h\chi_j u\|_2^2\right)^{1/2}\\
 &\qquad+C\varepsilon
 +C_\varepsilon h
 \quad\text{for normalized near-minimizers}.
 \end{split}
 \tag{21}
\]
Indeed apply the lower bound \(m_*\|\chi_j u\|\) to each corresponding frozen vector, take direct-sum norms, and use (19)–(20) and (13) for the error. Constants at compact \(z\) are uniform. Equations (15) and (21) give the lower limit after \(h\downarrow0\) and then \(\varepsilon\downarrow0\).

At an interior point the upper test is the usual \(d\)-dimensional dilation of a compact smooth test for its constant model. At an interface point take a compact smooth \(\phi\) for its planar step, put \(h^{-d/2}\phi(y/h)\) in the flattened coordinate patch, pull it back to physical \(x\), and extend by zero outside. Its support lies in the patch for small \(h\) and it is normalized by (17). The potential converges to the two respective traces after scaling, the gradient \(g_i(hy')\) tends uniformly to zero on the test support, and the first-order term in (18) gains a factor \(h\). Therefore
\[
       \|T_hu_h\|_2\to\|(A^{(d)}_{v_-,v_+}-z)\phi\|_2 .
\]
Use infinity tests far outside the compact interfaces as before. Infimizing proves the upper limit in Class B. The proof has not required that the gradient of the potential exist on either side.

### 4.2. Quantitative lower limit

Now assume uniform one-sided Hölder continuity of exponent \(\alpha\). Let \(\ell\in(0,\ell_0)\), to be chosen depending on \(h\). Use a smooth quadratic grid partition \(\{\chi_j\}\) on \(\mathbb R^d\) with supports of diameter at most \(C\ell\), overlap bounded only in terms of \(d\), and derivative square sums
\[
  \sup_x\sum_j|D^r\chi_j(x)|^2\leq C_r\ell^{-2r},
                         \qquad r=0,1,2.
 \tag{22}
\]
For example translate a fixed smooth bump positive on a unit fundamental cube by a unit grid, rescale by \(\ell\), and divide by the square root of the sum of their squares. Because \(\Gamma\) is a finite union of disjoint compact embedded hypersurfaces, its tubular graph charts have a uniform radius and uniform derivative bounds, and distinct interfaces have positive separation. For small \(\ell_0\), any grid support meeting an interface lies in a chart centered at a nearby interface point, of radius \(C\ell\). Its gradient deviations in (18) are \(O(\ell)\) and its pulled-back potential error \(O(\ell^\alpha)\) by the Hölder extension condition. If it meets none, its connected containing grid cube either lies in one component or can be treated as a meeting cube by testing the full containing cube; make the latter classification whenever the containing cube meets an interface. If the containing cube is disjoint from all interfaces, it lies in a single region and freezing at its center has error \(O(\ell^\alpha)\).

The errors in (19), summed as in (20) but now using (22), are bounded by
\[
 C\ell^\alpha\|u\|_2+
 C\ell\left(\|h^2D^2u\|_2+(h/\ell)\|h\nabla u\|_2
                                      +(h/\ell)^2\|u\|_2\right)
 +Ch\left(\|h\nabla u\|_2+(h/\ell)\|u\|_2\right).
 \tag{23}
\]
The first term uses the partition identity, and the remaining terms are precisely the chart-form difference and differentiated partition product rules. The global commutator error (15) is at most
\(C(h/\ell)\|h\nabla u\|+C(h/\ell)^2\|u\|\).
For normalized near-minimizers, (13) bounds all global derivative norms uniformly on compact \(z\)-sets. Taking \(\ell=h^{1/(1+\alpha)}\) gives \(h/\ell=h^{\alpha/(1+\alpha)}=\ell^\alpha\), with \(\ell\leq\ell^\alpha\) and other displayed errors no larger. We conclude
\[
        m(P_h-z)\geq m_*(z)-C_K h^{\alpha/(1+\alpha)} .
 \tag{24}
\]

### 4.3. Quantitative upper limit

We need controlled compact tests for the local models, rather than an arbitrary sequence whose localization scale may diverge too rapidly. The following fact supplies them.

**Lemma 1 (uniform local-model tests).** For every constant or planar two-valued step model \(A\) with both values in a fixed compact set, every \(z\) in a fixed compact set, and \(R\geq1\), there is a normalized \(H^2\) test \(\phi\) supported in a ball of radius \(C_dR\) centered at the origin, such that
\[
      \|(A-z)\phi\|_2\leq m(A-z)+C_K/R,\qquad
      \|\phi\|_{H^2}\leq C_K .
 \tag{25}
\]

*Proof.* Choose a normalized near-minimizer with error \(1/R\); by the \(h=1\) case of (13) it has uniformly bounded first and second derivatives, since the model minimum modulus has a uniform upper bound via a fixed smooth test. Apply the quadratic grid partition of scale \(R\); (15) bounds the norm of the tuple of localized residuals by \(m(A-z)+C_K/R\), while the tuple of localized inputs has norm one. At least one nonzero localized vector has residual-to-norm ratio no greater than this bound with, if needed, an additional \(1/R\). Normalize it; its \(H^2\) norm is again uniformly bounded by (13). This vector is supported in a cube of diameter \(C_dR\). For a constant model, translate it to the origin. For a planar step, translate freely in tangential directions; if its containing cube meets the separating hyperplane, its normal center is within \(C_dR\) of the plane already. Otherwise translate it in the normal direction, keeping its containing cube strictly on the same side, until it lies within \(C_dR\) of the origin. This translation preserves both residual and norm since the potential on that support is constant. Thus in all cases the support can be placed in a ball of radius \(C_dR\) about the origin, as claimed. No bound on the smallest localized input norm is needed because the derivative bound is applied after normalization. \(\square\)

For each \(z\in K\), choose a frozen model with \(m(A-z)\leq m_*(z)+1/R\), and its test from Lemma 1. Set \(R=\ell/h=h^{-\alpha/(1+\alpha)}\). In an interface chart centered at the corresponding point, the support of the dilated test has radius \(O(hR)=O(\ell)\), principal deviations \(O(\ell)\), bounded first-order coefficients, and potential error \(O(\ell^\alpha)\). Its physical norm is one and the residual differs from that of the frozen test by \(C_K(\ell^\alpha+\ell+h)\), by (18) and (25).

For an interior constant model, if its base point lies within \(O(\ell)\) of an interface, move the center by \(O(\ell)\) into the same component so that the support ball fits entirely there. The uniform tubular geometry of the finitely many compact separated interfaces permits such a displacement for small \(\ell\): points near an interface have a unique local signed normal coordinate, and one increases its magnitude on the same side by a sufficiently large constant times \(\ell\). The region has no other interface within the chosen tube. The Hölder continuity of the relevant extension bounds the change of the constant by \(O(\ell^\alpha)\). If the constant base point is far enough from every interface no movement is required. For the infinity model choose a center sufficiently far away so the entire dilated ball avoids the interfaces and obeys the same \(O(\ell^\alpha)\) bound on \(V-V_\infty\); existence follows from the uniform limit at infinity, without needing a convergence rate.

Thus for any chosen local model the normalized physical test satisfies
\[
 m(P_h-z)\leq m_*(z)+C_K/R+C_K(\ell^\alpha+\ell+h)
            \leq m_*(z)+C_K h^{\alpha/(1+\alpha)} .
\]
Together with (24), this proves Theorem 2.

## 5. What the frozen moduli imply about the value rays

### 5.1. Constants and the explicit step inverse

For a constant model \(A=-\Delta+v\), Fourier transformation gives
\[
       m(A-z)=\operatorname{dist}(z,v+[0,\infty)).
 \tag{26}
\]
For a one-dimensional step of (3), compactly supported plane-wave cutoffs translated far into either half-axis prove
\[
 m(A-z)\leq
   \min\{\operatorname{dist}(z,v_-+[0,\infty)),
         \operatorname{dist}(z,v_++[0,\infty))\}.
 \tag{27}
\]
For completeness, take a normalized cutoff of a plane wave \(e^{iky}\) on length \(R\) and translate its support wholly to one side; the derivative cutoff terms are \(O(1/R)\) for fixed \(k\). Infimize \(k\), then let \(R\to\infty\). The same holds for planar models using a plane wave in the normal direction and a tangential slowly varying normalized cutoff.

If \(z\) lies outside both one-dimensional value rays, put \(p_\pm=\sqrt{v_\pm-z}\) with the branches \(\operatorname{Re}p_\pm>0\). Let \(R_D\) be the direct sum of the two constant Dirichlet half-line resolvents at \(z\), each of which is normal with norm \(1/\operatorname{dist}(z,v_\pm+[0,\infty))\). Set
\[
  g(y)=
    \begin{cases}e^{-p_+ y},&y>0,\\e^{p_- y},&y<0.\end{cases}
\]
The whole-line step resolvent is exactly
\[
 (A-z)^{-1}=R_D+
   \frac1{p_++p_-}\, g(y)\int_\mathbb R g(y')(\,\cdot\,)(y')\,dy' .
 \tag{28}
\]
The integral is the bounded complex-linear functional without conjugation on \(g\), equivalently the inner product with \(\bar g\) in the convention linear in the first argument. The point \(p_++p_-\ne0\) follows immediately since each has positive real part.

We verify (28). On either half-line the first term solves the inhomogeneous Dirichlet problem; the second is a homogeneous decaying term with the same trace at zero from both sides. The derivative of the Dirichlet solution at \(0+\) is \(\int_{0}^\infty e^{-p_+ y'}f(y')dy'\), from the standard half-line constant kernel
\[
          (2p_+)^{-1}[e^{-p_+|y-y'|}-e^{-p_+(y+y')}].
\]
At \(0-\) it is \(-\int_{-\infty}^0 e^{p_-y'}f(y')dy'\). The derivative jump of the common homogeneous term is \(-(p_++p_-)\) times its trace. Formula (28) cancels the derivative jump exactly. The resulting function is globally \(H^2\), since it is \(H^2\) on each side with matching function and derivative traces, and solves \((A-z)u=f\). Conversely a globally \(H^2\) homogeneous \(L^2\) function must be multiples of these two decaying exponentials matched at zero; derivative matching and \(p_++p_-\ne0\) force zero. This verifies the inverse on the actual domain.

In particular
\[
 \|(A-z)^{-1}\|\leq
       \max_\pm\frac1{\operatorname{dist}(z,v_\pm+[0,\infty))}
        +\frac1{|p_++p_-|}
                     \left(\frac1{2\operatorname{Re}p_+}
                           +\frac1{2\operatorname{Re}p_-}\right).
 \tag{29}
\]
All frozen step values range over a bounded set. When \(z\) stays on a compact subset separated from all their rays, the right side is uniformly bounded by continuity and the compact separation from the square-root cut.

For \(d\geq2\), Fourier transformation in the tangential variables of (4) gives the direct integral of \(A_{v_-,v_+}-(z-|\xi'|^2)\). The minimum modulus equals
\[
  m(A^{(d)}_{v_-,v_+}-z)=\inf_{\rho\geq0}
                                  m(A_{v_-,v_+}-(z-\rho)).
 \tag{30}
\]
The lower inequality follows from integrating the fiber lower bound. For the upper one, use a fixed compact smooth normal test at a chosen tangential frequency and tangential Fourier supports shrinking to that frequency; the normal residual depends continuously on the scalar shift, or equivalently use normalized long tangential plane-wave cutoffs. The minimum modulus is continuous in the scalar shift, so no essential-infimum ambiguity occurs. The same statement with only \(\rho=0\) holds in \(d=1\).

For \(z\) in a fixed compact set separated from the full value rays, if \(\rho\) is bounded the step estimate (29) applies uniformly with \(z-\rho\). For large \(\rho\), the real-part form bound
\(\operatorname{Re}\langle(A_{v_-,v_+}+\rho-z)u,u\rangle\geq
(\rho-\max|v_\pm-z|)\|u\|^2\)
implies \(m\geq\rho-C\). Thus the full family in (30) is uniformly bounded below by a positive number off the rays.

### 5.2. Completion of Theorem 1

The local constant and step potentials have values in the closure of the essential range of \(V\); conversely this essential range is contained in the closure of their values. For Class A, a one-sided value is approximated essentially uniformly on a nonzero adjacent interval. Conversely a regulated function on a compact interval can be approximated uniformly up to null sets by finitely many constant one-sided pieces: choose the finite one-sided neighborhoods used in §3; outside their centers the value lies within any specified tolerance of one of their limiting values. With the two limits at infinity this gives the asserted closure equality. For Class B it follows by continuity on components, continuous one-sided traces, and the limit at infinity. Assigned values on the interfaces themselves are null and irrelevant.

Equations (26)–(30) now imply that \(m_*(z)>0\) for \(z\notin\mathcal R(V)\), uniformly on compact sets there. If \(z\in\mathcal R(V)\), choose frozen values \(v_n\) with \(\operatorname{dist}(z,v_n+[0,\infty))\to0\). Using (26) or (27) gives \(m_*(z)=0\). The exact pointwise characterization follows.

For any closed \(T\), the function \(m(T-z)\) is 1-Lipschitz in \(z\), by applying the triangle inequality to each unit vector in its fixed domain and taking the infimum in both directions. The function \(m_*(z)\), the infimum of finite such functions, is also 1-Lipschitz. Therefore pointwise convergence from §§3–4 upgrades to locally uniform convergence by a finite net on any compact \(z\)-set. Equation (2), applied to all these complex symmetric operators, yields (7) and uniform convergence of the finite norm values off the rays. On the rays \(m(P_h-z)\to0\), so take normalized graph-core vectors approximating the infimum with error tending to zero; \(C_c^\infty\) is a graph core since \(V\) is bounded. This gives the claimed compactly supported \(o(1)\)-residual quasimodes.

## 6. The exact singular minimum of a single step

Let \(A_z=A_{v_-,v_+}-z\). Its closed quadratic form \(\|A_z u\|^2\) on \(H^2(\mathbb R)\) corresponds to the nonnegative self-adjoint \(A_z^*A_z\) on the domain
\[
   \{u\in H^2(\mathbb R):A_z u\in H^2(\mathbb R)\}.
\]
On each side this is an ordinary fourth-order differential expression. We determine the bottom of its spectrum below the threshold \(E_0\) of (9).

First the essential-spectral bottom is \(E_0\). Impose the two trace constraints \(u(0)=u'(0)=0\) on the quadratic form domain. This is a closed codimension-two subspace, the direct sum of the clamped \(H^2_0\) half-line spaces. Zero extension of each clamped function is \(H^2\) across zero; by Fourier transformation on the full line its corresponding constant-form energy is at least \(E(q_\pm)\) times its norm squared. Hence the form is at least \(E_0\) on this codimension-two subspace. In particular the spectral subspace below any \(c<E_0\) has dimension at most two, by the min-max characterization, and there is no essential spectrum below \(E_0\). On a side attaining \(E_0\), use mutually disjoint long normalized compact cutoffs of a plane wave with \(k^2\) minimizing (9), translated arbitrarily far into that side. Their form energies tend to \(E_0\); they are pairwise orthogonal with disjoint supports and no form cross terms. This proves that the essential-spectral bottom equals \(E_0\) (the min-max characterization of essential bottom suffices). It also proves the basic upper bound already in (27).

If \(E_0>0\), the inverse (28) exists. The block Dirichlet resolvent \(R_D\) has norm \(E_0^{-1/2}\), and the correction in (28) has rank one. On the codimension-one kernel of its linear functional, \(\|(A_z)^{-1}f\|\leq E_0^{-1/2}\|f\|\). Therefore the spectral subspace of the bounded positive operator \(((A_z)^{-1})^*(A_z)^{-1}\) strictly above \(E_0^{-1}\) has dimension at most one: if its dimension were at least two, some nonzero vector in it would lie in that kernel, contradicting the strict spectral inequality on the subspace. This bounded operator equals \((A_zA_z^*)^{-1}\). For invertible \(A_z\), the polar decomposition gives unitary equivalence of \(A_zA_z^*\) and \(A_z^*A_z\). Hence \(A_z^*A_z\) has at most one below-threshold eigenvalue, counted with multiplicity. The elementary rank-one argument improves the immediate form-domain codimension-two bound.

To compute that eigenvalue, fix \(s^2\in[0,E_0)\). On each half-axis the equation \(A_z^*A_z u=s^2u\) is
\[
    u''''-2\operatorname{Re}(q_\pm)u''
                        +( |q_\pm|^2-s^2)u=0.
 \tag{31}
\]
The characteristic roots \(r\) satisfy
\[
       r^2=\operatorname{Re}(q_\pm)
                       \pm\sqrt{s^2-(\operatorname{Im}q_\pm)^2}.
 \tag{32}
\]
No root lies on the imaginary axis since that would make \(s^2=|k^2+q_\pm|^2\) for some real \(k\), contradicting \(s^2<E_0\). Because the polynomial is even, there are precisely two roots with positive real part and two with negative real part, counted with multiplicity. On the right choose the two roots with negative real part; on the left choose the two with positive real part. Each provides a decaying mode \(e^{ry}\), with the usual \(y e^{ry}\) second mode when the selected roots coincide.

The four interface conditions are continuity of \(u,u'\) and of
\[
                w=-u''+q_\pm u,\quad
                w'=-u'''+q_\pm u'.
\]
These exactly say that both \(u\) and \(w=A_z u\) belong to global \(H^2\) for the piecewise smooth decaying solutions. For a mode \(e^{ry}\) the four boundary values are the column
\[
          (1,\ r,\ q_\pm-r^2,\ r(q_\pm-r^2))^{\mathsf T}.
 \tag{33}
\]
For the repeated-root second mode \(y e^{ry}\) the column is
\[
                    (0,\ 1,\ -2r,\ q_\pm-3r^2)^{\mathsf T}.
 \tag{34}
\]
Form a four-by-four matrix from the two right columns and the negatives of the two left columns. Then
\[
     s^2\in\sigma(A_z^*A_z),\quad 0\leq s^2<E_0
         \quad\Longleftrightarrow\quad
     \det(\text{these four columns})=0 .
 \tag{35}
\]
Indeed all \(L^2\) half-line solutions have exactly the indicated decaying form, and the determinant is the complete list of transmission conditions. Conversely a nontrivial null vector yields an \(H^2\) solution with \(A_z u\in H^2\), in the operator domain and solving (31). If a repeated root occurs, the modes are still linearly independent by construction, so no artificial determinant zero is introduced. The operator is invertible when \(E_0>0\), excluding \(s^2=0\) as an actual zero.

Consequently the bottom in this case equals the unique zero of (35), when a below-threshold zero exists, or \(E_0\) otherwise. This proves the remaining parts of Theorem 3, including its exact computational criterion. Tangential minimization follows from (30), and the minimum over \(\rho\) in positive dimension is attained because it is continuous and tends to \(+\infty\) as \(\rho\to\infty\).

This determinant description is for the singular minimum, not for the nonlinear eigenvalues of the original scalar step. The original step spectrum and its large-energy resolvent asymptotics are prior results of Henry–Krejčiřík and Nguyen Duc.

## 7. The high-real-energy interface coefficient

For clarity we give the uniform step calculation needed to maximize over varying traces, explicitly crediting [ND, Theorem 2.7] for the scalar fixed-pair leading formula.

Under (10), all allowed values satisfy \(|\operatorname{Im}v-t|\geq\delta>0\) for some fixed \(\delta\). If the two sides do not straddle \(t\), both imaginary parts of \(A-(E+it)\) lie on the same side of zero, at distance at least \(\delta\). The imaginary-part form bound gives \(m\geq\delta\) for every real \(E\), hence a uniform resolvent bound by complex symmetry and (2), also after all nonnegative tangential shifts. The constant models likewise have norm at most \(1/\delta\).

Consider a straddling pair with \(a_\pm=\operatorname{Re}v_\pm\), \(b_\pm=\operatorname{Im}v_\pm\); interchange labels if necessary so \(b_+>t>b_-\). In (28) at \(z=E+it\), as \(E\to\infty\),
\[
 \begin{split}
 p_+&= i\sqrt E+\frac{b_+-t-i a_+}{2\sqrt E}
                              +O(E^{-3/2}),\\
 p_-&=-i\sqrt E+\frac{t-b_-+i a_-}{2\sqrt E}
                              +O(E^{-3/2}).
 \end{split}
\]
These are the binomial expansions of the two positive-real-part square roots, uniform over the bounded step values and the fixed gap (10). Consequently
\[
 |p_++p_-|=\frac{|v_+-v_-|}{2\sqrt E}(1+O(E^{-1})),\qquad
 \frac1{2\operatorname{Re}p_\pm}
             =\frac{\sqrt E}{|b_\pm-t|}(1+O(E^{-1})).
\]
Uniform relative errors follow from \(|b_\pm-t|\geq\delta\) and
\(|v_+-v_-|\geq|b_+-b_-|\geq2\delta\). The rank-one correction in (28) has norm exactly
\[
       |p_++p_-|^{-1}\|g\|_2^2
       =E\,\mathfrak c(v_-,v_+;t)+O(1),
\]
since the linear functional with kernel \(g\) has norm \(\|g\|\). In this real-energy range \(\|R_D\|\leq1/\delta\), by the same constant-ray distance bound. The direct and reverse triangle inequalities applied to (28) prove
\[
     \|(A_{v_-,v_+}-(E+it))^{-1}\|
         = E\,\mathfrak c(v_-,v_+;t)+O(1),
 \tag{36}
\]
with the error uniform over all bounded allowed straddling pairs. This is the known [ND] coefficient with precisely the compact-parameter uniformity needed here.

For a planar model, its norm is the supremum of the one-dimensional norms at real parts \(E-\rho\leq E\), by (30) and (2). For \(E-\rho\) above a fixed sufficiently large threshold, (36) bounds it above by \(E\,\mathfrak c+O(1)\); below that threshold it is uniformly bounded. To justify the last statement, on a fixed compact interval of real energies use (29) and compactness of the bounded allowed values separated from the imaginary gap, and on the negative tail use the real-part lower bound. The choice \(\rho=0\) gives the matching \(E\,\mathfrak c+O(1)\) lower bound. Thus (36) with the same leading coefficient applies to each frozen planar model. Taking the supremum over the local models as in (7), using the straddling versus nonstraddling dichotomy and uniform errors, proves (12) and Theorem 4. For Class A there can only be finitely many jumps straddling a fixed gap of width at least \(2\delta\) on the compactified line: an infinite sequence would have an accumulation point, contradicting the one-sided limit there (or the limits at infinity). Finiteness is not necessary for the supremum argument because (36) is uniform, but it gives a finite interface list in this case.

## References and scope

[K] David Krejčiřík, *Semiclassical pseudomodes of Schrödinger operators with discontinuous potentials*, AIM 2015 open problem 2015-17, actual primary https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-17/2015-17_AIM_Krejcirik_1.pdf . The question is broadly phrased as adaptation of smooth-potential techniques to discontinuities. Our result determines the exact fixed-parameter semiclassical minimum modulus for the two specified classes, without claiming the unrestricted non-smooth or exponential DSZ question.

[HK] Raphaël Henry and David Krejčiřík, *Pseudospectra of the Schrödinger operator with a discontinuous complex potential*, Journal of Spectral Theory 7 (2017), DOI https://doi.org/10.4171/JST/174 , https://arxiv.org/abs/1503.02478 . Imaginary sign step spectrum, explicit resolvent and high-energy pseudospectral growth. This earlier step model is credited explicitly.

[ND] Tho Nguyen Duc, *Schrödinger operator with a complex steplike potential*, Journal of Differential Equations 416 (2025), https://arxiv.org/abs/2310.15056 , https://www.sciencedirect.com/science/article/abs/pii/S0022039624006399 . Actual Theorems 2.4 and 2.7 treat arbitrary fixed single complex step and its large-real-energy resolvent coefficient; the paper also treats a point interaction. Formula (11) is their known scalar fixed-step leading coefficient. The new theorem (12) passes it uniformly through the exact semiclassical local-model supremum.

[KS] David Krejčiřík and Petr Siegl, *Pseudomodes for Schrödinger operators with complex potentials*, https://arxiv.org/abs/1705.01894 . High-energy pseudomodes under regularity conditions and certain discontinuous examples, a different regime from the fixed-z semiclassical limit here.

[DSZ] Nils Dencker, Johannes Sjöstrand, and Maciej Zworski, *Pseudospectra of semiclassical (pseudo-)differential operators*, Commun. Pure Appl. Math. 57 (2004), 384–415. Smooth bracket-driven semiclassical pseudomodes, not replaced or asserted in the discontinuous generality here.

All limiting resolvent theorems concern bounded potentials and full-space Schrödinger operators, with the stated interface topology. We make no assertion about arbitrary measurable potentials, corner/junction models, general variable principal coefficients, or a joint high-energy/semiclassical limit.

## Final independent verification and scoped prior receipt (2027-01-02, 11:26 UTC)

All three independent mathematical reconstructions (director, prior lane, discovery lane) passed the exact 41,079-byte mathematical core: conjugation/minimum modulus and direct-sum commutator localization; regulated one-sided cover and arbitrary-dimensional C² unit-Jacobian shear; quantitative grid derivative square sums, support-recentered normalized compact model test and near-interface interior shift; exact single-step rank-one inverse and codimension-one singular value count, quartic characteristic/continuity determinant including double-root columns, uniform separated high-real-energy step coefficient and tangential maximum. No proof gap identified; not a Lean or external peer-review claim.

Actual Krejčiřík AIM2015-17 source verified; Henry–Krejčiřík 2015 arXiv1503.02478 (JST 2017), Tho Nguyen Duc arXiv2310.15056v1 Oct23 2023 (JDE January 25 2025 vol416) actual Theorems 2.4 and 2.7 verified exact fixed-step spectrum and coefficient, fully credited. Krejčiřík–Siegl arXiv1705.01894 high pseudoeigenvalues and discontinuous examples are distinct. Fresh live WRS14,045/AIRR5,377 record check at 11:15 UTC found no matching regulated/discontinuous semiclassical frozen-interface exact norm theorem. Focused current searches found the above exact step prior and general smooth/high-energy methods, not the multi-interface fixed-z theorem, uniform rate, or iterated local-coefficient supremum. Scoped GREEN for this precise bounded regulated/smooth-interface class and no exponential/general AIM claim.
