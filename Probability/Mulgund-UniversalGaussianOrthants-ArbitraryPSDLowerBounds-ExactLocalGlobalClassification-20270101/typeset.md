# A complete local-to-global classification of universal Gaussian lower-orthant thresholds under arbitrary positive-semidefinite covariance lower bounds

Blake Stone — January 1, 2027

### Abstract

For every real symmetric matrix \(0\preceq B\preceq I\), we classify exactly the finite threshold vectors \(t\) for which every correlation matrix \(R\succeq B\) has Gaussian lower-orthant probability at least the independent product. The condition is equivalent to a first-variation test at independence, despite the nonlinear orthant probability. Write \(a_i=\varphi(t_i)/\Phi(t_i)\) for the lower-tail inverse Mills ratios and \(Q=I-B\). Universality holds if and only if \(Qa=0\), or \(Q\) has rank one and its signed generating vector has a single strictly dominant weighted coordinate, with every other nonzero coordinate of opposite sign. Equality is exactly independence. When the condition fails, positive definite violating correlations exist arbitrarily close to independence. This extends the companion exact rank-one domination theorem answering Mulgund's Open Problem 8.3 to every positive-semidefinite lower bound for which independence itself is admissible. The proof combines elementary optimization of Gram-vector resultants with the centered-factor Gaussian variational inequality used by Mulgund. No new general Gaussian correlation theorem is assumed or claimed.

## 1. Exact characterization

Let \(m\ge1\), let \(I\) be the \(m\times m\) identity, and let \(B\) be real symmetric with \(0\preceq B\preceq I\) in Loewner order. Define the admissible correlation family
\[
 {\cal C}(B)=\{R:\ R\succeq B,\ R_{ii}=1\ (1\le i\le m)\}.
\]
Here \(R\succeq0\) follows from \(B\succeq0\); \(I\in{\cal C}(B)\). For \(t\in\mathbb R^m\), let
\[
 P_R(t)=\Pr\{X_i\le t_i\text{ for all }i\},\quad X\sim N(0,R),
 \qquad
 a_i=r(t_i)=\frac{\varphi(t_i)}{\Phi(t_i)}>0.
\]
All thresholds are finite. Set \(Q=I-B\), \(q_i=Q_{ii}\ge0\), and
\[
 \ell_i=a_i\sqrt{q_i},\qquad
 L=\sum_i\ell_i,\qquad
 M=\max_i\ell_i,\qquad
 \delta=\max(0,2M-L).
 \tag{1}
\]

**Theorem.** The following conditions are equivalent:

1. \(P_R(t)\ge P_I(t)=\prod_i\Phi(t_i)\) for every \(R\in{\cal C}(B)\).
2. For every admissible \(R\), the right derivative of \(P_{(1-s)I+sR}(t)\) at \(s=0\) is nonnegative.
3. \(a^{\mathsf T}Qa=\delta^2\).
4. Either \(Qa=0\), or \(Q\) is nonzero of rank one and can be written \(Q=vv^{\mathsf T}\), with \(v\ne0\), such that, after optionally reversing the sign of \(v\), there is one index \(i_0\) for which
\[
 v_{i_0}>0,\qquad v_j\le0\ (j\ne i_0),
 \qquad
 a_{i_0}v_{i_0}>\sum_{j\ne i_0}a_j|v_j|.
 \tag{2}
\]
Zero coordinates of \(v\) are allowed, as is a support consisting of just \(i_0\). The zero-sum equality case belongs to \(Qa=0\).

In the affirmative cases the lower-orthant inequality is strict for every admissible \(R\ne I\), including singular correlations. In the negative cases there are positive definite admissible correlations arbitrarily close to \(I\) with \(P_R(t)<P_I(t)\).

The test in (3) is numerical and involves only the covariance lower bound and the Mills ratios at the specified thresholds, not optimization over the correlation family. It is equivalent to the structural test in (4). Every positive-semidefinite lower bound in this theorem has independence admissible; no claim is made about indefinite lower bounds or \(B\not\preceq I\).

### Rank-one source and higher-rank consequences

Mulgund, *Stochastic Domination of Gaussian Maxima: A Resolution of the Weak Simplex Conjecture*, arXiv:2607.14087v4, §8 Open Problem 8.3, asks for all finite \(t\) universal over \(R\succeq {\bf1}{\bf1}^{\mathsf T}/m\). Our preceding rank-one companion answers exactly that question and all rank-one lower bounds \(B=uu^{\mathsf T}\) with \(\|u\|=1\). It gives the centered-factor asymmetric inequality when \(a\) is proportional to a positive \(u\). Here that result is recovered automatically: for \(m\ge3\), \(Q=I-uu^{\mathsf T}\) has rank at least two, so the condition is \(a\in\operatorname{span}u\). This requires all coordinates of \(u\) to be nonzero with the same sign, and all inverse Mills ratios proportional to \(|u_i|\). For the original uniform \(u\) it is precisely equality of the thresholds because the inverse Mills ratio is strictly decreasing. In \(m=2\), \(Q\) has rank one, and the alternatives recover the earlier bivariate exceptions (all thresholds if \(u_1u_2\ge0\), none otherwise). The case \(m=1\) is trivially universal.

More generally:

- If \(\operatorname{rank}(I-B)\ge2\), the universal threshold vectors are exactly the inverse Mills vectors \(a\) in the eigenspace of \(B\) with eigenvalue one. This is a completely explicit positive-orthant intersection with a linear subspace. In particular no finite thresholds are universal if \(B\prec I\) and \(m\ge2\).
- If \(B=I\), independence is the only admissible correlation and all thresholds work.
- If \(I-B=vv^{\mathsf T}\) has rank one, every universally admissible threshold vector comes either from a zero weighted signed sum \(v^{\mathsf T}a=0\) or from a strictly dominant coordinate as in (2). This includes many nonconstant threshold vectors for which \(Ba\ne a\). It is genuinely broader than the earlier rank-one Mills matching.

For example, in dimension three take \(v=(2,-1,-1)/\sqrt6\), \(B=I-vv^{\mathsf T}\). The positive vector \(a=(3,1,1)\) satisfies (2) but \(Ba\ne a\); since \(r:\mathbb R\to(0,\infty)\) is a bijection, it is realized by finite thresholds. Admissible correlations can even have a negative \((2,3)\) entry: take \(R=B+ww^{\mathsf T}\) with \(w=(2,1,-1)/\sqrt6\). Its diagonal is one and \(R_{23}=-1/3\). Thus this example is not explained by entrywise covariance comparison.

## 2. Independence derivative and the exact Gram minimization

The set of admissible correlations is precisely
\[
 R=B+Z,\qquad Z\succeq0,\quad Z_{ii}=q_i .
 \tag{3}
\]
The baseline \(I\) corresponds to \(Z=Q\).

For a symmetric zero-diagonal direction \(A\), the covariance \(I+sA\) is positive definite for sufficiently small \(|s|\). Differentiating its Gaussian density at zero gives
\[
 \left.\frac{d}{ds}P_{I+sA}(t)\right|_{s=0}
   =P_I(t)\sum_{i<j}A_{ij}a_i a_j
   =\frac{P_I(t)}2\,a^{\mathsf T}Aa .
 \tag{4}
\]
Indeed the density derivative is \(\tfrac12(x^{\mathsf T}Ax-\operatorname{tr}A)\prod_i\varphi(x_i)\). It can be integrated on the lower orthant by domination by a constant times \((1+|x|^2)e^{-c|x|^2}\), uniformly for small \(|s|\); independence and \(\int_{-\infty}^{t_i}x\varphi(x)\,dx=-\varphi(t_i)\) yield (4). This is the independence specialization of Plackett's classical formula.

For any \(Z\) in (3), the convex segment \(I+s(Z-Q)\) belongs to \({\cal C}(B)\) for \(s\in[0,1]\) and is positive definite for \(s<1\), since it equals \((1-s)I+s(B+Z)\). By (4),
\[
 \left.\frac{d}{ds}P_{(1-s)I+s(B+Z)}(t)\right|_{s=0}
 =\frac{P_I(t)}2\big(a^{\mathsf T}Za-a^{\mathsf T}Qa\big).
 \tag{5}
\]
Thus (2) of the theorem holds exactly when \(Q\) minimizes \(a^{\mathsf T}Za\) subject to the prescribed diagonal and positive semidefiniteness. If it does not, taking a minimizing \(Z\) makes the derivative strictly negative, and all sufficiently small positive \(s\) furnish the promised strict counterexamples.

We compute this minimum completely. Write \(Z\) as a Gram matrix of real vectors \(z_i\) with \(\|z_i\|=\sqrt{q_i}\); then
\[
 a^{\mathsf T}Za=\left\|\sum_i a_i z_i\right\|^2 .
\]
The lengths of the vectors \(a_i z_i\) are exactly \(\ell_i\) from (1). The minimum norm of their sum is
\[
 \delta=\max(0,2M-L).
 \tag{6}
\]
The reverse triangle inequality gives the lower bound by separating any largest vector from the sum of the others. If a largest length dominates the sum of the remaining lengths, place all those other vectors antiparallel to it and attain the bound in one dimension. Otherwise the vectors can be arranged as the sides of a closed planar polygon, giving zero. Here is a direct proof of the needed elementary polygon assertion: for a finite list of nonnegative lengths with total \(H\) and maximum \(h\), the attainable planar resultant magnitudes form the closed interval \([ (2h-H)_+,H]\). This is immediate for one length. Inductively adding a segment of length \(s\) gives for a prior resultant of magnitude \(x\) every magnitude in \([|x-s|,x+s]\). The union over \(x\) in the prior interval is itself a closed interval, since it is the continuous image of the connected compact rectangle of possible \(x\) and relative angles in \([0,\pi]\). Its upper endpoint is \(H+s\), and its lower endpoint is the distance from \(s\) to the prior interval. This distance equals \((2\max(h,s)-(H+s))_+\), including zero lengths. For \(m\ge2\) the planar vectors fit in \(\mathbb R^m\); for \(m=1\) the single-length formula is immediate. Their Gram matrices have the prescribed diagonal. This proves (6) exactly.

Consequently the minimum of the quadratic program is \(\delta^2\), and (5) proves equivalence of (2) and (3) of the theorem and the strict-failure statement. Condition (1) of the theorem implies (2) by taking the one-sided derivative.

### Structural equality cases

If \(\delta=0\), equation \(a^{\mathsf T}Qa=0\) is equivalent to \(Qa=0\) because \(Q\succeq0\). If \(Qa=0\), the minimum necessarily vanishes, so this case indeed satisfies (3).

Suppose instead \(\delta>0\). There is a unique strictly dominant length \(\ell_{i_0}>\sum_{j\ne i_0}\ell_j\). Use any Gram representation \(Q_{ij}=\langle y_i,y_j\rangle\). Equality in the reverse triangle bound
\[
 \left\|\sum_i a_i y_i\right\|
 \ge \|a_{i_0}y_{i_0}\|-\left\|\sum_{j\ne i_0}a_j y_j\right\|
 \ge \ell_{i_0}-\sum_{j\ne i_0}\ell_j=\delta
\]
requires equality in both inequalities. All nonzero \(y_j\) for \(j\ne i_0\) must point along a common ray (ordinary equality in the triangle inequality), and that ray must be opposite to \(y_{i_0}\) (equality in the reverse triangle inequality). If there is no other nonzero vector, the conclusion that all vectors lie on a line is immediate. Thus \(Q=vv^{\mathsf T}\) of rank one, with the signs and weighted strict dominance (2). Conversely (2) makes the same chain an equality, giving (3). This proves (3) equivalent to (4) including every degenerate case.

## 3. A centered-factor variational lower bound for any covariance

We recall the actual Gaussian input of Mulgund arXiv:2607.14087v4, §4 Lemma 4.1 and §5 Proposition 5.3, with strictness in Appendix B Proposition B.5. Lemma 4.1 specializes the centered Gaussian forward–reverse Brascamp–Lieb inequality of Milman–Nakamura–Tsuji: for any correlation matrix \(R\), including singular ones, bounded nonnegative log-concave one-variable factors \(f_i\) having positive standard Gaussian mass and zero standard Gaussian first moment satisfy
\[
 {\mathbb E}\prod_i f_i(X_i)\ge\prod_i\int f_i\,d\gamma,\qquad X\sim N(0,R).
 \tag{7}
\]
For centered truncated exponentials with strictly positive tilt and endpoint, the source's Proposition B.5 gives strict inequality whenever \(R\ne I\), with the corresponding strict antecedent of Su et al., arXiv:2608.19093, Lemma 10, also cited in the source. We use these statements as published inputs, not newly proved here.

The source's potential is defined by
\[
 H(s)=s+r(s),\qquad {\cal F}(H(s))=\log\Phi(s)+\tfrac12 r(s)^2.
\]
The map \(H:\mathbb R\to(0,\infty)\) is a strictly increasing bijection; \({\cal F}:(0,\infty)\to(-\infty,0)\) is strictly increasing and concave with
\[
 {\cal F}'(H(s))=r(s)>0,
 \qquad \lim_{b\downarrow0}{\cal F}(b)=-\infty.
 \tag{8}
\]
For \(b=H(s)\), \(\alpha=r(s)>0\), the factor \(e^{\alpha x}{\bf1}_{x\le b}\) has mass \(e^{\alpha^2/2}\Phi(s)=e^{{\cal F}(b)}\) and zero first moment under standard Gaussian, by completing the square.

Here is a convenient general form of the preceding companion argument. Suppose \(R=CC^{\mathsf T}\) is a factorization (the factor \(C\) may be rectangular). If there exists a trial \(y_0\) such that
\[
 Cy_0\ge a \quad\text{coordinatewise},\qquad
 \|y_0\|^2\le \|a\|^2,
 \tag{9}
\]
then \(P_R(t)\ge P_I(t)\), strictly if \(R\ne I\). To prove it define
\[
 J(y)=\sum_i{\cal F}(t_i+(Cy)_i)-\tfrac12\|y\|^2
\quad\text{on }\{y:t_i+(Cy)_i>0\ \forall i\}.
\]
The trial point lies in this open convex domain because \(t_i+a_i=H(t_i)>0\). By (8) and (9),
\[
 J(y_0)\ge\sum_i{\cal F}(H(t_i))-\tfrac12\|a\|^2
          =\sum_i\log\Phi(t_i).
 \tag{10}
\]
The functional is strictly concave and tends to \(-\infty\) as \(\|y\|\to\infty\) because all \({\cal F}<0\). It also tends to \(-\infty\) as a finite boundary point is approached from the domain, since at least one positive endpoint tends to zero while the other \({\cal F}\) terms are bounded above by zero. Thus its superlevel set at \(J(y_0)\) is nonempty and compact in the open domain, and a maximizer \(y_*\) exists in the interior. Put \(b_i=t_i+(Cy_*)_i\), \(\alpha_i={\cal F}'(b_i)=r(H^{-1}(b_i))>0\); stationarity yields \(y_*=C^{\mathsf T}\alpha\), hence \(b=t+R\alpha\) and \(\|y_*\|^2=\alpha^{\mathsf T}R\alpha\).

Apply (7) to the centered factors \(e^{\alpha_i x}{\bf1}_{x\le b_i}\), all bounded with positive endpoints. Gaussian exponential tilting shifts the centered Gaussian \(N(0,R)\) by \(R\alpha\); the identity is valid also for singular covariance using a standard Gaussian lift through \(C\). Therefore
\[
 e^{\alpha^{\mathsf T}R\alpha/2} P_R(t)
 ={\mathbb E}e^{\alpha^{\mathsf T}X}{\bf1}_{X\le b}
 \ge \exp\left(\sum_i{\cal F}(b_i)\right),
\]
strictly if \(R\ne I\). It follows that \(P_R(t)\ge\exp J(y_*)\ge\exp J(y_0)\ge P_I(t)\), with the same strictness. This proves the sufficient trial criterion (9).

## 4. Constructing the trial for every admissible covariance

Assume the structural condition (4) of the theorem, fix any admissible \(R=B+Z\) from (3), and factor \(Z=VV^{\mathsf T}\). Use the rectangular factor
\[
 C=[\,B^{1/2}\ \ V\,]
 \quad\text{so that }CC^{\mathsf T}=R .
\]
We seek a trial \(y_0=(B^{1/2}a,w)\).

First suppose \(Qa=0\), equivalently \(Ba=a\). Choose \(w=0\). Then \(Cy_0=Ba=a\) and
\(\|y_0\|^2=a^{\mathsf T}Ba=\|a\|^2\). Thus (9) holds. This also reproves the previous rank-one Mills-matched sufficiency, without requiring that \(B\) itself be a projection.

Now suppose instead \(Q=vv^{\mathsf T}\) and (2). Define \(A_0=v^{\mathsf T}a>0\) by the selected sign of \(v\). Write \(V_j\) for the \(j\)th row of \(V\) as a vector; by the prescribed diagonal \(Z_{jj}=Q_{jj}=v_j^2\), so \(\|V_j\|=|v_j|\). Put
\[
 w=\frac{A_0}{v_{i_0}}V_{i_0}^{\mathsf T}.
\]
Its squared norm is \(A_0^2\), and its contribution at the dominant coordinate is \((Vw)_{i_0}=A_0v_{i_0}\). For every other coordinate, Cauchy–Schwarz and \(v_j\le0\) give
\[
 (Vw)_j=\frac{A_0}{v_{i_0}}\langle V_j,V_{i_0}\rangle
          \ge -A_0|v_j|=A_0v_j.
\]
If \(v_j=0\) then the row \(V_j=0\), so the same conclusion holds exactly. Consequently \(Vw\ge A_0v=Qa\) coordinatewise, and
\[
 Cy_0=Ba+Vw\ge Ba+Qa=a,\qquad
 \|y_0\|^2=a^{\mathsf T}Ba+A_0^2
          =a^{\mathsf T}(B+Q)a=\|a\|^2.
\]
The sufficient trial criterion again applies. This proves (4) of the theorem implies (1) and all strictness claims. Combined with the derivative and structural equivalences, the classification is complete.

Note that in the second case the positive-semidefiniteness of \(B\) is genuinely used in the trial factor; it cannot be silently dropped from the lower-bound assumption. The proof needs no nondegeneracy of \(R\), \(B\), or \(Q\); no inverse of any covariance matrix occurs in the global sufficiency argument.

## 5. Sources and scope

- A. Mulgund, *Stochastic Domination of Gaussian Maxima: A Resolution of the Weak Simplex Conjecture*, arXiv:2607.14087v4, https://arxiv.org/html/2607.14087v4 . The direct source is §8 Open Problem 8.3 for \(R\succeq J/m\), Theorem 2.1 common threshold, Remark 2.2 unequal-threshold failure, Lemma 4.1 centered product, Proposition 5.3 potential, §5.3 variational mechanism (46), and Appendix B Proposition B.5 strict centered truncated-exponential inequality. The source's one-dimensional potential and centered-factor construction are credited as essential antecedents.
- E. Milman, S. Nakamura, H. Tsuji, centered Gaussian forward–reverse Brascamp–Lieb theorem, specialized exactly as in Mulgund Lemma 4.1. Su et al. arXiv:2608.19093 Lemma 10, strict centered product antecedent as credited by Mulgund. No new proof or priority is asserted for those product inequalities.
- R.L. Plackett, *A reduction formula for normal multivariate integrals*, Biometrika 41 (1954), 351–360, covariance derivative identity. We use its independence specialization and supply the elementary proof.
- Companion, *Exact universal lower-orthant thresholds under rank-one covariance domination* (2027), the complete solution of Mulgund OP8.3 and its anisotropic rank-one extension. The present theorem subsumes it but uses the same centered-factor method with new Gram minimization and trial construction.

The new scope here is the exact test for every admissible positive-semidefinite lower bound \(0\preceq B\preceq I\), its local-to-global equivalence, complete rank-one-complement exceptional geometry and strictness. Broad current/historical searches for full covariance floors, orthant comparison and Mills criteria found the classical Slepian entrywise comparison, symmetric Gaussian correlation inequalities, and Mulgund's precise rank-one theorem, not this arbitrary PSD floor classification. Raw WRS (14,045 entries) and AIRR (5,021 entries) source and semantic checks on the original Mulgund source found no competing exact scope. The classical product and derivative inputs and the earlier companion are explicitly credited.