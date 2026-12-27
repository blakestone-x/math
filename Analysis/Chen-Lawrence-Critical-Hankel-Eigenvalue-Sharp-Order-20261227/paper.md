# Critical exponential-square-root Hankel matrices: rigorous sharp two-sided algebraic-logarithmic decay via continuous dual Hahn comparison

Two independent internal mathematical/source audits passed, 27 December 2026; priority provisional. No numerical eigenvalues or Coulomb-fluid asymptotic assumptions enter the proof.

## 1. Exact source and result

Yang Chen and Nigel Lawrence, *Small eigenvalues of large Hankel matrices*, J. Phys. A: Math. Gen. 32 (1999), 7305–7315, DOI 10.1088/0305-4470/32/42/306, arXiv:math/0009238, https://arxiv.org/pdf/math/0009238, treated the transition in minimum moment-matrix eigenvalues for the weights exp(-x^β) on the positive half-line. Their endpoint β=1/2 asymptotic is heuristic. Yang Chen, Jakub Sikorowski and Mengkun Zhu, *Smallest eigenvalue of large Hankel matrices at critical point: comparing conjecture with parallelised computation*, Applied Mathematics and Computation 363 (2019), 124628, arXiv:1810.01478, https://arxiv.org/pdf/1810.01478; author-hosted journal PDF https://www.fst.um.edu.mo/en/staff/documents/yayangchen/papers/chensikorowskizhupublishedamc.pdf . The actual matrix in their §2 is N×N, indexed 0,...,N−1, with entries
\[
(H_N)_{ij}=\int_0^\infty x^{i+j}\exp(-\sqrt{x})\,dx=2(2i+2j+1)!.
\]
Their §3 Eq(3.9)–(3.13) (arXiv pages 7–8) derives a predicted smallest eigenvalue proportional to \(N^{-2/\pi}\sqrt{\log N}\), and explicitly cautions that neglected orthogonal-polynomial asymptotic corrections can change lower-order estimates. §6 and the conclusion numerically emphasize the leading exponent 2/π, Eq(3.1) in the journal theoretical discussion quotes the earlier formula \(8\pi\sqrt{\log(4\pi Ne)}(4\pi Ne)^{-2/\pi}\). Our result proves the precise two-sided order, hence the algebraic exponent and log exponent. It does **not** assert that the particular proposed multiplicative constant or its lower-order expansion is correct.

**Theorem A (entire critical power-weight family).** Fix \(\kappa>0\), \(\alpha>-1\), and any measurable positive density comparable pointwise a.e. to \(x^\alpha e^{-\kappa\sqrt{x}}\) on \((0,\infty)\). Form its unscaled monomial Gram matrix \(H_N=(\int x^{i+j}\,d\mu)_{0\le i,j<N}\). Then
\[
\boxed{\lambda_{\min}(H_N)\asymp_{\mu,\kappa,\alpha}
 N^{-2\kappa/\pi}\sqrt{\log N}.}\tag{1}
\]
The symbol \(\asymp\) means two positive N-independent bounding constants for sufficiently large N, not a ratio limit. The monomial coordinate scale is essential: changing the physical variable changes κ and the exponent accordingly. In particular the source β=1/2 weight gives
\[
\log\lambda_{\min}(H_N)=-\frac2\pi\log N+
 \frac12\log\log N+O(1).
\]
No asymptotic uniformity as κ→0 or ∞ is claimed.

**Theorem B (independent local/tail exponents, basic comparator version).** More generally put \(t=\sqrt{x}\). Let \(V(t)\,dt\) denote the transformed density, so \(V(t)=2t\,w(t^2)\) if \(d\mu=w(x)\,dx\). Suppose on \(0<t\le1\) one has \(c_0t^2\le V(t)\le C_0\), and for \(t\ge1\), \(c_1t^s e^{-\kappa t}\le V(t)\le C_1t^s e^{-\kappa t}\), for some real \(s>-2\), positive constants and κ>0. Then (1) holds, regardless of monotonicity or differentiability. The source family includes cases violating these local bounds, handled by exact polynomial shifts in §5. The theorem is not a claim for arbitrary slowly varying factors or finite-support measures.

## 2. Classical continuous dual Hahn comparison weights

We use the standard continuous dual Hahn polynomials \(S_n(y^2;a,b,c)\). For positive parameters a,b,c they are orthogonal on \(y\in(0,\infty)\) for
\[
 W_{a,b,c}(y)=
 \left|\frac{\Gamma(a+iy)\Gamma(b+iy)\Gamma(c+iy)}{\Gamma(2iy)}\right|^2,\qquad
 h_n=2\pi n!\Gamma(n+a+b)\Gamma(n+a+c)\Gamma(n+b+c).
 \tag{2}
\]
The squared norm of \(S_n\) is \(h_n\). Their degree in \(y^2\) is n with leading coefficient \((-1)^n\). Their explicit terminating \({}_3F_2\) and generating function are classical; in the needed normalization,
\[
\sum_{n\ge0}\frac{S_n(y^2;a,b,c)}{(a+b)_n n!}z^n
 =(1-z)^{-c+iy}\,{}_2F_1(a+iy,b+iy;a+b;z),\quad |z|<1 .
 \tag{3}
\]
Direct exact references NIST DLMF https://dlmf.nist.gov/18.25 (18.25.6–8 and leading coefficient table), https://dlmf.nist.gov/18.26 (explicit representation and 18.26.19). These formulas are prior, not newly derived. We use a≥0, b,c>0, with a=0 by a justified limit: as a↓0 the terminating polynomial formula is coefficientwise continuous because a+b,a+c stay positive; on y∈(0,1], the gamma factor quotient \(\Gamma(a+iy)/\Gamma(2iy)\) is uniformly bounded by \(C y/(a^2+y^2)^{1/2}\le C\), using the simple gamma pole and bounded products \(z\Gamma(z)\) near 0. The other gamma factors are bounded. On y≥1 Stirling's formula on a compact parameter interval gives a common exponentially decaying polynomial envelope, integrable against every fixed polynomial. Dominated convergence preserves all pairwise orthogonality and norms (2), which stay strictly positive. Formula (3) also holds by the identity of each coefficient by continuity. There is no discrete extra atom in this boundary construction. Hence the a=0 family is legitimately available without assuming any extended orthogonality theorem.

For fixed finite parameters, the gamma modulus asymptotic
\[
|\Gamma(u+iy)|^2\sim2\pi y^{2u-1}e^{-\pi y}\quad(y\to+\infty)
\]
gives
\[
 W_{a,b,c}(y)\asymp y^{2(a+b+c)-2}e^{-\pi y}\quad(y\ge1).\tag{4}
\]
At y↓0, for all positive parameters \(W(y)\asymp y^2\), while for a=0,b,c>0 it is comparable to 1 because both \(\Gamma(iy)\) and \(\Gamma(2iy)\) have simple poles. Throughout (0,∞) the weight is positive and continuous. Let \(r=\kappa/\pi>0\), and set the transformed positive-half-line measure \(\nu_{a,b,c}(dt)=W_{a,b,c}(rt)\,dt\). For a prescribed \(s>-2\), choose the two triples
\[
 (a_-,b_-,c_-)=((s+2)/6,(s+2)/6,(s+2)/6),\qquad
 (a_+,b_+,c_+)=(0,(s+2)/4,(s+2)/4).
 \tag{5}
\]
They have the same sum (s+2)/2, hence the same tail \(t^s e^{-\kappa t}\), but local behaviors \(t^2\) and 1, respectively. The hypotheses of Theorem B provide exact global a.e. comparisons
\[
 C_-\,W_-(rt)\le V(t)\le C_+\,W_+(rt),\qquad t>0 .
 \tag{6}
\]
For the original source s=1, these are lower parameters (1/2,1/2,1/2) and upper (0,3/4,3/4). Neither comparator is required to equal the source weight. Both polynomial weight modifications preserve the sharp scale, as proved next.

## 3. Uniform complex polynomial evaluation from an ordinary convolution

For arbitrary fixed a≥0,b,c>0 and r>0 define the orthonormal polynomial in the original x-coordinate
\[
 p_n(x)=\frac{\sqrt r\, S_n(r^2x;a,b,c)}{\sqrt{h_n}},
\]
so \(\int_0^\infty p_n(t^2)\overline{p_m(t^2)}W(rt)\,dt=\delta_{mn}\). This is an orthonormal basis of the degree-at-most-n polynomials in x, evaluated on t²; no even-degree subsequence or missing factor of two is implicit. The scaling sqrt r comes from dy=r dt. For all x on the complex unit circle select \(y=r\sqrt{x}\) with \(v=\Im y\ge0\). This trace is the upper semicircle \(|y|=r\). Changing square-root branch does not change \(S_n(y^2)\). We establish the uniform bounds
\[
\begin{split}
 |p_n(x)|&\le C(n+1)^{-1/2+v} &&\text{if }v\ge r/2,\\
 |p_n(x)|&\le C(n+1)^{-1/2+v}\log(n+2)&&\text{if }0\le v<r/2 .
\end{split}\tag{7}
\]
Moreover uniformly on the compact upper arc \(v\ge r/2\),
\[
 p_n(x)=A(y)n^{-1/2-iy}(1+o(1)),\tag{8}
\]
with a continuous nonzero complex amplitude \(A(y)\) given below. No asymptotic statement is needed on the positive real cut.

To prove, define \(d=c-iy\) and
\[
 b_j(y)=\frac{(d)_j}{j!},\qquad
 f_j(y)=\frac{(a+iy)_j(b+iy)_j}{(a+b)_j\,j!}.
\]
The coefficient of z^n in (3) is \(g_n(y)=\sum_{j=0}^nf_j(y)b_{n-j}(y)\). Stirling's ratio estimate \(\Gamma(j+z)/\Gamma(j+1)=j^{z-1}(1+O_K(1/j))\) holds uniformly for z on any fixed compact complex set as j→∞. When a+iy or b+iy is a nonpositive integer, the formula for Pochhammer uses entire reciprocal \(1/\Gamma(z)\); for sufficiently large j both sides extend continuously with zero, and the same uniform upper bound holds. Finite small indices are covered by compactness. Since Re d=c+v>0 throughout the arc, the b_j also have uniform nonzero large-j asymptotic. We obtain
\[
 |f_j(y)|\le C(j+1)^{-1-2v},\qquad
 |b_j(y)|\le C(j+1)^{c+v-1}.
 \tag{9}
\]
For j≤n/2, the b_{n-j} bound is at most \(C(n+1)^{c+v-1}\), also if c+v−1 is negative, because n-j+1 is between (n+1)/2 and n+1. Summing f_j over this range costs \(C\) if v≥r/2, and at most \(C\log(n+2)\) otherwise. For j>n/2, \(|f_j|\le C(n+1)^{-1-2v}\), and
\[
 \sum_{k=0}^{\lfloor n/2\rfloor}(k+1)^{c+v-1}\le C(n+1)^{c+v}
\]
uniformly because c+v≥c>0. This gives tail contribution \(C(n+1)^{c-v-1}\), no larger than the first order. Finally normalization from (2) and Stirling:
\[
 \frac{\sqrt r(a+b)_n n!}{\sqrt{h_n}}
 =\frac{\sqrt{r/(2\pi)}}{\Gamma(a+b)}\,
   n^{1/2-c}(1+O(n^{-1})).
 \tag{10}
\]
Multiplying proves (7), with n=0 treated by enlargement of constants.

For (8), on v≥r/2, divide the convolution by \(b_n(y)\), which for large n has modulus uniformly comparable to \(n^{c+v-1}\). For each fixed j, \(b_{n-j}(y)/b_n(y)\to1\) uniformly. For j≤n/2 the same ratio is bounded uniformly, and the summable envelope \(C(j+1)^{-1-r}\) dominates f_j. Thus this part converges uniformly to \(\sum_{j\ge0}f_j(y)\). The j>n/2 contribution is O(n^{-2v}) after division, uniformly o(1). Gauss's classical hypergeometric sum formula (valid here because Re((a+b)−(a+iy)−(b+iy))=2v≥r>0) gives
\[
 \sum_{j\ge0}f_j(y)
 =\frac{\Gamma(a+b)\Gamma(-2iy)}
        {\Gamma(a-iy)\Gamma(b-iy)} .
\]
All gamma arguments in the denominator have strictly positive real part even for a=0; the numerator \(-2iy\) also has positive real part. Gamma has no zeros, so this continuous function has modulus bounded away from zero on the compact arc. Combining \(b_n=n^{c-iy-1}/\Gamma(c-iy)(1+O(n^{-1}))\) with (10) yields
\[
 A(y)=\sqrt{\frac r{2\pi}}\,
 \frac{\Gamma(-2iy)}
 {\Gamma(a-iy)\Gamma(b-iy)\Gamma(c-iy)} .
 \tag{11}
\]
The amplitude is nonzero and uniform convergence is relative. This derivation uses only summable hypergeometric series coefficients, not a nonuniform Darboux or steepest-descent interchange. For arbitrary r>0, even if some numerator Pochhammers cross negative integers, the uniform bound and Gauss identity are still valid by analytic continuation (the series is absolutely convergent in the stated domain; the terminating cases follow by the same identity). No restriction κ<π/2 is needed.

## 4. Sharp Gram eigenvalue order for each comparison weight

Write \(P(x)=\sum_{j=0}^{N-1}c_jx^j\). The Rayleigh quotient and Fourier Parseval imply exactly
\[
\lambda_N(\nu)=\inf_{P\ne0,\ \deg P<N}
 \frac{\int_0^\infty |P(t^2)|^2 W(rt)\,dt}
      {\int_{-\pi}^{\pi}|P(e^{i\theta})|^2\,d\theta/(2\pi)}.
\tag{12}
\]
Complex coefficients allowed, with equal real symmetric matrix eigenvalue. Equivalently \(1/\lambda_N\) is the squared operator norm of the identity map from polynomial L² of the measure to coefficient \(\ell^2\), represented by integrating on the unit circle. In the orthonormal basis \(p_0,\ldots,p_{N-1}\), its squared norm is bounded above by its trace bound:
\[
 \lambda_N^{-1}\le \sum_{n<N}\int_0^{2\pi}|p_n(e^{i\theta})|^2\,\frac{d\theta}{2\pi}.
\tag{13}
\]
Indeed pointwise Cauchy–Schwarz for coefficients in the orthonormal basis and integration suffice. Use the upper-half square root \(y=r e^{i\theta/2}\), \(v=r\sin(\theta/2)=r\cos((\theta-\pi)/2)\). For \(|\theta-\pi|\le\pi\), \(v\le r-c_r(\theta-\pi)^2\) with positive c_r. On v≥r/2, (7) gives
\[
 \int_{v\ge r/2}|p_n|^2\,d\theta
 \le C (n+1)^{2r-1}
       \int_{\mathbb R} e^{-2c_r u^2\log(n+1)}\,du
 \le C\frac{(n+1)^{2r-1}}{\sqrt{\log(n+2)}}\quad(n\ge1).
\]
On v<r/2, (7) bounds the integral by \(C(n+1)^{r-1}\log^2(n+2)\), which is bounded by the same final expression after enlarging C because r>0 fixed. Sum over n<N: the result is \(O(N^{2r}/\sqrt{\log N})\), for example split at √N and apply the power sum \(\sum_{n\le N}(n+1)^{2r-1}=O_r(N^{2r})\) on the high range, with the low range \(O_r(N^r)\). Thus
\[
 \lambda_N^{-1}\le C N^{2r}/\sqrt{\log N}.\tag{14}
\]

The reverse does not infer the top eigenvalue from the trace. Construct the normalized actual polynomial
\[
 Q_N(x)=M_N^{-1/2}\sum_{n=\lceil N/2\rceil}^{N-1}p_n(x),\qquad
 M_N=N-\lceil N/2\rceil.
\]
For N≥3 it has measure norm one by orthogonality. In the saddle arc
\[
 |\theta-\pi|\le(\log N)^{-1/2}
\]
we have \(v\ge r-O(1/\log N)\) and \(|\Re y|=O((\log N)^{-1/2})\). In particular v≥r/2 for all large N. By (8), uniformly in this arc and the indices in Q_N,
\[
 p_n(e^{i\theta})=A(y)n^{v-1/2}e^{-i\Re y\log n}(1+\varepsilon_n(y)),
 \qquad\sup_{n\ge N/2,\,v\ge r/2}|\varepsilon_n(y)|\to0.
\]
Multiplying the sum by the common phase \(e^{i\Re y\log N}\) and dividing by A(y) leaves each leading summand \(n^{v-1/2}e^{-i\Re y\log(n/N)}\), whose phase has magnitude at most \(|\Re y|\log2=o(1)\). Relative errors are uniform, so the real part of each adjusted summand is at least \(n^{v-1/2}/2\) for all large N. The positive powers are comparable uniformly to \(N^{v-1/2}\) because \(n/N\in[1/2,1]\) and v bounded. The amplitude has a positive lower bound. Therefore
\[
 |Q_N(e^{i\theta})|\ge c N^v\ge c' N^r
\]
on this arc. Integrating over its precise width \(2/\sqrt{\log N}\) gives coefficient norm squared at least \(c N^{2r}/\sqrt{\log N}\). Equation (12) yields
\[
 \lambda_N^{-1}\ge c N^{2r}/\sqrt{\log N}.\tag{15}
\]
This is the needed coherent polynomial competitor, not a conjectural near-rank-one approximation. It holds equally for a=0 by our positive measure orthogonality proof. Equations (14)–(15) prove (1) for every comparison weight.

## 5. Transfer and arbitrary \(\alpha>-1\)

A global density comparison gives positive semidefinite order on the corresponding finite Gram matrices by integrating \(|P|^2\), hence the same order on minimum eigenvalues by (12). Applying (6) and the exact result for both comparator weights proves Theorem B.

For Theorem A it suffices by density comparison to take the exact source-power density and \(V(t)=2t^s e^{-\kappa t}\), where \(s=2\alpha+1>-1\).

* If \(0\le s\le2\), Theorem B applies.
* For the lower eigenvalue bound when \(-1<s<0\), the lower comparator with a,b,c>0 and sum (s+2)/2 still lies below V up to a constant globally: at 0, t²≤t^s; at infinity the tail matches. The comparator lower bound directly applies.
* For the upper eigenvalue bound when \(-1<s<0\), restrict the competitors in (12) to \(P(x)=xQ(x)\), \(\deg Q<N-1\). Parseval denominator is unchanged since |x|=1 on the circle and monomial coefficient shift preserves \(\ell^2\). Numerator now uses transformed density \(t^4V(t)\), which is bounded near 0 and has tail \(t^{s+4}e^{-\kappa t}\). Its upper comparator (a=0,b,c>0) with the matching tail power lies above it up to a constant. So \(\lambda_N(V)\le C\lambda_{N-1}(W_+)\le C'N^{-2r}\sqrt{\log N}\).
* For \(s>2\), the upper comparator matching tail s is again valid because V bounded near 0. For the lower comparator choose a nonnegative integer m with \(-2<s-4m\le2\) (successive intervals of length 4 partition the real line; if s=4m−2, choose the preceding integer). The positive-parameter comparator matching tail power s−4m exists. Then \(t^{4m}W_-(rt)\le CV(t)\) globally: near 0 its order t^{4m+2} has exponent ≥s; at infinity exponent s matches. For every P of degree<N, the numerator for V is bounded below by \(C^{-1}\int|t^{2m}P(t^2)|^2 W_-(rt)\,dt\). The polynomial \(x^mP(x)\) has degree<N+m and identical coefficient norm. Therefore \(\lambda_N(V)\ge C^{-1}\lambda_{N+m}(W_-)\ge cN^{-2r}\sqrt{\log N}\).

All dimension shifts are fixed in N and leave the stated asymptotic orders unchanged. This proves the entire α>-1 family (including the divergent-density cases at x=0). No transformation of the eigenvalues by a diagonal rescaling was used; the norm remains the original physical monomial coefficient norm. A positive global constant multiplying the measure merely multiplies all eigenvalues. 

## 6. Prior boundary and exact status

This proof depends on the classical continuous dual Hahn orthogonality and generating series, Stirling and Gauss summation, which are all credited above. The general variational approach to Hankel eigenvalues and orthogonal-polynomial trace bounds is classical (also Berg–Chen–Ismail, Szegő, Chen–Lawrence). We do not claim these ingredients or the exponent prediction as new. The distinct mathematical mechanism is exact pointwise sandwiching by two solvable weights with identical exponential tails and different endpoint behavior, followed by convolution bounds and a coherent polynomial trial, avoiding the difficult source-weight orthogonal-polynomial asymptotics. It gives rigorous sharp order rather than the stronger leading constant.

Important prior: Yang Chen and D. S. Lubinsky, *Smallest eigenvalues of Hankel matrices for exponential weights*, J. Math. Anal. Appl. 293 (2004), 476–495, author primary PDF https://lubinsky.math.gatech.edu/Research%20papers/LubChenEigenvalues03.pdf , Definition1.1 and Theorem1.2. Its two-sided bounds for even exponential weights require F(C²), with Q''>0 away from 0 and T(t)=tQ'(t)/Q(t) bounded below by Λ>1; their explicit power example assumes α>1 for Q(t)=|t|^α. The critical linear exponential after square-root transform fails both Q''>0 and Λ>1, and the source transformed density has an additional vanishing factor t. Thus that theorem does not directly yield the present critical estimate. Their method is related in spirit and credited. Later papers on x^α exp(-x^β) with β>1/2 likewise exclude the endpoint; see Zhu–Emmart–Chen–Weems, *The smallest eigenvalue of large Hankel matrices generated by a deformed Laguerre weight*, arXiv:1803.11322 (2018), Math. Meth. Appl. Sci. 42 (2019), 3272–3288, whose abstract explicitly assumes β>1/2 (not relied on here). The original 2019 paper's numeric exponent and full prefactor conjecture remain distinguished. Conventional and indexed specialist searches (Hankel critical eigenvalue continuous dual Hahn, 1810.01478, 2/π, aiXiv/Hexagon/AI Proof Watch/Zenodo) found no exact rigorous critical-order theorem. Live internal broad searches at 8c411a4e0bd9d8bd7c6a99199476793da21ef89d found only unrelated superresolution Hankel entries; exact 1810.01478 and SauersML exact source query returned zero. These are provisional negatives, not exhaustive direct archive or author-priority certification. No public edits. Independent skeptical audits requested. 
