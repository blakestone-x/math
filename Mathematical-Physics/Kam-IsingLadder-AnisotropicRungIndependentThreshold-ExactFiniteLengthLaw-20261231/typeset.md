# Rung-independent real-zero threshold and exact finite-length collision asymptotics for anisotropic antiferromagnetic Ising ladders

Blake Stone — mathematical research note, 31 December 2026

## Abstract

Kam's equal-coupling transfer-matrix theorem gives an exact real-negative-zero temperature threshold for two closed antiferromagnetic Ising chains. We generalize it to arbitrary independent positive leg and rung coupling strengths (the two legs have equal coupling). The sharp temperature above which all zeros are real negative and simple, uniformly in every even length, is independent of the strength of the antiferromagnetic rung coupling, provided it is nonzero:
\[
                       k_BT_*=\frac{4|J_{\rm leg}|}{\log2}.
\]
Below this temperature, for each fixed positive rung coupling, all sufficiently long even ladders have nonreal zeros. In particular the critical surface in the two independent Boltzmann weights is exactly \(a=1/\sqrt2\), with no restriction on the rung weight \(b\in(0,1)\). We also prove the explicit first two coefficients, with third-order error, of the highest collision along arbitrary analytic positive rung-weight dependence near the threshold (including every fixed physical anisotropy), and the entire local partition-function crossover. This demonstrates a rung-independent threshold but a rung-sensitive finite-length convergence rate. No uniformity as the rung coupling tends to zero or infinity is asserted.

## 1. Statement and model

Let \(a=e^{-2|J_{\rm leg}|/(k_BT)}\), \(b=e^{-2|J_{\rm rung}|/(k_BT)}\), with \(0<a,b<1\). Both legs have the same antiferromagnetic coupling, but the rung coupling may be any strictly positive strength independently. We study the ladder closed periodically along its even length \(N\ge4\), with one bond per rung. Its transfer matrix is
\[
 T_{st}(a,b,z)=a^{\mathbf1[s_1=t_1]+\mathbf1[s_2=t_2]}
                    b^{\mathbf1[t_1=t_2]} z^{t_1+t_2},
 \qquad s,t\in\{0,1\}^2,
 \qquad F_N(a,b,z)=\operatorname{tr}T(a,b,z)^N.
\tag{1}
\]
Here \(z=e^{2h/(k_BT)}\). All coefficients are real for real \(a,b\); the polynomial has degree \(2N\), positive leading and constant coefficients, and reciprocity \(F_N(a,b,z)=z^{2N}F_N(a,b,1/z)\). This is the independent-coupling extension of [Kam], Eq. (9.1), where \(a=b\).

**Theorem 1 (exact two-weight threshold).** Put \(a_0=1/\sqrt2\).
For all \(a_0\le a<1\), every \(0<b<1\), and every even \(N\ge4\), all \(2N\) zeros of (1) are real negative and simple. For every fixed \(0<a<a_0,\ 0<b<1\), \(F_N(a,b,\cdot)\) has nonreal zeros for all sufficiently large even \(N\). Thus \(a_0\) is the exact boundary of the property uniform over all even lengths, independently of \(b\). The assertion below threshold is for fixed \(a,b\); a finite individual ladder can still have all-real zeros below \(a_0\).

For a physical fixed coupling ratio \(\gamma=|J_{\rm rung}|/|J_{\rm leg}|>0\), \(b=a^\gamma\) and the stated sharp temperature follows. There is no claim at \(b=1\), where the completely decoupled legs have repeated partition zeros, or \(b=0\).

**Theorem 2 (sharp finite-length approach).** Let \(b=b(a):(0,1)\to(0,1)\) be continuous, real analytic in a neighborhood of \(a_0\). For sufficiently large even \(N\), the largest \(a\) for which \(F_N(a,b(a),z)\) has a real multiple zero exists; denote it by \(a_{\max}^{(b)}(N)\). Put
\[
 b_0=b(a_0),\quad Q=b_0^2,\quad Q'=\left.\frac{d}{da}b(a)^2\right|_{a_0},
 \quad A=\frac{2\sqrt2(1-Q)}{1+Q},\quad
 c=\frac{2b_0(1-Q)}{1+Q}.
\tag{2}
\]
Define
\[
 {\cal{H}}=\frac{1-Q}{1+Q}(40-4A^2)
                      -\frac{16\sqrt2 Q'}{(1+Q)^2},\quad
 E=\frac{b_0(1-Q)^2}{2(1+Q)^2},
\]
\[
 \kappa_*=\frac{\log2}{A},\qquad
 d_*=\frac{\,{\cal{H}}\kappa_*^2/4+
                             E((\log2)^2+\pi^2)/c\,}{A}.
\tag{3}
\]
Then
\[
        a_0-a_{\max}^{(b)}(N)
              =\frac{\kappa_*}{N}+\frac{d_*}{N^2}+O(N^{-3}).
\tag{4}
\]
The constants and remainder are for the fixed function \(b\). In physical anisotropy \(b(a)=a^\gamma\), \(Q=2^{-\gamma}\), \(Q'=2\sqrt2\gamma Q\), and
\[
          \lim_{N\to\infty}N(T_*-T_{\max})
                           =T_*\frac{1+2^{-\gamma}}{1-2^{-\gamma}}.
\tag{5}
\]

At the same time, with real fixed \(\kappa\), complex \(\xi\) and the scalings
\[
          a=a_0-\kappa/N,\quad b=b(a),\quad
          t=b(a)^{-1}+\xi/N^2,\quad p=(1-a^2)t,
\]
there is the entire crossover
\[
  p^{-N}F_N(a,b,-t)
       \longrightarrow
       1+2e^{-A\kappa}\cosh\sqrt{A^2\kappa^2-c\xi}
\tag{6}
\]
locally uniformly in complex \(\xi\) and compact real \(\kappa\), through even \(N\). The limit has real simple zeros for \(\kappa<\kappa_*\), real double zeros at equality, and nonreal simple zeros for \(\kappa>\kappa_*\), with convergence of finite scaled zeros counted with multiplicity on any bounded region whose boundary avoids limit zeros.

For \(\gamma=1\), (2)–(4) reduce to the companion equal-coupling theorem,
\[
             \kappa_*=\frac{3\log2}{2\sqrt2},\qquad
             d_*=\frac{\pi^2-6(\log2)^2}{8\sqrt2}.
\]
Kam's original theorem is precisely the qualitative isotropic predecessor. Our conclusions concern equal legs with arbitrary antiferromagnetic rungs; unequal leg couplings, periodic vertical double bonds interpreted differently, and larger widths are not assumed covered.

## 2. Exact transfer algebra for independent weights

For clarity order the rung basis as \(00,01,10,11\). Then
\[
 T=\begin{pmatrix}
 a^2b&az&az&bz^2\\
 ab&a^2z&z&abz^2\\
 ab&z&a^2z&abz^2\\
 b&az&az&a^2bz^2
 \end{pmatrix}.
\tag{7}
\]
The chain-antisymmetric vector \((0,1,-1,0)\) has eigenvalue \(\mu=(a^2-1)z\). The symmetric subspace consists of vectors \((u,v,v,w)\), and applying (7) gives its three-by-three block
\[
      \begin{pmatrix}
 a^2b&2az&bz^2\\
 ab&(1+a^2)z&abz^2\\
 b&2az&a^2bz^2
 \end{pmatrix}.
\]
With \(z=-t,\ p=(1-a^2)t,\ W=t+t^{-1}\), the remaining eigenvalues divided by \(p\) are the roots of
\[
 P(x;a,b,t)=x^3+
   \frac{1+a^2-a^2b W}{1-a^2}x^2
   +\frac{a^2b W-b^2(1+a^2)}{1-a^2}x-b^2 .
\tag{8}
\]
The odd eigenvalue divided by \(p\) is 1. Formula (8) follows by expanding the three-by-three determinant; the included symbolic replay also checks it from (7). The key identities are
\[
 \partial_WP=\frac{a^2b}{1-a^2}x(1-x),\qquad
 P(0)=-b^2,\quad P(1)=\frac{2(1-b^2)}{1-a^2}>0,
\]
\[
 P(-1)=\frac{2a^2(1+b^2-bW)}{1-a^2}
      =\frac{2a^2(t-b)(1-bt)}{(1-a^2)t}.
\tag{9}
\]
The product of the three roots is \(b^2\). On the special field \(t_0=1/b\), (8) factors as
\[
 P(x;a,b,t_0)=(x+1)(x^2+D x-b^2)=(x+1)(x+R)(x-S),
\]
\[
 D=\frac{a^2(1-b^2)}{1-a^2},\qquad
 R=\frac{D+\sqrt{D^2+4b^2}}2,\quad S=\frac{b^2}{R}.
\tag{10}
\]
Thus \(R>b>0,\ 0<S<b<1\). Moreover \(R\ge1\) if and only if \(1-D-b^2\le0\), equivalently \(a^2\ge1/2\), independently of \(b\). This simple factorization is the mechanism behind the rung-independent threshold. At \(a=a_0\), \(P=(x+1)^2(x-b^2)\).

In a real-\(t\) interval where the cubic has a conjugate nonreal pair, let \(s\in(0,1)\) be its unique real root and \(r\) the pair's modulus. The root is in \((0,1)\) by (9). The other normalized roots give \(P_x(s)>0\); since \(dW/dt>0\) for \(t>1\), implicit differentiation and (9) give \(ds/dt<0\), \(dr/dt>0\) there, with \(r=\sqrt{b^2/s}\). Moreover for any such interval at \(t>t_0\), \(P(S;a,b,t)>0\) by (9)–(10), so \(s<S\) and \(r>\sqrt R\). Finally for \(x<0\), \(P\) decreases strictly with increasing \(t>1\). Once the cubic has a nonreal pair it satisfies \(P(x)<0\) for every \(x<0\) because its sole real root is positive. Thus negative real roots cannot reappear at larger \(t\).

## 3. Proof of the global threshold

For \(1\le t<t_0=1/b\), (9) gives \(P(-1)>0,\ P(0)<0,\ P(1)>0\). There is one root in each \((-\infty,-1),(-1,0),(0,1)\), so all roots are real. At \(t_0\) they are real by (10). At all sufficiently large \(t\), \(P(2)<0\) by (8), while \(P(0)<0<P(1)\) and \(P(+\infty)>0\), giving three positive real roots. The number of negative roots must therefore change from two to zero. The set of parameters with a nonreal conjugate pair is a finite union of bounded open intervals, since the discriminant is a rational function of \(t\), polynomial after clearing nonzero denominators and not identically zero. There is a component \((l,r_0)\subset(t_0,\infty)\) with the pair meeting as a negative double root at \(l\) (possibly \(l=t_0\)) and a positive double root at \(r_0\). To justify this, consider the first interval where a nonreal pair occurs to the right of \(t_0\). Its left endpoint has two negative roots before the pair forms, since negative roots cannot change sign without crossing zero. At the right endpoint negative roots cannot reappear by the preceding monotonicity; no root is zero. Both endpoints have all roots real by continuity. The phase \(\phi\) of the upper normalized root is consequently continuous between limits \(\pi\) and 0.

If \(a\ge a_0\), on the whole component the modulus \(r>\sqrt R\ge1\) and \(s<S<1\). The exact trace is
\[
                   p^{-N}F_N(a,b,-t)=1+s^N+2r^N\cos(N\phi).
\tag{11}
\]
For \(k=1,\ldots,N-1\) take the largest \(v_k\in(l,r_0)\) with \(\phi(v_k)=k\pi/N\). These exist, are strictly ordered \(l<v_{N-1}<\cdots<v_1<r_0\) by the intermediate value theorem and the right endpoint limit, and the trace signs are alternating: positive for even \(k\), negative for odd \(k\) because \(2r^N>1+s^N\). At both endpoints the even powers of the real eigenvalues give positive trace. Thus \(N\) distinct real negative zeros have \(|z|>t_0>1\). Spin-flip reciprocity gives \(N\) additional zeros of \(|z|<1\); degree \(2N\) forces all simple and real. This is Kam's sign-count mechanism extended by the independent-weight identity (10).

If \(a<a_0\), (10) gives \(R<1\) and \(S<1\). The root \(-1\) of the cubic at \(t_0\) is simple because \(R\ne1\). Let \(x(t)\) be its analytic branch in a complex neighborhood of \(t_0\). Implicit differentiation gives
\[
                 x'(t_0)=
        \frac{2a^2b(1-b^2)}{(1-a^2)(1-R)(1+S)}>0 .
\tag{12}
\]
This uses \(dW/dt=1-b^2\), (9) and (10). The other normalized roots remain uniformly of modulus less than one on a sufficiently small complex disc about \(t_0\). Evaluating at \(t=t_0+\zeta/N\), along even \(N\),
\[
       p^{-N}F_N(a,b,-t)\longrightarrow 1+e^{-x'(t_0)\zeta}
\]
locally uniformly in complex \(\zeta\). The limit has a simple nonreal zero at \(\zeta=i\pi/x'(t_0)\), so Hurwitz ensures a nonreal finite zero for every sufficiently large even \(N\). This proves the sharp two-weight threshold.

## 4. Critical derivatives along an analytic weight curve

Now let \(b=b(a)\), \(\eta=1/N\), \(a=a_0-\kappa\eta\), \(t=t_0(a)+\xi\eta^2\), where \(t_0(a)=1/b(a)\). Define \(Q,Q',A,c,{\cal{H}},E\) as in (2)–(3). We verify the exact Taylor constants needed for the second-order law.

Let \(f(a)=\log R(a,b(a))\), \(q(a)=b(a)^2\), \(g(a)=a^2/(1-a^2)\). By (10),
\[
                 e^f-qe^{-f}=g(1-q).
\]
At \(a_0\), \(f=0,\ g=1,\ g'=4\sqrt2,\ g''=40\). Differentiation once gives \(f'=4\sqrt2(1-Q)/(1+Q)=2A\). Differentiation twice at this point gives
\[
             (1+Q)f''=(1-Q)(40-(f')^2)-2(4\sqrt2+f')Q'.
\]
The coefficient of \(Q''\) cancels because \(g=e^{-f}=1\) there. Substituting \(f'=2A\) proves
\(f''={\cal{H}}\).

The positive normalized root \(s(a,t)\), with \(b=b(a)\), is analytic near the critical point, because \(P_x(Q)=(1+Q)^2>0\). At \(t_0(a)\) it is \(S(a,b)\), and its field derivative at criticality is
\[
                       s_t=-\frac{b_0 Q(1-Q)^2}{(1+Q)^2}.
\tag{13}
\]
Indeed (9) yields \(P_t(Q)=b_0 Q(1-Q)^2\). For the negative pair, (9) gives \(P_t(-1)=-2b_0(1-Q)\) at criticality. Inserting \(x=-1+\eta u\) in (8)–(10) thus leads to
\[
 \eta^{-2}P(-1+\eta u;a,b(a),t_0(a)+\xi\eta^2)
      \longrightarrow -(1+Q)\big[u(u-2A\kappa)+c\xi\big].
\tag{14}
\]
In fact the divided expression is analytic at \(\eta=0\): the factorization (10) at \(\xi=0\) has two factors of \(\eta\), and the remaining change in \(t\) has order \(\eta^2\). It converges uniformly on bounded parameters with error \(O(\eta)\).

Exactly as in the equal-coupling companion, the bounded roots of the divided polynomial converge as an unordered pair to \(u_\pm=A\kappa\pm\sqrt{A^2\kappa^2-c\xi}\) by Rouché, on a sufficiently large fixed circle in \(u\) for any compact parameter set. The remaining cubic root tends uniformly to \(Q<1\), giving exponentially decaying contribution to the trace. The normalized powers \((-1+\eta u)^N=(1-\eta u)^N\) for even \(N\) converge uniformly to \(e^{-u}\) on bounded \(u\). This proves (6), also at repeated roots without making any diagonalizability assumption. The zero descriptions follow from \(\cosh v=-e^{A\kappa}/2\) with \(v^2=A^2\kappa^2-c\xi\). If the magnitude of the right side is below one, \(v\) is purely imaginary, with nonzero sinh; at magnitude one \(v=(2j+1)i\pi\) and it is double; above one \(v=\pm\operatorname{arcosh}(e^{A\kappa}/2)+(2j+1)i\pi\) and the corresponding squared values are nonreal and simple. Passage from \(v\) to \(v^2\) preserves these multiplicities because \(v\ne0\) at the listed zeros.

## 5. First phase, uniform sign count, and actual double zero

For \(\kappa\) in any fixed compact interval \(0\le\kappa\le K\), \(K>\kappa_*\), set \(\xi_0(\kappa)=(A^2\kappa^2+\pi^2)/c\). At these parameter values the two limiting scaled roots in (14) are simple \(A\kappa\pm i\pi\). The implicit function theorem applied to the divided expression gives a smooth branch \(u_+\) near the upper root, uniformly over compact \(\kappa\), by covering the compact set with local analytic charts (the upper roots agree on overlaps). Put \(x_+=-1+\eta u_+\) and \(\phi=\arg x_+\in(0,\pi)\). For small real \(\eta>0\),
\[
 \theta_\eta=(\pi-\phi)/\eta
          =-\eta^{-1}\operatorname{Im}\log(1-\eta u_+)
 \longrightarrow \sqrt{c\xi-A^2\kappa^2}
\]
smoothly at zero, with \(\partial_\xi\theta_0=c/(2\pi)>0\) along \(\xi_0\). The real implicit function theorem, again uniformly over compact \(\kappa\), gives \(\xi_\eta(\kappa)=\xi_0(\kappa)+O(\eta)\) where \(\theta_\eta=\pi\). Thus the local sample \(t=t_0+\eta^2\xi_\eta\) has phase \(\phi=(N-1)\pi/N\).

By (13) and analyticity along the moving \(t_0(a)\),
\[
       s=S(a,b(a))+s_t\,\xi\eta^2+O(\eta^3).
\]
The pair modulus satisfies \(\log r=\frac12\log(b(a)^2/s)\); using (10), \(f'(a_0)=2A\), and \(f''(a_0)={\cal{H}}\), it follows that
\[
        \eta^{-1}\log r
             =-A\kappa+\eta\big({\cal{H}}\kappa^2/4+E\xi\big)+O(\eta^2).
\tag{15}
\]
All errors in these statements are uniform on the required compact parameter sets. At the local phase sample, put \(B(\kappa)={\cal{H}}\kappa^2/4+E\xi_0(\kappa)\); then
\[
        \log(2r^N)=\log2-A\kappa+\eta B(\kappa)+O(\eta^2).
\tag{16}
\]
Notice that \(d_*=B(\kappa_*)/A\) exactly as in (3).

The component of nonreal-pair parameters \(t>t_0\) containing the local sample has left endpoint where the pair is negative, and right endpoint where it is positive: as in Section 3, no negative root can occur after the sample, and the interval from \(t_0\) to the sample has size \(O(\eta^2)\) where two roots stay near \(-1\), the other near \(Q\). The component is bounded because the cubic has positive real roots for large \(t\). Thus this is a complete \(\pi\)-to-0 phase interval. All largest phase samples \(v_k\), \(k=1,\ldots,N-1\), lie at or after the local sample where \(\phi=(N-1)\pi/N\). Monotonicity of \(r\) and \(s\) in Section 2 gives at each of them a modulus at least the local sample modulus and \(s\le S(a,b)\le q_1<1\), uniformly for \(a=a_0-\kappa\eta,\ 0\le\kappa\le K\) and small \(\eta\), since \(S\to Q<1\).

For sufficiently large fixed \(C_0>0\), let \(K_\eta=\kappa_*+d_*\eta-C_0\eta^2\). The polynomial part of (16) is decreasing for \(0\le\kappa\le K_\eta\), since its derivative is \(-A+\eta B'(\kappa)\) and \(B'\) is bounded. At \(K_\eta\) the order \(\eta\) term cancels by \(A d_*=B(\kappa_*)\); the remaining value including the uniform error is \(A C_0\eta^2+B'(\kappa_*)d_*\eta^2+O(\eta^2)+O_{C_0}(\eta^3)\), with the uniform \(O(\eta^2)\) independent of the fixed \(C_0\). Choosing \(C_0\) large yields a positive uniform lower bound \(c_0\eta^2\). Hence \(2r_{\rm local}^N>1+q_1^N\), since \(q_1<1\). The global sign count of Section 3 applies at every such parameter. Theorem 1 handles all \(a\ge a_0\). It follows that no larger real collision exists at \(a\ge a_0-K_\eta/N\), giving the lower bound on the deficit in (4).

For the matching upper bound, set \(\xi_*=\xi_0(\kappa_*)\). On a real neighborhood of \((0,\kappa_*,\xi_*)\), the two branches \(u_\pm\) are simple and analytic. For \(\eta>0\) put
\[
       G(\eta,\kappa,\xi)=1+s^{1/\eta}
                  +\exp(\eta^{-1}\log(1-\eta u_+))
                  +\exp(\eta^{-1}\log(1-\eta u_-)).
\tag{17}
\]
It extends smoothly to a full real neighborhood at \(\eta=0\): the logarithm quotients extend analytically, while \(s^{1/\eta}\) is jointly flat near zero \(\eta>0\) because \(s\) remains bounded between positive constants less than one, and is set to zero for \(\eta\le0\). For \(\eta=1/N,\ N\) even this is the exact normalized partition polynomial. At \(\eta=0\) it is (6). At \((0,\kappa_*,\xi_*)\) one has
\[
               G=G_\xi=0,\qquad G_\kappa=A>0,\qquad
               G_{\xi\xi}=(c/(2\pi))^2>0 .
\]
The derivative identities follow by expressing (6) near this real point as \(1+2e^{-A\kappa}\cos\sqrt{c\xi-A^2\kappa^2}\). The real implicit function theorem solves the two equations \(G=G_\xi=0\) by \(\kappa=\kappa(\eta),\ \xi=\xi(\eta)\), smooth near zero. At the fixed point \((\kappa_*,\xi_*)\), (15) and \(\theta_0=\pi\) yield \(G_\eta=-B(\kappa_*)\): in the two-root contribution \(2\exp((\log r)/\eta)\cos\theta_\eta\) the derivative of the cosine vanishes at \(\eta=0\), and the amplitude derivative is exactly the stated value. Therefore differentiating \(G=0\) gives
\[
                      \kappa(\eta)=\kappa_*+d_*\eta+O(\eta^2).
\]
For sufficiently large even \(N\), the resulting real \(a=a_0-\eta\kappa(\eta)\), \(z=-t_0(a)-\eta^2\xi(\eta)\) give a real double zero of the exact polynomial: (17) and its \(\xi\) derivative vanish, the second derivative is nonzero by continuity, and \(p\ne0,\ dz/d\xi=-\eta^2\ne0\). Thus a real collision exists at this parameter. The largest collision exists in the compact interval from this parameter to \(a_0\), because \(b(a)\) is continuous, polynomial coefficients are continuous with positive leading coefficient there, roots remain bounded, and the set of real multiple roots is closed under such limits. No real multiple root exists above \(a_0\). This matching collision gives \(a_0-a_{\max}^{(b)}(N)\le\kappa_*\eta+d_*\eta^2+O(\eta^3)\). Together with the global exclusion bound this proves (4).

For \(b=a^\gamma\), \(Q=2^{-\gamma},\ Q'=2\sqrt2\gamma Q\), and \(T'(a_0)=8\sqrt2|J_{\rm leg}|/[k_B(\log2)^2]\). Multiplying by \(\kappa_*\) establishes (5).

## 6. Source scope and checks

[Kam] Chon-Fai Kam, *Collisions of Lee–Yang zeros in the Ising antiferromagnet on coupled chains*, arXiv:2612.47278v1 (29 December 2026), https://arxiv.org/html/2612.47278v1 . Actual §9.1 Eq. (9.1) uses one common weight for legs and rungs, Lemma 9.1 factors the cubic for this case, and theorem 1.2 with §9.3 proves the exact uniform isotropic threshold. Our companion equal-coupling manuscript proves its sharp \(N^{-1}\) and \(N^{-2}\) coefficients. Here we extend the exact threshold and finite-length collision law to the independent anisotropic weights in (1). We credit the source's factorization framework and sign-count strategy.

Victor Matveev and Robert Shrock, *On properties of the Ising model for complex energy/temperature and magnetic field*, J. Phys. A 41 (2008), 135002, DOI10.1088/1751-8113/41/13/135002, https://arxiv.org/abs/0711.4639, are the earlier transfer-sector decomposition antecedent credited by [Kam]. Marco Mandap, *The Arc Threshold of the Two-Row Ising Torus*, arXiv:2611.04165v1, https://arxiv.org/html/2611.04165v1 , treats ferromagnetic doubled-row torus arc crossing, inverse-square rate and uniformity in circumference. Its actual §1.2 and §9 concern a different model and circle-arc boundary. Muhammad Sedik et al., *Yang-Lee zeros of certain antiferromagnetic models*, Phys. Rev. E 110 (2024), 014117, https://doi.org/10.1103/PhysRevE.110.014117 , treats related high-temperature expansions for square lattice and mean-field models. No generic transfer or Lee–Yang theorem is claimed as new.

The exact symbolic replay verifies determinant (8), factorization (10), derivatives and reduction to the isotropic coefficients. For illustration the predicted leading \(\kappa_*\) takes values approximately \(1.428341,\ 0.735194,\ 0.408441,\ 0.277740\) when \(\gamma=1/2,1,2,4\), respectively; its variation makes the rung dependence of the finite-size correction explicit even though the sharp limiting temperature is unchanged. These computations are diagnostic, not substitutes for the uniform sign count. No claim is made for unequal leg couplings, width greater than two, or limits that allow the positive rung coupling to change with length toward zero or infinity.
