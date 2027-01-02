# Higher even-power polynomial Schrödinger pencils: exact characteristic counting orders and a principal parity obstruction

## Abstract

For the family
\[
 -\Delta+(P(x)-\lambda)^{2k},\qquad k\ge1,
\]
with a real polynomial \(P\) having positive weighted-homogeneous leading part, we extend the real-axis regularized logarithmic determinant mechanism of the preceding quadratic-pencil theorem. Write the positive diagonal dilation weights as \(w_i=1/m_i\), where \(m_i\ge2\) are even integers, and \(\mu=\sum_i w_i\). For every dimension \(d\ge1\) and every \(k\ge1\), we prove the characteristic-value upper bound \(O(R^{kd+\mu})\). We prove the matching lower bound when \(d\) is even or \(k\) is odd. In ordinary degree \(m\) this gives the exponent \(kd+d/m\), including all higher odd \(k\) in odd dimension and all higher \(k\) in even dimension. The proof uses elementary rectangular negative-index bracketing and a relative ground estimate in place of the Cwikel–Lieb–Rozenblum inequality, so the logarithm's uniform-integrability argument works also in dimensions one and two. The principal real-axis log test is explicitly nonzero in even dimension by a logarithmic momentum finite part and in odd dimension with odd \(k\) by an absolute-power term. The same principal test vanishes identically when \(d\) is odd and \(k\) is even. We record that obstruction to this particular mechanism without claiming absence of eigenvalues or a lower bound in that parity class. The earlier quadratic and anisotropic parent theorems, and the classical quadratic antecedents, are explicitly credited.

## 1. Exact statement and dependency

Let \(d\ge1\), let \(w_i=1/m_i\) for even integers \(m_i\ge2\), let \(D_r y=(r^{w_1}y_1,\ldots,r^{w_d}y_d)\), and let
\[
 P=Q+P_{<1},\qquad Q(D_r y)=rQ(y),\quad
 Q(y)>0\ (y\ne0),\qquad
 \deg_w P_{<1}<1.
 \tag{1}
\]
Here \(\deg_w\) is the maximum weighted monomial degree; all lower coefficients are arbitrary real numbers. Put \(\mu=\sum_i w_i\). As in the earlier anisotropic theorem [2], the description by reciprocal even integers is automatic for a positive weighted-homogeneous polynomial of degree one, by restricting to each coordinate axis. Define
\[
 L_k(\lambda)=-\Delta+(P-\lambda)^{2k},\qquad k=1,2,\ldots ,
 \tag{2}
\]
on the fixed form domain \(\mathcal V=H^1\cap\{u:|P|^k u\in L^2\}\), equivalently as an analytic pencil on the fixed strong domain of the positive selfadjoint reference \(A_k=-\Delta+P^{2k}\), as justified below.

**Theorem 1.** For all \(d\ge1\), (1), \(k\ge1\), the characteristic values of (2) are discrete, none is real, and each characteristic value has a nonzero Schwartz eigenfunction. They occur conjugately with equal analytic Fredholm algebraic multiplicities. Writing \(N_k(R)\) for the number in \(|\lambda|\le R\), counted with those multiplicities,
\[
 N_k(R)\le C R^\varkappa,\qquad \varkappa=kd+\mu .
 \tag{3}
\]
Moreover, if \(d\) is even or \(k\) is odd, then
\[
 N_k(R)\ge c R^\varkappa\qquad (R\ge R_0)
 \tag{4}
\]
for some constants \(c>0,R_0\). The constants may depend on \(P,d,k\). In particular higher powers in these parity classes have infinitely many characteristic values.

The ordinary positive-elliptic case of degree \(m\) has all \(w_i=1/m\), so \(\varkappa=kd+d/m\). The case \(k=1\) is the quadratic family of Helffer–Robert–Wang [3] and Aboud–Robert [4]. Their classical even-dimensional and one-dimensional existence results and quadratic spectral counting estimates are not claimed as new. The preceding odd-dimensional quadratic theorem [1] settled the remaining positive-elliptic spectral conjecture (AIM1010); the companion [2] established the odd-dimensional positive quasi-homogeneous counting order. The present extension uses those proved determinant arguments and changes the power \(2k\), the dimension-dependent momentum integral, and the small-eigenvalue estimates. The novel scope sought here is the full-order lower count for \(k>1\) in the stated parity classes, not a first general polynomial-pencil framework or a second solution of the quadratic conjecture.

The analytic Fredholm multiplicity used in (3)–(4) is the local order of the characteristic determinant, equivalently the sum of partial multiplicities in finite Schur reduction. We do not require a higher-degree companion-matrix formula. Exact agreement with the strong fixed-domain root-chain notion is verified in §2. No sharp coefficient or distribution of spectral angles is asserted.

## 2. Domain and algebraic multiplicities

Put \(\rho(y)=\sum_i|y_i|^{m_i}\). By the compact sublevel argument in [2],
\[
 c\rho(y)\le Q(y)\le C\rho(y),\qquad
 P(y)\ge c'\rho(y)-C',
\]
and \(P^{2k}\) is a nonnegative confining smooth potential. The form norm of \(A_k=-\Delta+P^{2k}\) is equivalent to the above \(\mathcal V\) norm. It embeds compactly into \(L^2\) by local Rellich and uniform confinement. The operator has zero kernel only, by its gradient energy, hence is strictly positive with compact resolvent. The weak analytic polynomial family \(L_k(\lambda):\mathcal V\to\mathcal V^*\) is a compact perturbation of this form isomorphism: the coefficient multipliers of the difference grow as \(O((1+\rho)^{2k-1})\), and the ratio to the confining reference potential tends to zero at infinity. This compactness follows by sandwiching with the reference square root, local Rellich and the exterior supremum ratio, as in [1,2]. Thus this is an analytic Fredholm family of index zero. At a real \(\lambda\) its form is nonnegative with no kernel by the gradient argument, hence invertible. The standard analytic Fredholm theorem gives discrete characteristic values.

For completeness, the strong fixed domain \(\mathcal D(A_k)\) can also be used. For \(u\in C_c^\infty\), integration by parts gives
\[
 \|A_k u\|_2^2
 =\|\Delta u\|_2^2+\|P^{2k}u\|_2^2+
    2\int P^{2k}|\nabla u|^2
       -\int \Delta(P^{2k})|u|^2.
 \tag{5}
\]
Since \(\Delta(P^{2k})\) is a finite sum of polynomial monomials of weighted degree at most \(2k\), its magnitude is bounded by \(C(1+\rho)^{2k}\le C'(1+|P|^{2k})\). Hence its absolute value is at most \(\epsilon |P|^{4k}+C_\epsilon\) for every \(\epsilon>0\). Absorbing with \(\epsilon=1/2\) gives
\[
 \|\Delta u\|_2+\|P^{2k}u\|_2\le C(\|A_ku\|_2+\|u\|_2).
 \tag{6}
\]
The inequality extends to the whole operator domain. To verify the core approximation directly, \(u\in\mathcal D(A_k)\) is \(H^1\) and locally \(H^2\), since \(A_k u\in L^2\) and the multiplication potential is locally bounded. Smooth radial cutoffs \(\chi_L u\) converge to \(u\) in \(L^2\) and their distributional \(A_k\)-images converge to \(A_ku\), by
\(A_k(\chi_Lu)=\chi_L A_ku-2\nabla\chi_L\cdot\nabla u-(\Delta\chi_L)u\)
and the \(L^2\) gradient bound from the form. These compactly supported \(H^2\) functions are in \(\mathcal D(A_k)\) by form representation, and on each fixed compact support can be approximated by smooth compactly supported functions in the graph norm, since \(P\) is bounded there. This proves the required core and (6). Every coefficient of \(L_k(\lambda)-A_k\), being a polynomial in \(P\) of degree at most \(2k-1\), is \(A_k\)-relatively bounded with relative bound zero by
\(|P|^j\le\epsilon |P|^{2k}+C_\epsilon\) for \(j<2k\) and (6). Thus the strong expression on this fixed domain is a closed analytic operator polynomial for each \(\lambda\).

The weak and strong multiplicities agree. We show every weak-form finite root chain has strong-domain members. For a characteristic value \(\lambda_0\), its leading chain vector \(u_0\in\mathcal V\) solves the homogeneous scalar weak equation. The confining real-part estimate is
\[
 \Re(P-\lambda_0)^{2k}
      \ge c\langle x\rangle^{2k m_{\min}}-C_{\lambda_0},\qquad
 m_{\min}=\min_i m_i,
 \tag{7}
\]
because \(P\) grows positively, its even power dominates all lower terms in the expansion in \(\lambda_0\), and \(\rho(x)\ge c\langle x\rangle^{m_{\min}}-C\). The weighted real energy identity with bounded truncated polynomial weights, as in [1, §8], proves all polynomial \(L^2\) weights of \(u_0\); ordinary local elliptic estimates and the polynomial coefficients then give all derivatives with all weights, hence \(u_0\in\mathcal S\).

Inductively the next weak-chain member \(u_r\) satisfies \(L_k(\lambda_0)u_r=f_r\), where \(f_r\) is a finite sum of polynomial multiples of preceding chain members, hence Schwartz. The same weighted energy calculation now includes the real pairing \(\Re\langle w f_r,w u_r\rangle\) for a truncated real weight \(w\); it is bounded uniformly once the corresponding polynomial weight of \(u_r\) is known, since \(f_r\) is Schwartz. Beginning with its \(L^2\) norm, (7) bootstraps in increments \(k m_{\min}\) exactly as in the homogeneous equation. The equation and local elliptic estimates give \(u_r\in\mathcal S\) again. Thus every weak chain member is in \(\mathcal D(A_k)\) and solves the strong chain. Conversely every strong chain is a weak chain. The spaces of truncated chains at every length coincide, so the elementary-divisor exponents and multiplicities coincide by finite analytic Schur reduction (the dimension of length-\(l\) truncated chains equals the sum of \(\min(l,k_j)\) over positive partial multiplicities \(k_j\)). This establishes the asserted interpretation and Schwartz eigenfunctions. Finally real positivity excludes real characteristic values, and real coefficients conjugate the entire weak or strong chains, proving the other qualitative assertion of Theorem 1.

## 3. Scaling and the Schatten bounds by elementary bracketing

Use the unitary anisotropic dilation \(x=D_Ry\), put \(\lambda=Rz\), divide by \(R^{2k}\), and write
\[
 h_i=R^{-k-w_i},\qquad
 \mathfrak h=\prod_i h_i=R^{-\varkappa},\qquad
 P_R(y)=R^{-1}P(D_R y)\to Q(y).
 \tag{8}
\]
By the same monomial proof as [2, §2] the uniform coercivity
\[
 c_0(1+\rho(y))\le P_R(y)+1\le C_0(1+\rho(y))
 \tag{9}
\]
holds for all sufficiently large \(R\). Define the scaled pencil, reference, polynomial perturbation and sandwich
\[
 \begin{split}
 B_R(z)&=-\sum_i h_i^2\partial_{y_i}^2+(P_R-z)^{2k},\qquad H_R=B_R(-1),\\
 U_R(z)&=(P_R-z)^{2k}-(P_R+1)^{2k},\\
 K_R(z)&=H_R^{-1/2}U_R(z)H_R^{-1/2},\qquad
 T_R(z)=I+K_R(z).
 \end{split}
 \tag{10}
\]
The positive \(H_R\ge c_0^{2k}\) has compact resolvent. The perturbation is a degree \(2k\) polynomial in \(z\), whose multipliers satisfy \(|V_R(y)|\le C(1+\rho(y))^{2k-1}\). Each real coefficient multiplier sandwiched into
\(J_R=H_R^{-1/2}V_R H_R^{-1/2}\)
is compact selfadjoint: the exterior operator bound for the square root of its absolute multiplier sandwich is controlled by the supremum ratio \(|V_R|/(P_R+1)^{2k}\), which tends to zero at infinity, and the local piece is compact by Rellich. The operator norms are uniform by (9).

For \(0<\epsilon\le1\), exact form negative-index comparison, as in [1,2], gives
\[
 \#\{\lambda(J_R)>\epsilon\}=n_-(\epsilon H_R-V_R),\qquad
 \#\{\lambda(J_R)<-\epsilon\}=n_-(\epsilon H_R+V_R).
 \tag{11}
\]
To see this directly, \(u=H_R^{-1/2}v\) is an isomorphism from \(L^2\) onto the reference form space, and transforms the relevant forms to \(\epsilon I\mp J_R\). Dividing inside (11) by \(\epsilon\), the potential \((P_R+1)^{2k}\mp\epsilon^{-1}V_R\) can be negative only if
\[
 1+\rho(y)\le C/\epsilon .
\]
There its negative part is at most \(C'\epsilon^{-2k}\). Thus it is supported in a rectangular box with side lengths at most \(C_i \epsilon^{-w_i}\), contained in a comparable slightly larger box. By Neumann bracketing at that larger box the exterior contributes no negative eigenvalues. On the box, replace the potential by \(-C'\epsilon^{-2k}\) and use the independent-coordinate Neumann eigenvalues of \(-\sum_i h_i^2 \partial_i^2\). The number below \(C'\epsilon^{-2k}\) is at most the product of the one-dimensional counts with the same individual threshold, hence at most
\[
 C\prod_i\left(1+\frac{\epsilon^{-k-w_i}}{h_i}\right)
 \le C' \mathfrak h^{-1}\epsilon^{-kd-\mu},
 \qquad 0<\epsilon\le1,\quad h_i\le1 .
 \tag{12}
\]
The last inequality absorbs the additive ones since all displayed ratios are at least one. This elementary bound applies in every dimension, in particular without a dimension-three CLR assumption. The exterior Neumann form is nonnegative because both kinetic and potential forms are, and on the box the comparison is a scalar rectangular lattice count with no uniform eccentricity requirement.

The uniform operator norm bound plus (11)–(12) implies for every integer \(p>\varkappa=kd+\mu\),
\[
 \|J_R\|_{\mathfrak S_p}^p\le C_p\mathfrak h^{-1}.
\]
Using the Schatten ideal triangle inequality on the coefficient polynomial in (10) gives
\[
 \|K_R(z)\|_{\mathfrak S_p}^p
 \le C_p\mathfrak h^{-1}(1+|z|)^{2kp}.
 \tag{13}
\]
Define the standard regularized determinant
\[
 F_R(z)=\det\nolimits_p T_R(z),\qquad F_R(-1)=1 .
 \tag{14}
\]
Here the normalization is exactly at the reference point \(z=-1\), where \(K_R=0\). The analytic Schatten determinant theorem [5] ensures an entire scalar function, with zeros exactly the noninvertible form pencil values and local orders equal to their analytic Fredholm multiplicities. For any fixed \(R\), unitary scaling and the map from forms under the reference square root, together with the nonzero affine change \(\lambda=Rz\), preserve these orders. In particular they count precisely the multiplicities in (3)–(4). Its standard growth bound is
\[
 \log|F_R(z)|\le C\mathfrak h^{-1}(1+|z|)^{n_0},
 \qquad n_0=2kp .
 \tag{15}
\]
The determinant is not identically zero by (14).

For real \(s\), \(T_R(s)>0\) by the nonnegative real square-power form and zero kernel, together with \(I+\text{compact}\). Thus its determinant (14) is positive and its ordinary real logarithm is well-defined. This positivity is exact even at \(s>0\) where \(P_R-s\) can vanish, since a zero-energy vector must have all gradient derivatives zero and be zero in \(L^2\).

## 4. Near-zero truncation in every dimension

For \(0<t\le1/2\), using the same exact negative-index form pullback,
\[
 \#\{\lambda(T_R(s))<t\}
 =n_-\left(-(1-t)\sum_i h_i^2\partial_i^2
             +(P_R-s)^{2k}-t(P_R+1)^{2k}\right).
 \tag{16}
\]
For \(s\) in a fixed compact real interval \(I\), negativity of the potential requires
\(|P_R-s|<t^{1/(2k)}|P_R+1|\), which implies a uniform bound on \(|P_R|\) since \(t^{1/(2k)}\le (1/2)^{1/(2k)}<1\). Hence the negative part is supported on a fixed gauge sublevel by (9), and has depth at most \(C_I t\). Bracket with Neumann data on a fixed box containing this sublevel and compare with a constant negative potential as above. Since \(1-t\ge1/2\),
\[
 \mathfrak h\,\#\{\lambda(T_R(s))<t\}
       \le C_I\prod_i (h_i+\sqrt t)
       \le C_I'(h_{\max}^d+t^{d/2}),
 \quad h_{\max}=\max_i h_i .
 \tag{17}
\]
This contains an additional small constant \(h_{\max}^d\) compared with CLR, so to use a logarithm at zero we also need a uniform relative lower spectral cutoff. We prove it in every dimension.

Write \(h_{\min}=\min_i h_i\). By (9), for \(s\in I\) there is a fixed cube \(U\) outside which \(|P_R-s|^{2k}\ge c_I>0\), uniformly in \(R\) large. The elementary anchored Poincaré estimate
\[
 \|u\|_2^2\le C\left(\|\nabla u\|_2^2+
                               \int_{\mathbb R^d\setminus U}|u|^2\right)
 \tag{18}
\]
holds for \(u\in H^1(\mathbb R^d)\). For example on a fixed larger cube \(U'\) containing \(U\), the usual cube Poincaré inequality controls \(u\) minus its mean by \(\|\nabla u\|\); the mean is controlled by its values on the positive-volume shell \(U'\setminus U\) and that same difference. The mass outside \(U'\) is already in the second term of (18). Since \(h_i\ge h_{\min}\), the real form \(B_R(s)\) is therefore bounded below by \(c_I h_{\min}^2\|u\|^2\). Moreover
\[
 (P_R+1)^{2k}\le C_I\bigl((P_R-s)^{2k}+1\bigr)
 \quad\Rightarrow\quad
 H_R\le C_I(B_R(s)+I)\le C_I' h_{\min}^{-2} B_R(s)
\]
as forms (take \(h_{\min}\le1\)). Pulling back by \(H_R^{-1/2}\) gives
\[
 T_R(s)\ge c_I' h_{\min}^2 I\qquad(s\in I,\ R\text{ large}).
 \tag{19}
\]
This is a relative lower bound, not a false uniform positive lower bound for the limiting phase-space ratio.

For
\(\ell_p(t)=\log t+\sum_{j=1}^{p-1}(-1)^j(t-1)^j/j\),
we have \(|\ell_p(t)|\le C_p+|\log t|\) near zero and \(O(|t-1|^p)\) near one. Bounds (17)–(19) imply for each fixed \(0<\delta<1/2\),
\[
 \begin{split}
 \mathfrak h\sum_{\lambda(T_R(s))<\delta}|\ell_p(\lambda(T_R(s)))|
 \le C_I\bigl(&(\delta^{d/2}+h_{\max}^d)(1+|\log\delta|)\\
             &+\delta^{d/2}+h_{\max}^d
                         \log_+(\delta/(c_I'h_{\min}^2))\bigr).
 \end{split}
 \tag{20}
\]
Indeed integrate the count from \(c_I'h_{\min}^2\) up to \(\delta\) against \(dt/t\) for the logarithmic part, plus the count at \(\delta\) times \(C_p+|\log\delta|\). If the cutoff in (19) exceeds \(\delta\), there is no contribution. The still-positive logarithm is bounded by \(C_I(1+\log R)\) by (8). Thus \(h_{\max}^d (1+\log R)\to0\), since \(h_{\max}\) is a fixed negative power of \(R\). It follows that the \(\limsup_{R\to\infty}\) of (20), uniformly in \(s\in I\), tends to zero as \(\delta\downarrow0\). At \(\delta=1/2\) the right-hand side is uniformly bounded for all sufficiently large \(R\). This is the log-uniform-integrability substitute valid also in dimensions one and two.

## 5. Principal logarithmic determinant from scalar form counts

For fixed real \(s\), the principal phase-space ratio is
\[
 \tau_s(y,\xi)=
 \frac{|\xi|^2+(Q(y)-s)^{2k}}
      {|\xi|^2+(Q(y)+1)^{2k}} .
 \tag{21}
\]
For \(0<t<1\), \(n_-(B_R(s)-tH_R)\) equals the number of eigenvalues of \(T_R(s)\) below \(t\). For \(t>1\), \(n_-(tH_R-B_R(s))\) equals the number above \(t\). For each fixed \(t\ne1\) these are scalar operators with kinetic coefficient \(|t-1|\sum_i h_i^2|\partial_i|^2\), locally uniformly convergent real potentials with fixed negative supports (by the dominant positive reference term using (9)), and hence the exact bracketing rule of [2, §4]:
\[
 \begin{split}
 \mathfrak h\#\{\lambda(T_R(s))<t\}&\to(2\pi)^{-d}|\{\tau_s<t\}|,
 \quad 0<t<1,\\
 \mathfrak h\#\{\lambda(T_R(s))>t\}&\to(2\pi)^{-d}|\{\tau_s>t\}|,
 \quad t>1.
 \end{split}
 \tag{22}
\]
The proof uses a fixed large cube containing the negative supports, finite subdivisions and comparison with local upper/lower constant potentials. Rectangular lattice Riemann sums use normalization \(\mathfrak h\), since all \(h_i\to0\) independently; the orthant ball boundary has zero measure, and every zero-coordinate slice is negligible including if the frozen threshold tends to zero. The absence of positive-measure level sets \(\tau_s=t\ne1\) follows from the sphere-in-\(\xi\) argument. Thus (22) gives vague convergence of the scaled eigenvalue measures away from one and zero, exactly as in the parent.

Near one, apply (12) to the multiplier \(U_R(s)\), uniformly on compact \(s\)-intervals. The ordinary layer integration and \(p>\varkappa\) give
\[
 \mathfrak h\sum_{0<|\lambda(T_R(s))-1|<\delta}
            |\ell_p(\lambda(T_R(s)))|
       \le C_I\delta^{p-\varkappa}.
\]
Near zero, (20) gives the corresponding small endpoint in the \(\limsup_{R\to\infty}\) sense, uniformly in \(s\in I\). The phase-space limiting counts inherit the same endpoint bounds with the vanishing \(h_{\max}^d\) terms omitted, either by (22) or directly from the support and depth bounds. Thus the limiting integrals of the absolute regularized logarithm are finite and uniformly bounded on compact \(s\)-intervals. Large eigenvalues have a uniform bound by the multiplier ratio from (9). The finite middle ranges are handled by (22). Since \(F_R(s)>0\) and \(\log F_R(s)=\sum\ell_p(\lambda(T_R(s)))\) away from the trivial eigenvalue one, the determinant product and these truncation estimates give
\[
 \mathfrak h\,\log F_R(s)
 \longrightarrow (2\pi)^{-d}\int_{\mathbb R^{2d}}
                         \ell_p(\tau_s(y,\xi))\,dy\,d\xi.
 \tag{23}
\]
They give uniform boundedness of the absolute scaled logarithms for \(s\) in every fixed compact interval and all sufficiently large \(R\), and uniform integrability of the limiting principal integrands. Therefore one may integrate (23) against a fixed compactly supported test function in real \(s\) by dominated convergence, with no semiclassical pseudospectral estimate needed here.

## 6. Grouped momentum integrals: both successful parity cases

Let \(\varphi\) be a smooth compactly supported real test with its moments vanishing through degree \(n_0=2kp\):
\[
 \int s^j\varphi(s)\,ds=0,\qquad 0\le j\le n_0.
 \tag{24}
\]
Because \(\tau_s-1\) is a polynomial of degree \(2k\) in \(s\) divided by a denominator independent of \(s\), the polynomial correction terms of \(\ell_p\) cancel exactly (their degrees are at most \(2k(p-1)\)). The denominator's logarithm is independent of \(s\) and also cancels. Writing \(A_y(s)=(Q(y)-s)^{2k}\), (23) gives
\[
 \mathfrak h \int\varphi(s)\log F_R(s)\,ds
 \longrightarrow (2\pi)^{-d}\int_{\mathbb R^d}\int_{\mathbb R^d}
                  \left(\int\varphi(s)\log(|\xi|^2+A_y(s))\,ds\right)d\xi\,dy .
 \tag{25}
\]
This is an absolutely integrable combined \((y,\xi)\) expression by its equality to the moment-cancelled inner integral of the regularized expression (23), whose absolute integrability has just been shown. Neither the individual divergent momentum logarithms nor their individual \(y\)-integrals are assigned finite values.

For fixed \(y\), set \(B_y(t)=\int\varphi(s)e^{-tA_y(s)}ds\). Its Taylor coefficients vanish through degree \(\lfloor d/2\rfloor\) by (24) since \(A_y^j\) is a polynomial in \(s\) of degree \(2kj\), and \(p>\varkappa\) in particular exceeds \(d/2\). Thus \(B_y(t)=O_y(t^{\lfloor d/2\rfloor+1})\) as \(t\downarrow0\). It is bounded at infinity. The grouped scalar logarithm identity and the Gaussian momentum integral are absolutely interchangeable for this fixed \(y\), because
\[
 \int_0^\infty |B_y(t)|\,t^{-1-d/2}\,dt<\infty .
\]
Consequently the \(\xi\) integral in (25) is
\[
 -\pi^{d/2}\int_0^\infty B_y(t)t^{-1-d/2}\,dt .
 \tag{26}
\]
We evaluate this expression differently in odd and even dimension.

### 6.1 Odd dimension, odd \(k\)

For odd \(d=2l+1\), the same \(l+1\) integrations by parts as in [1, §6] give the exact grouped identity
\[
 -\pi^{d/2}\int_0^\infty B_y(t)t^{-1-d/2}\,dt
 =-\pi^{d/2}\Gamma(-d/2)
     \int \varphi(s) |Q(y)-s|^{kd}ds.
 \tag{27}
\]
Here \(A_y(s)^{d/2}=|Q-s|^{kd}\). For clarity the differentiated \(t\)-integrals are absolutely integrable after the \(l+1\) integrations by parts, including \(A_y=0\), because a differentiated factor vanishes at \(A_y=0\) and otherwise its absolute integral is a constant times \(A_y^{d/2}\). The boundary terms vanish at zero by the specified moment cancellations and at infinity by the elementary estimates \(A_y(s)^j e^{-tA_y(s)}\le C_j t^{-j}\) for \(j\ge1\) and boundedness at \(j=0\). The nonzero Gamma constant follows by the exact Gamma recurrence. This argument also applies when \(d=1\).

When \(k\) is odd, \(kd\) is an odd integer. Choose \(\varphi\) as in [1], nonnegative nonzero on \((1,2)\) and with other compact support on a negative interval canceling its first \(n_0+1\) moments by a finite Vandermonde bump construction. Since \(Q\ge0\), the odd identity
\[
 |Q-s|^{kd}=(Q-s)^{kd}+2(s-Q)_+^{kd}
\]
leaves after (24) only the second term on the positive support. As \(kd\le n_0\), the polynomial term vanishes exactly. Weighted homogeneity gives
\[
 \int_{\mathbb R^d}(s-Q(y))_+^{kd}dy
 =s^{kd+\mu}\int_{\{Q<1\}}(1-Q)^{kd}dy>0\quad(s>0).
\]
This yields a strictly nonzero limit in (25):
\[
 J_{\mathrm{odd}}=-2(2\pi)^{-d}\pi^{d/2}\Gamma(-d/2)
        \left(\int_{\{Q<1\}}(1-Q)^{kd}dy\right)
        \left(\int_0^\infty s^\varkappa\varphi(s)\,ds\right)\ne0.
 \tag{28}
\]
No assumption on spatial convexity is involved.

### 6.2 Even dimension, every \(k\)

Let \(d=2l\ge2\). Here the Gamma constant in (27) has a pole, and that formula is not valid. Instead choose \(\varphi\) supported in a fixed strictly negative real interval; in particular \(Q-s>0\) on its support. Integrate (26) \(l\) times by parts in \(t\). The boundary terms vanish by the same small-\(t\) cancellations and large-\(t\) estimates (for fixed \(y\) the \(A_y\)'s on this support are bounded away from zero). We get
\[
 \int_0^\infty B_y(t)t^{-1-l}dt
    =\frac{1}{l!}\int_0^\infty B_y^{(l)}(t)\,\frac{dt}{t}
    =\frac{(-1)^{l+1}}{l!}
            \int \varphi(s)A_y(s)^l\log A_y(s)\,ds .
 \tag{29}
\]
For the second equality, \(B_y^{(l)}=(-1)^l\int\varphi A_y^l e^{-t A_y}\), and \(\int\varphi A_y^l=0\) by (24). Use the subtracted formula
\(\int_0^\infty (e^{-tA}-e^{-t})dt/t=-\log A\) for \(A>0\). This scalar Frullani formula follows by differentiating in \(A\) and evaluating at \(A=1\), or direct integration. For fixed \(y\) on the support \(A_y(s)\) stays in a compact positive interval; hence all subtracted integrals in this step are absolutely integrable in \(t,s\). Multiplying (29) by \(-\pi^l\) yields the exact even-dimensional momentum finite part
\[
 \frac{(-1)^l\pi^l}{l!}
        \int \varphi(s) A_y(s)^l\log A_y(s)\,ds
 =\frac{2k(-1)^l\pi^l}{l!}
        \int\varphi(s)(Q(y)-s)^{kd}\log(Q(y)-s)\,ds .
 \tag{30}
\]
This explicitly derives the logarithmic term rather than attempting to substitute an integer into the odd Gamma coefficient.

To make (30) nonzero after spatial integration, take a fixed nonnegative nonzero \(\chi\in C_c^\infty((-2,-1))\), an integer \(J>\max(n_0,kd+\mu)\), and put \(\varphi=\chi^{(J)}\). Integration by parts in real \(s\) shows (24). Write \(n=kd\). For \(x>0\), \(J>n\), elementary differentiation gives
\[
 \frac{d^J}{dx^J}(x^n\log x)
   =(-1)^{J-n-1}n!(J-n-1)!\,x^{n-J}.
\]
Differentiation \(J\) times with respect to \(s\) introduces another sign \((-1)^J\) at \(x=Q-s\); integration by parts against \(\chi^{(J)}\) cancels that sign. Consequently
\[
 \int\varphi(s)(Q(y)-s)^n\log(Q(y)-s)\,ds
 =(-1)^{J-n-1} n!(J-n-1)!
        \int\chi(s)(Q(y)-s)^{n-J}ds .
 \tag{31}
\]
The last integrand has fixed strictly positive sign before the stated global nonzero constant, and is integrable in \(y\): on the negative support it is bounded by \(C(1+\rho(y))^{n-J}\), whose integral is finite because \(J-n>\mu\), from the gauge sublevel volume \(|\{\rho<L\}|=L^\mu|\{\rho<1\}|\). It is strictly positive since \(\chi\) is nonzero. Thus (30)–(31), including the \((2\pi)^{-d}\) normalization in (25), give a nonzero real limit \(J_{\mathrm{even}}\) in even dimension. The formula applies also in dimension two, by the endpoint bounds of §4.

### 6.3 Precise limitation in the remaining parity

If \(d\) is odd and \(k\) is even, \(kd\) is even. The exact grouped formula (27) still holds, but now \(|Q-s|^{kd}=(Q-s)^{kd}\) is an ordinary polynomial of degree \(kd\le n_0\). Thus **every** principal real-axis test of the form (25) with (24) vanishes identically. This is an exact algebraic obstruction to the particular leading logarithmic moment argument. It does not show that the pencil has no characteristic values; it does not even preclude a full-order lower bound by a different complex or higher-order method. We therefore make no lower-count claim in this parity class.

## 7. Quantitative counting from the nonzero averaged determinant

In the two successful parity cases §§6.1–6.2 we have constructed a fixed compactly supported real test satisfying (24) for which
\[
 \left|\int\varphi(s)\log F_R(s)\,ds\right|
       \ge c_1\mathfrak h^{-1}
\]
for every sufficiently large \(R\). The determinant \(D_R(w)=F_R(w-1)\) obeys \(D_R(0)=1\) and the growth (15) with integer bound \(n_0=2kp\). Exactly as in [1, §7], Jensen's formula gives
\[
 n_R(A):=\#\{\zeta:D_R(\zeta)=0,\ |\zeta|\le A\}
       \le C \mathfrak h^{-1}A^{n_0}\qquad(A\ge1)
 \tag{32}
\]
counting multiplicities (apply Jensen on radius \(2A\)). The finite-order Hadamard product with genus \(n_0\) is legitimate and its exponential polynomial has degree at most \(n_0\). The test (24) annihilates it, as well as the canonical factor correction terms in powers of \(w=s+1\). Thus exactly the same identity as [1, equations (41)–(42)] holds:
\[
 \int\varphi(s)\log F_R(s)\,ds
       =\sum_{\zeta:D_R(\zeta)=0}
              \int \varphi(s)\log|s+1-\zeta|\,ds.
\]
The grouped sum converges absolutely in the far tail: for \(|\zeta|\) beyond twice the fixed support radius of \(s+1\), expansion of \(\log(1-(s+1)/\zeta)\) and (24) bound the integral by \(C_\varphi|\zeta|^{-n_0-1}\). For \(|\zeta|\le A\) its absolute value is uniformly bounded (even arbitrarily close to the real axis) by the integrable logarithmic singularity in one real variable. By dyadic use of (32) the total far contribution beyond \(A\) is at most \(C_\varphi'\mathfrak h^{-1}/A\). These are the same exact inequalities as the parent proof and need only the growth (15) and polynomial cancellations, not any special structure of a quadratic pencil.

Choose a fixed sufficiently large \(A\) so that the far bound is less than \(c_1\mathfrak h^{-1}/2\). The nonzero averaged limit forces \(n_R(A)\ge c_2\mathfrak h^{-1}\). The spectral scaling \(\lambda=R(\zeta-1)\) preserves characteristic multiplicity by §2–§3, so
\[
 N_k((A+1)R)\ge c_2R^\varkappa
\]
for all sufficiently large \(R\), and replacing \(R\) by \(r/(A+1)\) proves (4) for all sufficiently large radii. For every parity, no log test required, \(|\lambda|\le R\) implies \(|\zeta|\le2\); (32) at \(A=2\) yields (3). This completes Theorem 1.

## References and scope receipt

[1] *The Helffer–Robert–Wang polynomial-pencil conjecture: logarithmic determinant counting in every odd dimension*, immutable published parent, January 2, 2027, especially §§3–7 determinant mechanism and odd grouped Gamma integral. https://github.com/blakestone-x/math/blob/dc57fd010c6b799f433e891d342599ca8e333725/Mathematical-Physics/HelfferRobertWang-AboudRobert-PositiveEllipticPolynomialPencil-OddDimensions-FullNonlinearEigenvalueCountingOrder-20270102/paper.pdf

[2] *Positive quasi-homogeneous quadratic Schrödinger pencils in all odd dimensions: the exact anisotropic counting exponent*, immutable published companion, January 2, 2027. https://github.com/blakestone-x/math/blob/30be1ff2f8c41ef8b124f82bf957bb06bd544efb/Mathematical-Physics/Aboud-HelfferRobertWang-PositiveQuasiHomogeneousPolynomialPencils-OddDimensions-ExactAnisotropicCountingOrder-20270102/paper.pdf . The proof's anisotropic coercivity and rectangular Weyl counting are used explicitly here.

[3] B. Helffer, D. Robert, X. P. Wang, *Semiclassical analysis of a nonlinear eigenvalue problem and nonanalytic hypoellipticity*, Algebra i Analiz 16(1) (2004), 320–334; St. Petersburg Math. J. 16(1) (2005), 285–296; arXiv:math/0304201v1. https://arxiv.org/pdf/math/0304201

[4] F. Aboud, D. Robert, *Asymptotic expansion for nonlinear eigenvalue problems*, J. Math. Pures Appl. 93 (2010), 149–162; actual arXiv:0903.0919v1, introduction and Corollary 5.2. https://arxiv.org/pdf/0903.0919 . Original quadratic existence and prior count scope as cited in [1]; this is not an assertion of novelty for their even-dimensional or earlier one-dimensional quadratic cases.

[5] B. Simon, *Trace Ideals and Their Applications*, second edition, AMS, 2005; I. Gohberg, E. Sigal, *An operator generalization of the logarithmic residue theorem and the theorem of Rouché*, Math. USSR Sbornik 13 (1971), 603–625. Standard regularized Fredholm determinant, characteristic multiplicity and analytic reduction. Hadamard and Jensen are standard entire-function results as credited in [1].

Direct current targeted searches for higher even-power polynomial spectral pencils and nonlinear Schrödinger pencil counting found the above actual quadratic antecedents and related nonlinear-eigenvalue and polynomial-potential theory, but no matching higher-\(k\) positive polynomial counting theorem. Cached WRS/AIRR all-record searches of broad higher-power/quartic/sextic nonlinear pencil and Helffer–Robert–Wang/Aboud aliases found no exact match. This candidate is an extension of the already published quadratic flagships, not a claim to have newly settled AIM1010. Fresh live independent broad all-record screening at approximately 01:21 UTC on 2 January 2027 of WRS 14,045 and AIRR 5,303 records found no matching higher-power nonlinear polynomial-pencil result; the current direct sources returned the classical quadratic antecedents and general pencil theory. The root's complete own tree at 4ea4497e found no exact higher-even-power result. The root and two independent proof specialists cold-reconstructed the 32,286-byte mathematical core, including graph-domain and weighted chains, anisotropic all-dimensional Neumann counts, relative h_min cutoff, odd Gamma and even grouped Frullani moments, and the precise vanishing parity, without finding a gap.
