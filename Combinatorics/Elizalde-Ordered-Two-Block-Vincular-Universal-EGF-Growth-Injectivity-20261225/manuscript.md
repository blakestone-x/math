# A universal generating-function transform for ordered two-block vincular patterns, with full asymptotics for monotone terminal blocks

## Abstract and main results

Let \(\tau\) be any nonempty consecutive permutation pattern of length \(m\), and let \(P_\tau(z)=\sum_{n\ge0}p_{\tau,n}z^n\) be its exponential generating function, where \(p_{\tau,n}\) is the proportion of permutations of length \(n\) avoiding \(\tau\). Define the vincular pattern \(21-\tau\) to mean \(21-(\tau_1+2)\cdots(\tau_m+2)\): an adjacent descending pair followed disjointly by a consecutive block standardized to \(\tau\), every value in that block larger than both values of the pair. Let \(V_\tau(z)\) be the EGF for this avoidance class, also normalized by factorials.

We prove an exact universal transform:
\[
 \boxed{
 V_\tau(z)=\exp\left(\int_0^1
 \frac{z e^{zt}}{1-(e^{zt}-1)(P_\tau(z(1-t))-1)}\,dt\right).}
 \tag{T}
\]
It holds as an analytic identity near zero, hence coefficientwise as formal series. It also holds if \(\tau\) is replaced by a finite nonempty family of consecutive patterns, requiring avoidance of every corresponding two-block pattern and using the simultaneous consecutive-avoidance EGF.

The transform is injective. If two consecutive avoidance sequences first differ at index \(k\), their two-block avoidance counts first differ at index \(k+2\), by exactly the same integer difference. Consequently the classes \(21-\sigma\) and \(21-\tau\) are Wilf equivalent if and only if \(\sigma,\tau\) are consecutively Wilf equivalent. The forward preservation of consecutive Wilf equivalence, and equality of the \(12-\tau\) and \(21-\tau\) avoidance sequences for every single \(\tau\), are earlier results of Elizalde (2006), Propositions 5.2 and 5.3, and are not new claims here.

For any \(\tau\) of length \(m\ge2\) let \(R_\tau\in(1,\infty]\) denote the radius of \(P_\tau\). The exact radius of \(V_\tau\) is
\[
 \boxed{\rho_\tau=\min_{0<b<R_\tau}
 \left\{b+\log\left(1+\frac1{P_\tau(b)-1}\right)\right\},}
 \tag{R}
\]
with the minimum attained in the interior. Thus the normalized exponential growth rate is \(1/\rho_\tau\). This is an explicit scalar formula given the arbitrary consecutive-avoidance generating function, not the first general computability result for vincular growth rates.

For the monotone terminal block \(\tau=12\cdots m\), \(m\ge3\), define the classical reciprocal EGF
\[
 D_m(b)=\frac1{P_\tau(b)}
       =\sum_{j\ge0}\left(\frac{b^{mj}}{(mj)!}
                         -\frac{b^{mj+1}}{(mj+1)!}\right).
\]
Let \(R_m\) be its first positive zero. The function
\(f(b)=b-\log(1-D_m(b))\) has a unique minimizer \(b_*\in(0,R_m)\), with \(f''(b_*)>0\). Put \(\rho=f(b_*)\) and
\[
 \kappa=\pi\, e^{\rho-b_*}D_m(b_*)\sqrt{2/f''(b_*)},\qquad
 A=\kappa/\sqrt{\rho},\qquad
 c=\lim_{z\uparrow\rho}\left(\log V_\tau(z)-\frac{\kappa}{\sqrt{\rho-z}}\right).
\]
The finite-part limit \(c\) exists and is finite below. We prove the full equivalent for the raw counts \(v_n\):
\[
 \boxed{
 v_n\sim
 \frac{e^c2^{-1/3} A^{1/3}}{\sqrt{3\pi}}\,
   n!\,\rho^{-n}n^{-5/6}
   \exp\!\left(3(A^2/4)^{1/3}n^{1/3}\right).}
 \tag{M}
\]
By the known \(12-\tau\) versus \(21-\tau\) equivalence and complement symmetry of the consecutive monotone block, this covers either ordering of the first pair and either monotone orientation of the terminal block. For \(m=2\), the transform and the full equivalent reduce to the exact prior theorem of Zixuan He (December 3, 2026), WRS-P001868-v1, DOI:10.5281/zenodo.24775716; no new solution of 12–34 avoidance or of Bevan–Cheon–Kitaev Conjectures 13–14 is claimed.

## 1. Relation to prior work

Elizalde, *Asymptotic enumeration of permutations avoiding generalized patterns*, Adv. Appl. Math. 36 (2006), 138–155, DOI:10.1016/j.aam.2005.05.006, arXiv:math/0505254, Section 5 after Proposition 5.1, already describes a generalized record-top decomposition into alternating low monotone blocks and high blocks avoiding an arbitrary consecutive \(\tau\). Propositions 5.2 and 5.3 derive Wilf equivalences from this decomposition. The underlying high/low structural description is thus established prior, not asserted here as new. Section 3.1, Proposition 3.1 also gives the different one-letter-prefix transform \(P_{1-\tau}(z)=\exp(\int_0^zP_\tau(s)\,ds)\), independently obtained by Kitaev, which concerns a distinct pattern.

Bevan, Cheon and Kitaev, *On naturally labelled posets and permutations avoiding 12–34*, EJC 126 (2025), 104117, DOI:10.1016/j.ejc.2024.104117, arXiv:2311.08023v2, Section 3.2, establish multivariate functional equations for the length-two terminal block and conjecture its full asymptotic. Zixuan He, *Exact enumeration and multiplicative asymptotics for 12-34 avoiders*, WRS-P001868-v1, December 3, 2026, DOI:10.5281/zenodo.24775716, resolves those conjectures with exactly the \(m=2\) integral and full constants, by a record-top precursor and saddle method. His full hosted text was examined for generalized blocks; it is scoped to the length-four pattern and does not state an arbitrary terminal-block transform. Section 6 below specializes our result to the known case only as a consistency check. The new contribution is the universal transform, exact growth-rate variational formula, injectivity, and all longer monotone terminal blocks, not the base case or the general record mechanism.

He, *Computing factorial growth rates for vincular permutation patterns*, WRS-P011071-v1, December 20, 2026, gives convergent spectral bounds for arbitrary Case 2 vincular growth and a positivity classification for Case 3. This is credited as established general rate computability; it does not give the transform (T) or the all-longer-monotone-block equivalent (M). The present formula is a specialized explicit scalar evaluation and a full asymptotic on an infinite subfamily.

## 2. Exact transform via first-step decomposition of uniform variables

Use a sequence of independent uniform \([0,1]\) samples, whose ranks are equally likely permutations. At every nonempty surviving prefix record its last value \(x\) and the least upper (first) endpoint \(t\) of any completed adjacent descent, taking \(t=1\) if there has been none. The record is nonincreasing. A forbidden second block must consist entirely of values greater than the record at its beginning. A past descent sharing its final position with the first value of that block cannot witness the forbidden occurrence, since its upper endpoint is greater than the shared value. Hence the use of the record does not erroneously allow overlapping positional blocks.

When all values of a maximal run of samples above the current \(t\) are high, its record remains fixed: any new descent within that run, or from its end into a low sample, has its upper endpoint greater than \(t\). If the record \(t<1\) arose from an actual descent, the descent witnessing it ends strictly before the start of a high run (its lower endpoint is below \(t\)). Thus precisely the consecutive \(\tau\)-occurrences wholly within that high run are forbidden. There is no forbidden occurrence crossing a low sample since a low sample is not above the record; nor may a record created later invalidate a block retroactively, as the first pair must occur before the block. Whenever a descent from a low value \(x\le t\) lowers the record to \(x\), its new last value is below that new record, so no earlier partial high-run memory must be retained. These facts justify a renewal description from low states, even for arbitrary consecutive \(\tau\).

Define \(F(x,t;z)\) for low states \(0\le x\le t\le1\) as the length generating series for the probabilities of a valid continuation with \(x\) already observed; artificial states represent a pre-existing record whose witnessing descent precedes any future high run. For \(|z|<1\) all coefficients are between zero and one and the series is bounded and absolutely uniformly convergent. Let \(L(t)=\int_0^t F(x,t;z)\,dx\). Denote by \(H(t)\) the high-run contribution without the factor \(z\) for the first high sample. Every maximal initial high run of length \(\ell\ge1\) is internally a consecutive-\(\tau\) avoider, with probability-volume \((1-t)^\ell p_{\tau,\ell}\). The word then either ends or continues with a low sample and a valid continuation starting there, contributing the factor \(1+zL(t)\). Distinct high-run lengths describe disjoint alternatives for a word. Consequently
\[
 zH(t)=(1+zL(t))(P_\tau(z(1-t))-1).
 \tag{1}
\]
On \(|z|<1\) this series argument involves only absolutely convergent sums and integrals.

For a low current state \(x\le t\), the next sample has three cases. It is above \(t\), in which case its full high-run contribution is \(zH(t)\); it is in \((x,t]\), an ascent keeping the old record; or it is below \(x\), a descent establishing the new record \(x\). Including the option to stop, this gives
\[
 F(x,t)=1+zH(t)+z\int_x^t F(y,t)\,dy+zL(x).
 \tag{2}
\]
At equality \(x=t\) these formulas define the artificial boundary state consistently; endpoints of integration have zero probability. Starting from the first uniform sample with record 1, the desired EGF is \(1+zL(1)\).

Put \(Q(x,t)=\int_x^t F(y,t)\,dy\). It is absolutely continuous in \(x\), satisfying
\(Q'(x,t)+zQ(x,t)=-(1+zH(t)+zL(x)),\ Q(t,t)=0\).
Solving by integrating factor and taking \(x=0\) yields
\[
 L(t)=\int_0^t e^{zs}(1+zH(t)+zL(s))\,ds.
 \tag{3}
\]
Set \(U(t)=1+zL(t)\) and
\(B(t,z)=1-(e^{zt}-1)(P_\tau(z(1-t))-1)\).
Substituting (1) into (3) gives
\[
 \begin{split}
 U(t)-1
 &= (e^{zt}-1)(1+U(t)(P_\tau(z(1-t))-1))
       +z\int_0^t e^{zs}(U(s)-1)\,ds,\\
 B(t,z)U(t)&=1+z\int_0^t e^{zs}U(s)\,ds .
 \end{split}
 \tag{4}
\]
The denominator is nonzero for \(|z|\) sufficiently small uniformly in \(t\), since it is 1 at zero. The integral equation then gives continuity of \(U\), and \(W(t)=B(t,z)U(t)\) is differentiable with
\(W'(t)=z e^{zt} W(t)/B(t,z)\), \(W(0)=1\). Its explicit exponential solution and \(B(1,z)=1\) give (T). This proof applies unchanged with a family of simultaneous consecutive avoidances in the high blocks. All initial conditions and normalizations include the empty permutation.

If \(m=1\) then \(P_\tau=1\), giving \(V_\tau(z)=\exp(e^z-1)\), the already known Bell-number case.

## 3. Exact injectivity and inverse Wilf equivalence

Suppose \(P_\sigma(z)-P_\tau(z)=d z^k+O(z^{k+1})\), \(d\ne0\), with \(k\ge1\) since both series have constant term 1. The difference of the exponents in (T) is
\[
 d z^{k+2}\int_0^1 t(1-t)^k\,dt+O(z^{k+3})
 =\frac{d}{(k+1)(k+2)}z^{k+2}+O(z^{k+3}).
\]
This follows directly by taking the difference of the reciprocal denominators; they both have constant term 1 while \(e^{zt}-1=zt+O(z^2)\). The exponentiation preserves the first different coefficient because both exponents have constant term 0. Multiplying by \((k+2)!\) shows that the difference of raw vincular counts at their first distinct index \(k+2\) is \(k!d\), precisely the raw consecutive-avoidance count difference at \(k\); all earlier counts agree. Therefore equal two-block sequences imply equal consecutive sequences. Conversely equality of input series implies equality of outputs by (T), also already implied for single patterns by Elizalde's Proposition 5.2. For \(12-\tau\) use the earlier Proposition 5.3 equivalence.

## 4. Exact growth radius for every single terminal block of length at least two

Write \(P=P_\tau\), \(R=R_\tau\). If \(m\ge2\), the probability of avoiding \(\tau\) on every one of \(\lfloor n/m\rfloor\) disjoint \(m\)-position segments is \((1-1/m!)^{\lfloor n/m\rfloor}\), an upper bound on full consecutive avoidance. Hence \(R>1\). Also \(P(b)-1>0\) for \(0<b<R\), since its coefficient of \(z\) is 1.

The normalized consecutive-avoidance probabilities \(p_n\) are submultiplicative, since avoidance on a full word implies separate avoidance in each of two disjoint independent blocks. All are positive for a single pattern of length at least two (choose one of the two monotone permutations that avoids it). By Fekete's lemma and the power-series radius relation, \(p_n\ge R^{-n}\) for every \(n\), with \(R=\infty\) allowed. If \(R<\infty\), this gives \(P(b)\ge(1-b/R)^{-1}\), in particular divergence as \(b\uparrow R\).

Let \(f(b)=b+\log(1+1/(P(b)-1))\). At \(b\downarrow0\), \(f(b)\to\infty\); at \(R=\infty\), \(f(b)\ge b\to\infty\). For finite \(R>1\), \(f(b)\to R\) and
\[
 f(b)\le b-\log(b/R)<R
\]
for \(b<R\) sufficiently near \(R\), since \(-\log(b/R)\sim(R-b)/R<R-b\). Hence in all cases the global minimum \(\rho\) is achieved at some interior \(b_*\), and \(\rho<R\) when the latter is finite. The minimum value is strictly greater than 1: for \(0<b<1\), \(P(b)\le1/(1-b)\) and thus \(f(b)\ge b-\log b>1\); for \(b\ge1\), \(f(b)>b\ge1\). Therefore \(1<\rho<R\).

For nonnegative \(z<\rho\), writing \(b=z(1-t)\), \(a=z-b\), the denominator in (T) stays strictly positive: in the interior \(b>0\), the defining inequality \(a<f(b)-b\) is equivalent to \((e^a-1)(P(b)-1)<1\); at the endpoints the product vanishes. Compactness on the \(t\)-interval and the nonnegative coefficients of both factors give holomorphy for \(|z|<\rho\) by the same triangle inequality and differentiation-under-integral argument as in the base case. Thus the series (T) equals the EGF throughout this disk.

At \(z=\rho\) there is a singular denominator at \(b=b_*\in(0,\rho)\). To see divergence of the exponent, change integration variable from \(t\) to \(b=z(1-t)\) on the positive real axis:
\[
 I(z)=\log V_\tau(z)=\int_0^z
       \frac{e^{z-b}}{1-(e^{z-b}-1)(P(b)-1)}\,db.
 \tag{5}
\]
With \(D(b)=1/P(b)>0\), the integrand is
\(e^{z-b}D(b)/(1-e^{z-f(b)})\). Near the interior minimizer the numerator is uniformly positive for real \(z\uparrow\rho\), and \(0\le f(b)-\rho\le C(b-b_*)^2\) by analyticity and the zero first derivative at the minimum. For \(\varepsilon=\rho-z>0\) small we have
\(1-e^{-(\varepsilon+f(b)-\rho)}\le \varepsilon+C(b-b_*)^2\), so the integral over a fixed small neighborhood of \(b_*\) grows at least as a positive multiple of \(\varepsilon^{-1/2}\). All other contributions are nonnegative. Therefore \(V_\tau(z)\to\infty\) as \(z\uparrow\rho\), proving that its radius is exactly \(\rho\). The normalized two-block avoidance sequence is likewise submultiplicative and positive (a monotone word avoids a descent followed by a larger block), so its root limit exists by Fekete's lemma and equals \(1/\rho\). This proves (R) without assuming all minimizers are unique or nondegenerate. We do not assert (M) for arbitrary nonmonotone \(\tau\).

## 5. Strictly nondegenerate minimum for every monotone terminal block of length at least three

For \(\tau=12\cdots m\), the reciprocal EGF \(D_m(b)\) displayed in the abstract is the classical formula of Elizalde and Noy, *Consecutive patterns in permutations*, Adv. Appl. Math. 30 (2003), 110–125, DOI:10.1016/S0196-8858(02)00527-4. Only this established identity for the consecutive block itself is needed.

We verify that \(D_m\) has its first positive root \(R_m\in(1,2)\), with \(D_m'(R_m)\in(-1,0)\), and that \(D_m''>0\) on \((0,R_m)\). The defining series is entire and on \(0<b<2\)
\[
 D_m''(b)=\sum_{j\ge1}\frac{b^{mj-2}}{(mj-2)!}
                 \left(1-\frac b{mj-1}\right)>0
\]
since \(m\ge3\). Also \(D_m(1)>0\), because \(1-1=0\) and every remaining term-pair is positive. To prove \(D_m(2)<0\), its first pair is \(-1\). For \(m=3\), the next pair equals \(2^3/3!-2^4/4!=2/3\), and all subsequent positive contributions are at most \(\sum_{r\ge6}2^r/r!\le(2^6/6!)/(1-2/7)<1/3\). For \(m\ge4\), the first positive contribution is at most \(2^m/m!\le2/3\), and all later positive contributions are at most \(\sum_{r\ge8}2^r/r!\le(2^8/8!)/(1-2/9)<1/3\). Dropping negative terms is harmless. Hence there is a first zero in \((1,2)\) (positivity for \(0\le b<1\) is immediate from \(1-b>0\) and positive pairs). Strict convexity with the negative value at 2 implies its derivative at the first zero is negative; it exceeds \(-1\) because \(D_m'(0)=-1\) and the derivative is strictly increasing. Throughout \((0,R_m)\), \(D_m\) therefore decreases from 1 to 0. The radius of \(P=1/D_m\) is exactly \(R_m\): its coefficients are nonnegative, so by Pringsheim's theorem any finite radius is a singularity on the positive axis; the reciprocal is regular on \([0,R_m)\) and has a simple pole at \(R_m\).

Consequently \(f(b)=b-\log(1-D_m(b))\) has
\[
 f'(b)=1+\frac{D_m'(b)}{1-D_m(b)},\quad
 f''(b)=\frac{D_m''(b)(1-D_m(b))+(D_m'(b))^2}
                  {(1-D_m(b))^2}>0.
\]
Its derivative tends to \(-\infty\) as \(b\downarrow0\), and to \(1+D_m'(R_m)>0\) as \(b\uparrow R_m\). This yields the unique critical minimizer, characterized equivalently by \(D_m'(b_*)+1-D_m(b_*)=0\), and strict nondegeneracy. In particular \(0<b_*<\rho<R_m\).

## 6. Square-root singularity of the logarithm

For the rest of the proof fix \(m\ge3\). At \(|z|=\rho\), \(z\ne\rho\), the denominator in (T) never vanishes: for \(0<t<1\) the factor \(e^{zt}-1\) has consecutive positive degrees and its modulus is strictly smaller than its value at \(|z|\); the other factor has nonnegative coefficients. Their product of moduli is thus strictly below its real-radius counterpart, which is at most 1 by definition of \(\rho\). At endpoints the product is zero. Since \(\rho<R_m\), the other factor is holomorphic on a larger disk. Compactness gives analytic continuation of \(I(z)\) to a neighborhood of every compact arc of \(|z|=\rho\) avoiding \(\rho\), with a uniform bound there.

We prove a uniform complex expansion at \(z=\rho\). Let \(\varepsilon=\rho-z\). The expression (5) initially for real \(z<\rho\) can be adapted to complex \(z\) near \(\rho\) by integrating along a path consisting of fixed real intervals up to a fixed point \(b_1\in(b_*,\rho)\), followed by a short path in a zero-free complex neighborhood of \([b_1,\rho]\) ending at \(z\). On the real segment, the only singular behavior occurs near \(b_*\); on compact intervals away from \(b_*\), the denominator \(1-e^{z-b}(1-D_m(b))\) is uniformly nonzero near \(z=\rho\), including \(b=0\), by uniqueness of the minimizer and continuity. The nonlocal portions thus depend analytically on \(z\). This deformation defines an analytic continuation when \(0<|\varepsilon|\) is small and \(|\arg\varepsilon|<3\pi/4\); the local construction below proves nonvanishing for the real local integration path in this sector. It agrees with the initial integral for positive real \(\varepsilon\) and therefore with the disk expression on their common connected region.

Near \(b_*\), the analytic function \(f(b)-\rho\) has a double zero with positive second derivative. Define \(u=(b-b_*)\sqrt{(f(b)-\rho)/(b-b_*)^2}\) with the branch positive at the real center. It is analytic and invertible near zero, with inverse \(b=b(u)\), \(b'(0)=\sqrt{2/f''(b_*)}\). Choose a fixed small real \(\eta>0\) such that \([-\,\eta,\eta]\) is contained in this coordinate chart, and split (5) at the fixed endpoints \(b(\pm\eta)\). The local integral becomes
\[
 \int_{-\eta}^{\eta}\frac{K(z,u)}{1-e^{-(\varepsilon+u^2)}}\,du,\qquad
 K(z,u)=e^{z-b(u)}D_m(b(u))b'(u).
 \tag{6}
\]
The numerator is analytic; \(K(\rho,0)>0\). The denominator has no zero for real \(u\) in the stated sector with \(\varepsilon\ne0\), after shrinking \(\eta\) and the sector radius to ensure that \(\varepsilon+u^2\) avoids every nonzero \(2\pi i\) multiple. It cannot equal zero unless \(\varepsilon\) is negative real or zero, excluded. There is an absolute \(c_1>0\) such that \(|\varepsilon+u^2|\ge c_1(|\varepsilon|+u^2)\) in this sector.

The function \(1/(1-e^{-s})-1/s\) is analytic at zero. Thus its contribution in (6) is analytic near \(z=\rho\). For the remaining integral with denominator \(\varepsilon+u^2\), write the numerator as
\(K(z,0)+uK_1(z)+u^2K_2(z,u)\), with \(K_2\) analytic and uniformly bounded. The odd term integrates to zero. The \(u^2\) term equals
\[
 \int_{-\eta}^{\eta}K_2(z,u)\,du
  -\varepsilon\int_{-\eta}^{\eta}\frac{K_2(z,u)}{\varepsilon+u^2}\,du.
\]
The second term is \(O(|\varepsilon|^{1/2})\) uniformly by the denominator bound, and the first is analytic. The constant numerator integrates against
\[
 \int_{-\eta}^{\eta}\frac{du}{\varepsilon+u^2}
 =\pi\varepsilon^{-1/2}-2/\eta+O(|\varepsilon|),
\]
using the square-root branch positive on positive real \(\varepsilon\). This identity follows either by an arctangent and its convergent expansion at infinity or by subtracting the analytic tail integral from the whole-line integral, which equals \(\pi/\sqrt{\varepsilon}\) on the slit plane. Since \(K(z,0)=K(\rho,0)+O(|\varepsilon|)\), the local singular term is \(\pi K(\rho,0)\varepsilon^{-1/2}\), and all remaining contributions admit a common finite constant plus \(O(|\varepsilon|^{1/2})\). This proves
\[
 I(z)=\kappa(\rho-z)^{-1/2}+c+O(|\rho-z|^{1/2})
\]
with the constants specified in the abstract, uniformly in the sector, and proves existence of the real finite-part limit \(c\). The remainder is holomorphic in the sector, so by Cauchy derivative bounds on a disk of radius a fixed multiple of \(|\rho-z|\) inside the sector near the positive-real approach, its \(j\)-th derivative is \(O(|\rho-z|^{1/2-j})\) for any fixed \(j\). This is enough for the saddle argument and does not require an unproved Puiseux expansion.

For the already solved \(m=2\) case, \(P=e^b\), \(D=e^{-b}\), \(b_*=\log2\), \(\rho=\log4\), \(f''(b_*)=2\), and \(\kappa=\pi\). Formula (5) is exactly He WRS-P001868's integral, whose finite-part constant is \(c=\log2-3\). Formula (M) then reduces to that established full equivalent. This is a consistency check and explicit attribution, not a new result for the base pattern.

## 7. Complete coefficient asymptotic

For completeness the saddle step is given directly, although the base case already uses the same type of argument in He. Rescale \(w=z/\rho\), \(J(w)=I(\rho w)\), \(G(w)=V_\tau(\rho w)\). With \(A=\kappa/\sqrt{\rho}\),
\[
 J(w)=A(1-w)^{-1/2}+c+O(|1-w|^{1/2})
 \tag{7}
\]
uniformly near \(w=1\) in the disk, and on the wider sector above. The analytic remainder has the derivative bounds just established. Set
\(\delta=(A/(2n))^{2/3}\), \(r=1-\delta\). For large \(n\) define \(a=rJ'(r)\) and \(B=(r\partial_r)^2 J(r)\). From (7),
\[
 a=n+O(\delta^{-1/2}),\qquad B\sim(3A/4)\delta^{-5/2}.
\]
Cauchy's coefficient integral is
\[
 [w^n]G(w)=\frac{G(r)r^{-n}}{2\pi}
 \int_{-\pi}^{\pi}
   \exp(J(re^{i\theta})-J(r)-in\theta)\,d\theta .
 \tag{8}
\]
On \(|\theta|\le\theta_*=\delta^{5/4}\log(1/\delta)\), we have \(|1-re^{i\theta}|\asymp\delta\) and the argument lies inside the wider sector. The bound on the third derivative of \(J(re^{i\theta})\) is \(O(\delta^{-7/2})\) uniformly there, by (7) and the Cauchy bounds on its remainder. Taylor's theorem with the exact first and second derivatives thus gives
\[
 J(re^{i\theta})-J(r)-in\theta
 =i(a-n)\theta-\tfrac12B\theta^2+O(\delta^{-7/2}|\theta|^3).
\]
The linear and cubic errors are uniformly \(o(1)\): respectively \(O(\delta^{3/4}\log(1/\delta))\) and \(O(\delta^{1/4}\log^3(1/\delta))\). The central integral is therefore \((1+o(1))\sqrt{2\pi/B}\), since \(\sqrt{B}\theta_*\to\infty\).

For a fixed sufficiently small \(\theta_0>0\), equation (7) and
\(|1-re^{i\theta}|^2=\delta^2+2r(1-\cos\theta)\ge\delta^2+c_2\theta^2\)
give
\[
 \begin{split}
 \delta^{-1/2}-\Re(1-re^{i\theta})^{-1/2}
 &\ge\delta^{-1/2}
    (1-(1+c_2\theta^2/\delta^2)^{-1/4})\\
 &\ge c_3\delta^{-1/2}\min\{\theta^2/\delta^2,1\}
 \end{split}
\]
for \(|\theta|\le\theta_0\) and constants \(c_2,c_3>0\). Hence on the intermediate arcs \(\theta_*\le|\theta|\le\theta_0\) the real exponent in (8) is at most \(-c_4\log^2(1/\delta)+O(1)\); the bounded remainder in (7) does not affect this estimate. These integrals are \(o(\delta^{5/4})\) in absolute value. On the remaining compact arcs, the analytic continuation away from 1 bounds \(J(re^{i\theta})\) uniformly, whereas \(J(r)\sim A\delta^{-1/2}\); their contributions are also \(o(\delta^{5/4})\). This justifies the saddle calculation without an unproved assumption excluding other singularities or controlling complex arcs from real data alone.

It follows that \([w^n]G(w)\sim G(r)r^{-n}/\sqrt{2\pi B}\). The real expansion (7) yields
\[
 G(r)r^{-n}\sim e^c
  \exp(A\delta^{-1/2}+n\delta)
 =e^c\exp(3(A^2/4)^{1/3}n^{1/3}),
\]
since the neglected terms are \(O(\delta^{1/2}+n\delta^2)=o(1)\). Finally
\(1/\sqrt{2\pi B}\sim 2^{-1/3}A^{1/3}n^{-5/6}/\sqrt{3\pi}\).
Multiplying by \(n!\rho^{-n}\) proves (M).

## 8. Reproducibility, prior screen and distinctions

An accompanying exact-rational coefficient checker implements (T) on truncated bivariate polynomials and exhaustively compares the coefficients with all permutations through length eight for six choices of terminal pattern (lengths one, two, three, four). For \(\tau=123\) the counts are \(1,1,2,6,24,119,704,4834,37771\); for \(\tau=132\) they are \(1,1,2,6,24,119,703,4817,37534\); and the first reported difference is at length six, as the shifted-index injectivity predicts (the consecutive length-four counts differ by one). The base case agrees with OEIS A113226, and the singleton case with Bell numbers. These finite checks are sanity checks, not proof of the asymptotics.

Direct primary-text screening on 25 December 2026 found the established structural decomposition and forward Wilf equivalence in Elizalde 2006, the exact base-case EGF and asymptotic in He 2026 (WRS-P001868; entire hosted text inspected, no general terminal-pattern extension stated), and He WRS-P011071 general growth computability. The direct WRS registry (12,447 works, 12,635 PDF versions) returned zero title matches for “21 345 permutation avoidance” and “vincular arbitrary consecutive block exponential generating function”; full-text “vincular two block consecutive pattern generating function” returned unrelated results, while “Elizalde Kitaev Baxter two block” identified the above adjacent He computability paper, which is explicitly credited. Direct Left to Solve exact search “A113226” and “2311.08023” returned no problem entries; “21-345” returned four unrelated number/string matches, and “Baxter vincular” returned the different boxed-mesh-pattern paper arXiv:2609.13764. These screens do not establish priority. The relevant literature is unusual enough that the base-case rediscovery was deliberately stopped from publication, and the distinction of the present all-terminal-block transform and longer-block theorem is essential.

No first claim is made for BCK Conjectures 13–14, the equivalent length-four single-pattern EGF, the Elizalde record decomposition, the earlier Wilf-equivalence directions, or the general existence of algorithms computing growth. The exact radius expression covers every nonempty consecutive pattern of length at least two; the full stretched-exponential *multiplicative equivalent* is asserted only for monotone terminal blocks of length at least three (with the known two-letter case recovered), not for arbitrary nonmonotone patterns or simultaneous families. No formal Lean proof or external peer review is claimed; independent mathematical audit is required before public promotion.
