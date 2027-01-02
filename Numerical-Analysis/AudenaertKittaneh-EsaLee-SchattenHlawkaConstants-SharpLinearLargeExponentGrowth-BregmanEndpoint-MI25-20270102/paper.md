# Sharp linear growth of the dimension-independent Schatten Hlawka constants at the operator-norm endpoint

Blake Stone — January 2, 2027.

## Abstract

The Hlawka deficit constant for Schatten \(p\)-norms was asked by Audenaert and Kittaneh (2012/2017). Finiteness for \(1<p<\infty\) was obtained by Esa (2026), with a written proof and an explicit Bregman-ratio reduction by Lee (2026). The December 28, 2026 endpoint result determines its order as \(p\downarrow1\). We prove the sharp growth order at the opposite endpoint:
\[
 C_p=\Theta(p)\qquad(p\to\infty).
\]
More precisely \(\liminf C_p/p\ge1/(3\log2)\) and \(\limsup C_p/p\le2\). We also determine the leading large-\(p\) behavior of the two *optimal scalar Bregman comparison constants* from Lee's Remark 2.11. Their ratio is asymptotic to \(2p\). The proof uses elementary convexity and weighted AM–GM, followed by the already established Hilbert-space reduction; the matching lower order and its coefficient are already due to Eriksson (December 8, 2026, Theorem 4.1(3)); we include their cyclic diagonal calculation for completeness. Our new part is the dimension-independent upper order on arbitrary complex rectangular matrices, along with the exact scalar-comparison asymptotic. Neither finiteness for fixed \(p\) nor the cyclic extremal construction is claimed as new; the exact sharp leading constant for general Schatten matrices remains open.

## 1. Statement and prior reduction

For any complex rectangular matrices of a common size, let \(D_p(A,B)=\|A\|_p+\|B\|_p-\|A+B\|_p\) with the Schatten norm. The constant \(C_p\) is the least admissible factor in
\[
 \|A\|_p+\|B\|_p+\|C\|_p-\|A+B+C\|_p
 \le C_p\big(D_p(A,B)+D_p(B,C)+D_p(C,A)\big).
 \tag{1}
\]
It is dimension independent by definition and includes zero-deficit cases. The source Audenaert–Kittaneh poses this sharp constant in §8.2, published Problem 6, Eq. (48); the 2012 arXiv version numbers it Problem 7. The endpoint \(p=\infty\) has no finite constant, the endpoint \(p=1\) also has no finite constant (Colbrook), while \(C_2=1\). Esa's proof and Lee's written account establish finiteness at all interior \(p\). The December 28, 2026 endpoint paper in the NLA MI-25 catalogue proves the exact order \(C_{1+\varepsilon}\asymp1/[\varepsilon\log(1/\varepsilon)]\); we do not reassert that result.

For \(p>1\), put
\[
 \phi_p(s)=|s|^p/p,\quad \phi_p'(s)=\operatorname{sgn}(s)|s|^{p-1},
 \quad \psi_p(s)=\operatorname{sgn}(s)|s|^{p/2}.
\]
For \(a\ne b\) define the positive scalar ratio
\[
 R_p(a,b)=
 \frac{\phi_p(a)-\phi_p(b)-\phi_p'(b)(a-b)}
      {|\psi_p(a)-\psi_p(b)|^2}.
\]
Write \(m_p=\inf_{a\ne b}R_p(a,b)\), \(M_p=\sup_{a\ne b}R_p(a,b)\) over real pairs. These are the optimal constants in Lee's Lemma 2.4; they are strictly positive and finite. By homogeneity their extrema reduce to \(b=1\) and the ratio \(1/p\) when \(b=0\):
\[
 R_p(t,1)=\frac{|t|^p-pt+p-1}{p(\operatorname{sgn}(t)|t|^{p/2}-1)^2}.
 \tag{2}
\]
At \(t=1\) the removable value is \(2(p-1)/p^2\). Lee's Proposition 2.10, proof of Theorem 2.3 and Remark 2.11 establish precisely
\[
 C_p\le M_p/m_p . \tag{3}
\]
We invoke that theorem with full attribution, including complex rectangular matrices. The reduction uses spectral decomposition to transfer scalar Bregman inequalities to Hermitian trace Bregman inequalities, Hermitian dilation for general matrices, and a homogeneous signed-power Hilbert-space map comparing the triangle deficits of two or three matrices; applying the Hilbert Hornich–Hlawka inequality gives (3). The proof holds for any valid scalar comparison constants, since all scalar inequalities are nonstrict. Thus it applies also to the optimal infimum and supremum as defined above, with the equality \(a=b\) automatically covered.

**Theorem.** For every \(p\ge2\), \(C_p\le4p\). As \(p\to\infty\),
\[
 p\,m_p\longrightarrow1,\qquad M_p\longrightarrow2,
 \qquad
 \frac1{3\log2}\le\liminf_{p\to\infty}\frac{C_p}{p}
 \le\limsup_{p\to\infty}\frac{C_p}{p}\le2.
 \tag{4}
\]
In particular the large-\(p\) order \(p\) is exact for the full class of complex matrices. The ratio \(M_p/m_p\sim2p\) describes the scalar comparison route, not a claim that \(C_p/p\to2\).

## 2. Same-sign comparison

Set \(p\ge2\). For \(t\ge0\), write \(x=t^{p/2}\), so the numerator of \(pR_p(t,1)\) is \(x^2-px^{2/p}+p-1\), and the denominator is \((x-1)^2\). We show exactly
\[
 (x-1)^2\le x^2-px^{2/p}+p-1
          \le(p-1)(x-1)^2.                       \tag{5}
\]
For the lower bound subtract the left side, obtaining \(2x-px^{2/p}+p-2=2t^{p/2}-pt+p-2\ge0\) by the tangent-line convexity inequality \(t^{p/2}\ge1+(p/2)(t-1)\). For the upper bound subtract the middle expression from the right side; the difference is
\[
 (p-2)x^2-2(p-1)x+p x^{2/p}.
\]
When \(x>0\), divide by \(x\) and use weighted AM–GM:
\[
 (p-2)x+p x^{-(p-2)/p}\ge2(p-1).
\]
Indeed the weights \((p-2)/(2(p-1))\) and \(p/(2(p-1))\) make the weighted geometric mean exactly 1. At \(p=2\) the assertion is equality directly, and at \(x=0\) the displayed difference is zero. Thus (5) holds everywhere, and by continuity at the removable point this gives
\[
 \frac1p\le R_p(t,1)\le\frac{p-1}{p}
 \qquad(t\ge0).                                      \tag{6}
\]

## 3. Opposite-sign comparison, including the exact large-\(p\) limits

For \(t=-u<0\), \(u>0\), set \(x=u^{p/2}\). Then
\[
 R_p(-u,1)=\frac{x^2+pu+p-1}{p(x+1)^2}.
 \tag{7}
\]
Subtract half of the squared denominator before the factor \(p\) from the numerator:
\[
 x^2+pu+p-1-\tfrac12(x+1)^2
 =\tfrac12(x-1)^2+pu+p-2\ge0.
\]
Hence \(R_p(-u,1)\ge1/(2p)\). For the upper bound, if \(0<u\le1\) then \(x\le1\) and the numerator is at most \(1+p+p-1=2p\), while \((x+1)^2\ge1\). If \(u\ge1\), then \(x=u^{p/2}\ge u\) and
\[
 x^2+pu+p-1\le x^2+px+p-1\le p(x+1)^2.
\]
Therefore \(R_p(-u,1)\le2\) for all \(u>0\). Together with (6) and the \(b=0\) case this establishes \(m_p\ge1/(2p)\), \(M_p\le2\), and (3) gives \(C_p\le4p\).

For the sharper lower estimate on \(m_p\), rewrite (7) as
\[
 p R_p(-u,1)=1+\frac{pu+p-2-2x}{(x+1)^2}.
 \tag{8}
\]
When \(x\le(p-2)/2\), the fraction is nonnegative. When \(x>(p-2)/2\) and \(p>2\), it is bounded below by \(-2x/(x+1)^2\ge-2/x\ge-4/(p-2)\). Consequently for all \(p>2\),
\[
 1\ge p m_p\ge\max\{1/2,\ 1-4/(p-2)\}.
 \tag{9}
\]
The upper bound \(p m_p\le1\) uses the exact case \(b=0,a\ne0\) (or the limit \(t\to\infty\) in (2)). This proves \(p m_p\to1\). For \(M_p\), choose \(u_p=1-p^{-1/2}>0\) for \(p>1\). Then \(u_p\to1\) but \(x_p=u_p^{p/2}\le\exp(-\sqrt p/2)\to0\). Substitution in (7) shows \(R_p(-u_p,1)\to2\). Since \(M_p\le2\), we get \(M_p\to2\). The exact asymptotic \(M_p/m_p\sim2p\) and the upper limit \(2\) in (4) now follow from (3).

## 4. Prior matching lower order from Eriksson's cyclic diagonal family

The diagonal cyclic family in Esa's diagonal construction and Lee's Proposition 3.3 consists of
\[
 A=\operatorname{diag}(-s,1,1),\quad
 B=\operatorname{diag}(1,-s,1),\quad
 C=\operatorname{diag}(1,1,-s).
\]
Its deficit ratio for (1) is
\[
 \frac{3(s^p+2)^{1/p}-3^{1/p}|2-s|}
      {6(s^p+2)^{1/p}-3(2|1-s|^p+2^p)^{1/p}}.
 \tag{10}
\]
Esa's prior sharp diagonal formula gives a linear-order diagonal lower bound, sharpened by Eriksson's December 8 theorem to precisely the coefficient below, by a varying parameter. We repeat that prior argument with a slightly different parameter for completeness, not to claim the lower bound. For \(p\to\infty\) choose \(s=s_p=1-p^{-1/2}\) (so \(s\in[1/2,1)\) for \(p\ge4\)). Then \(s_p^p\le e^{-\sqrt p}=o(1)\), and hence
\[
 (s_p^p+2)^{1/p}
 =\exp\big(\log(2+s_p^p)/p\big)
 =1+\frac{\log2}{p}+o(1/p).
\]
Similarly
\[
 (2|1-s_p|^p+2^p)^{1/p}
 =2\exp\big(p^{-1}\log(1+2(p^{-1/2}/2)^p)\big)
 =2+o(1/p).
\]
The numerator of (10) tends to \(3-1=2\). Its denominator is \(6\log2/p+o(1/p)>0\) for all sufficiently large \(p\). Thus (10) divided by \(p\) tends to \(1/(3\log2)\). The defining inequality (1) applied to this \(3\times3\) real diagonal family gives the lower limit in (4). Combined with the general upper it proves the exact linear growth order.

This lower bound and the exact coefficient \(1/(3\log2)\) are explicitly prior by Eriksson's Thm.4.1(3); his statement is a diagonal lower bound and uses the already proved diagonal upper \(K_p\le p\), not a dimension-independent upper for all matrices. No first operator-norm endpoint failure, no first sharp diagonal formula and no general extremal-family classification is asserted. The sharp asymptotic prefactor \(C_p/p\), its existence as a limit, and the exact finite-\(p\) constants all remain outside this proof.

## 5. Sources and scope

[A–K] K. M. R. Audenaert and F. Kittaneh, *Problems and Conjectures in Matrix and Operator Inequalities*, arXiv:1201.5232v3, §8.2 Problem 7, Eq. (48); published Banach Center Publications 112 (2017), §8.2 Problem 6, same equation. Original deficit question.

[E] Ezzeri Esa, *Dimension-independent Hlawka constants for Schatten norms*, September 2026 proof release, immutable source https://github.com/savarin/hlawka-schatten/tree/1829591140522193a81ae721330e4d775c81123e . Prior fixed-\(p\) finiteness and sharp large-\(p\) diagonal family/one-variable formula, with their separate verification scope credited. No first construction claim.

[L] Seokbin Lee, *The Hlawka-Schatten inequality: an exposition of recent progress*, arXiv:2611.30356v1, actual Theorem 2.3, Lemma 2.4, Proposition 2.10, Remark 2.11 and Proposition 3.3, https://arxiv.org/html/2611.30356v1 . His Remark 2.11 explicitly asks quantitative estimates on \(m_p,M_p\); the full inequality (3) is his already proved result used here. We answer the large-\(p\) order of that comparison and of the actual constant using direct scalar inequalities.

[Er] Lluis Eriksson, *Sharp Phase Transitions, Zero-Pair-Deficit Rigidity, Quantum Holevo Hlawka, and the Dimensional Blowup Trichotomy for Noncommutative Schatten-p Hlawka Inequalities*, December 8, 2026, AIRR ARR-2026-5ECQ232XSV82B96S v1, actual Theorem 4.1(3) and Eq. (13), https://airr.science/papers/ARR-2026-5ECQ232XSV82B96S/versions/v1/ . The direct text gives the precise lower limit \(1/(3\log2)\) for the cyclic family with \(s_p=1-2\log p/p\), and credits the earlier diagonal \(K_p\le p\) bound. We claim neither this lower bound nor the diagonal growth order as new. The present upper theorem applies to every complex matrix size, not just diagonal matrices.

[NLA] OpenProblemsInNLA, MI-25 (actual statement and Dec 28 endpoint partial result), https://github.com/ajt60gaibb/OpenProblemsInNLA/tree/main/matrix-inequalities-and-norms/MI-25 . The separate \(p\downarrow1\) order \(1/[\varepsilon\log(1/\varepsilon)]\), including the published endpoint technical appendix, is prior. This note concerns the opposite endpoint \(p\to\infty\) only.

Current scoped source gate, own full-tree gate and independent cold receipts pending.

Fresh exact current audit: pinned Esa README statements distinguish the general existential ratio (M_p/m_p) from its explicitly bounded sharp diagonal special case (939p/2000<K_ple p). The actual Lee paper Remark 2.11 explicitly asks quantitative estimates of the scalar ratio. The actual Eriksson full-text Theorem 4.1(3) and Eq. (13) already give the precise diagonal lower leading coefficient and are credited above; its upper bound is the imported diagonal one, not a bound on arbitrary complex matrices. Fresh 08:47 UTC raw WRS14,045 and AIRR5,368 broad Hlawka/Schatten scope located this exact lower antecedent; no general linear upper was identified. Own full recursive canonical tree db9a767e94bb1936303f80a5097bbef6eb8e72bf with Hlawka/PalomarHlawka/AudenaertKittaneh/Colbrook/Schatten defect or cancellation aliases found only the distinct Audenaert–Kittaneh Cartesian singular-value inverse paper. No general upper overlap found.

Two independent cold audits of the 10,915-byte mathematical and source-receipt version (prior-art lane and combinatorics lane) were HARD. Both reconstructed the same-sign convex tangent and AM–GM, opposite-sign global comparison, optimal scalar endpoint limits, diagonal prior family asymptotic, and actual Lee complex rectangular M/m transfer; no gap. This is a sharp growth-order result for the full class, not the first diagonal linear bound or a determination of the sharp prefactor. Director final independent audit pending.
