# Exact finite-length collision asymptotics and exceptional-point scaling for the Ising antiferromagnetic ladder

Blake Stone — mathematical research note, 31 December 2026

## Abstract

For two coupled closed antiferromagnetic Ising chains, Kam proves that all Lee–Yang zeros are real and simple above a sharp temperature independent of the chain length, and that the highest finite-length collision temperature approaches this threshold. His Table 2 numerically suggests an inverse-length deficit. We prove its exact first two coefficients, with a third-order remainder:
\[
 \frac1{\sqrt2}-a_{\max}(N)
 =\frac{3\log2}{2\sqrt2\,N}
  +\frac{\pi^2-6(\log2)^2}{8\sqrt2\,N^2}+O(N^{-3})
 \qquad(N\to\infty,\ N\ {\rm even}).
\]
In physical temperature units this implies \(N(T^*-T_{\max})\to3T^*\), where the source's \(k_BT^*=4|J|/\log2\). We also derive the entire partition-function crossover on the \(N^{-1}\) temperature and \(N^{-2}\) fugacity scales at the source's exceptional point. The proof combines an explicit scaled cubic with a global sign count, so a locally observed collision cannot be mistaken for the highest collision. We do not resolve the source's increasing-width collision-temperature problem or all-length discriminant conjecture.

## 1. Model and theorem

We use exactly the two-chain ladder of Kam [Kam], arXiv:2612.47278v1, §9.1, with periodic length \(N\ge4\) even, and **one** rung bond per pair of spins. The antiferromagnetic coupling is \(J<0\); put \(a=e^{-2|J|/(k_BT)}\in(0,1)\), \(z=e^{2h/(k_BT)}\). For a rung \(s=(s_1,s_2)\in\{0,1\}^2\), the transfer matrix and partition polynomial, up to nonzero physical normalization, are
\[
 T_{st}(a,z)=a^{\mathbf1[t_1=t_2]+\mathbf1[s_1=t_1]+\mathbf1[s_2=t_2]} z^{t_1+t_2},
 \qquad F_N(a,z)=\operatorname{tr}T(a,z)^N .
\tag{1}
\]
Here \(t=(t_1,t_2)\) in (1) denotes a rung; subsequently \(t\) is a scalar with \(z=-t\). The polynomial has degree \(2N\), real coefficients for real \(a\), and reciprocal relation \(F_N(a,z)=z^{2N}F_N(a,1/z)\) by global spin flip.

Let \(a_0=1/\sqrt2\). The source's Theorem 1.2 proves that for every even \(N\ge4\) all zeros are real negative and simple when \(a\ge a_0\), \(a<1\). Its Theorem 1.1 and §2.1 guarantee that a highest real multiple-zero parameter \(a_{\max}(N)\in(0,a_0)\) exists. Theorem 1.2(ii) proves \(a_{\max}(N)\to a_0\). Its Table 2 reports \(N(a_0-a_{\max})=0.76,0.75,0.74,0.74\) for \(N=24,40,64,96\), respectively. It does not give the asymptotic coefficients.

**Theorem.** With the preceding normalization,
\[
 a_0-a_{\max}(N)=\frac{\kappa_*}{N}+\frac{d_*}{N^2}+O(N^{-3}),\quad
 \kappa_*=\frac{3\log2}{2\sqrt2},\quad
 d_*=\frac{\pi^2-6(\log2)^2}{8\sqrt2}.
\tag{2}
\]
In particular \(T^*-T_{\max}=3T^*/N+O(N^{-2})\) with \(T^*=4|J|/(k_B\log2)\).

More generally, write \(A=2\sqrt2/3,\ c=\sqrt2/3\), and for fixed real \(\kappa\) and complex \(\xi\) set
\[
           a=a_0-\kappa/N,\qquad
           t=a^{-1}+\xi/N^2,\qquad p=(1-a^2)t.
\]
Along even \(N\to\infty\),
\[
 p^{-N}F_N(a,-t)\ \longrightarrow\
 {\cal{F}}(\kappa,\xi)
 :=1+2e^{-A\kappa}\cosh\sqrt{A^2\kappa^2-c\xi},
\tag{3}
\]
locally uniformly for complex \(\xi\). Uniformity also holds for \(\kappa\) in fixed compact real intervals. The right side is entire in \(\xi\), with the square root understood through the even power series of cosh. For \(\kappa<\kappa_*\) its zeros are real and simple; at equality they are real double zeros; for \(\kappa>\kappa_*\) they are nonreal and simple. This describes the crossover near \(z=-1/a\); spin flip gives its reciprocal companion. Finite zeros in compact scaled regions converge with multiplicity when their limit-region boundary contains no zeros of (3).

The following argument proves (2), including global exclusion of any larger real collision in the required interval. It does not assert that every finite-\(N\) collision is a fold, or that the highest collision is unique in the entire complex field plane.

## 2. Normalized cubic and exact inequalities

The chain-exchange odd eigenvalue of (1) is \(p=(1-a^2)t\) at \(z=-t\). The other three eigenvalues divided by \(p\) are roots of the monic cubic
\[
 P(x;a,t)=x^3+\frac{1+a^2-a^3w}{1-a^2}x^2
                +\frac{a^3w-a^2(1+a^2)}{1-a^2}x-a^2,
 \qquad w=t+t^{-1}.
\tag{4}
\]
This follows from [Kam], Lemma 9.1, Eq. (9.2), by substitution and division by \(p^3\); it is valid for complex \(t\ne0\). The even/odd factorization has the earlier Matveev–Shrock antecedent [MS], credited by the source. In particular, for the special scalar \(t_0=1/a\),
\[
    P(x;a,t_0)=(x+1)(x+R(a))(x-S(a)),\quad
    R(a)=\frac{a(a+\sqrt{a^2+4})}{2},\quad S(a)=\frac{a^2}{R(a)}.
\tag{5}
\]
This is [Kam], Eq. (9.5) after normalization. At \(a=a_0\), \(R=1,\ S=1/2\). Direct differentiation gives
\[
    (\log R)'(a_0)=2A=\frac{4\sqrt2}{3},\qquad
    (\log R)''(a_0)=-\frac{56}{27}.
\tag{6}
\]
Indeed the first derivative is \(a^{-1}+(a^2+4)^{-1/2}\).

For real \(t>1\), \(w\) increases strictly with \(t\). In (4),
\[
       \partial_w P(x;a,t)=\frac{a^3}{1-a^2}x(1-x),\quad
             P(0)=-a^2,\quad P(1)=2.
\tag{7}
\]
On any interval in \(t>1\) where the cubic has a nonreal conjugate pair, let \(s\) denote its unique real root and \(r\) the modulus of the pair in units of \(p\). Since \(P(0)<0<P(1)\), \(0<s<1\), and the product of roots is \(a^2\); hence \(r=\sqrt{a^2/s}\). Moreover \(P_x(s)>0\) because \(P_x(s)=|s-x_{\rm pair}|^2\); (7) yields
\[
                   \frac{ds}{dt}<0,\qquad \frac{dr}{dt}>0 .
\tag{8}
\]
For every \(t>t_0\) in such an interval, \(P(S(a);a,t)>0\) by (5), (7), since \(S(a)\in(0,1)\). The cubic has only one real root and leading coefficient one, so \(s<S(a)\). This already gives the useful global comparison \(r>\sqrt{R(a)}\). We refine the comparison at the first phase sample to obtain the second coefficient in (2).

We will also use that, once all negative real roots are absent at a given \(t>1\), they never reappear at any larger \(t\). At a \(t\) where the other two roots are nonreal, \(P(x)<0\) for all \(x<0\) because its unique real root lies in \((0,1)\). By (7), \(P\) is strictly decreasing with \(t\) at each fixed negative \(x\). Hence no negative root exists subsequently. Finally, for sufficiently large real \(t\), \(P(2)<0\) by (4), whereas \(P(1)>0\), \(P(0)<0\), and \(P(x)\to+\infty\) at \(+\infty\). There are then three distinct positive real roots.

## 3. The entire scaling function

Write \(\eta=1/N\), \(a=a_0-\kappa\eta\), \(t=a^{-1}+\xi\eta^2\), and \(x=-1+\eta u\). By (5)–(6),
\[
  \eta^{-2}P(-1+\eta u;a,a^{-1})
           \longrightarrow -\tfrac32 u(u-2A\kappa).
\]
At the critical point \((x,a,t)=(-1,a_0,a_0^{-1})\), (7) and \(dw/dt=1-t^{-2}=1/2\) give \(P_t=-1/\sqrt2\). Thus uniformly for bounded parameters \(u,\kappa,\xi\),
\[
 \eta^{-2}P(-1+\eta u;a,a^{-1}+\xi\eta^2)
 \longrightarrow -\frac32\big[u(u-2A\kappa)+c\xi\big].
\tag{9}
\]
The divided polynomial/analytic function has a removable singularity at \(\eta=0\): (5) exhibits two factors of \(\eta\) at \(\xi=0\), and the perturbation in \(t\) is of order \(\eta^2\). Its coefficients in \(u\) therefore converge analytically, and on compact sets the error is \(O(\eta)\).

For a compact parameter set, choose a fixed sufficiently large circle in the \(u\)-plane so that the limiting quadratic in (9) has both roots inside, uniformly separated from the circle. By Rouché, for sufficiently small \(\eta>0\) two roots \(u_\pm\), counted with multiplicity, remain bounded inside it and converge as an unordered pair to the two roots of this quadratic. The remaining cubic root \(s\) is close to \(1/2\), because it is simple at \(\eta=0\). The latter root contributes \(s^N=o(1)\) uniformly. For even \(N\),
\[
             (-1+u_\pm/N)^N=(1-u_\pm/N)^N\longrightarrow e^{-u_\pm}
\]
uniformly on bounded \(u_\pm\). Combining the odd eigenvalue \(1\) in units of \(p\) with the two scaled roots
\[
                       u_\pm=A\kappa\pm\sqrt{A^2\kappa^2-c\xi}
\]
gives (3), including at their coincidence, by continuity of the symmetric sum. Uniformity on compact parameter sets follows either directly from unordered root convergence or from the analytic contour expression for the sum. All arguments involve traces of powers, which equal sums of eigenvalue powers even at defective matrices: no diagonalizability assumption is used.

The zero equation is \(\cosh v=-e^{A\kappa}/2\), with \(v^2=A^2\kappa^2-c\xi\). For real \(\kappa<\kappa_*=\log2/A\), the right side is in \((-1,0)\), so \(v\) is purely imaginary and the derivative \(\sinh v\ne0\); the corresponding \(\xi\) are real and simple. At equality \(v=(2j+1)i\pi\) (\(j\in\mathbb{Z}\)); the derivative vanishes but the second derivative is nonzero, so squared-variable zeros are double. For \(\kappa>\kappa_*\), \(v=\pm b+(2j+1)i\pi\), where \(b=\operatorname{arcosh}(e^{A\kappa}/2)>0\); all corresponding \(\xi\) are nonreal and simple. Here no listed \(v\) vanishes, so locally passing from \(v\) to \(v^2\) preserves multiplicities. The identification \(v\leftrightarrow-v\) simply gives the same zero, not extra multiplicity. Hurwitz/Rouché applied to (3) gives the claimed local convergence; in particular for any fixed \(\kappa>\kappa_*\), nonreal finite zeros occur for all sufficiently large even \(N\).

## 4. Uniform first-phase sample and its refined amplitude

We need a sharper assertion than the local nonreal-zero result; in particular, no other real collision outside this scaled region may occur at a larger \(a\).

Fix an arbitrary compact interval \(0\le\kappa\le K\), where \(K>\kappa_*\). At
\[
           \xi_0(\kappa)=\frac{A^2\kappa^2+\pi^2}{c}
\tag{10}
\]
the two limiting roots of (9) are \(A\kappa\pm i\pi\), strictly simple and nonreal. For small real \(\eta\ge0\) and \(\xi\) near (10), the scaled root \(u_+(\eta,\kappa,\xi)\) with positive imaginary part is analytic locally by the implicit function theorem for the divided equation in (9), and the other is its conjugate. The branch choices agree on overlaps, and compactness gives a common sufficiently small range of \(\eta\), with uniform analytic estimates. The original normalized eigenvalue \(x_+=-1+\eta u_+\) is in the upper half-plane for \(\eta>0\). Let \(0<\phi<\pi\) be its argument. The analytic logarithm near 1 gives
\[
 \theta_\eta(\kappa,\xi):=\frac{\pi-\phi}{\eta}
    =-\eta^{-1}\operatorname{Im}\log(1-\eta u_+)
 \ \longrightarrow\ \sqrt{c\xi-A^2\kappa^2}.
\tag{11}
\]
It extends smoothly in real parameters to zero \(\eta\), with \(\partial_\xi\theta_0=c/(2\pi)>0\) at (10). Applying the real implicit function theorem uniformly over compact \(\kappa\) gives
\[
 \theta_\eta(\kappa,\xi_\eta(\kappa))=\pi,\qquad
             \xi_\eta(\kappa)=\xi_0(\kappa)+O(\eta).
\tag{12}
\]
For \(\eta=1/N\), this is precisely the phase \(\phi=\pi-\pi/N\). The corresponding \(t=t_0+\eta^2\xi_\eta>t_0\); throughout \(0\le\kappa\le K\), \(\xi_0\) is bounded above and below by positive constants.

At this point the normalized root \(r=|x_+|\) satisfies an accurate amplitude expansion. In a neighborhood of the critical point, the positive root \(s(a,t)\) is analytic because \(P_x(1/2;a_0,a_0^{-1})=9/4\ne0\). From (5) it is \(S(a)\) at \(t=t_0(a)\). By (7),
\[
     s_t(a_0,a_0^{-1})
        =-\frac{P_t(1/2;a_0,a_0^{-1})}{P_x(1/2;a_0,a_0^{-1})}
        =-\frac{1}{18\sqrt2}.
\tag{13}
\]
Indeed \(P_t=(1/\sqrt2)(1/4)(1/2)=1/(8\sqrt2)\). Hence for bounded \(\kappa,\xi\),
\[
   s=S(a)-\frac{\xi\eta^2}{18\sqrt2}+O(\eta^3),\qquad
   \log r=\tfrac12\log(a^2/s).
\]
Using \(a^2/S(a)=R(a)\), \(S(a)=1/2+O(\eta)\), and (6), this yields the uniform expansion
\[
  \eta^{-1}\log r
    =-A\kappa+\eta\left(-\frac{14}{27}\kappa^2
                          +\frac{\xi}{18\sqrt2}\right)+O(\eta^2).
\tag{14}
\]
At the phase sample (12), define
\[
 B(\kappa)=-\frac{14}{27}\kappa^2+\frac{\xi_0(\kappa)}{18\sqrt2}.
\tag{15}
\]
Then \(\log(2r^N)=\log2-A\kappa+\eta B(\kappa)+O(\eta^2)\) uniformly. In particular
\[
 B_*:=B(\kappa_*)=\frac{\pi^2-6(\log2)^2}{12},\qquad
                      d_*=\frac{B_*}{A}.
\tag{16}
\]
These formulas follow by \(A\kappa_*=\log2\), \(\kappa_*^2=9(\log2)^2/8\), and \(c=\sqrt2/3\).

## 5. Global sign count excludes larger collisions

For each \(a=a_0-\kappa/N\) with \(0\le\kappa\le K\), consider the connected component \((t_1,t_2)\) of nonreal-root parameters \(t>t_0\) containing the sample (12). Its endpoints are finite: all roots are real at \(t_0\) by (5), and all are real for large \(t\) by Section 2. At either endpoint the pair is a real double root. At the left endpoint it is negative, since the entire interval from \(t_0\) up to the sample has length \(O(N^{-2})\) and throughout this interval two eigenvalues are near \(-1\) and the other near \(1/2\). At the right endpoint it is positive, since at the sample negative real roots are absent and by (7) they cannot reappear at larger \(t\); zero is never a root by \(P(0)=-a^2\). Thus the phase \(\phi\in(0,\pi)\) of the upper pair is continuous and tends to \(\pi\) as \(t\downarrow t_1\) and to zero as \(t\uparrow t_2\). This is exactly the type of component used in [Kam], Lemma 9.4. Our local sample is now known to belong to such a component even just below \(a_0\).

As in the source's proof of Theorem 1.2(i), choose \(v_k\) to be the largest point in this component where \(\phi=k\pi/N\), for \(k=1,\ldots,N-1\). Because the endpoint phase tends to zero, the intermediate value theorem implies
\[
                 t_1<v_{N-1}<v_{N-2}<\cdots<v_1<t_2 .
\]
In particular all phase samples are at or to the right of the local sample (12), since that sample has \(\phi=(N-1)\pi/N\). By (8) the normalized complex modulus at every phase sample is at least its value at (12), and the positive root is at most \(S(a)\). Uniformly in \(0\le\kappa\le K\), for large \(N\), \(S(a)\le q<1\) for a fixed \(q\), because \(S(a)\to1/2\).

The exact trace on the component is
\[
                p^{-N}F_N(a,-t)=1+s^N+2r^N\cos(N\phi).
\tag{17}
\]
At odd indexed phase samples the sign is negative whenever \(2r^N>1+s^N\); at even indexed samples it is positive. At the two component endpoints the exact trace is positive because all eigenvalues are real, \(N\) is even, and \(p\ne0\). Consequently under the sufficient condition
\[
                       2r_{\rm sample}^N>1+q^N
\tag{18}
\]
there are \(N\) distinct negative real zeros between the two negative endpoint fugacities. Since these satisfy \(|z|>t_0>1\), reciprocity gives another \(N\) distinct zeros with \(|z|<1\); degree \(2N\) implies that these are all zeros and all are simple. This genuinely global step excludes collisions elsewhere at any parameter fulfilling (18).

Write \(\eta=1/N\). By (14)–(16) at the sample, the logarithm on the left side of (18) is
\[
              L_\eta(\kappa)=\log2-A\kappa+\eta B(\kappa)+O(\eta^2)
\tag{19}
\]
uniformly for \(0\le\kappa\le K\). Choose a fixed sufficiently large \(C_0>0\) and set \(K_\eta=\kappa_*+d_*\eta-C_0\eta^2\). The polynomial part of (19) is decreasing on this compact interval for small \(\eta\), since \(B'\) is bounded and \(A>0\). At \(K_\eta\), its order-\(\eta\) term cancels by \(A d_*=B_*\). The remainder after this cancellation has the form \(A C_0\eta^2+O(\eta^2)\), with the bound on the other order-\(\eta^2\) terms independent of \(C_0\) for each fixed \(C_0\) and all sufficiently small \(\eta\). Indeed it is \(B'(\kappa_*)d_*\eta^2+O_{C_0}(\eta^3)\), in addition to the uniform error in (19). Thus \(C_0\) can be chosen so that \(L_\eta(\kappa)\ge c_0\eta^2\) with \(c_0>0\) on \(0\le\kappa\le K_\eta\). It follows that \(2r_{\rm sample}^N\ge 1+c_0\eta^2>1+q^N\) for large \(N\). This proves (18) simultaneously for every \(a_0-K_\eta/N\le a\le a_0\). For \(a\ge a_0\), \(a<1\), the source's theorem applies. There is therefore no real collision at any of these larger parameters, giving
\[
             a_0-a_{\max}(N)
                \ge \kappa_*\eta+d_*\eta^2-O(\eta^3).
\tag{20}
\]

## 6. A genuine real double zero at the matching scale

For the converse we construct an actual collision, not merely a failure of a sufficient sign condition. Near the point \((\eta,\kappa,\xi)=(0,\kappa_*,\xi_*)\), where \(\xi_*=\xi_0(\kappa_*)\), the scaled roots \(u_\pm\) of (9) are analytic and simple. The real positive root \(s\) is near \(1/2\). For \(\eta>0\) define the smooth real function
\[
   G(\eta,\kappa,\xi)
        =1+s^{1/\eta}
           +\exp\!\left(\frac{\log(1-\eta u_+)}{\eta}\right)
           +\exp\!\left(\frac{\log(1-\eta u_-)}{\eta}\right).
\tag{21}
\]
For real parameters \(u_-\) is the conjugate of \(u_+\). The last terms extend analytically to \(\eta=0\) using the logarithm power series. The real term \(s^{1/\eta}=\exp((\log s)/\eta)\) is jointly smooth and flat as \(\eta\downarrow0\) near these parameters, since \(s\) is bounded away from zero and one, and its derivatives have exponential decay times powers of \(\eta^{-1}\). Extending that term as zero for \(\eta\le0\) makes (21) smooth on a full real neighborhood. At \(\eta=1/N\) for even \(N\), it equals the normalized exact polynomial \(p^{-N}F_N(a,-t)\). At zero \(\eta\) it equals the function (3).

At \((0,\kappa_*,\xi_*)\), equation (3) gives
\[
     G=G_\xi=0,\qquad
     G_\kappa=A>0,\qquad
     G_{\xi\xi}=\left(\frac{c}{2\pi}\right)^2>0 .
\tag{22}
\]
Indeed for real parameters near this point, \(G(0,\kappa,\xi)=1+2e^{-A\kappa}\cos\sqrt{c\xi-A^2\kappa^2}\); the cosine at the point is \(-1\), its first derivative is zero, and its second derivative contributes the displayed positive value. Thus the Jacobian of the two equations \(G=G_\xi=0\) in the variables \((\kappa,\xi)\) is invertible: its first row is \((A,0)\) and second diagonal entry is the positive value in (22). The implicit function theorem gives smooth real functions \(\kappa(\eta),\xi(\eta)\) with these initial values and both equations true.

To compute the first correction, use the equivalent form for \(\eta>0\)
\[
             G=1+s^{1/\eta}+2e^{(\log r)/\eta}\cos\theta_\eta
\]
from (11), (21). At fixed \(\kappa_*,\xi_*\), (14) gives exponent \(-\log2+\eta B_*+O(\eta^2)\). The derivative of the cosine factor in \(\eta\) vanishes at zero because \(\theta_0=\pi\). The \(s^{1/\eta}\) term is flat. Consequently
\[
 G_\eta(0,\kappa_*,\xi_*)=-B_* ,\qquad
                  \kappa'(0)=B_*/A=d_* .
\]
The last equation follows by differentiating \(G(\eta,\kappa(\eta),\xi(\eta))=0\) and using \(G_\xi=0,\ G_\kappa=A\) in (22). Therefore
\[
        \kappa(\eta)=\kappa_*+d_*\eta+O(\eta^2).
\tag{23}
\]

For even \(N\) sufficiently large, the real parameter \(a=a_0-\eta\kappa(\eta)\in(0,a_0)\) and real fugacity \(z=-1/a-\eta^2\xi(\eta)\) give a real multiple zero of the exact partition polynomial. Indeed (21) and its \(\xi\) derivative are zero, \(p\ne0\) and the derivative of the fugacity with respect to \(\xi\) is \(-\eta^2\ne0\). The second derivative is nonzero by (22) and continuity, so this local collision is an ordinary double zero. By definition \(a_{\max}(N)\) is at least this parameter, yielding
\[
           a_0-a_{\max}(N)\le\kappa_*\eta+d_*\eta^2+O(\eta^3).
\tag{24}
\]
In combination with (20) this proves (2). No assertion that this particular local branch is the exact highest collision at every finite \(N\) is needed for the asymptotic.

Finally \(T(a)=-2|J|/(k_B\log a)\), so \(T'(a_0)=8\sqrt2|J|/[k_B(\log2)^2]\) and \(T'(a_0)\kappa_*=12|J|/(k_B\log2)=3T^*\). Taylor expansion proves the physical-temperature statement.

## 7. Checks and primary antecedents

The exact values are \(\kappa_*=0.7351936076014104\ldots\), \(d_*=0.6175593368175537\ldots\). The two terms predict \(N(a_0-a_{\max})\) as \(0.7609252,0.7506326,0.7448430,0.7416265\) for the four lengths \(24,40,64,96\) used in the source, consistent with its displayed precision. This numerical comparison is merely a check: the proof is the analytic sign count and matching local real double-zero construction. The companion replay script verifies the relevant derivatives and constants by symbolic algebra.

[Kam] Chon-Fai Kam, *Collisions of Lee–Yang zeros in the Ising antiferromagnet on coupled chains*, arXiv:2612.47278v1 (29 December 2026), https://arxiv.org/html/2612.47278v1 . Actual Theorem 1.1, Theorem 1.2, Lemmas 9.1–9.5, Eq. (9.2), (9.5), (9.12), Table 2 and §9.5 are the primary source. We credit explicitly its transfer matrix factorization, all-length high-temperature real/simple theorem, limit a0 and sign-count strategy. The new assertion here is the exact first two finite-length coefficients and exceptional-point entire crossover, with global exclusion of larger real collisions in the matching window.

[MS] Victor Matveev and Robert Shrock, *On properties of the Ising model for complex energy/temperature and magnetic field*, J. Phys. A 41 (2008), 135002, DOI 10.1088/1751-8113/41/13/135002, arXiv:0711.4639, https://arxiv.org/abs/0711.4639 . The earlier two-row transfer decomposition is credited by [Kam], Lemma 9.1 discussion.

Marco Mandap, *The Arc Threshold of the Two-Row Ising Torus: Exact Factorization, an Algebraic Critical Coupling, Uniformity in the Circumference, and the Rate of Convergence*, arXiv:2611.04165v1 (3 November 2026), https://arxiv.org/abs/2611.04165 . The different ferromagnetic two-row periodic torus arc condition and its inverse-square circumference rate are a direct adjacent recent antecedent to exact transfer-matrix finite-length asymptotics. The present antiferromagnetic ladder with a single rung bond, real-negative collision threshold, and inverse-length deficit are distinct.

Muhammad Sedik, Junaid Majeed Bhat, Abhishek Dhar and B. Sriram Shastry, *Yang-Lee zeros of certain antiferromagnetic models*, Phys. Rev. E 110 (2024), 014117, https://doi.org/10.1103/PhysRevE.110.014117 . Their high-temperature expansions and square-lattice/mean-field antiferromagnetic zeros are related antecedents. We make no general claim for arbitrary lattices, the increasing number of coupled chains, all finite collisions, or experimental detection.
