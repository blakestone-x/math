# Uniform endpoint exclusion for rough damping on all flat two-tori and all flat twists

## Abstract

Deng's 2026 theorem excludes the endpoint quasimodes proposed by Kleinhenz in 2024 on the standard flat two-torus, with every fixed bounded nonnegative nonzero damping. We extend this exact stationary resolvent improvement to all flat two-dimensional metrics, including irrational and sheared ones, all flat complex line-bundle twists, and uniformly over compact metric and damping families. The arithmetic obstacle to carrying the original frequency argument across general irrational metrics is that integer separated squared-frequency levels are no longer available. We replace the exact-level circle estimate by a uniform \(L^4\) estimate on **unit-width squared-energy bands**, using a two-rectangle intersection argument on any separated planar lattice. The same mechanism bounds shifted-shell multiplicities. A nonzero modulated limit solves a one-dimensional constant-coefficient equation on the primitive transverse circle, and Sobolev locality eliminates its limiting damping source even when the damping varies in a compact \(L^2\) family. The result also permits a real bounded additional scalar potential, uniformly over compact potential families. No uniform improvement of the polynomial exponent is claimed. This is a metric, twist and compact-family strengthening of Deng's result, not a first solution of the standard torus question.

## 1. Precise theorem

Let \(X=\mathbb R^2/(2\pi\mathbb Z)^2\) with normalized Haar measure. A positive definite real symmetric \(2\times2\) matrix \(Q\) represents a constant inverse metric. The metric volume differs from the Haar measure by a constant, irrelevant to the \(L^2\) operator norms under consideration. A flat twist can be represented by \(\theta\in\mathbb R^2/\mathbb Z^2\); choose a representative in \([0,1]^2\). On periodic functions write
\[
 H_{Q,\theta}=(-i\nabla+\theta)^TQ(-i\nabla+\theta),\qquad
 H_{Q,\theta} e_k=E_{Q,\theta}(k)e_k,\qquad
 E_{Q,\theta}(k)=(k+\theta)^TQ(k+\theta), \tag{1}
\]
where \(e_k(x)=e^{ik\cdot x}\) for \(k\in\mathbb Z^2\). All operators have domain \(H^2(X)\); other representatives of the twist give unitarily equivalent operators.

Let \(\mathcal Q\) be a nonempty compact family of positive definite symmetric matrices. Let \(\mathcal W\) be a nonempty compact subset of \(L^2(X)\) whose members are real and satisfy
\[
 0\le W\le M<\infty\quad\text{a.e.},\qquad \int_X W\ge m_*>0. \tag{2}
\]
The uniform positive integral is automatic if the compact family contains only nonzero nonnegative dampings and is uniformly bounded; we state it explicitly.

**Theorem 1.** For \(Q\in\mathcal Q\), \(\theta\in\mathbb R^2/\mathbb Z^2\), \(W\in\mathcal W\), put
\[
 P_{Q,\theta,W}(\lambda)=H_{Q,\theta}-\lambda^2+i\lambda W:
 H^2(X)\longrightarrow L^2(X).
 \tag{3}
\]
For every real \(\lambda\ne0\) this map is a bounded isomorphism. Moreover
\[
 \lim_{L\to\infty}\,
 \sup_{\substack{|\lambda|\ge L,\ Q\in\mathcal Q\\
                  \theta\in\mathbb R^2/\mathbb Z^2,\ W\in\mathcal W}}
 \frac{\|P_{Q,\theta,W}(\lambda)^{-1}\|_{L^2\to L^2}}{|\lambda|}
 =0. \tag{4}
\]
In particular, for every fixed flat two-torus, every fixed twist and every fixed bounded nonnegative nonzero damping, the resolvent is \(o(|\lambda|)\). Compactness is with respect to the fixed periodic-coordinate representation; no uniform assertion is made over all metrics approaching degeneration or all dampings with merely a bounded norm and a fixed mean.

Every Euclidean flat torus \(\mathbb R^2/\Lambda_{\rm space}\), with arbitrary full-rank period lattice, is represented by (1) after a linear coordinate change. The theorem therefore includes rectangular irrational metrics, nonrectangular sheared tori, and unitary quasiperiodic boundary conditions. The usual scalar damped-wave operator corresponds to the untwisted case \(\theta=0\).

The primary antecedent is Z. Deng [1], arXiv:2611.26631v1, Theorem 1.1, which proves (4) for the fixed standard metric \(Q=I\), no twist, and each fixed damping, and also obtains a little-\(o\) energy-decay assertion in that standard setting. In particular the original 2024 Kleinhenz question [2] on the standard torus was already resolved negatively by Deng. His proof uses exact integer squared-energy levels, Fourier shell correlation, and a one-dimensional modulated weak limit. The present proof retains the latter conceptual mechanism, replaces the integer-level argument by uniform band geometry for arbitrary planar lattices and twisted translates, and proves the compact-family assertion, in which the damping support need not remain fixed. We do not claim priority for the original standard result or a sharper fixed polynomial rate. The theorem is a stationary resolvent statement; uniform time-domain statements over twists approaching a zero mode are not asserted.

## 2. Uniform frequency geometry without an integer spectrum

By compactness of \(\mathcal Q\) choose constants \(0<q_-\le q_+<\infty\) with
\[
 q_- I\le Q\le q_+ I,\qquad Q\in\mathcal Q.
\]
Put \(\alpha=\sqrt{q_-}>0\). The physical dual frequencies
\[
 \xi_k=Q^{1/2}(k+\theta)
\]
form an affine planar lattice of mutual separation at least \(\alpha\); the lattice of their differences also has separation at least \(\alpha\). Their squared Euclidean lengths are exactly \(E_{Q,\theta}(k)\).

We first record a geometric estimate independent of arithmetic.

**Lemma 2 (two annuli intersection).** Fix \(L>0\). Let \(q\in\mathbb R^2\) satisfy \(|q|\ge \alpha/2\), and let \(\rho\in\mathbb R\). The set
\[
 \{\,\xi\in\mathbb R^2:\ |\xi|^2,\ |q-\xi|^2\in[\rho,\rho+L]\,\} \tag{5}
\]
is contained in at most two rectangles whose side lengths are bounded by constants depending only on \(L,\alpha\). Thus its intersection with any \(\alpha\)-separated planar set contains at most \(N(L,\alpha)\) points, independent of \(\rho,q\) and the translate of a lattice.

*Proof.* Choose an orthonormal coordinate frame along \(q\) and its perpendicular, and write
\[
 \xi=q/2+s\,\widehat q+t\,\widehat q^\perp.
\]
Subtracting the two energy conditions in (5) gives
\[
 |2|q|s|\le L,\qquad |s|\le L/\alpha.
\]
Averaging them gives
\[
 s^2+t^2+|q|^2/4\in[\rho,\rho+L].
\]
Hence \(t^2\) belongs to an interval of length at most \(L+L^2/\alpha^2\). Its intersection with the nonnegative axis is empty or an interval. On each half-line \(t\ge0\) or \(t\le0\), the corresponding set of \(t\) has diameter at most \(\sqrt{L+L^2/\alpha^2}\), using \(\sqrt b-\sqrt a\le\sqrt{b-a}\) for \(0\le a\le b\). This includes the case in which the interval reaches \(t^2=0\); no transversality is needed. The rectangle bounds follow. For the counting conclusion, place pairwise disjoint open disks of radius \(\alpha/3\) about the separated points; each rectangle enlarged by distance \(\alpha/3\) has uniformly bounded area, so comparison of the disk areas gives the required uniform count. \(\square\)

We now prove the \(L^4\) replacement for the exact-circle estimate.

**Lemma 3 (uniform squared-band \(L^4\) estimate).** There exists \(C_4\) depending only on \(q_-\) such that every \(u\in H^2(X)\), \(Q\in\mathcal Q\), \(\theta\in\mathbb R^2/\mathbb Z^2\) and \(\rho\in\mathbb R\) satisfy
\[
 \|u\|_4\le C_4\big(\|u\|_2+\|(H_{Q,\theta}-\rho)u\|_2\big). \tag{6}
\]

*Proof.* First let
\[
 v=\sum_{E_{Q,\theta}(k)\in[n,n+1)} c_k e_k
\]
for one integer \(n\ge0\). This is a finite trigonometric polynomial. Parseval applied to its square gives
\[
 \|v\|_4^4=\|v^2\|_2^2
 =\sum_{h\in\mathbb Z^2}\left|\sum_{k+l=h}c_k c_l\right|^2, \tag{7}
\]
where coefficients outside the band are zero. In physical frequency coordinates the pair sum for this coefficient is
\[
 q_h=Q^{1/2}(h+2\theta).
\]
These \(q_h\) themselves form an affine lattice of separation at least \(\alpha\). There is at most one of them satisfying \(|q_h|<\alpha/2\), since two such vectors would have mutual distance strictly less than \(\alpha\). For that exceptional index, if it exists, Cauchy–Schwarz directly gives
\[
 \left|\sum_k c_k c_{h-k}\right|^2\le\|v\|_2^4.
\]
No estimate on the number of intersecting points is required at this index. For every other \(h\), Lemma 2 with \(L=1\) bounds the number of admissible ordered pairs \((k,h-k)\) by \(N(1,\alpha)\): their physical coordinates lie in (5), and the affine frequency lattice is \(\alpha\)-separated. Consequently,
\[
 \left|\sum_{k+l=h}c_k c_l\right|^2
 \le N(1,\alpha)\sum_{k+l=h}|c_k|^2|c_l|^2.
\]
On summing over the nonexceptional indices, each ordered pair appears at only one sum. We conclude that
\[
 \|v\|_4\le C_0\|v\|_2,\qquad
 C_0=(1+N(1,\alpha))^{1/4}. \tag{8}
\]
In the standard untwisted exact-circle case, the classical Zygmund estimate gives a smaller constant; the important point here is that (8) holds for a band of width one even when eigenvalues are not integers.

Decompose \(u=\sum_{n\ge0}u_n\) into the orthogonal energy bands \(E_{Q,\theta}(k)\in[n,n+1)\). Since all energies are nonnegative, these bands exhaust them. Weighted Cauchy–Schwarz and (8) give for partial sums
\[
 \sum_{n\ge0}\|u_n\|_4
 \le C_0
  \left(\sum_{n\ge0}\frac1{1+(n-\rho)^2}\right)^{1/2}
  \left(\sum_{n\ge0}(1+(n-\rho)^2)\|u_n\|_2^2\right)^{1/2}. \tag{9}
\]
The first factor involving the series is uniformly bounded for all real \(\rho\), by translation to the nearest integer and comparison with \(\sum_{\mathbb Z}(1+n^2)^{-1}\). If \(E\in[n,n+1)\), then \(|n-\rho|\le |E-\rho|+1\) and
\[
 1+(n-\rho)^2\le3(1+(E-\rho)^2).
\]
Thus the second squared factor in (9) is at most
\[
 3\big(\|u\|_2^2+\|(H_{Q,\theta}-\rho)u\|_2^2\big).
\]
The sum of the \(L^4\) norms is finite, so the series converges in \(L^4\) to its \(L^2\) limit \(u\). This proves (6). \(\square\)

## 3. Invertibility and the contradiction sequence

For real \(\lambda\ne0\), if \(P_{Q,\theta,W}(\lambda)u=0\), taking the imaginary part of the \(L^2\) pairing with \(u\) gives \(\lambda\int W|u|^2=0\). Hence \(Wu=0\), and \((H_{Q,\theta}-\lambda^2)u=0\). The latter is a trigonometric polynomial since (1) has only finitely many frequencies on a fixed energy level. A trigonometric polynomial vanishing on a positive-measure set is identically zero: expand in one coordinate and use the one-dimensional ordinary polynomial zero property on almost every section, and then in the other coordinate by Fubini. Since \(\{W>0\}\) has positive measure, \(u=0\).

The bounded perturbation of \(H_{Q,\theta}+1\) in (3) composed with its compact inverse on \(L^2\) is a compact perturbation of the identity. It is Fredholm of index zero and injective, hence surjective, with bounded inverse \(L^2\to H^2\). Also \(P_{Q,\theta,W}(-\lambda)=P_{Q,\theta,W}(\lambda)^*\) as closed operators on \(L^2\). Their inverse norms agree.

If (4) fails, we can therefore take a sequence of positive real frequencies \(\lambda_j\to\infty\), \(Q_j\in\mathcal Q\), \(\theta_j\in[0,1]^2\), \(W_j\in\mathcal W\), and \(u_j\in H^2(X)\), \(f_j=P_{Q_j,\theta_j,W_j}(\lambda_j)u_j\), such that
\[
 \|u_j\|_2=1,\qquad \|f_j\|_2\le C/\lambda_j. \tag{10}
\]
Indeed choose near-maximizing unit forcing vectors for the corresponding inverse operators and normalize their outputs. Take subsequences throughout so that
\[
 Q_j\to Q,\quad \theta_j\to\theta,\quad W_j\to W\ \text{in }L^2(X), \tag{11}
\]
where \(Q\in\mathcal Q\), \(\theta\in[0,1]^2\), \(W\in\mathcal W\). In particular \(W\) obeys (2).

The energy identity yields
\[
 \int_X W_j|u_j|^2\le C/\lambda_j^2,\qquad
 \|\lambda_j W_j u_j\|_2^2\le C M. \tag{12}
\]
The second bound uses \(W_j^2\le M W_j\). Setting \(H_j=H_{Q_j,\theta_j}\), the free defect therefore satisfies
\[
 \|(H_j-\lambda_j^2)u_j\|_2\le C_1 \tag{13}
\]
with \(C_1\) independent of \(j\). Lemma 3 gives \(\sup_j\|u_j\|_4\le C_2<\infty\).

Writing \(c_j(k)=\widehat{u_j}(k)\), Parseval implies for every \(R>0\)
\[
 \sum_{|E_{Q_j,\theta_j}(k)-\lambda_j^2|>R}|c_j(k)|^2
 \le C_1^2/R^2. \tag{14}
\]

## 4. Vanishing modal amplitudes would force uniform density

Suppose for the moment that \(\sup_k|c_j(k)|\to0\). We show
\[
 |u_j|^2\rightharpoonup 1\quad\text{in }L^2(X). \tag{15}
\]
Fix \(\ell\in\mathbb Z^2\setminus\{0\}\). The \(\ell\)th Fourier coefficient of \(|u_j|^2\) is a sum of products \(c_j(k+\ell)\overline{c_j(k)}\). Restrict to those \(k\) for which both energies \(E_{Q_j,\theta_j}(k),E_{Q_j,\theta_j}(k+\ell)\) lie in \([\lambda_j^2-R,\lambda_j^2+R]\). By (14) and Cauchy–Schwarz the discarded terms have sum in absolute value at most \(2C_1/R\): split the omitted set according to which coefficient is outside the shell (double counting only increases the bound). For the retained indices let \(\xi=Q_j^{1/2}(k+\theta_j)\) and \(q=-Q_j^{1/2}\ell\). Then \(|q|\ge\alpha\) and \(\xi,q-\xi\) have the two specified energies. Lemma 2 with width \(2R\) bounds the number of retained terms by \(N(2R,\alpha)\). Hence
\[
 \left|\widehat{|u_j|^2}(\ell)\right|
 \le 2C_1/R+
 N(2R,\alpha)\left(\sup_k|c_j(k)|\right)^2. \tag{16}
\]
First let \(j\to\infty\) for fixed \(R\), then \(R\to\infty\). Every nonzero density coefficient tends to zero. Its zero coefficient is \(\|u_j\|_2^2=1\). Since \(|u_j|^2\) is uniformly bounded in \(L^2\), density of trigonometric polynomials in \(L^2\) gives (15).

But \(W_j\to W\) in \(L^2\), and
\[
 \left|\int_X(W_j-W)|u_j|^2\right|
 \le\|W_j-W\|_2\|u_j\|_4^2\to0. \tag{17}
\]
Thus (15) would make \(\int W_j|u_j|^2\to\int W\ge m_*\), contradicting (12). It follows that, along a subsequence, there are \(\eta>0\) and \(k_j\in\mathbb Z^2\) with
\[
 |c_j(k_j)|\ge\eta. \tag{18}
\]
The single term of the squared Fourier residual (13) bounds
\[
 |E_{Q_j,\theta_j}(k_j)-\lambda_j^2|\le C_1/\eta. \tag{19}
\]
Therefore \(|k_j+\theta_j|\to\infty\) by the uniform matrix bounds.

## 5. One-dimensional modulated limit

Put
\[
 v_j=e^{-ik_j\cdot x} u_j,\quad
 g_j=\lambda_j W_j v_j,\quad F_j=e^{-ik_j\cdot x}f_j,\quad
 b_j=Q_j(k_j+\theta_j),\quad e_j=E_{Q_j,\theta_j}(k_j)-\lambda_j^2 .
\]
The \(v_j\) have norm one and uniformly bounded \(L^4\) norm, \(g_j\) is bounded in \(L^2\) by (12), \(F_j\to0\) in \(L^2\), and \(e_j\) is bounded. Passing to subsequences,
\[
 v_j\rightharpoonup v,\quad g_j\rightharpoonup g\ \text{in }L^2,\qquad
 e_j\to e\in\mathbb R,\qquad b_j/|b_j|\to b,\quad |b|=1. \tag{20}
\]
Here \(|b_j|\to\infty\) follows from \(Q_j\ge q_- I\) and (19). The constant Fourier coefficient \(\widehat v(0)\) has absolute value at least \(\eta\), since \(\widehat v_j(0)=c_j(k_j)\) and weak convergence preserves each fixed coefficient. Thus \(v\ne0\).

The exact modulated Fourier equation at each \(h\in\mathbb Z^2\) is
\[
 \big(h^TQ_j h+2b_j\cdot h+e_j\big)\widehat v_j(h)
   + i\widehat g_j(h)=\widehat F_j(h). \tag{21}
\]
For any fixed \(h\) with \(b\cdot h\ne0\), the multiplier of \(\widehat v_j(h)\) diverges in modulus, while the other Fourier coefficients on the two sides remain bounded. Therefore \(\widehat v(h)=0\). Thus the Fourier support of the limit lies in
\[
 \mathcal L=\{h\in\mathbb Z^2:b\cdot h=0\}. \tag{22}
\]
This subgroup has rank zero or one: the real orthogonal line to nonzero \(b\) is one-dimensional, and its intersection with \(\mathbb Z^2\) is either \(\{0\}\) or the integer multiples of a primitive integer vector \(p\ne0\). No rational relation between the entries of \(Q\) is required.

The damping condition passes to the weak limit despite the varying dampings. Indeed the nonnegative square roots obey \(|\sqrt{W_j}-\sqrt W|^2\le|W_j-W|\) pointwise. By Hölder and the uniform \(L^4\) norm,
\[
 \|(\sqrt{W_j}-\sqrt W)v_j\|_2^2
 \le\|W_j-W\|_2\|v_j\|_4^2\to0. \tag{23}
\]
From (12), \(\|\sqrt{W_j}v_j\|_2\to0\); hence \(\sqrt W v_j\to0\) in \(L^2\). Multiplication by the fixed \(\sqrt W\in L^\infty\) is bounded on \(L^2\) and preserves weak convergence, so
\[
 \sqrt W\,v=0\quad\text{a.e.} \tag{24}
\]
Because \(v\ne0\) and \(\int W>0\), \(v\) cannot be a nonzero constant. Thus (22) is a rank-one subgroup and \(v\) has a nonzero Fourier coefficient at \(h=mp\) for some integer \(m\ne0\).

For this fixed \(h=mp\), equation (21) bounds \(|b_j\cdot p|\): the coefficient \(\widehat v_j(mp)\) is bounded away from zero for large \(j\), the other coefficients in (21) are uniformly bounded, and \(Q_j,e_j\) are bounded. Pass to a subsequence for which \(b_j\cdot p\to\beta\in\mathbb R\). The Fourier equation (21) on **every** \(mp\), \(m\in\mathbb Z\), now gives
\[
 \big(a m^2+2\beta m+e\big)\widehat v(mp)
       +i\,\widehat g(mp)=0,\qquad a=p^TQp>0. \tag{25}
\]

It remains to show that the forcing \(g\) still has the required support property. This is not immediate from \(W_j\to W\), since \(g_j\) contains the diverging factor \(\lambda_j\); the following bound is essential. For any fixed \(\phi\in L^2(X)\) supported in \(\{W=0\}\), Cauchy–Schwarz and (12) give
\[
 |\langle g_j,\phi\rangle|
 \le \|\lambda_j\sqrt{W_j}v_j\|_2\,
      \|\sqrt{W_j}\phi\|_2
 \le \sqrt C\,\|\sqrt{W_j}\phi\|_2\longrightarrow0. \tag{26}
\]
For the convergence on the right, note that \(\int W_j|\phi|^2 =\int(W_j-W)|\phi|^2\to0\). To verify this even for unbounded \(\phi\), truncate \(|\phi|^2\) at a fixed level, use \(L^2\) (hence \(L^1\)) convergence of \(W_j\) on the truncated portion and the uniform bound \(W_j,W\le M\) for the \(L^1\) tail of \(|\phi|^2\). Taking limits in (26) proves
\[
 g=0\quad\text{a.e. on }\{W=0\}. \tag{27}
\]
In particular this support property does not require common supports for the varying nonnegative dampings.

## 6. The limit equation and exact locality

Choose an integer vector \(q\) such that the \(2\times2\) integer matrix with rows \(p^T,q^T\) has determinant \(1\) or \(-1\); such a \(q\) exists by the primitivity of \(p\). Then
\[
 (x_1,x_2)\longmapsto (s,t)=(p\cdot x,q\cdot x)
\]
is a measure-preserving torus coordinate change. The Fourier support (22) means precisely \(v(x)=V(s)\) for a one-dimensional periodic \(V\in L^2(\mathbb T)\). Write \(W(s,t)\), \(g(s,t)\) in these coordinates, and let
\[
 w(s)=\int_{\mathbb T}W(s,t)\frac{dt}{2\pi},\qquad
 G(s)=\int_{\mathbb T}g(s,t)\frac{dt}{2\pi}. \tag{28}
\]
Then \(G\in L^2(\mathbb T)\), and its \(m\)th Fourier coefficient is \(\widehat g(mp)\). With \(D_s=-i\partial_s\), equation (25) becomes
\[
 (a D_s^2+2\beta D_s+e)V=-iG. \tag{29}
\]
The leading coefficient \(a>0\). In Fourier variables the multiplier on the left grows as \(a m^2\) at infinity. Thus \(G,V\in L^2\) imply \(V\in H^2(\mathbb T)\), and (29) holds in \(L^2\).

From (24) and Fubini, \(w(s)|V(s)|^2=0\) almost everywhere. In particular \(V=0\) a.e. on
\[
 E=\{s:w(s)>0\},
\]
a set of positive measure since \(\int w=\int W\ge m_*\). Conversely for almost every \(s\notin E\), nonnegativity of \(W\) implies \(W(s,t)=0\) for almost every \(t\), and (27) then gives \(G(s)=0\). Hence
\[
 V=0\ \text{a.e. on }E,\qquad G=0\ \text{a.e. on }\mathbb T\setminus E. \tag{30}
\]

By the locality of one-dimensional weak derivatives, if a real or complex \(H^1\) function is zero on a measurable set, its weak first derivative is zero almost everywhere on that set. One can prove this directly from its absolutely continuous representative: at a density point of the zero subset where the ordinary derivative exists, difference quotients along distinct approaching points of the zero subset are zero, so the derivative is zero. For complex functions apply the assertion to real and imaginary parts. Apply this first to \(V\in H^2\) and then to \(V'\in H^1\); it gives \(V'=V''=0\) a.e. on \(E\). Therefore the left side of (29) vanishes a.e. on \(E\), implying \(G=0\) there as well. Together with (30), \(G=0\) everywhere.

Equation (29) is now the homogeneous constant-coefficient equation. Its periodic \(L^2\) solutions have Fourier support among the integer roots of the quadratic \(am^2+2\beta m+e\), at most two indices. Thus \(V\) is a trigonometric polynomial. It vanishes on \(E\) of positive measure, so it is identically zero. This contradicts the nonzero constant coefficient of \(v\) in (20). The contradiction rules out (10) and establishes (4).

## 7. Extension to an additional bounded real potential

The preceding endpoint exclusion is stable under real bounded potentials, uniformly over compact families. This is a stronger stationary assertion than the bare-wave case and uses a one-dimensional uniqueness argument in place of the trigonometric-polynomial conclusion.

**Theorem 4.** In addition to the hypotheses of Theorem 1, let \(\mathcal V\) be a nonempty compact subset of \(L^2(X)\) of real functions with \(\sup_{U\in\mathcal V}\|U\|_\infty<\infty\). Define
\[
 P^U_{Q,\theta,W}(\lambda)=H_{Q,\theta}+U-\lambda^2+i\lambda W.
 \tag{31}
\]
There exists \(L_0<\infty\) such that these maps \(H^2\to L^2\) are invertible for \(|\lambda|\ge L_0\), uniformly in \(Q,\theta,W,U\) in the indicated families, and
\[
 \lim_{L\to\infty}\sup_{\substack{|\lambda|\ge L,\ Q\in\mathcal Q,\ \theta\in\mathbb R^2/\mathbb Z^2\\
                         W\in\mathcal W,\ U\in\mathcal V}}
 \frac{\|(P^U_{Q,\theta,W}(\lambda))^{-1}\|_{2\to2}}{|\lambda|}=0. \tag{32}
\]
This statement does not depend on a low-frequency unique continuation theorem.

*Proof.* It suffices first to exclude all sequences (10) for the perturbed operator (31), **without assuming beforehand that it is invertible**. Suppose such a sequence exists. Because \(U_j\) is real, the imaginary identity (12) is unchanged, and the free residual estimate (13) still holds after increasing \(C_1\) by \(\sup_j\|U_j\|_\infty\). Extract also \(U_j\to U\) in \(L^2(X)\) with \(U\in\mathcal V\). Every argument in §§2–4 applies verbatim. The modulated Fourier equation (21) now has the additional summand \(\widehat{U_j v_j}(h)\) on the left.

The products \(U_j v_j\) are bounded in \(L^2\) by the uniform \(L^\infty\) bound of the potentials, and converge weakly in \(L^2\) to \(Uv\). To see this for an arbitrary fixed \(L^2\) test function \(\phi\), note
\[
 \|(U_j-U)\phi\|_2\to0.
\]
For bounded \(\phi\) this follows at once from \(U_j\to U\) in \(L^2\); for general \(\phi\) approximate it in \(L^2\) by bounded truncations and use the uniform multiplier norm of \(U_j-U\). Then test \(v_j\rightharpoonup v\) against the fixed \(U\phi\). The bounded product term in the Fourier equation leaves unchanged the proof of (22), the nonconstant nature of \(v\), and the boundedness of \(b_j\cdot p\). Passing to the limit on \(mp\) now gives
\[
 (aD_s^2+2\beta D_s+e+\overline U(s))V=-iG,\qquad
 \overline U(s)=\int_{\mathbb T}U(s,t)\frac{dt}{2\pi}. \tag{33}
\]
Here \(\overline U\) denotes the fiber average, not complex conjugation. It is a bounded real scalar coefficient; \(V\) is the one-dimensional modulated limit, as in §6. Its \(H^2\) regularity follows from the constant leading coefficient and the bounded term \(\overline U V\). The support conclusions (24), (27) are unchanged, because their proof used only the dissipative bound and compactness of the damping. Consequently the locality argument in §6, including \(V'=V''=0\) almost everywhere on \(E\), proves \(G=0\) in (33).

Now \(V\) is an \(H^2\) solution of the homogeneous scalar second-order equation with bounded coefficient. It has a \(C^1\) representative in dimension one, and \(V,V'\) vanish almost everywhere on the positive-measure set \(E\). Choose a point from this set at which both continuous representatives are zero (the set of such points has positive measure). The first-order system for \((V,V')\) corresponding to (33) has bounded measurable coefficients and holds almost everywhere. Its solution is absolutely continuous. The integral equation and Gronwall's inequality with initial value \((0,0)\) force the solution to be zero on both sides of that point, hence on the entire circle. This contradicts the nonzero coefficient (18). We have excluded the sequences (10).

Every map (31) is Fredholm of index zero by composition with \((H_{Q,\theta}+1)^{-1}\), as before. If injectivity failed at arbitrarily large real frequencies within the indicated families, unit vectors in its kernel would give a forbidden sequence (10) with zero residual. Thus all maps are injective for a single sufficiently large \(L_0\), and hence invertible there. If the uniform inverse estimate (32) failed, use their inverse images of near-maximizing unit forcing and normalize exactly as before to obtain a forbidden sequence (10). This proves the result. \(\square\)

In particular real bounded potential families can vary together with the metric, twist and damping. We make no assertion about possible obstructions to invertibility at bounded frequencies, nor do we import a low-frequency unique continuation hypothesis to strengthen this conclusion unnecessarily.

## 8. Further scope and necessary distinctions

1. The bound is uniform over nondegenerate metric families and compact \(L^2\) damping families, not over arbitrary bounded measurable sets with only an integral lower bound. The compactness was used in (11), (17), (23), and (26). In particular it includes all spatial translates of a fixed damping, a compact family by the continuity of translations in \(L^2\).
2. All flat twists are allowed uniformly in the stationary result. The small possible \(q_h=Q^{1/2}(h+2\theta)\) in the frequency convolution was handled individually by Cauchy–Schwarz. Omitting this exception would incorrectly require a uniform lower bound for the length of every nonzero affine-lattice pair sum.
3. Frequencies may also be taken complex with real part tending to infinity and \(|\operatorname{Im}\lambda|\le C/|\operatorname{Re}\lambda|^2\) in the quasimode-exclusion formulation. Indeed replacing the complex frequency by its real part changes (3) by the bounded multiplication \( -(\lambda^2-(\operatorname{Re}\lambda)^2)+i(\lambda-\operatorname{Re}\lambda)W\), of norm \(O(1/|\operatorname{Re}\lambda|)\) uniformly using (2). This would produce a real sequence (10), already excluded. This is the optional complex-frequency formulation in [2, p. 2, Hint 5]. No claim is made on other complex regions.
4. The proof concerns spectral bands of bounded **squared-energy width**. The constants in Lemma 2 depend on that width. A uniform bound on the number of points in the entire thin annulus is neither assumed nor proved, and is false in general.
5. The conclusion is \(o(|\lambda|)\), not a universal power \(O(|\lambda|^{1-\delta})\) for some \(\delta>0\). The original standard-torus time-domain consequence in Deng's theorem uses a separate semigroup argument; a uniform time-domain analogue over twists approaching zero modes is outside the present stationary statement.

## References and scope record

[1] Z. Deng, *Endpoint Exclusion for Bounded Damping on the Standard Flat Two-Torus*, actual arXiv:2611.26631v1, Theorem 1.1, Lemmas 3.1, 4.1 and 5.1, §§6–8. https://arxiv.org/html/2611.26631v1 . This is the exact standard-torus antecedent; the original 2024 question was already answered there. We expressly credit its frequency-modulation mechanism, not merely its conclusion.

[2] P. Kleinhenz, *Quasimodes for the Stationary Damped Wave Operator: Sharp Decay from Schrödinger Observability*, CIRM 2024, Question 1 on p. 1, hints on p. 2. https://nsa.fjfi.cvut.cz/problems/06_CIRM_2024/2024-01/2024-01_CIRM_Kleinhenz.pdf

[3] N. Anantharaman and M. Léautaud, with appendix by S. Nonnenmacher, *Sharp polynomial decay rates for the damped wave equation on the torus*, Anal. PDE 7 (2014), 159–214. In particular Theorem 2.3 and Proposition 2.4 give the Schrödinger-observability implication and resolvent/stability connection. https://msp.org/apde/2014/7-1/apde-v7-n1-p06-p.pdf

[4] K. Datchev and P. Kleinhenz, *Sharp polynomial decay rates for the damped wave equation with Hölder-like damping*, Proc. Amer. Math. Soc. 148 (2020), 3417–3425; and P. Kleinhenz and R. P. T. Wang, *Sharp Polynomial Decay for Polynomially Singular Damping on the Torus*, Ann. PDE (2026), DOI:10.1007/s40818-025-00230-2. Specific damping profiles and sharp powers, a different question from the fixed arbitrary bounded measurable endpoint.

[5] P. Kleinhenz, *Sharp energy decay rates for the damped wave equation on the torus via non-polynomial derivative bound conditions*, arXiv:2502.09745. https://arxiv.org/abs/2502.09745 . General profile and derivative hypotheses, distinct from the arbitrary measurable theorem here.

[6] Z. He, *Dual trace quasimodes for rough damping and oblique geometric obstructions*, WRS-P000973/v/1, §1. https://worldresearchstate.com/research/papers/WRS-P000973/v/1/paper.pdf . The disk/superellipse lower-bound constructions there concern different exponents, and that paper already expressly credits Deng for exclusion of the 2024 endpoint.

The proof above is independently developed at the general-metric level by replacing Deng's integer-energy decomposition with the uniform band lemma and treating compact variations. Independent cold reviews by the director, discovery and prior lanes reconstructed the all-metric squared-band argument, the twist exception, frequency modulation, compact moving-damping support estimate, and the real-potential extension with its high-frequency Fredholm argument. The direct current exact-scope search and live registries (WRS 14,045; AIRR 5,299) returned the credited He P000973 rough-damping comparison and Deng's standard theorem, but no matching general-metric/flat-twist/compact-family theorem in the screened corpus. The own-repository tree at 7ea964c3 had no matching broad alias. These are scoped source-screening and independent proof-review receipts, not claims of journal refereeing. No first standard torus endpoint resolution is claimed.

