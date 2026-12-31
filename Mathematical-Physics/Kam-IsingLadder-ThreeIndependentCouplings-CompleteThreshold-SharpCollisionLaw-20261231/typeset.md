# The complete three-coupling real-zero threshold for antiferromagnetic Ising ladders and its sharp finite-length correction

Blake Stone — mathematical research note, 31 December 2026

## Abstract

We determine the exact real-negative-zero threshold for a periodic antiferromagnetic Ising ladder with arbitrary independent positive couplings on its two legs and on its rungs. Write \(a_i=e^{-2|J_i|/(k_BT)}\) for the leg weights and \(b=e^{-2|J_\perp|/(k_BT)}\) for the rung weight. All Lee–Yang zeros are real negative and simple for every even length \(N\ge4\) whenever
\[
                            a_1^2+a_2^2\ge1 ,
\]
independently of \(b\in(0,1)\); for every fixed triple below this surface, all sufficiently long even ladders have nonreal zeros. The two legs need not have equal coupling, so no chain-exchange eigenvalue decomposition is presumed. The mechanism is a unit-circle exclusion identity for the normalized transfer quartic, which separates the dominant pair from the two smaller eigenvalues even when those two are themselves nonreal. We also determine two exact finite-length collision coefficients with third-order remainder along analytic parameter curves crossing the threshold at unequal leg weights, and an entire local crossover. The equal-leg case and the isotropic finite-length asymptotics are recovered through the accompanying specializations. No claim is made for a third chain, decoupled endpoints, or parameter curves approaching those endpoints with length.

## 1. Model and results

Let \(0<a_1,a_2,b<1\) be independent frustrated-bond weights. The transfer matrix of the ladder with one rung bond and closed even length \(N\ge4\), indexed by binary rungs \(s,t\in\{0,1\}^2\), is
\[
 T_{st}(z)=a_1^{\mathbf1[s_1=t_1]}a_2^{\mathbf1[s_2=t_2]}
                         b^{\mathbf1[t_1=t_2]}z^{t_1+t_2},
              \qquad F_N(z)=\operatorname{tr}T(z)^N .
\tag{1}
\]
This is the arbitrary independent-leg/rung extension of the model in [Kam], §9.1. In physical weights \(z=e^{2h/(k_BT)}\); all three interactions are antiferromagnetic. The partition polynomial has nonzero leading and constant coefficients, degree \(2N\), real coefficients, and spin-flip reciprocity \(F_N(z)=z^{2N}F_N(1/z)\).

Set
\[
              A_i=\frac{a_i^2}{1-a_i^2},\qquad
              U=\sqrt{A_1A_2},\quad M=A_1+A_2,\quad
              U\ge1\ \Longleftrightarrow\ a_1^2+a_2^2\ge1.
\tag{2}
\]

**Theorem 1 (complete three-weight threshold).** If \(U\ge1\), all \(2N\) zeros of \(F_N\) are real negative and simple for every even \(N\ge4\), for every \(b\in(0,1)\). If \(U<1\), with all three weights fixed strictly inside \((0,1)\), there are nonreal zeros for every sufficiently large even \(N\). Thus the sharp all-even-length temperature bound for fixed positive physical couplings is the unique \(T_*>0\) satisfying
\[
                    e^{-4|J_1|/(k_BT_*)}
                        +e^{-4|J_2|/(k_BT_*)}=1 .
\tag{3}
\]
The temperature is independent of the positive rung coupling. A finite ladder may still have all-real zeros below the threshold; the nonreal assertion below it is asymptotic in length.

For a precise finite-length result, parameterize an arbitrary positive weight curve by \(U\): assume \(a_i(U),b(U)\in(0,1)\) are continuous for \(U>0\), real analytic near \(U=1\), and satisfy (2) with the indicated \(U\). We require \(a_1(1)\ne a_2(1)\) in the following theorem. Every fixed physical triple with unequal positive leg couplings satisfies these assumptions under the increasing analytic change of coordinates \(T\mapsto U\). Define the critical constants
\[
 b_0=b(1),\quad Q=b_0^2,\quad Q'=(b(U)^2)'|_{U=1},\quad M_0=M(1)>2,
\]
\[
 A=\frac{1-Q}{2(1+Q)},\qquad c=\frac{b_0(M_0+2)(1-Q)}{2(1+Q)},\qquad
 {\cal{H}}=-\frac{1-Q}{1+Q}(2A)^2-\frac{4Q'}{(1+Q)^2},
\]
\[
 E=\frac{b_0(M_0+2)(1-Q)^2}{8(1+Q)^2}
                           +\frac{b_0(M_0-2)}4,\qquad
 \kappa_*=\frac{\log2}{A},\qquad
 d_*=\frac{{\cal{H}}\kappa_*^2/4+
                         E((\log2)^2+\pi^2)/c}{A}.
\tag{4}
\]

**Theorem 2 (unequal-leg sharp finite-length law).** For sufficiently large even \(N\), the largest parameter \(U_{\max}(N)\) on this curve with a real multiple zero exists, and
\[
         1-U_{\max}(N)=\frac{\kappa_*}{N}+\frac{d_*}{N^2}+O(N^{-3}).
\tag{5}
\]
Consequently for fixed unequal physical leg couplings,
\[
 \lim_{N\to\infty}N(T_*-T_{\max}(N))=\frac{\kappa_*}{U'(T_*)},
 \qquad
 U'(T_*)=\frac{2}{k_BT_*^2}
       \left(\frac{|J_1|}{1-a_1(T_*)^2}
                  +\frac{|J_2|}{1-a_2(T_*)^2}\right)>0 .
\tag{6}
\]
Also for \(\eta=1/N,\ U=1-\kappa\eta,\ t=b(U)^{-1}+\xi\eta^2\) and \(p=\sqrt{(1-a_1^2)(1-a_2^2)}\,t\),
\[
            p^{-N}F_N(-t)\ \longrightarrow\
             1+2e^{-A\kappa}\cosh\sqrt{A^2\kappa^2-c\xi},
\tag{7}
\]
locally uniformly for complex \(\xi\) and compact real \(\kappa\), through even \(N\). Its zeros are real simple for \(\kappa<\kappa_*\), real double for equality, and nonreal simple for \(\kappa>\kappa_*\); finite scaled zero counts converge on bounded regions whose boundary avoids the limiting zeros.

Theorem 1 covers equal and unequal leg weights. Theorem 2 treats curves with genuinely unequal leg weights at the critical point; the complete equal-leg curve case has already been addressed in the companion anisotropic theorem. In particular no uniformity is claimed as \(a_1(1)-a_2(1)\to0\) in the unequal-leg expansion, or for curves tangent to leg equality only at criticality.

## 2. Exact normalized quartic

For real or complex \(t\ne0\) write \(z=-t,\ w=t+t^{-1}\) and \(p=\sqrt{(1-a_1^2)(1-a_2^2)}\,t\). The four eigenvalues of \(T(-t)\) divided by \(p\) are the roots of
\[
 {\cal{P}}(x;w)=x^4+U(2-bw)x^3+
       [-(1+b^2)(M+1)+bwM]x^2-Ub(w-2b)x+b^2.
\tag{8}
\]
This follows by expanding the determinant of the explicit matrix
\[
 T(z)=\begin{pmatrix}
 a_1a_2 b&a_1z&a_2z&bz^2\\
 a_1b&a_1a_2z&z&a_2bz^2\\
 a_2b&z&a_1a_2z&a_1bz^2\\
 b&a_2z&a_1z&a_1a_2bz^2
 \end{pmatrix}.
\]
The companion symbolic replay verifies this exact determinant for independent weights. All algebra below also follows directly from (8).

Put \(t_0=1/b>1,\ w_0=b+1/b\). There is an exact factorization
\[
 {\cal{P}}(x;w_0)=(x^2-1)\big[x^2+U(1-b^2)x-b^2\big]
                =(x-1)(x+1)(x+R)(x-S),
\tag{9}
\]
where \(R=[U(1-b^2)+\sqrt{U^2(1-b^2)^2+4b^2}]/2,\ S=b^2/R\). In particular \(R>b,\ 0<S<b<1\), and \(R\ge1\) if and only if \(U\ge1\), by evaluating the quadratic at \(-1\).

The derivative with respect to \(w\) is
\[
 \partial_w{\cal{P}}(x;w)=b x[-U x^2+M x-U]
           =-Ub x(x-\ell)(x-\ell^{-1}),\quad
 \ell=\sqrt{\frac{\max(A_1,A_2)}{\min(A_1,A_2)}}\ge1 .
\tag{10}
\]
For unequal legs \(\ell>1,\ M>2U\). Thus \(\partial_w{\cal{P}}(1)=b(M-2U)>0\), \(\partial_w{\cal{P}}(-1)=b(M+2U)>0\), and \(\partial_w{\cal{P}}(x)>0\) for all real \(x<0\).

The central observation is the following exact unit-circle identity, valid for real \(w\):
\[
 \operatorname{Im}\big[e^{-2i\theta}{\cal{P}}(e^{i\theta};w)\big]
                    =2(1-b^2)\sin\theta(\cos\theta+U).
\tag{11}
\]
Indeed the quadratic term contributes no imaginary part; the leading and constant terms contribute \((1-b^2)\sin2\theta\), and the cubic and linear coefficients differ by \(2U(1-b^2)\), yielding the rest. When \(U\ge1\) the right side is nonzero for every \(\sin\theta\ne0\). For the real unit roots \(x=\pm1\), (9) and (10) show that if the legs are unequal and \(w>w_0\), both \({\cal{P}}(\pm1;w)>0\). Thus **no root of the normalized quartic lies on the unit circle for \(w>w_0,\ U\ge1\), provided the legs are unequal**. This exclusion does not assert that the physical Lee–Yang zeros themselves are normalized eigenvalues; it controls the spectrum used in the trace.

If the legs are equal, \({\cal{P}}=(x-1)P\) with the normalized cubic \(P\) in the preceding companion paper; the real unit root \(1\) is then identically present. We give the needed sign proof in Section 3 as well.

For later use, when \(\ell>1\), at sufficiently large real \(w\) the quartic has four distinct positive real roots, with precisely two larger than 1. In fact dividing (8) by \(w\) on bounded \(x\) gives the uniform limit \(-Ub x(x-\ell)(x-\ell^{-1})\). Rouché on three disjoint small circles around its simple real roots \(0,\ell,\ell^{-1}\) gives three simple roots converging there. Each is real by conjugation invariance and uniqueness in its circle. The fourth root is asymptotic to \(Ubw>0\) by Vieta's sum. The small root near zero is also positive, because the other three are positive and the quartic product is \(b^2>0\). These conclusions are uniform for parameter triples near any fixed triple of strictly positive unequal legs: the limiting polynomial's three simple roots remain separated and \(\ell>1\) bounded away from one. One can use fixed disjoint small circles chosen at that triple and then shrink the parameter neighborhood. This supplies a common large-\(w\) real-positive region; no compactness argument on an unbounded parameter interval is being invoked.

## 3. All-real regime: the dominant pair cannot exchange modulus

First take unequal legs and \(U>1\). At \(w=w_0\) the roots in (9) are simple \(-R,-1,S,1\), with \(R>1,\ S<1\). The real roots at \(-1\) and \(1\) both move to the left as \(w\) increases initially: their derivative is \(-{\cal{P}}_w/{\cal{P}}_x\); (9) shows \({\cal{P}}_x(-1)=2(R-1)(1+S)>0\), \({\cal{P}}_x(1)=2(1+R)(1-S)>0\), while (10) gives positive numerators. Thus immediately to the right of \(w_0\), exactly two roots are outside the unit circle and both negative, and the other two positive roots are inside it. By the unit-circle exclusion (11), this number of outside roots, counted with multiplicity, stays two at all \(w>w_0\). This can be seen by the argument principle on the unit circle: the number of enclosed roots is locally constant and \(w>w_0\) is connected.

At \(U=1\) the same count holds for every fixed \(w>w_0\) and unequal legs. To prove it, keep \(b\) and the ratio \(A_1/A_2\ne1\) fixed, approximate \(U=1\) from above by varying the positive \(A_i\), and use the no-unit-root identity at the limiting triple. Root counts are stable under a small coefficient perturbation when the unit circle is zero-free. This proves the count at the critical point, not just near it. Moreover at \(U=1,w=w_0\) the outside pair starts from the negative double root \(-1\). At every \(w>w_0\), there are no negative real roots: (9) at \(U=1\) is \((x+1)^2(x-1)(x-b^2)\), nonnegative for all negative \(x\), and (10) makes it strictly positive there after any positive change in \(w\). Consequently immediately past \(w_0\) the two outside roots are a conjugate nonreal pair near \(-1\).

For \(U>1\) there is no negative real root *inside* the unit circle when \(w>w_0\). At \(w_0\), (9) is positive on \((-1,0)\) because \(x^2-1<0,\ x+R>0,\ x-S<0\). It stays positive there by (10), and real unit roots and zero are excluded. Thus every real inside root is positive. The same holds at \(U=1\). Since the inner roots are either a nonreal conjugate pair or positive real roots, their product is positive. The positive quartic product \(b^2\) implies that the real outside roots, whenever both real, have the same sign.

By the large-\(w\) root description in Section 2, the outside pair eventually consists of two positive real roots. There is therefore a connected nonreal-pair interval of the outside roots, with negative double root at its left endpoint (at \(w_0\) in the \(U=1\) case) and positive double root at the right endpoint. More explicitly the first nonreal interval has negative left endpoint because both outside roots initially are negative or approach \(-1\), and cannot become positive without a nonreal interval; its right endpoint cannot be negative because, once the outside pair becomes nonreal, the quartic has no negative real roots at all. It is then strictly positive for every \(x<0\), as the leading coefficient is positive and it has no negative root. By (10), negative roots never reappear. The component exists and has finite endpoints: the set where roots are nonreal is described by analytic algebraic roots of a fixed-degree polynomial (or use the finitely many zeros of its discriminant wherever a real collision occurs), the outside roots are continuously distinguished as a pair by modulus separation, and the large-\(w\) endpoint is all-real. At \(U>1\) the negative and positive starting and ending outer pairs each are simple, so at least one component must interpolate them. At \(U=1\) the first component begins at the negative double. These statements hold even when the *inner* pair becomes nonreal in parts of this interval. Since \(w=t+t^{-1}\) is strictly increasing for \(t>1\), the corresponding \(t\) interval has endpoints \(l\ge t_0>1,\ r_0>l\).

On its interior, denote the normalized outside roots by \(r e^{\pm i\phi}\) with \(r>1,\ 0<\phi<\pi\), and the inside roots by \(y_1,y_2\), each of modulus \(<1\). The phase is continuous from \(\pi\) to 0. Then
\[
                 p^{-N}F_N(-t)=2r^N\cos(N\phi)+y_1^N+y_2^N .
\tag{12}
\]
The last sum is real because the inside roots are real or conjugate. Its absolute value is strictly less than 2, whereas \(2r^N>2\). Thus the trace has sign \((-1)^k\) at every phase sample \(\phi=k\pi/N\). At each endpoint \(t>t_0\), the outside pair contributes \(2r^N>2\) through even \(N\), and the same inside bound makes the sign positive. If the left endpoint is \(t_0\) at \(U=1\), all four roots there are real, including the double negative root and the positive root 1, so the trace is positive there as well.

Take the largest phase samples \(v_k\) with \(\phi(v_k)=k\pi/N\) for \(1\le k\le N-1\), in this component. They exist and satisfy \(l<v_{N-1}<\cdots<v_1<r_0\), by the limit \(\phi\to0\) at the right and the intermediate value theorem. Alternating signs between the endpoints give \(N\) distinct zeros with \(z<-1\). Reciprocity gives \(N\) other distinct zeros with \(-1<z<0\); degree \(2N\) forces every zero simple and real negative. This proves the unequal-leg all-real assertion.

For equal legs \(M=2U\), (8) factors an exact root \(x=1\), leaving a cubic. At \(t=t_0\) its roots are \(-1,-R,S\), at \(t>t_0\) all negative-root occurrences are eventually lost and the three roots are positive at large \(t\). Here the cubic is precisely (8) of the preceding anisotropic companion, with \(\partial_wP_{\rm cubic}=Ub x(1-x)\), \(P_{\rm cubic}(0)=-b^2\), \(P_{\rm cubic}(1)=2(1-b^2)/(1-a_1^2)>0\); also \(P_{\rm cubic}(-1)>0\) on \(1\le t<t_0\). In a conjugate-pair component connecting negative to positive double roots, the positive cubic root \(s\in(0,1)\) satisfies \(s<S\) because \(P_{\rm cubic}(S;t_0)=0\) and its derivative in \(w\) is positive at \(S\). Hence the pair modulus obeys \(r^2=b^2/s>R\ge1\). Such a complete component exists: the cubic roots at \(t_0\) include two negative and one positive, there are three positive roots for large \(t\) by the signs at \(0,1,2,+\infty\), no root can cross zero, and whenever two roots become nonreal the polynomial is negative at every negative \(x\), decreasing there with \(w\), so negative roots cannot reappear. Its endpoint phases are \(\pi\) and 0. Equation (12) now has other contribution \(1+s^N<2\); the same phase count applies. This independently recovers the equal-leg threshold and addresses the real unit-root exception.

## 4. Below threshold: nonreal zeros for all sufficiently long ladders

Fix \(U<1\) and positive weights. At \(w=w_0\), (9) gives two simple roots \(1,-1\), with \(R,S<1\), the other two strictly smaller in modulus. They continue as simple analytic roots \(x_+(w),x_-(w)\) near \(w_0\). Their derivatives are
\[
 x_+'(w_0)=-\frac{b(M-2U)}{2(1+R)(1-S)}\le0,\qquad
 x_-'(w_0)=\frac{b(M+2U)}{2(1-R)(1+S)}>0 .
\tag{13}
\]
Since \(R>S\), the positive denominator of \(x_-'\) is strictly smaller than that of \(|x_+'|\), and its numerator strictly larger. Thus \(x_-'>|x_+'|\). The analytic ratio \(\varrho=-x_-/x_+\) satisfies \(\varrho(w_0)=1,\ \varrho'(w_0)=-x_-'(w_0)-x_+'(w_0)<0\); the actual pair need not come from chain-exchange sectors.

Near \(w_0\), the other two normalized roots divided by \(x_+(w)\) are uniformly less than one in modulus on a small complex disc, by continuity at the fixed parameters. For even \(N\) one obtains
\[
 [p x_+(w)]^{-N}F_N(-t)=1+\varrho(w)^N+O(q^N)
\]
with \(q<1,\ w=t+t^{-1}\) near \(w_0\); choose the analytic \(t\) branch near \(t_0>1\) (its derivative in \(w\) exists there). With \(w=w_0+\zeta/N\), this tends uniformly on complex compact sets to \(1+e^{\varrho'(w_0)\zeta}\). Its simple nonreal zeros yield nonreal roots of the original field polynomial for every sufficiently large even \(N\), by Hurwitz. The inverse branch \(t(w)\) maps nonreal values near \(w_0\) to nonreal values, since \(t+t^{-1}\) is real for real nonzero \(t\). This proves the below-threshold part of Theorem 1. Physical condition (3) follows from (2) and the strictly increasing Boltzmann weights, ranging from zero to one.

## 5. Critical scaling in the general unequal-leg case

Now consider the analytic weight curve in Theorem 2, with \(M_0>2\). Define \(q(U)=b(U)^2,\ f(U)=\log R(U,b(U))\). Equation (9) gives
\[
                e^f-qe^{-f}=U(1-q).
\]
At \(U=1\), \(f=0\). Differentiating once gives \(f'=2A=(1-Q)/(1+Q)\); differentiating twice gives
\[
       (1+Q)f''=-(1-Q)(f')^2-2(1+f')Q',
\]
so \(f''={\cal{H}}\) of (4). The two derivatives \(s_{1,t},s_{2,t}\) of the simple roots near \(1,Q\) of the quartic at critical \(t=b_0^{-1}\) can also be computed exactly:
\[
 s_{1,t}=-\frac{b_0(M_0-2)}4<0,\qquad
 \frac{s_{2,t}}Q=\frac{b_0(-Q^2+M_0Q-1)}{(1+Q)^2}.
\tag{14}
\]
For instance differentiate (8) via (10) and \(dw/dt=1-Q\), using \({\cal{P}}_x(1)=4(1-Q)\), \({\cal{P}}_x(Q)=(Q-1)(Q+1)^2\) at criticality. Both branches \(s_1,s_2\) are real analytic and positive in a small real neighborhood of the critical point, because they are simple and strictly positive there. They have \(s_1=1,\ s_2=S\) at the moving special field \(t_0(U)=b(U)^{-1}\).

Put \(\eta=1/N,\ U=1-\kappa\eta,\ t=t_0(U)+\xi\eta^2,\ x=-1+\eta v\). At \(\xi=0\), the factorization (9) and the derivative \(f'=2A\) show two factors of \(\eta\). The derivative \({\cal{P}}_t(-1)=b_0(M_0+2)(1-Q)\) at criticality comes from (10). Consequently
\[
 \eta^{-2}{\cal{P}}(-1+\eta v)
       \longrightarrow 2(1+Q)[v(v-2A\kappa)+c\xi]
\tag{15}
\]
uniformly on compact parameter sets, with \(c\) of (4). The divided expression is analytic at \(\eta=0\) because (9) exhibits the factors at \(\xi=0\) and the \(t\) displacement has order \(\eta^2\). As in the preceding two-weight companion, Rouché on a sufficiently large fixed circle gives exactly two bounded scaled roots tending as an unordered pair to \(A\kappa\pm\sqrt{A^2\kappa^2-c\xi}\), uniformly on compact parameter sets; the others tend to \(1,Q\). In fact the root near \(1\) satisfies \(s_1=1+O(\eta^2)\) uniformly there, because its value at \(t_0(U)\) is exactly 1 and it is analytic in \(t\). Thus \(s_1^N\to1\), \(s_2^N\to0\), and the even powers \((-1+\eta v)^N=(1-\eta v)^N\) converge to \(e^{-v}\) on bounded \(v\). The trace equals the sum of eigenvalue powers even for defective eigenvalues. This proves (7). Its zero statements follow from \(\cosh v=-e^{A\kappa}/2\) with \(v^2=A^2\kappa^2-c\xi\), exactly as in the equal-leg scaling theorem; nonzero derivative below \(\kappa_*\), double roots at odd imaginary multiples of \(\pi\) at equality, and nonreal simple roots above. The entire limit and local uniform convergence justify the counting multiplicity assertion by Rouché.

We need the sharper amplitude relative to the *larger inner root*, rather than relative to the fixed unit normalization, since unequal legs no longer have that eigenvalue identically. At real parameters around the critical point where the pair near \(-1\) is complex, let \(r\) be its normalized modulus. The product identity gives \(r=\sqrt{b^2/(s_1s_2)}\). The same formula defines a positive analytic function in the neighborhood even before the pair becomes nonreal. At the moving \(t_0\), \(r=\sqrt R\) in that extended product sense. Differentiating at criticality and using (14) gives
\[
       (\log r)_t=-\tfrac12(s_{1,t}+s_{2,t}/Q)
          =\frac{b_0(M_0+2)(1-Q)^2}{8(1+Q)^2}>0 .
\tag{16}
\]
Thus \((\log(r/s_1))_t=E>0\). For small fixed positive \(\epsilon_0\), uniformly on a sufficiently small parameter neighborhood and \(t_0(U)\le t\le t_0(U)+\epsilon_0\), the branches \(s_1,s_2\) remain simple, real positive, with \(s_2/s_1\le q_1<1\), and \(\partial_t\log(r/s_1)>0\) for the extended modulus. This follows from the strict derivative at criticality and joint analytic continuity, taking the whole interval inside that neighborhood. The pair near \(-1\) remains separated from the two inner roots on this interval.

Taylor expansion around the moving \(t_0\) and \(U=1\), with (14)–(16), now gives
\[
   \eta^{-1}\log(r/s_1)
       =-A\kappa+\eta[{\cal{H}}\kappa^2/4+E\xi]+O(\eta^2)
\tag{17}
\]
for bounded \(\kappa,\xi\). Indeed \(\log(r/s_1)=\frac12\log R\) at \(t_0\), with first two \(U\) derivatives calculated above; its critical \(t\) derivative is \(E\), so the displacement \(\xi\eta^2\) adds that coefficient. The expansion is analytic in the relevant real variables, with uniform error on compact sets.

## 6. Uniform first phase and control of later phases

Fix \(K>\kappa_*\) and \(0\le\kappa\le K\). At
\(\xi_0(\kappa)=(A^2\kappa^2+\pi^2)/c\), the limiting scaled roots in (15) are \(A\kappa\pm i\pi\). The divided equation gives the simple analytic upper root \(v_+\) near that point, uniformly over compact \(\kappa\) by patching the consistent analytic root choices. With the normalized eigenvalue \(x_+=-1+\eta v_+\), its phase \(\phi\in(0,\pi)\) obeys
\[
   \theta_\eta=(\pi-\phi)/\eta
       =-\eta^{-1}\operatorname{Im}\log(1-\eta v_+)
       \longrightarrow\sqrt{c\xi-A^2\kappa^2}.
\]
The extension in real variables to \(\eta=0\) is smooth and has \(\partial_\xi\theta_0=c/(2\pi)>0\) along \(\xi_0\). Uniform local implicit functions give a phase sample \(\xi_\eta(\kappa)=\xi_0(\kappa)+O(\eta)\) with \(\theta_\eta=\pi\), i.e., \(\phi=(N-1)\pi/N\). The sample is in the early interval of Section 5 for small \(\eta\), since \(t-t_0=\eta^2\xi_\eta>0\). At this sample define \(B(\kappa)={\cal{H}}\kappa^2/4+E\xi_0(\kappa)\); (17) implies uniformly
\[
            \log[2(r/s_1)^N]=\log2-A\kappa+\eta B(\kappa)+O(\eta^2).
\tag{18}
\]

We verify explicitly that this local sample belongs to a complete negative-to-positive phase component, and that the later phase samples obey adequate modulus bounds even if the smaller two eigenvalues subsequently become nonreal. Take \(\epsilon_0>0\) as in Section 5, possibly decreased. At \(U=1\), for every real \(t>t_0(1)\), the unit-circle exclusion in Section 3 shows exactly two outside roots and two inside roots. Fix a sufficiently large \(T_0>t_0(1)+2\epsilon_0\) so that all four roots are real positive and distinct at every \(t\ge T_0\) for parameters near the critical triple. Such a uniform \(T_0\) exists by the large-\(w\) argument in Section 2, since the critical legs are unequal and the roots of the limiting cubic in \(x\) are uniformly separated. On the compact interval \([t_0(1)+\epsilon_0/2,T_0]\), none of the critical quartic roots has modulus one; continuity of the unordered root multiset and compactness yield a fixed positive minimum distance of their moduli from one. For all \(U\) sufficiently close to 1, the same count and separation therefore hold throughout \([t_0(U)+\epsilon_0,T_0]\), which lies in the stated compact interval. This is a compact perturbation argument followed by a separate uniform large-\(t\) argument, not an appeal to continuity on an unbounded interval.

At \(t=t_0(U)+\epsilon_0\) the early positive branches \(s_1,s_2\) lie inside the unit circle: at criticality \(s_1=1\) at \(t_0\) and its strict negative derivative (14) makes it less than one at the positive displacement; \(s_2<Q+\epsilon<1\) by continuity. Choose \(\epsilon_0\) small enough to keep this property, which then persists for nearby \(U\). Hence the distinguished pair near \(-1\) from the early interval agrees at its right endpoint with the outside pair in the later interval. This identifies a continuous pair of roots for the purpose of tracking its conjugate phase until \(T_0\).

At the local sample, the distinguished pair is conjugate, the other two roots are positive real, so \({\cal{P}}(x;w)>0\) for all real \(x<0\) (no negative real roots). For larger \(t>t_0(U)\) this positivity persists by (10), regardless of whether \(U\) is just below or above one. Thus no negative real root can reappear to the right of the sample. The nonreal component of our distinguished pair containing the sample has left endpoint at or above \(t_0(U)\), where it collides at a negative root, because all roots are real at \(t_0(U)\) and the pair stays near \(-1\) throughout the interval from \(t_0(U)\) to the local sample. After that sample it cannot end at a negative real root or at zero; at \(T_0\) the pair is real positive. It therefore ends at a positive collision to the right. In particular it survives at least to the end of the early interval: throughout that interval its two roots remain near \(-1\), so it cannot become positive real there, and no negative root can reappear. On the later interval it is the outside pair; both other roots are strictly inside the unit circle, even when they are conjugate rather than positive real. These observations ensure the phase varies continuously from \(\pi\) at the left endpoint to zero at the right endpoint. They also ensure that these are genuine double roots of the distinguished *pair*, not a mixing of root labels across inside and outside spectra.

Choose the largest phase samples with \(\phi=k\pi/N\), \(k=1,\ldots,N-1\), in this complete component. They are all at or to the right of the local sample, ordered as in Section 3. At every sample still in the early interval, (16) and the monotonicity conclusion of Section 5 imply that \(r/s_1\) is at least its value at the local sample and \(s_2/s_1\le q_1<1\). The exact normalized trace further divided by \(s_1^N\) is
\[
                   1+(s_2/s_1)^N+
                                  2(r/s_1)^N\cos(N\phi).
\]
It thus has alternating signs provided \(2(r_{\rm local}/s_{1,\rm local})^N>1+q_1^N\). At every later phase sample, \(r>1\) and both inner roots have modulus \(<1\), so the alternating sign is automatic by (12). At the left endpoint all four roots are real (the collision is in the early interval with the other roots positive), ensuring positive trace because \(N\) is even. At the right endpoint \(r>1\) and inside root moduli \(<1\) make the trace positive whether or not that inside pair is complex. Consequently the same global \(2N\)-zero count proves all zeros real negative and simple under that sufficient local-sample condition, with no assumption about the spectra outside the chosen phase component.

## 7. Matching upper and lower finite-collision expansions

Let \(K_\eta=\kappa_*+d_*\eta-C_0\eta^2\) with a sufficiently large fixed \(C_0>0\). In (18), the polynomial part \(\log2-A\kappa+\eta B(\kappa)\) is decreasing on \(0\le\kappa\le K_\eta\) for small \(\eta\) because \(B'\) is bounded. At \(K_\eta\), its terms of order zero and one cancel by \(A\kappa_*=\log2,\ Ad_*=B(\kappa_*)\). The next terms are \(A C_0\eta^2+B'(\kappa_*)d_*\eta^2+O_{C_0}(\eta^3)\), in addition to the uniform \(O(\eta^2)\) error in (18). Choose \(C_0\) so the net value exceeds a positive constant times \(\eta^2\). Hence for all \(0\le\kappa\le K_\eta\),
\(2(r_{\rm local}/s_{1,\rm local})^N>1+q_1^N\).
The global sign count of Section 6 applies simultaneously on this entire interval; all \(U\ge1\) are handled by Theorem 1. Therefore no collision occurs at any \(U\ge1-\eta K_\eta\).

To find a matching actual double zero, put \(\xi_*=\xi_0(\kappa_*)\). In a real neighborhood of \((\eta,\kappa,\xi)=(0,\kappa_*,\xi_*)\) the two scaled roots \(v_\pm\) of (15) are distinct and analytic. For \(\eta>0\) define
\[
 G=1+(s_2/s_1)^{1/\eta}
   +\sum_{\pm}\exp\!\left[
              \frac{\log(1-\eta v_\pm)-\log s_1}{\eta}\right].
\tag{19}
\]
For integer even \(N=1/\eta\) this is precisely \((p s_1)^{-N}F_N(-t)\). The logarithm quotients extend analytically to zero \(\eta\), since \(s_1=1+O(\eta^2)\) and \(v_\pm\) analytic. The term \((s_2/s_1)^{1/\eta}\) extends smoothly and flatly by zero for \(\eta\le0\), because the ratio is bounded between positive constants strictly below one in this real neighborhood; all derivatives vanish exponentially times inverse powers of \(\eta\). Thus \(G\) extends smoothly on a real neighborhood and equals (7) at \(\eta=0\).

At \((0,\kappa_*,\xi_*)\) we have \(G=G_\xi=0,\ G_\kappa=A>0,\ G_{\xi\xi}=(c/(2\pi))^2>0\), as follows by differentiating \(1+2e^{-A\kappa}\cos\sqrt{c\xi-A^2\kappa^2}\). The two equations \(G=G_\xi=0\) have invertible Jacobian in \((\kappa,\xi)\) and give smooth real solutions by the implicit function theorem. The two-root contribution in (19) is \(2\exp[\log(r/s_1)/\eta]\cos\theta_\eta\). At these critical values its first derivative in \(\eta\) is \(-B(\kappa_*)\) by (17), since the cosine derivative is zero at \(\theta_0=\pi\), and the remaining nonconstant term is flat. Hence implicit differentiation yields \(\kappa'(0)=B(\kappa_*)/A=d_*\). At sufficiently large even \(N\) the resulting real parameters \(U=1-\eta\kappa(\eta)\), \(z=-b(U)^{-1}-\eta^2\xi(\eta)\) give an actual real double zero of the polynomial because \(G=G_\xi=0\), \(G_{\xi\xi}\ne0\), the prefactor \(p s_1\ne0\), and \(dz/d\xi=-\eta^2\ne0\). This collision has deficit
\[
                       1-U=\kappa_*\eta+d_*\eta^2+O(\eta^3).
\]
The largest real collision exists: there is one at this parameter, none at \(U\ge1\), and the real multiple-zero locus projected to this compact parameter interval is closed by continuity of the coefficients, the degree staying \(2N\) with positive leading coefficient and bounded roots. Thus the largest deficit bound from this constructed double zero and the opposite global exclusion bound prove (5). It is unnecessary to claim the constructed local branch is the unique largest collision at every finite length.

For the physical weights, \(U(T)\) increases strictly from zero to infinity and is analytic for \(T>0\), so locally has an analytic inverse. Differentiating its logarithm gives \(U'(T_*)\) stated in (6) at \(U=1\), using \(d\log A_i/dT=4|J_i|/[k_BT^2(1-a_i^2)]\). Taylor expansion of the inverse then proves (6). This finishes the rigorous unequal-leg physical finite-length statement.

## 8. Primary source and scope

Chon-Fai Kam, *Collisions of Lee–Yang zeros in the Ising antiferromagnet on coupled chains*, arXiv:2612.47278v1 (29 December 2026), https://arxiv.org/html/2612.47278v1 . Actual §9.1 Eq. (9.1) has common leg and rung weight; Theorem 1.2 gives the uniform real-negative-zero regime and its sharp limiting threshold for that model. Its proof uses a cubic obtained from chain-exchange symmetry and counts alternating trace signs. The present full unequal-leg calculation cannot rely on that symmetry; the key new ingredient is the quartic unit-circle exclusion (11) which separates the dominant pair throughout the full required interval. We credit the source's sign count, original threshold, and exceptional-point setup.

Victor Matveev and Robert Shrock, *On properties of the Ising model for complex energy/temperature and magnetic field*, J. Phys. A 41 (2008), 135002, https://arxiv.org/pdf/0711.4639 . Actual §IV Eq. (4.2) is the doubly periodic equal-coupling ladder and §V Eq. (5.2) is the cyclic equal-coupling ladder, studying complex-temperature loci and using the cubic factorization. This is an earlier classical transfer-matrix antecedent. Marco Mandap, *The Arc Threshold of the Two-Row Ising Torus*, arXiv:2611.04165v1, https://arxiv.org/html/2611.04165v1 , actual §1.2 and §9, treats the uniform ferromagnetic doubled-row torus circle-arc crossing and its different inverse-square rate. Muhammad Sedik et al., *Yang-Lee zeros of certain antiferromagnetic models*, Phys. Rev. E 110 (2024),014117, https://doi.org/10.1103/PhysRevE.110.014117 , give related high-temperature expansions in different antiferromagnets.

Companions: our isotropic collision asymptotic and equal-leg independent-rung threshold establish the special cases and the original scaled trace/sign/implicit method. Here the three independent coupling theorem includes arbitrary unequal positive legs; the finite-length specialization requires them unequal at the critical crossing. All transfer matrix and root counts are about the finite ladder of width two. Classical transfer methods, the sign argument in Kam, and root continuity/implicit function theory are not claimed as new techniques in general. The symbolic replay checks the full quartic coefficients, special factorization, derivative and unit-circle identities. No assertion is made for wider strips, coupling boundaries, or all finite collisions.
