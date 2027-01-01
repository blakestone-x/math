# Sharp dimension-dependent semiclassical resolvent growth for a single fixed analytic elliptic symbol

## Abstract

A question of Hitrik from the 2015 AIM workshop on non-self-adjoint operators asks whether the general dimension-dependent upper bound \(\exp(O(h^{-n}))\) for the resolvent of semiclassical Weyl operators away from their spectrum is sharp, especially in dimensions \(n\ge2\). We construct, for every positive dimension, a single scalar symbol \(p(x,\xi)\), independent of \(h\), real analytic on real phase space and holomorphic in a fixed complex tube, with real part globally positive and elliptic at infinity. For every \(h>0\) its closed Weyl realization has exactly the spectrum of a shifted self-adjoint isotropic harmonic oscillator, with the same algebraic multiplicities. Nevertheless, at a single fixed real point at distance at least one from that spectrum,
\[
 \|(p^w(x,hD)-z_*)^{-1}\|\ge \exp(c h^{-n})
\]
along a sequence \(h\downarrow0\). The symbol is a real elliptic quadratic polynomial minus an analytic, rapidly decreasing fixed perturbation. The proof uses oscillator rotation characters to ensure strict lexicographic triangularity at every semiclassical parameter, and a multivariable coefficient extraction to isolate a single long finite odometer path at selected parameters. The lower bound is not inferred from numerical pseudospectra or from a family whose full symbol changes with \(h\). This establishes sharpness of the dimension exponent in the stated analytic pseudodifferential class. No analogous sharpness claim for local differential operators or for a specified stronger subclass is made.

## 1. Problem and theorem

Let \(D_x=-i\partial_x\), and use the Weyl convention
\[
 a_h^w u(x)=(2\pi h)^{-n}
    \int_{\mathbb R^{2n}}e^{i(x-y)\cdot\xi/h}
      a((x+y)/2,\xi)u(y)\,dy\,d\xi .
 \tag{1}
\]
Our fixed symbol need not be real-valued. By analytic rapid decrease we mean a symbol \(a\) on \(\mathbb R^{2n}\) extending holomorphically to a tube \(\{|\operatorname{Im}X_j|<\rho\}\) for some fixed \(\rho>0\), with rapid decrease in the real part on every smaller closed tube. In particular \(a\in\mathcal S(\mathbb R^{2n})\). All symbols below are fixed functions; in the construction one first chooses a sequence of parameters and then builds one symbol, to which all actual quantizations subsequently refer.

**Theorem 1.** For every integer \(n\ge1\) there exist \(C>1\), a fixed analytic rapidly decreasing scalar symbol \(t\) on \(\mathbb R^{2n}\), and a sequence of integers \(N_j\to\infty\), such that
\[
 p(X)=C+\sum_{i=1}^n(x_i^2+\xi_i^2)-t(X),\qquad
 \operatorname{Re}p(X)\ge 1+|X|^2 .
 \tag{2}
\]
Write \(P_h=p_h^w\) on the oscillator domain \(D(\sum_i[-h^2\partial_{x_i}^2+x_i^2])\). It is closed and has compact resolvent. For every \(h>0\),
\[
 \sigma(P_h)=\{C+h(2\ell+n):\ell=0,1,\ldots\},
 \qquad
 \operatorname{mult}_{\rm alg}(C+h(2\ell+n))
       ={\,\ell+n-1\choose n-1}.
 \tag{3}
\]
At \(z_*=C-1\), which satisfies
\(\operatorname{dist}(z_*,\sigma(P_h))=1+nh\ge1\) for every \(h>0\),
\[
 \|(P_{h_j}-z_*)^{-1}\|\ge \exp(h_j^{-n}),\qquad
 h_j=N_j^{-1},
 \tag{4}
\]
after discarding finitely many terms. The exponent constant 1 in (4) is only a convenient choice of normalization; the dimension exponent is the claim.

The fixed symbol belongs to the usual global class \(S(1+|X|^2)\) and satisfies the real-part ellipticity assumptions in Viola's general upper-resolvent proposition (see [2], Proposition 2.1, Eq. (2.3)). That earlier upper bound, at fixed distance from the spectrum and in a fixed energy region, is of the form \(\exp(O(h^{-n}))\) in the number of position dimensions. More explicitly, its exponential factor is multiplied by a product over \(O(h^{-n})\) eigenvalues of inverse distances, which is again at most exponential in \(h^{-n}\) if the distance is bounded below. If desired one can rescale \(p,z_*\) by a common sufficiently small fixed scalar and choose the order function \(1+\gamma|X|^2\) with small fixed \(\gamma>0\) to meet that proposition's energy-radius normalization. The real-part ellipticity at infinity continues to hold with its required constant. This changes the resolvent by only a fixed scalar and the spectral distance by only a fixed positive scalar. Thus (4) has exactly the same dimensional exponential order as the already established upper bound. We do not prove that bound here.

The question in [1] is a statement about the worst case over suitable scalar pseudodifferential symbols. The example uses a fixed point and a subsequence, which suffice to rule out a generally valid estimate \(\exp(o(h^{-n}))\). It is not a claim of the lower bound for all small \(h\) in the same symbol. We also deliberately distinguish the fixed full symbol (2) from constructions where only the principal symbol is fixed but a smoothing perturbation is allowed to vary with \(h\).

## 2. Oscillator coordinates and a positive single-step operator

In one dimension put \(I=x^2+\xi^2\) and \(\mathcal H_h=-h^2\partial_x^2+x^2\). Its real normalized Hermite functions are denoted \(\phi_{m,h}\), \(m=0,1,\ldots\). Thus
\[
 \mathcal H_h\phi_{m,h}=h(2m+1)\phi_{m,h},\qquad
 Z_h\phi_{m,h}=\sqrt{2h(m+1)}\,\phi_{m+1,h},
 \tag{5}
\]
where \(Z_h=x-h\partial_x\) is the Weyl quantization of \(Z=x-i\xi\). We use the orthonormal tensor basis \(\Phi_{\alpha,h}=\bigotimes_i\phi_{\alpha_i,h}\), \(\alpha\in\mathbb N_0^n\). All one-dimensional operators on distinct coordinates act as tensor products.

We require a fixed Gaussian multiplier in phase space. Let \(f(I)=e^{-I}\) and \(F_h=f_h^w\). For \(0<h<1\), its exact Hermite eigenvalues are
\[
 F_h\phi_{m,h}=f_{m,h}\phi_{m,h},\qquad
 f_{m,h}=\frac1{1+h}\left(\frac{1-h}{1+h}\right)^m>0.
 \tag{6}
\]
For completeness, direct Fourier integration in (1) gives the kernel
\[
 K_{F_h}(x,y)=\frac1{2\sqrt\pi h}
       \exp\left(-\frac{(x+y)^2}{4}
                   -\frac{(x-y)^2}{4h^2}\right).
\]
Mehler's Hermite summation formula
\[
 \sum_{m\ge0}r^m\phi_{m,h}(x)\phi_{m,h}(y)
 =\frac1{\sqrt{\pi h(1-r^2)}}
   \exp\left[-\frac{(1+r^2)(x^2+y^2)-4rxy}{2h(1-r^2)}\right],
 \quad |r|<1,
\]
with \(r=(1-h)/(1+h)\), gives (6), including the factor \(1/(1+h)\). This is a classical Gaussian/Hermite identity. For arbitrary \(h>0\), rotation covariance below also shows that \(F_h\) is diagonal; its sign outside the small-parameter range is not used.

Let
\[
 g(x,\xi)=(x-i\xi)e^{-(x^2+\xi^2)},\quad S_h=g_h^w.
 \tag{7}
\]
Because \(Z\) is linear, the symmetrized Weyl product is exactly multiplication of symbols, giving \(S_h=(Z_h F_h+F_h Z_h)/2\) on the Hermite span. One may also check directly from the integral kernel: multiplication by \((x+y)/2\) gives the symmetrized \(x\) action, and differentiating the kernel gives the symmetrized \(-h\partial_x\) action for symbol \(-i\xi\). For \(0<h<1\),
\[
 S_h\phi_{m,h}=s_{m,h}\phi_{m+1,h},
 \quad s_{m,h}=\sqrt{2h(m+1)}\frac{f_{m,h}+f_{m+1,h}}2>0.
 \tag{8}
\]
The fixed symbol \(g\) is analytic rapidly decreasing, and \(S_h\) is bounded for each \(h\) (indeed it is Hilbert–Schmidt by its Schwartz symbol).

For \(N\ge2,\ h=1/N\), put \(A=N,\ B=2N-1,\ L=B-A=N-1\). We shall only use the \(N\) oscillator labels in the interval \([A,B]\) in each coordinate. For \(m\le2N\), the estimates
\[
 \log\frac{1-h}{1+h}\ge-3h,\qquad
 f_{m,h}\ge \frac12e^{-6}=:f_0>0
 \tag{9}
\]
follow from \(\log(1-h)\ge-h/(1-h)\) and \(\log(1+h)\le h\) for \(h\le1/2\). On the allowed raising steps \(A\le m<B\), (8) satisfies \(s_{m,h}\ge f_0\), since \(\sqrt{2h(m+1)}\ge1\). All diagonal Gaussian factors in that box are also at least \(f_0\). Let \(b_n=f_0^n\), a fixed positive lower bound for any product with one such raising factor and at most \(n-1\) Gaussian factors.

## 3. Fixed rank-one reset symbols and their uniform analytic estimate

At the chosen parameter \(h=1/N\), the one-dimensional reset operator
\[
 R_{N,h}u=\phi_{A,h}\langle \phi_{B,h},u\rangle,\qquad
 A=N,\quad B=2N-1
 \tag{10}
\]
maps the upper endpoint mode \(B\) to the lower endpoint mode \(A\) with coefficient 1, and annihilates every other Hermite mode. The inner product is linear in the second argument. Its Weyl symbol at this particular \(h\) is a fixed function \(r_N(x,\xi)\). After \(N\) is chosen, this function has no continuing \(h\)-dependence. Its construction is the inverse Weyl transform of the operator kernel:
\[
 r_N(x,\xi)=\int_{\mathbb R}
 e^{-iv\xi/h}\phi_{A,h}(x+v/2)\phi_{B,h}(x-v/2)\,dv,
 \qquad h=1/N .
 \tag{11}
\]
Thus its Weyl quantization at any other parameter \(h'\) is a possibly different operator; only at \(h'=1/N\) is it the specified reset. This distinction is central.

We need uniform control of \(r_N\) on a fixed complex tube, not merely a seminorm statement for real symbols.

**Lemma 2.** For each fixed \(\rho>0\) there are constants \(K_\rho,c_\rho>0\), independent of \(N\), such that, when \(|\operatorname{Im}x|,|\operatorname{Im}\xi|\le\rho\),
\[
 |r_N(x,\xi)|\le K_\rho e^{c_\rho N}
           e^{-[\,(\operatorname{Re}x)^2+(\operatorname{Re}\xi)^2\,]/2}.
 \tag{12}
\]
The same bound, with a changed prefactor for each derivative, holds for all fixed derivatives on smaller tubes, by Cauchy's formula. In particular each \(r_N\) is entire.

Proof. Write the normalized Hermite function as
\[
 \phi_{m,h}(x)=(\pi h)^{-1/4}(2^m m!)^{-1/2}
                  H_m(x/\sqrt h)e^{-x^2/(2h)}.
\]
Use the generating function \(\sum_{m\ge0}H_m(u)t^m/m!=e^{2tu-t^2}\).
More generally for the Weyl symbol of \(|\phi_{m,h}\rangle\langle\phi_{k,h}|\) the Gaussian integration in (11) gives the identity
\[
 a_{mk,h}(x,\xi)
 =2e^{-(x^2+\xi^2)/h}
    \sqrt{m!k!}\,2^{-(m+k)/2}
    [u^m v^k]\exp\left(
      2u(x-i\xi)/\sqrt h+
      2v(x+i\xi)/\sqrt h-2uv\right).
 \tag{13}
\]
Indeed, before taking coefficients the product of Hermite generating functions, after multiplication by the Gaussian and Fourier factor, has the dependence
\[
 e^{-x^2/h}
 e^{2(u+v)x/\sqrt h-u^2-v^2}
 \int_{\mathbb R}e^{-w^2/(4h)+w(u-v)/\sqrt h-iw\xi/h}\,dw .
\]
The integral equals \(2\sqrt{\pi h}\exp((u-v-i\xi/\sqrt h)^2)\). The normalization gives the factor 2, and expansion of the square yields (13). This identity first holds on real phase space, and its right side gives the entire continuation. It also shows directly that each symbol is a polynomial times a Gaussian.

At \(h=1/N,\ m=A,k=B\le2N\), estimate the coefficient in (13) by the two-variable Cauchy bound on \(|u|=|v|=\sqrt N\). The multiplicative prefactor from factorials and radii is
\[
 \sqrt{m!k!}\,2^{-(m+k)/2}N^{-(m+k)/2}\le1,
\]
because \(m!,k!\le (2N)^m,(2N)^k\) respectively. If \(R=((\operatorname{Re}x)^2+(\operatorname{Re}\xi)^2)^{1/2}\), then
\[
 \left|e^{-(x^2+\xi^2)/h}\right|
 \le e^{-NR^2+2N\rho^2},\qquad
 \left|\exp(2u(x-i\xi)/\sqrt h+2v(x+i\xi)/\sqrt h-2uv)\right|
 \le e^{N c(1+\rho+R)}
\]
for an absolute \(c\), since \(\sqrt N/\sqrt h=N\). Completing the square in \(R\) gives a bound \(2e^{c'_\rho N}e^{-NR^2/2}\), stronger than (12). Polynomial weights in \(R\) are harmless on a smaller Gaussian. Cauchy's estimate between two tube widths gives the derivative assertions. \(\square\)

No estimates uniform in arbitrary analytic functions are needed here; (12) is a direct explicit bound on the reset symbols that will occur in the construction.

## 4. Rotation characters and triangularity at every semiclassical parameter

We next record the exact selection rule that makes it possible to freeze all the reset symbols in one function without losing control at other parameter values. For one coordinate let \(U_h(\theta)=\exp(-i\theta\mathcal H_h/(2h))\). It satisfies \(U_h(\theta)\phi_{m,h}=e^{-i\theta(m+1/2)}\phi_{m,h}\). The oscillator flow is ordinary rotation of \((x,\xi)\), independent of \(h\); its metaplectic covariance for Weyl quantization is exact:
\[
 U_h(\theta)a_h^w U_h(\theta)^{-1}
       =(a\circ \mathcal R_\theta)_h^w ,
 \tag{14}
\]
with the fixed rotation convention induced by the chosen sign of \(U_h\). One can derive this by differentiating in \(\theta\): the Weyl commutator with the quadratic \(I\) is its Hamiltonian derivative exactly, with no higher Moyal terms; the flow is linear. Only the fact that the same rotation convention holds for every \(h\) is used below.

Say a fixed symbol has displacement \(d\in\mathbb Z^n\) if for independent coordinate rotations \(\theta=(\theta_1,\ldots,\theta_n)\), the transformed symbol has character
\[
 a\circ\mathcal R_\theta=e^{-i\theta\cdot d}a .
\tag{15}
\]
Then for every \(h>0\) its Hermite matrix entry \(a_{\alpha',\alpha}=\langle\Phi_{\alpha',h},a_h^w\Phi_{\alpha,h}\rangle\) is zero unless \(\alpha'-\alpha=d\): by (14) the entry of the conjugated operator is \(e^{-i\theta\cdot(\alpha'-\alpha)}a_{\alpha',\alpha}\), and by (15) it is \(e^{-i\theta\cdot d}a_{\alpha',\alpha}\) for every \(\theta\). In particular an entry can have only that displacement; its value need not be uniform in \(h\).

The fixed symbol \(f\) has displacement 0, \(g\) of (7) has displacement \(+1\), and \(r_N\) has displacement \(-L\), where \(L=N-1\). To verify the signs without ambiguity in the rotation convention, apply (14) at just one parameter where the action is known: \(g\) has the raising matrix (8) at \(h=1/2\), and \(r_N\) has the rank-one reset (10) at \(h=1/N\). The Weyl quantization is injective on Schwartz symbols (its kernel determines the inverse Fourier transform (11)), so the operator character there proves the symbol character identically. Hence the sign agrees for every \(h\), including values unrelated to the scale used in its construction. Products in different coordinates have the concatenated displacement. This exact metaplectic argument is not a semiclassical asymptotic Egorov statement.

Define the main step symbol
\[
 t_1(X)=g(x_1,\xi_1)\prod_{i=2}^n f(I_i)
 \tag{16}
\]
of displacement \((1,0,\ldots,0)\). For every \(N\) and \(2\le k\le n\) define the carry symbol
\[
 t_{N,k}(X)=
      \left(\prod_{i=1}^{k-1}r_N(x_i,\xi_i)\right)
          g(x_k,\xi_k)\prod_{i=k+1}^n f(I_i).
 \tag{17}
\]
It has displacement
\[
 d_{N,k}=(\underbrace{-L,\ldots,-L}_{k-1},1,0,\ldots,0).
 \tag{18}
\]
In particular every (16) and (17) has **strictly positive displacement in the reverse lexicographic order**: order \(\alpha,\alpha'\in\mathbb N_0^n\) by the highest coordinate in which they differ, with the larger coordinate giving the larger tuple. This order is a well-order (lexicographically compare the nonnegative integers in order \(n,n-1,\ldots,1\)); every nonempty subset has a least element, by sequential minimization of these finitely many coordinates. Note that the set of predecessors of a point need not be finite. We will not use such a false finiteness assertion. Both (16)–(17) strictly increase this order whenever their matrix action is nonzero, since the highest changed coordinate increases by one.

At the distinguished \(h=1/N\), (17) moreover has the exact additional property: it annihilates any state whose first \(k-1\) coordinates are not all \(B\); otherwise it resets them all to \(A\), raises the \(k\)-th coordinate by one, and leaves the rest unchanged, with positive coefficient from (6) and (8) for all steps in the box. This follows from the exact tensor property of the Weyl transform on product symbols.

## 5. The analytic fixed symbol class

Choose a closed tube of width, say, 2 in each of the \(2n\) complex coordinates. Applying (12) to each reset factor, and the direct Gaussian bounds to \(g,f\), there exist constants \(K_n\ge1,\ c_n\ge1\) such that every \(t_{N,k}\) with \(N\ge2\) satisfies
\[
 |t_{N,k}(X)|\le K_n e^{c_nN}e^{-|\operatorname{Re}X|^2/4}
 \quad\text{on the closed tube of width 2}.
 \tag{19}
\]
The constants can be chosen uniform over \(k\le n\), since there are only finitely many factors and \(k\le n\). The main step has the same Gaussian decay with a fixed bound independent of \(N\). On the smaller closed tube of width 1, all derivatives have the same exponential-in-\(N\) estimate with derivative-dependent constants by the Cauchy estimate and a slightly enlarged Gaussian constant. This also gives bounds for all fixed Schwartz seminorms on real phase space.

Fix an attenuation exponent \(D_0>c_n+2\), and set \(\gamma_N=e^{-D_0N}\). Fix once and for all a step scale \(a>0\) large enough that
\[
  \frac{a b_n}{1+4n}\ge e^{D_0+3}.
 \tag{20}
\]
For any strictly increasing sequence of integers \(N_j\ge3\) and any choices \(|\eta_{j,k}|\le1\), the symbol
\[
 t(X)=a\left[t_1(X)+
       \sum_{j=1}^\infty\gamma_{N_j}
            \sum_{k=2}^n \eta_{j,k}t_{N_j,k}(X)\right]
 \tag{21}
\]
is a fixed analytic rapidly decreasing symbol: the series converges absolutely and uniformly on the closed tube of width 2 by (19), and uniformly in every Gaussian-weighted seminorm on smaller tubes. In particular \(\|t\|_{L^\infty(\mathbb R^{2n})}\) is bounded by a single number independent of all choices in (21), as follows from the full geometric tail summed over all integers \(N\ge3\). This gives a fixed \(C>1\) large enough that \(C-\sup |t|\ge1\) simultaneously for every choice of (21). We use this one \(C\) throughout. It follows that (2) holds for every choice and each finite partial sum.

We will also use the standard uniform semiclassical boundedness estimate for symbols with bounded derivatives (Calderón–Vaillancourt). To avoid any dependence on the precise choice of derivative seminorm, one can instead use the exact Weyl Hilbert–Schmidt identity for Schwartz symbols,
\[
 \|a_h^w\|\le \|a_h^w\|_{HS}=(2\pi h)^{-n/2}\|a\|_{L^2(\mathbb R^{2n})}.
 \tag{22}
\]
This follows by Plancherel in the difference variable of the Weyl integral kernel and the determinant-one midpoint/difference change of variables. For every fixed \(h>0\), (19), (22) imply
\[
 \left\|a\gamma_N \sum_{k=2}^n\eta_k(t_{N,k})_h^w\right\|
 \le C_h e^{-2N},\qquad |\eta_k|\le1 ,
 \tag{23}
\]
possibly increasing the fixed constant \(C_h\). This suffices for all tail-stability arguments. No uniform-in-\(h\) smallness of the future sums is asserted at arbitrary intermediate scales; only smallness in any previously fixed finitely many scales is required.

## 6. Exact spectrum and resolvent expansion

Let \(T_h=t_h^w\) of any symbol (21), finite or infinite. All its entries in the Hermite basis are strictly increasing in the reverse lexicographic order. This holds for finite sums by (15)–(18); for infinite sums take norm limits at fixed \(h\) using (22), and hence entrywise limits. Furthermore \(T_h\) is bounded, in fact Hilbert–Schmidt. Let
\[
 D_h=C+\sum_{i=1}^n\mathcal H_{h,i},\qquad
 D_h\Phi_{\alpha,h}=d_{\alpha,h}\Phi_{\alpha,h},\quad
 d_{\alpha,h}=C+h(2|\alpha|_1+n).
\tag{24}
\]
Then \(P_h=D_h-T_h\) is closed on \(D(D_h)\).

For every \(z\notin\sigma(D_h)\) set \(K_h(z)=(D_h-z)^{-1}T_h\). It is compact (even without compactness of \(T_h\), since \((D_h-z)^{-1}\) is compact), and strictly reverse-lex raising. It is quasinilpotent. In fact if \(K_h(z)u=\lambda u\), \(\lambda\ne0\), choose the least index \(\alpha\) with nonzero coefficient of \(u\). The \(\alpha\)-row of \(K_h(z)u\) involves only coefficients with index strictly smaller than \(\alpha\), hence is zero, whereas the \(\alpha\)-row of \(\lambda u\) is nonzero. This is impossible. The row may involve infinitely many predecessor indices, but the row pairing with \(u\in\ell^2\) converges by boundedness and every contributing coefficient of \(u\) is zero. Since \(K_h(z)\) is compact, any nonzero spectral value would be an eigenvalue; its spectrum is therefore contained in \(\{0\}\).

Consequently \(I-K_h(z)\) is invertible. On \(D(D_h)\),
\[
 P_h-z=(D_h-z)(I-K_h(z)).
\]
The inverse is
\[
 (P_h-z)^{-1}=(I-K_h(z))^{-1}(D_h-z)^{-1}
       =\sum_{m=0}^\infty K_h(z)^m(D_h-z)^{-1}
 \tag{25}
\]
with the series converging in norm by the spectral-radius formula. Indeed \(r(K_h(z))=0\) implies \(\|K_h(z)^m\|^{1/m}\to0\). The inverse maps the Hilbert space into \(D(D_h)\): if \(u=(I-K_h(z))^{-1}(D_h-z)^{-1}v\), then \(u=(D_h-z)^{-1}v+K_h(z)u\), and both terms lie in the domain. Thus (25) is a genuine operator inverse, not merely a formal matrix inverse. It is compact, being a bounded factor times the compact diagonal inverse. This proves compact resolvent and the inclusion \(\sigma(P_h)\subseteq\sigma(D_h)\) for all \(h>0\).

For the reverse inclusion including algebraic multiplicities use the family \(D_h-sT_h\), \(s\in[0,1]\). The same argument gives invertibility at every point outside \(\sigma(D_h)\) and all \(s\). For each distinct \(\Lambda\in\sigma(D_h)\) choose a small circle centered at \(\Lambda\) containing no other diagonal value, for example radius \(h/2\). The associated Riesz projections are norm continuous in \(s\), by the resolvent identity uniformly along the compact contour and parameter interval. Each has finite rank (compact resolvent), whose value is constant in \(s\) by the elementary distance-less-than-one criterion for projections. At \(s=0\) the rank is exactly the number of Hermite labels with \(|\alpha|_1=\ell\), namely \({\ell+n-1\choose n-1}\) if \(\Lambda=C+h(2\ell+n)\). Since the spectrum inside that circle for any \(s\) can consist only of \(\Lambda\), the same rank is its algebraic multiplicity at \(s=1\). This proves (3).

This argument uses neither a finite-dimensional truncation nor a claim that all entries above a diagonal vanish in an enumeration with finite predecessor sets. The lexicographic well-order is enough in infinite dimensions. It also means that every future symbol addition of the allowed form preserves the exact whole spectrum, though it can greatly change the resolvent.

## 7. A long Hermite path and isolation of its coefficient

We now choose the previously arbitrary sequence and phases. For simplicity suppose \(n\ge2\); the \(n=1\) case is stated after the construction.

At a stage choose \(N\ge3,\ h=1/N\), and keep any finite earlier sum in (21) fixed. Add the new group with independent parameters \(\eta_2,\ldots,\eta_n\in\mathbb C\):
\[
 T_h(\eta)=a(t_1)_h^w
   +a\sum_{\text{earlier }N'}\gamma_{N'}
         \sum_{k=2}^n\eta_{N',k}(t_{N',k})_h^w
   +a\gamma_N\sum_{k=2}^n \eta_k(t_{N,k})_h^w.
\tag{26}
\]
The earlier values of \(\eta_{N',k}\) are any fixed values already chosen with modulus at most one. At this fixed \(h\) use \(z_*=C-1\) and
\[
 K(\eta)=(D_h-z_*)^{-1}T_h(\eta).
\]
It is compact and reverse-lex raising even for arbitrary complex \(\eta\); the quasinilpotence argument is independent of their sizes. Thus \(I-wK(\eta)\) is invertible for any \(w\in\mathbb C\), and its inverse depends holomorphically on all the parameters by the elementary analytic inverse theorem. For \(\eta\) in a closed product of unit circles and \(|w|=2\), its norm is bounded by a finite constant by compactness and continuity. The Cauchy coefficient formula in \(w\) therefore gives uniform convergence of the Neumann expansion (25) on those circles. This justifies extraction of Fourier coefficients term by term. More explicitly \(\|K(\eta)^m\|\le M\,2^{-m}\) there, where \(M\) bounds \((I-w K(\eta))^{-1}\) on \(|w|=2\). This estimate is for the fixed stage and scale only; \(M\) may be extremely large.

Let \(\alpha^0=(A,\ldots,A)\), \(\alpha^1=(B,\ldots,B)\) with \(A=N,B=2N-1,L=N-1\). Consider the scalar matrix element of the actual inverse,
\[
 F_N(\eta)=
 \langle \Phi_{\alpha^1,h},
 (D_h-T_h(\eta)-z_*)^{-1}\Phi_{\alpha^0,h}\rangle .
 \tag{27}
\]
We claim that the coefficient of the monomial
\[
 \prod_{k=2}^n\eta_k^{c_k},
 \qquad c_k=L N^{n-k}
 \tag{28}
\]
in the Taylor series of \(F_N\) at \(\eta=0\) is the contribution of exactly one path. It contains no earlier-stage carry. We give the full proof because it ensures that earlier symbols at their non-native scales cannot cause cancellation.

Each term in the Neumann expansion of (27) is a sum over paths in the Hermite lattice, with steps either the main displacement \(e_1\), a previous-stage carry \(d_{N',k}\), or a new-stage carry \(d_{N,k}\). For a finite stage there are finitely many possible displacements from each index, so for any fixed number of steps this sum is finite. Each path contributes the product of its matrix entries, divided by the respective diagonal entries \(d_{\alpha,h}-z_*\), including one at the starting index. Factors \(\eta_k\) record exactly the number of new carries of type \(k\). The phase-independent earlier coefficients can be arbitrary complex numbers. We extract the multivariable coefficient (28).

At coordinate \(n\), only carries of type \(n\) raise that coordinate by one, and it is never lowered by any step. Its total displacement from \(\alpha^0\) to \(\alpha^1\) is \(L\). Because (28) prescribes \(c_n=L\) new type-\(n\) carries, this saturates every necessary type-\(n\) step, and there can be no previous type-\(n\) carry in the path. Now proceed downwards. Suppose for every \(j>k\) all type-\(j\) carries are the required new ones with counts \(c_j\). Each lowers coordinate \(k\) by \(L\). Steps of type \(j<k\) leave coordinate \(k\) unchanged; each type-\(k\) carry adds one to it. Since the required overall coordinate displacement is \(L\), the total count of all type-\(k\) carries must be
\[
 L+L\sum_{j>k}c_j
 =L+L\sum_{j=k+1}^n L N^{n-j}
 =L N^{n-k}=c_k ,
 \tag{29}
\]
where \(L=N-1\). The prescribed new count again saturates it, so no earlier type-\(k\) step can occur. Inductively all earlier carries are excluded. For coordinate 1, the same calculation forces the number of main steps to be
\[
 c_1=L+L\sum_{j=2}^n c_j=L N^{n-1}.
\tag{30}
\]
Hence the total number of steps is exactly \(\sum_{k=1}^n c_k=N^n-1\), and the total number of carries is \(\sum_{k=2}^n c_k=N^{n-1}-1\). These counts required no bound on intermediate coordinates and used only exact displacement. They exclude arbitrary paths through very high labels involving small or large earlier scales.

At \(h=1/N\), every new carry acts as the specified endpoint reset of §4. We must still show that among paths with these exact counts and no earlier steps there is exactly one nonzero path. Use digits \(q_i=\alpha_i-A\) and start with all digits zero. The intended path is the standard integer counter in base \(N\) with coordinate 1 the least significant digit: increase the first digit if it is below \(L\), otherwise use the carry at the first coordinate \(k\) whose digit is below \(L\), provided all less significant digits equal \(L\), and reset the preceding digits to zero. This gives \(N^n-1\) steps and ends at all digits \(L\). Every step has nonzero matrix coefficient by (6), (8), (10), and the counts are (28)–(30).

For uniqueness, consider any nonzero path from \(\alpha^0\) to \(\alpha^1\) using only the main and the new carries. No coordinate can ever exceed \(B\): for a coordinate \(i\), the only operations that decrease it are higher carries, and a new higher carry requires that coordinate to be **exactly** \(B\) beforehand. Once the coordinate exceeds \(B\), its own step can only increase it, lower steps leave it unchanged, and higher carries cannot act nontrivially; thereafter it remains at least that value, making the final value \(B\) impossible. Conversely no coordinate can go below \(A\), because each reset goes exactly to \(A\), and all other changes are positive or zero. Therefore every nonzero contributing path stays inside the box \([A,B]^n\). If the lowest digit is less than \(L\), the only possible next step in that box is the main step, since every higher carry requires it to equal \(L\). If it equals \(L\), the main would leave the box, and the correct first higher digit not equal to \(L\) is forced: a lower-index carry would increase a digit already at \(L\), and a higher-index carry would require that first smaller digit to equal \(L\). Thus the path is uniquely the counter just described. This proves the coefficient claim.

Along the unique path the diagonal denominators obey
\[
 1\le d_{\alpha,h}-z_*
   =1+\sum_{i=1}^n h(2\alpha_i+1)\le 1+4n .
\tag{31}
\]
The step matrix coefficient before attenuation and before the factor \(a\) is at least \(b_n\) for every step in the box, by (9) and the reset coefficient 1. The coefficient of the monomial (28) is consequently a positive real number with lower bound
\[
 \begin{split}
 |[\eta_2^{c_2}\cdots\eta_n^{c_n}] F_N|
 &\ge\frac1{1+4n}
        \left(\frac{a b_n}{1+4n}\right)^{N^n-1}
        \gamma_N^{N^{n-1}-1}\\
 &\ge \frac1{1+4n}
       \exp((D_0+3)(N^n-1)-D_0N(N^{n-1}-1))\\
 &=\frac1{1+4n}\exp(3N^n+D_0 N-D_0-3).
 \end{split}
\tag{32}
\]
There is no factor of the factorial of a path count here: the coefficient belongs to exactly one product in the ordinary Neumann series. The first denominator in the bound is for the starting point, and each step has one denominator at the arrival point. The large fixed scale \(a\) in (20) deliberately compensates the attenuation \(e^{-D_0N}\) of each carry; that attenuation is needed to obtain a fixed analytic symbol. Its logarithmic cost is of order \(N^n\), not larger, because carries constitute only \(N^{n-1}-1\) of the \(N^n-1\) steps.

Since the monomial is a Fourier coefficient of the function \(F_N\) on the product of unit circles, its absolute value is bounded above by \(\max_{|\eta_2|=\cdots=|\eta_n|=1}|F_N(\eta)|\). This is just the torus integral with the unit-modulus conjugate monomial. Hence for each stage and any fixed earlier choices there exist phases of modulus one for the new symbols for which the **actual resolvent** matrix element is at least the lower bound (32). This makes no assumption of positivity for the earlier stage operators at this \(h\). It avoids the generally incorrect argument that their contributions cannot interfere with a single chosen path in the full inverse. They cannot interfere with this particular Fourier coefficient because of (29)–(30).

In particular, for all sufficiently large \(N\), the lower bound in (32) exceeds \(2\exp(2N^n)\), and we may choose the new phases to obtain
\[
 \left\|(D_h-T_h(\eta)-z_*)^{-1}\right\|
    \ge 2\exp(2N^n).
\tag{33}
\]
This threshold is available uniformly for every finite earlier sum.

If \(n=1\), use only the main symbol \(a t_1=a g\) and no carries or phase choices. The unique path from \(A=N\) to \(B=2N-1\) has \(N-1\) main steps. The same denominator bound and scale choice give at least \((1+4)^{-1}e^{(D_0+3)(N-1)}\), which exceeds \(2 e^{2N}\) for large \(N\). There are no possible alternate displacements, and (25) contains exactly this path in this matrix element. Thus one fixed Gaussian-weighted raising symbol already suffices in dimension 1. Formula (3) holds in precisely the same manner.

## 8. Choosing the scales once, and preserving all recorded bounds

For \(n\ge2\), it remains to choose a single infinite sequence of \(N_j\) and phases such that all the lower bounds survive in the final fixed analytic symbol. Start with \(N_1\) sufficiently large for (33), and choose the phases of that group by §7. Denote the finite symbol through group \(j\) by \(t^{[j]}\), its resolvent at \(h_j=1/N_j,z_*\) by
\[
 \mathcal Q_j=(D_{h_j}-(t^{[j]})_{h_j}^w-z_*)^{-1},
 \qquad M_j=\|\mathcal Q_j\|.
\]
These are finite norms by §6, and (33) ensures \(M_j\ge2e^{2N_j^n}\). Suppose all groups through \(j\) have been chosen. Choose \(N_{j+1}>N_j\) sufficiently large that for every previously recorded \(1\le i\le j\), the norm of the new group at \(h_i\), uniformly over its allowed unit-modulus phases, is at most
\[
 \frac{2^{-(j+1)}}{4(1+M_i)} .
\tag{34}
\]
This is possible by (23) and the finiteness of the list. Having chosen \(N_{j+1}\), apply §7 to that stage (with all earlier groups fixed) to select its phases and obtain (33) there. Inductively this gives an infinite integer sequence and one set of phases. The construction is an existence argument; we do not require a closed formula for the selected integers or phases.

Take \(t\) to be the **single fixed symbol** (21) determined by these choices. For a previously recorded scale \(h_i\), the tail bounded by (34) and the absolute convergence in (22) gives
\[
 \|\Delta_i\|:=\|(t-t^{[i]})_{h_i}^w\|
 \le \frac{1}{4(1+M_i)}\sum_{\ell=i+1}^\infty 2^{-\ell}
 \le \frac1{4(1+M_i)} .
\tag{35}
\]
In particular, \(\|\mathcal Q_i\Delta_i\|\le1/4\). The inverse identity on the common oscillator domain gives
\[
 (P_{h_i}-z_*)^{-1}
      =(I-\mathcal Q_i\Delta_i)^{-1}\mathcal Q_i .
\]
More simply, \(\mathcal Q_i=(I-\mathcal Q_i\Delta_i)(P_{h_i}-z_*)^{-1}\), so
\[
 \|(P_{h_i}-z_*)^{-1}\|
 \ge\frac{M_i}{1+\|\mathcal Q_i\Delta_i\|}
 \ge\frac45 M_i .
\tag{36}
\]
The identity is legitimate because \(\mathcal Q_i\) maps into the domain and \(\Delta_i\) is bounded; alternatively invert \(I-\mathcal Q_i\Delta_i\) by Neumann series and use the closed-operator factorization. Thus the final fixed symbol has all the recorded exponential lower bounds, not merely those of scale-specific auxiliary operators. Combining (33) and (36) yields (4) even with exponent constant 2 after increasing the lower threshold for \(N_i\), and certainly with the stated constant 1. In dimension 1 choose any increasing integers large enough and use the same fixed main symbol without tails.

The final symbol is analytic and rapidly decreasing in its nonquadratic component by §5. The exact spectral statement at every \(h>0\) was proved for arbitrary allowed sums (21) in §6. Therefore no spectral perturbation approximation or limit of spectra is needed to keep the point \(z_*\) at fixed distance from the spectrum. This finishes Theorem 1.


### Corollary 3. The same sharp growth with an entirely simple real spectrum

For every fixed vector of strictly positive frequencies \(\omega=(\omega_1,\ldots,\omega_n)\), replace the diagonal part of (2) by
\[
 C+\sum_{i=1}^n\omega_i(x_i^2+\xi_i^2).
\tag{37}
\]
There is a fixed analytic rapidly decreasing perturbation of this symbol satisfying the same resolvent lower bound (4) at \(z_*=C-1\), with
\[
 \operatorname{Re}p(X)\ge1+\sum_i\omega_i I_i,\qquad
 \sigma(P_h)=\left\{ C+h\sum_i\omega_i(2\alpha_i+1):
                   \alpha\in\mathbb N_0^n\right\}.
\tag{38}
\]
The algebraic multiplicity of each spectral point is exactly the number of labels \(\alpha\) giving it. In particular if \(\omega_1,\ldots,\omega_n\) are linearly independent over the rationals, the whole spectrum is simple for every \(h>0\), with the same simple spectrum as the anisotropic self-adjoint oscillator, while the dimension-order lower bound persists.

Indeed, leave the Hermite basis, the analytic step and reset symbols, the phase selections and the tail construction unchanged in form, and use instead \(D_h=C+\sum_i\omega_i\mathcal H_{h,i}\). Its inverse outside its spectrum is still compact and diagonal, since the positive frequencies tend to infinity in energy as \(|\alpha|_1\to\infty\). The lexicographic compact-operator argument and the spectral homotopy therefore hold verbatim. For each fixed \(h>0\) and fixed energy, only finitely many labels have energy in a bounded interval, because every \(\omega_i>0\); hence each distinct diagonal value admits its own small isolating contour. No uniform spacing between distinct values, either in the energy label or in \(h\), is required. If the frequencies are rationally independent, equality of two diagonal values implies \(\sum_i\omega_i(\alpha_i-\alpha_i')=0\), so \(\alpha=\alpha'\) and the homotopy rank is one.

In the counter box the only altered numerical bound is
\[
 1\le d_{\alpha,h}-z_*=1+h\sum_i\omega_i(2\alpha_i+1)
 \le 1+4\sum_i\omega_i .
\]
Choose the fixed step scale \(a\) using this latter constant in place of \(1+4n\) in (20), and choose \(C\) to dominate the new total perturbation bound. Equations (32)–(36) then follow with that replacement. In particular the spectral distance from \(z_*=C-1\) is \(1+h\sum_i\omega_i\ge1\). Rational independence is needed only for the simple-spectrum conclusion, not for the sharp bound or the stated multiplicities in the arbitrary positive-frequency case. This shows that high multiplicity of the diagonal oscillator was not the source of the resolvent instability.

## 9. Discussion of the mechanism and scope

The \(n\)-dimensional phase-space volume in the semiclassical regime produces on the order of \(h^{-n}\) Hermite states in the bounded-energy box. For standard quadratic non-self-adjoint operators, the nilpotent chains inside a fixed homogeneous degree are much shorter, and the refined resolvent bounds depend on the special algebraic structure; see [3]. Here we create a directed succession of length \(N^n-1\) through the whole inner box using only one local-in-mode raise and a controlled hierarchy of longer reset moves.

There are two technical reasons why the usual naive finite Jordan-block analogy is not enough for this question.

* A matrix whose dimension grows with \(h\) does not automatically arise from a single classical semiclassical symbol. Our rank-one reset symbols have fixed oscillator rotation characters and exponentially controlled analytic norm bounds. We sum them with exponentially attenuated coefficients to obtain one fixed full analytic symbol, not an \(h\)-dependent family. Exact covariance at all \(h\) keeps every term strictly triangular even away from its native parameter.
* Large matrix elements from one long path could cancel in the complete inverse; additionally, later scales could destroy the result at an earlier scale. The Fourier coefficient argument excludes all earlier carries for the chosen monomial by exact displacement counting, yielding exactly one nonzero path. Selection of phases gives a lower bound for the actual inverse, and explicit tail norms then preserve it upon all subsequent additions.

The resulting operators are globally elliptic, their spectrum is real and exactly the oscillator spectrum, and the resolvent bound is measured at a **fixed positive distance** from every spectral point. The point is not chosen near a multiple eigenvalue at an exponentially small distance, and no approximation of the spectrum is involved. These features distinguish the statement from the usual lower bounds obtained by constructing \(O(h^\infty)\) or exponentially small local pseudomodes and from conclusions only for finite-dimensional matrices.

The construction is not a local differential expression: its analytic decreasing part is genuinely pseudodifferential. It does not claim a sharp bound in restricted local Schrödinger classes, where additional estimates can be available. It also does not assert a fixed polynomial symbol or an \(h\)-uniform analytic symbol with arbitrary additional normalization constraints. The fixed polynomial-plus-analytic-Schwartz class in (2) is explicitly contained in the broad analytic elliptic semiclassical symbol class. The energy point and the shift \(C\) are allowed to be any fixed bounded numbers depending on the fixed symbol and dimension; they do not grow with the semiclassical sequence.

## 10. Primary sources and comparison

[1] M. Hitrik, *Upper bounds on the norm of the resolvent*, AIM workshop *Mathematical aspects of physics with non-self-adjoint operators*, 2015. Actual one-page primary problem statement downloaded from the non-self-adjoint open-problem registry: https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-14/2015-14_AIM_Hitrik_1.pdf . The question asks sharpness of the general upper bound of order \(\exp(O(h^{-n}))\) for a suitable semiclassical Weyl quantization \(p^w(x,hD_x)\), especially in dimension \(n\ge2\). It notes prevailing lower bounds from pseudomodes of superpolynomial or ordinary exponential type and the exceptional better-understood quadratic case. Theorem 1 gives a fixed analytic-symbol lower example in this stated general class.

[2] J. Viola, *Resolvent estimates for non-selfadjoint operators with double characteristics*, J. London Math. Soc. 85 (2012), 41–78, https://doi.org/10.1112/jlms/jdr060 ; author manuscript arXiv:0910.2511v2, https://arxiv.org/pdf/0910.2511 . Actual §2 Proposition 2.1, Eq. (2.3), printed pp. 6–7, contains the general dimension-dependent upper bound described above under \(p\in S(m)\), \(\operatorname{Re}p\ge0\) and real-part ellipticity at infinity. The proof uses a trace-class determinant method, and the text explicitly credits earlier methods. We use this upper bound only for comparison, not as a new result.

[3] M. Hitrik, J. Sjöstrand and J. Viola, *Resolvent estimates for elliptic quadratic differential operators*, Anal. PDE 6 (2013), 181–196, https://doi.org/10.2140/apde.2013.6.181 (arXiv:1109.4497). This is the direct quadratic antecedent cited by [1]; actual §4 discusses nilpotent structure on polynomial spaces and refined upper bounds. We do not claim a new sharp quadratic result.

[4] N. Dencker, J. Sjöstrand and M. Zworski, *Pseudospectra of semiclassical (pseudo-)differential operators*, Commun. Pure Appl. Math. 57 (2004), 384–415. This is the classical pseudomode source credited by [1], not reproduced here.

[5] Classical Hermite generating identity, Mehler's formula, and exact metaplectic covariance for Weyl quantization of the harmonic oscillator. For the general semiclassical symbol and Weyl calculus background see M. Zworski, *Semiclassical Analysis*, AMS, 2012. We gave the reset-symbol Gaussian calculation and used the exact spectral and phase selection rules in the proof; no priority claim for these classical identities or for the finite elementary counter itself.

An adjacent modern example is A. Arnal and P. Siegl, *Generalised Airy Operators*, arXiv:2208.14389v2, doi:10.1017/prm.2025.10056, concerning sharp high-energy resolvent growth for one-dimensional first-order models and optimality of certain Carleman-type abstract estimates. This is not the present fixed semiclassical analytic full-dimensional example.

Fresh scoped own-tree scan at 1390e1357 and live raw WRS 14,045 / AIRR 5,298 searches found no matching Hitrik dimensional sharpness theorem. Current primary searches returned [1]–[4] and related low-energy, Gevrey boundary-resolvent, generalized Airy and quadratic results, not the fixed analytic elliptic symbol construction with exactly oscillator spectrum and full-dimensional lower bound at fixed spectral distance. Three independent mathematical cold reconstructions checked the frozen core (39,380 bytes); both independent peers also checked the positive-frequency extension (integrated 41,961 bytes), including simple-spectrum contours. The exact finite combinatorial/algebraic diagnostic `check-hermite-counter.py` and its accompanying output verify 19 Mehler rational identities, 225 character checks, and 15 finite counter/coefficient cases allowing all earlier shorter carry displacements inside the box. These are supplementary diagnostics, not a verification substitute for the infinite-dimensional analytic proof.

