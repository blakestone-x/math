# Gaussian absolute-sum profiles characterize all infinitely divisible real laws

**Two independent mathematical/source audits passed. External review and historical priority remain provisional.** Braverman–Mallows–Shepp (BMS), *Characterization of Probability Law by Absolute Moments of Its Partial Sums*, Theory Probab. Appl. 40 (1995), DOI 10.1137/1140027, asks whether Gaussian mean absolute sums characterize the law without symmetry. Jose Antonio Lara Benitez, *First absolute moments of partial sums do not characterize the Gaussian law*, arXiv:2612.20988v1, 13 December 2026, https://arxiv.org/pdf/2612.20988v1, Theorem 1 answers no for general increment laws. Section 2.1 p.5 asks separately for absolutely continuous and all-finite-moments counterexamples. Zixuan He, WRS-P012555-v1 (Dec26), https://worldresearchstate.com/research/papers/WRS-P012555/v/1/, already answers the latter yes, for atomic laws with prescribed finite-order Gaussian moment matching and all absolute moments finite. The present theorem separates the whole infinitely divisible class, not either unrestricted remaining question. It also establishes an exact long-time signed asymptotic with lattice resonances and infinite fourth moments.

## Theorem

Fix \(1\le p<2\). Let \(X_1,X_2,\ldots\) be independent copies of an infinitely divisible real random variable \(X\), and let \(G\sim N(0,1)\). Then

\[
 \mathbb E|X_1+\cdots+X_n|^p=n^{p/2}\mathbb E|G|^p\quad\text{for every integer }n\ge1
 \quad\Longleftrightarrow\quad X\sim N(0,1).
\]

The statement for \(p=1\) is the exact BMS–Lara Gaussian characterization on the entire infinitely divisible class, with no symmetry, absolute continuity, Cramér condition, or higher moment assumption. More generally, for any centered, variance-one, non-Gaussian infinitely divisible \(X\), write

\[
 D_p(n)=n^{p/2}\mathbb E|G|^p-\mathbb E|S_n|^p.
\]

(i) If \(1<p<2\), \(D_p(n)>0\) for all sufficiently large \(n\), whether the law is lattice or not.

(ii) If \(p=1\) and the law is nonlattice, or if its fourth moment is infinite, then \(D_1(n)>0\) for all sufficiently large \(n\).

(iii) If \(p=1\) and the law is lattice with finite fourth moment, there is an infinite subsequence \(n_k\) on which \(D_1(n_k)>0\). The complete first correction formula, including its possibly sign-changing lattice contribution, is given below.

(iv) For finite fourth moment define \(k_3=\mathbb E X^3\), \(k_4=\mathbb E X^4-3\). For \(0<p<2\) put \(C_p=(\int_0^\infty (1-\cos u)u^{-1-p}\,du)^{-1}>0\), and \(J_p=\int_0^\infty e^{-u^2/2}u^{3-p}\,du\). If \(1<p<2\), or \(p=1\) and nonlattice, then

\[
 D_p(n)=\frac{C_p J_p}{24} n^{p/2-1}
 \left(k_4-\frac{4-p}{3}k_3^2\right)
 +o(n^{p/2-1}).
\]

If \(p=1\) and the law is lattice of maximal span \(h>0\), supported in \(a+h\mathbb Z\), then with \(B_2(x)=x^2-x+1/6\) on \(0\le x\le1\), periodically extended,

\[
 D_1(n)=\sqrt{\frac2\pi}\,n^{-1/2}
 \left(\frac{k_4-k_3^2}{24}+\frac{h^2}{2}B_2(\{na/h\})\right)
 +o(n^{-1/2}).
\]

(v) If the fourth moment is infinite, define \(A(t)=\int(\cos(tx)-1+t^2x^2/2)\nu(dx)\), where \(\nu\) is the Lévy measure. For \(1\le p<2\),

\[
 D_p(n)\sim C_p n\int_0^\infty e^{-nt^2/2}A(t)t^{-1-p}\,dt
 \asymp n^{1+p/2} A(n^{-1/2}) \gg n^{p/2-1}.
\]

The final relation means the ratio to \(n^{p/2-1}\) tends to infinity. This is an exact integral equivalent even for non-regularly-varying jump tails.

## 1. The identities themselves force finite variance

Suppose the asserted Gaussian identity holds. At \(n=1\), \(\mathbb E|X|^p<\infty\), hence \(\mathbb E|X|<\infty\). Hölder and Jensen give \(\mathbb E|S_n|\le C\sqrt n\) and \(n|\mathbb EX|\le C\sqrt n\), so \(\mathbb EX=0\).

Here is a short proof that the uniform absolute-sum bound already forces finite variance, avoiding any unproved moment implication. Let \(\phi(t)=\mathbb E e^{itX}\). Fix \(t_0>0\) with \(C t_0<1/2\). The elementary inequality \(|e^{iu}-1|\le |u|\) yields \(|\phi(t_0/\sqrt n)^n-1|\le C t_0\), hence \(|\phi(t_0/\sqrt n)|^{2n}\ge1/4\). Thus \(n[1-|\phi(t_0/\sqrt n)|^2]\) is bounded, using \(1-x\le-\log x\) for \(0<x\le1\). Let \(X'\) be an independent copy. We have

\[
 n[1-|\phi(t_0/\sqrt n)|^2]
 =\mathbb E\left[n\left(1-\cos(t_0(X-X')/\sqrt n)\right)\right].
\]

Fatou gives \(\mathbb E(X-X')^2<\infty\). Independence and Fubini imply \(\mathbb E(X-x')^2<\infty\) for almost every finite value \(x'\) of \(X'\), hence \(\mathbb E X^2<\infty\). Let \(v=\mathbb EX^2\). The CLT and uniform second-moment bound of \(S_n/\sqrt n\) imply uniform integrability of its \(p\)-th power because \(p<2\). Passing to the limit in the exact identities gives \(v^{p/2}\mathbb E|G|^p=\mathbb E|G|^p\), hence \(v=1\).

In the remainder assume directly that \(X\) is centered variance one.

## 2. Fourier identity and uniform high-frequency bound, without Cramér

For any real integrable \(p\)-th power, standard scaling and Tonelli give

\[
 \mathbb E|Z|^p=C_p\int_0^\infty[1-\Re\phi_Z(t)]t^{-1-p}\,dt.
\]

For \(S_n\), this implies

\[
 D_p(n)=C_p\int_0^\infty[\Re\phi(t)^n-e^{-nt^2/2}]t^{-1-p}\,dt. \tag{1}
\]

This sign convention is the deficit of the actual moment from Gaussian. The classical \(p=1\) formula is BMS and Lara Benitez Eq. (1.2).

We need a uniform bound on every translated unit frequency interval. Let \(g(t)=(1-|t|/2)_+\). Its Fourier transform is nonnegative (it is a normalized convolution of two interval indicators). Put \(m=\lfloor n/2\rfloor\). The nonnegative function \(|\phi(t)|^{2m}\) is the characteristic function of \(S_m-S_m'\), denoted \(Z_m\). With the consistent Fourier convention \(\widehat g(x)=\int e^{itx}g(t)dt\), Fubini gives

\[
 \int g(t-b)|\phi(t)|^{2m}dt
 =\mathbb E[e^{ibZ_m}\widehat g(Z_m)]
 \le \mathbb E\widehat g(Z_m)
 =\int g(t)|\phi(t)|^{2m}dt. \tag{2}
\]

The left integral is real nonnegative; the inequality follows by absolute values and \(\widehat g\ge0\). On \([b,b+1]\), \(g(t-b)\ge1/2\). Since \(|\phi|\le1\), the desired unit integral of \(|\phi|^n\) is at most twice the right of (2).

The set \(T=\{t:|\phi(t)|=1\}\) is a closed additive subgroup of \(\mathbb R\): equality of the triangle inequality for expectation means \(e^{itX}\) is almost surely constant, and products and conjugates preserve this property, with closedness by continuity. Since variance is one, \(T\ne\mathbb R\) (the local expansion gives \(1-|\phi(t)|\sim t^2/2\)). Thus either \(T=\{0\}\) or \(T=(2\pi/h)\mathbb Z\) with \(h>0\). In the latter case \(e^{i(2\pi/h)X}\) is a.s. constant, giving the maximal-span lattice \(a+h\mathbb Z\); moreover for \(s\in T\), \(\phi(s+t)=\phi(s)\phi(t)\). On any compact interval only finitely many points of \(T\) occur. Each has a Gaussian modulus envelope \(|\phi(s+t)|\le e^{-c t^2}\) near it, from finite variance. On the compact remainder the modulus is bounded below one. Hence the right of (2) is \(O(n^{-1/2})\) uniformly in \(b\).

In particular for every fixed \(R\ge2\), sum over the unit intervals beyond \(R\):

\[
 \int_R^\infty |\phi(t)|^n t^{-1-p}dt
 \le C(X,p)n^{-1/2}R^{-p}. \tag{3}
\]

For a fixed \(\epsilon>0\), the entire high region \([\epsilon,\infty)\) is \(O(n^{-1/2})\). If nonlattice, its contribution is \(o(n^{-1/2})\) by exponential convergence on every fixed compact \([\epsilon,R]\), followed by \(R\to\infty\) in (3). This does not require \(\limsup_{|t|\to\infty}|\phi(t)|<1\).

For lattice and \(p=1\), take \(0<\epsilon<2\pi/h\). Around each positive lattice frequency \(t_j=2\pi j/h\), \(j\ge1\), put \(t=t_j+u/\sqrt n\). Then \(\phi(t)^n=e^{i n a t_j}\phi(u/\sqrt n)^n\), and \(\phi(u/\sqrt n)^n\to e^{-u^2/2}\) by centered variance one. Uniform Gaussian domination on a fixed small neighborhood yields

\[
 \int_{t_j-\delta}^{t_j+\delta} \Re\phi(t)^n t^{-2}dt
 = n^{-1/2}\sqrt{2\pi}\,t_j^{-2}\cos(nat_j)+o(n^{-1/2}).
\]

This error statement holds even with varying phases, since the complex integral before multiplication converges to a real constant and the phase has modulus one. The compact remainder is exponential. Sum first over finitely many \(j\), then use (3) and convergence of \(\sum t_j^{-2}\) to take \(R\to\infty\). The high Gaussian term in (1) is exponential. Since \(C_1=2/\pi\), the total high-frequency contribution to \(D_1(n)\) equals

\[
 \sqrt{\frac2\pi} n^{-1/2}\frac{h^2}{2}\,B_2(\{na/h\})+o(n^{-1/2}), \tag{4}
\]

using the classical Fourier series \(B_2(\{s\})=\pi^{-2}\sum_{j\ge1}\cos(2\pi js)/j^2\). This is uniform along the sequence in the sense that its additive normalized error tends to zero; no convergence of the phases is presumed.

## 3. The Lévy exponent and the finite fourth-moment asymptotic

For a centered variance-one infinitely divisible law, the Lévy–Khintchine formula with full linear compensation is valid because \(\int x^2\nu(dx)<\infty\). Write its logarithm continuously at zero as

\[
 \log\phi(t)=-\sigma^2t^2/2+\int(e^{itx}-1-itx)\nu(dx)
 =-t^2/2+A(t)+i B(t),
\]
\[
 \sigma^2+\int x^2\nu(dx)=1,\quad
 A(t)=\int\Psi(tx)\nu(dx),\quad \Psi(y)=\cos y-1+y^2/2,\quad
 B(t)=\int(\sin(tx)-tx)\nu(dx).
\]

Here \(A(t)\ge0\), \(A(t)=o(t^2)\), and \(B(t)=o(t^2)\), by dominated convergence using finite variance. For finite fourth moment the equivalent Lévy condition is \(\int x^4\nu(dx)<\infty\). This standard equivalence follows by splitting small and large jumps: small jumps plus Gaussian have all moments (indeed exponential moments of both signs from bounded jump size), and the remaining compound Poisson jump sum has finite fourth moment iff its jump measure does, by conditioning on exactly one jump and by the random-sum moment estimate. Translation and adding an independent finite-fourth-moment component cannot remove an infinite fourth moment, by \(|Y|^4\le8(|Y+Z|^4+|Z|^4)\). Differentiating the characteristic exponent, or Taylor expansion under the Lévy integral, gives

\[
 k_3=\int x^3\nu(dx),\quad k_4=\int x^4\nu(dx),\quad
 A(t)=k_4 t^4/24+o(t^4),\quad B(t)=-k_3t^3/6+o(t^3).
\]

Indeed \(\Psi(y)\le C y^4\) and \(|\sin y-y|\le C|y|^3\) globally; all integrands are integrable under these moments.

In the central region \(0<t<\epsilon\) choose \(\epsilon>0\) so \(A(t)\le t^2/4\). At \(t=u/\sqrt n\), we have

\[
 n\,[e^{nA(u/\sqrt n)}\cos(n B(u/\sqrt n))-1]
 \longrightarrow k_4 u^4/24-k_3^2 u^6/72.
\]

A dominated convergence bound on \(u\in(0,\epsilon\sqrt n)\) follows from

\[
 |e^{nA}\cos(nB)-1|\le e^{nA}\big(nA+n^2 B^2/2\big)
 \le C e^{u^2/4}(u^4+u^6)/n.
\]

After multiplying by \(e^{-u^2/2}u^{-1-p}\), the bound is integrable on \((0,\infty)\). Consequently the central contribution to (1) is

\[
 C_p n^{p/2-1}\left(\frac{k_4}{24}J_p-
 \frac{k_3^2}{72}\int_0^\infty e^{-u^2/2}u^{5-p}du+o(1)\right)
 =\frac{C_pJ_p}{24}n^{p/2-1}\left(k_4-\frac{4-p}{3}k_3^2+o(1)\right).
\]

The latter equality is integration by parts, and boundary terms vanish for \(0<p<2\). For \(p>1\), the high-frequency \(O(n^{-1/2})\) in (3) is lower order. For \(p=1\), it is lower order in nonlattice by the strengthened estimate, or equals (4) in the lattice case. The constant simplifies at \(p=1\) to \(C_1J_1=\sqrt{2/\pi}\).

## 4. Infinite fourth moment: exact signed asymptotic

We assume \(\int x^4\nu(dx)=\infty\). The elementary nonnegative function \(\Psi(y)\) satisfies

\[
 c\min(y^4,y^2)\le\Psi(y)\le C\min(y^4,y^2)\qquad(y\in\mathbb R).
\]

For \(y\ne0\), \(\Psi(y)>0\) follows from strict \(\sin^2(y/2)<(y/2)^2\); the uniform two-sided comparison follows by the Taylor limit at zero, the quadratic limit at infinity, and compactness between them. Hence \(A(t)\) is comparable, with absolute constants, to \(\int\min(t^4x^4,t^2x^2)\nu(dx)\). For any \(s>0\), scaling yields

\[
 c_0\min(s^4,s^2)A(t)\le A(st)\le C_0\max(s^4,s^2)A(t). \tag{5}
\]

In particular \(A(t)/t^4\to\infty\) as \(t\downarrow0\), by Fatou or truncated fourth moments, while \(A(t)/t^2\to0\).

The skewness term is negligible in the exact sense

\[
 B(t)^2=o(t^2 A(t)).
\]

To see this, \(|\sin y-y|\le C |y|\sqrt{\Psi(y)}\) globally from the same Taylor and large-\(y\) estimates. On \(|x|>M\), Cauchy–Schwarz thus bounds the square of the corresponding integral in \(B(t)\) by \(C t^2 A(t)\int_{|x|>M}x^2\nu(dx)\). On \(|x|\le M\), the integral is \(O_M(t^3)\), since \(\int_{|x|\le M}|x|^3\nu(dx)\le M\int x^2\nu(dx)\). Its square divided by \(t^2 A(t)\) tends to zero because \(A(t)/t^4\to\infty\). Combining the two terms and then \(M\to\infty\) proves the claim.

Let \(t_n=n^{-1/2}\) and \(a_n=A(t_n)\). Define

\[
 H_n=n\int_0^\infty e^{-nt^2/2}A(t)t^{-1-p}dt.
\]

By (5) and substitution \(t=u/\sqrt n\), \(H_n\asymp n^{1+p/2}a_n\). The upper bound follows from integrability of \(e^{-u^2/2}\max(u^4,u^2)u^{-1-p}\), and the lower bound from any fixed positive interval such as \(1\le u\le2\). Also \(na_n\to0\), \(n^2a_n\to\infty\). Thus \(H_n/n^{p/2-1}\to\infty\).

On a sufficiently small \(0<t<\epsilon\), \(A(t)\le t^2/4\). The exponential remainder satisfies

\[
 |e^{nA(t)}-1-nA(t)|\le \tfrac12 n^2 A(t)^2 e^{nA(t)}.
\]

Its contribution integrated with \(e^{-nt^2/2}t^{-1-p}\) is, by (5), \(O(n^{2+p/2} a_n^2)=o(H_n)\), since \(na_n\to0\). For every \(\eta>0\), by choosing \(\epsilon=\epsilon(\eta)\) further small, \(B(t)^2\le\eta t^2 A(t)\) there. Then the cosine correction integrated in (1) has absolute value at most

\[
 \frac{\eta n^2}{2}\int_0^\epsilon e^{-nt^2/4}t^{1-p}A(t)dt
 \le C_p'\eta n^{1+p/2}a_n
 \le C_p''\eta H_n,
\]

again by (5) and substitution. The constants do not depend on \(\epsilon,\eta,n\). For this fixed \(\epsilon\) the omitted high frequency term is \(O_\epsilon(n^{-1/2})=o(H_n)\) for every \(p\ge1\), by (3). The Gaussian tail of the approximation \(H_n\) outside \(\epsilon\) is exponentially small, since \(A(t)\le C t^2\) by finite variance. First \(n\to\infty\) and then \(\eta\to0\) now show \(D_p(n)\sim C_p H_n\), proving (v), including positive eventual deficit.

## 5. Strict sign and rigidity

For finite fourth moment, Cauchy–Schwarz in the Lévy measure gives

\[
 k_3^2\le\Big(\int x^2\nu(dx)\Big)\Big(\int x^4\nu(dx)\Big)
 =(1-\sigma^2)k_4\le k_4.
\]

For a non-Gaussian infinitely divisible law \(\nu\ne0\), hence \(k_4>0\). When \(1<p<2\), \((4-p)/3<1\) so the central coefficient is strictly positive. The remainder is lower order irrespective of lattice. At \(p=1\), equality \(k_3^2=k_4\) can occur only if \(\sigma^2=0\) and equality holds in Cauchy–Schwarz, i.e. \(x^2\) is a constant multiple of \(x\) for \(\nu\)-a.e. nonzero \(x\). This means \(\nu\) is a positive finite mass at a single nonzero point, giving a centered scalar multiple of a Poisson law, hence lattice. For a nonlattice non-Gaussian law the coefficient is strictly positive and the high term negligible.

Finally let \(p=1\) and lattice, with finite fourth moment. There always exists an infinite sequence of positive integers \(n_k\to\infty\) with distance from \(n_k a/h\) to an integer tending to zero, either exact multiples for rational \(a/h\), or by the elementary pigeonhole/Dirichlet approximation for an irrational. Along this sequence \(B_2(\{n_k a/h\})\to1/6\) by continuity of the periodic extension. The coefficient in (iv) tends to at least \(h^2/12>0\) even in the single-jump equality case. Thus on an infinite subsequence \(D_1>0\). Coupled with the infinite-fourth-moment case and §1, this proves the Gaussian rigidity theorem in full.

An instructive check: centered Poisson of rate \(\lambda>0\) scaled to variance one has \(h=\lambda^{-1/2}\), \(k_3^2=k_4=1/\lambda\). At integer \(n\lambda\), the formula reduces to the familiar negative correction of size \(\sqrt{2/\pi}/(12\lambda\sqrt n)\) to the Gaussian mean absolute value; for half-integer phase the lattice term changes sign. We do not claim eventual strict deficit at every integer \(n\) in all lattice cases.

## 6. Scope, priority, and related results

BMS (1995) gives the original characterization under symmetry. Il'inskii–Chistyakov, *On the Problem of Characterizing Probability Distributions by Absolute Moments of Partial Sums*, Theory Probab. Appl. 42 (1998), DOI 10.1137/S0040585X97976246, Theorem 3 as cited in Lara Benitez, gives Gaussian uniqueness under Cramér plus a characteristic function real near zero. Neither condition is imposed here. A. V. Kakosyan and L. B. Klebanov, *Inequalities for m-Divisible Distributions*, DOI 10.32388/Z7FB80, Theorems 1.5 and 3.1 (direct PDF https://www.qeios.com/read/Z7FB80/pdf#page=7), already show all-time Gaussian domination and equality iff Gaussian for **symmetric** infinitely divisible laws, all \(0<p<2\), by the pointwise ordering of their real characteristic functions. This stronger symmetric prior must be credited; our added result is asymmetric laws, eventual/specified-subsequence signs, lattice resonance coefficient, and infinite-fourth-moment integral asymptotic. One cannot use that symmetric pointwise inequality for \(\Re\phi\) in the asymmetric case. For general infinitely divisible asymmetric laws all-time domination itself is false: centered Poisson rate \(1/2\) has mean absolute moment \(e^{-1/2}>\sqrt{1/\pi}\), as follows by evaluating positive and negative parts.

The contemporary Lara Benitez atomic construction and He WRS all-moments construction are exact earlier solutions in their independent scopes. He Dec26 Theorem 1 explicitly says no absolute continuity claim; he does not claim infinite divisibility, and the present result shows every one of his non-Gaussian examples fails infinite divisibility (as also follows directly from matching fourth cumulant if matching order at least four). Lara's open question on existence of an arbitrary absolutely continuous example remains unresolved here; we prove such an example cannot be infinitely divisible. For arbitrary finite-fourth-moment nonlattice laws, the central expansion itself holds by the ordinary log-characteristic-function Taylor formula, and the high-frequency lemma uses no infinite divisibility; thus an absolutely continuous counterexample with finite fourth moment must satisfy \(k_4=k_3^2\) in standardized units. This necessary identity alone does not preclude arbitrary asymmetric laws.

Before freezing: current GitHub repository default branch indexed at 4b99e1c8e480614098977211e8b8411d214a24ca, exact source identifier 2612.20988 zero, author and title aliases only unrelated results. Live WRS 13,749 works /13,943 versions exact source ID one match P012555-v1, read directly above; broad absolute moments partial sums 10 unrelated, infinitely divisible Gaussian absolute moments zero. Diderot live330: source ID and infinitely divisible zero; absolute moments two unrelated geometric/polymer results. AI Proof Watch directly lists the source questions and exact primary source. Conventional exact title and class searches yielded Lara's source, BMS and Il'inskii–Chistyakov, and the symmetric Kakosyan–Klebanov prior cited above, not a matching all-asymmetric ID theorem. Priority remains provisional, no external acceptance claimed.


[Independent Energy audit](Audit-Energy.md) · [Independent Geometry audit](Audit-Geometry.md).
