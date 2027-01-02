# Exact eventual integer parameters for minimum adjacency spectral gaps: double kites and double comets

## Abstract

Two recent structural theorems reduce the historical minimum adjacency-gap conjectures of Stanić (connected graphs) and Jovović–Koledin–Stanić (trees) to double kites and balanced double comets, respectively, for sufficiently large order. The optimal *integer* sizes of their dense end pieces are not determined by those classifications; the latter source explicitly leaves this question open. We show that for all sufficiently large orders the minimizing parameter is unique in each family and give an exact threshold formula for it. The formulas use only logarithms of elementary quadratic algebraic numbers and rational functions of them. Infinitesimal eigenvalue splitting alone does not decide the integer optimum: the adjacent comparisons could, in principle, be exponentially close to a tie. The key is that the leading splitting ratios are algebraic powers of bounded degree and polynomial height. An elementary coprime norm argument excludes a tie, and the classical lower bound for nonzero linear forms in logarithms then makes the exponentially small neglected spectral terms irrelevant. The result determines the unique minimum-gap graph and tree up to isomorphism for all sufficiently large orders, conditional only on the respective exact published-preprint structural theorems. Our parameter-selection and spectral estimates are independent of these structural inputs. No first structural classification, small-order coverage, or explicit global threshold for graph orders is claimed.

## 1. Statements and conventions

For a connected graph \(G\) with adjacency eigenvalues \(\lambda_1>\lambda_2\ge\cdots\), write \(g(G)=\lambda_1-\lambda_2\). A balanced double comet \(C(k,\ell)\) consists of a path with \(\ell\ge2\) vertices and \(k\ge0\) extra leaves on each endpoint; its order is \(n=2k+\ell\). A double kite \(DK(r,s)\) consists of two copies of the clique \(K_r\), \(r\ge2\), and a path between one specified vertex of each, with \(s\ge0\) internal vertices; its order is \(n=2r+s\).

Liu–Tait–Wang [LTW, Theorem 1.1] prove the conjecture of Stanić that every minimizing connected graph is a double kite for all sufficiently large \(n\). They prove in particular that its clique size is asymptotic to \(n/(2\log n)\). Cai–Chen–Zhang [CCZ, Theorem 1.2] prove that every minimizing tree is a balanced double comet for every \(n\ge200\), confirming the corresponding earlier conjecture in this range. Their Section 8 explicitly identifies the exact optimizing integer \(k\) and its uniqueness as open after that theorem, distinguishing the continuous comparison maximizer from the actual integer optimum. We will not reprove these structural theorems; the following results determine the remaining parameter optimization.

For the comet put
\[
 b=\frac n2-2,\qquad v=k-1,\qquad
 f(v)=(1-v^{-1})(1-v^{-2})
\]
for integers \(v\ge2\). Define
\[
 T_v=v+\frac{\log(v+1)+\log(f(v+1)/f(v))}
                         {\log(1+1/v)}.                         \tag{1}
\]
For the kite put
\[
 \alpha_r=\frac{r-2+\sqrt{(r-2)(r+2)}}2,\qquad
 c_r=\frac{2(1-\alpha_r^{-2})}
         {1+\alpha_r^2/(r-1)+1/(\alpha_r^2-1)}
 \quad(r\ge3),
\]
and define
\[
 U_r=2r+\frac{2\log\alpha_{r+1}+\log(c_{r+1}/c_r)}
                         {\log(\alpha_{r+1}/\alpha_r)}.         \tag{2}
\]
All quantities in these formulas are positive where needed.

**Theorem 1 (exact minimizing comet).** For every sufficiently large integer \(n\), the balanced double comet minimizing \(g(C(k,n-2k))\) over all integral \(0\le k\le\lfloor(n-2)/2\rfloor\) has a unique parameter \(k=v+1\). It is given by the exact pair of strict inequalities
\[
                    T_{v-1}< n/2-2 <T_v.                      \tag{3}
\]
Here and in (4) it suffices to seek the integer in the eventual increasing range of the thresholds, or in a fixed-factor neighborhood of the continuous maximizer specified below. No threshold equality occurs at the minimizing index for sufficiently large \(n\).

**Theorem 2 (exact minimizing kite).** For every sufficiently large integer \(n\), the double kite minimizing \(g(DK(r,n-2r))\) over all integral \(2\le r\le\lfloor n/2\rfloor\) has a unique parameter \(r\), given by
\[
                         U_{r-1}<n<U_r.                       \tag{4}
\]
Again the threshold sequence is eventually strictly increasing, and the displayed inequalities are strict for all sufficiently large \(n\).

Combining with [CCZ, LTW] gives, for all sufficiently large orders, one minimizing tree and one minimizing connected graph up to graph isomorphism. The sizes in (3),(4) are specified exactly by comparisons of explicit algebraic numbers raised to integer powers, so one need not compute any exponentially small second-eigenvalue differences. This is an eventual exact integer rule rather than an asymptotic rounding suggestion.

A quantitative location statement is also useful. In each case let \(\zeta>0\) be the unique large solution of
\[
                      \zeta(1+\log\zeta)=b,                   \tag{5}
\]
with \(b=n/2-2\) for the comet and \(b=n/2-1\) for the kite. The optimal \(v=k-1\) or \(v=r-1\), respectively, satisfies
\[
 |v-\zeta|\le
 \begin{cases}
 1/2+O(1/\zeta) & \text{(comet)},\\
 1/2+O(1/\log\zeta) & \text{(kite)}.
 \end{cases}                                                   \tag{6}
\]
The exact thresholds, rather than a bare nearest-integer rule, settle any ambiguity in this narrowing boundary band. We do not assume that the thresholds never lie extremely near integers; their separation from actual ties is an essential part of the proof.

## 2. One-end states and exact two-ended equations

Let a central path have vertices numbered \(0,1,\ldots,L\), where \(L\ge1\) is its number of edges. Attach an identical end piece at each endpoint: \(k\) new leaves for a comet, or \(r-1\) new mutually adjacent vertices joined to the endpoint for a kite. Thus \(L=n-2k-1\) or \(L=n-2r+1\), respectively. Let \(s=L-1\), the number of internal central-path vertices. In particular
\[
 s=n-2v-4=2(b-v)\quad\hbox{for comets},\qquad
 s=n-2r=2(b-v)\quad\hbox{for kites}.                            \tag{7}
\]
In both cases \(s\ge0\). For the moment assume \(k\ge5\) or \(r\ge5\), so that the localized one-end spectral parameter used below is safely above two.

For a spectral value \(\lambda>2\), write
\[
 x=x(\lambda)=\frac{\lambda-\sqrt{\lambda^2-4}}2,\qquad
 \lambda=x+x^{-1},\qquad 0<x<1.
\]
The equations at the end-piece vertices (constant on each leaf/clique orbit) yield the path-end boundary ratio
\[
 q(\lambda)=
 \begin{cases}
 \lambda-k/\lambda &\text{(comet)},\\
 \lambda-(r-1)/(\lambda-r+2)&\text{(kite)}.
 \end{cases}                                                   \tag{8}
\]
Namely \(u_1=q(\lambda)u_0\) for a path eigenvector. The same relation holds at the other end. For the kite we restrict to \(\lambda>r-2\), so every denominator is nonzero. In the interior the recurrence is \(u_{j-1}+u_{j+1}=\lambda u_j\). The even and odd candidates under path reflection are
\[
                  u_j=x^j\pm x^{L-j},\quad 0\le j\le L.
\]
They are nonzero even for \(L=1\), and satisfy both endpoint relations precisely when
\[
 q(\lambda)-x(\lambda)
       =\pm\frac{x(\lambda)^s(1-x(\lambda)^2)}
                    {1\pm x(\lambda)^{s+1}}.                  \tag{9}
\]
This is the exact secular equation on each parity. The minus denominator is positive because \(0<x<1\). Equation (9) directly follows by computing \(u_1/u_0\) and subtracting \(x\); no large-path approximation has yet been made.

Define the end-state parameter \(\lambda_*=\alpha+\alpha^{-1}\), where \(q(\lambda_*)=\alpha^{-1}\). For the comet, \(\alpha=\sqrt{k-1}=\sqrt v\): the equation is \(\alpha=k/(\alpha+\alpha^{-1})\), or \(\alpha^2=k-1\). For the kite, \(\alpha=\alpha_r\) from (2), because (8) reduces to
\[
                   \alpha^2-(r-2)\alpha-(r-2)=0.              \tag{10}
\]
The positive root is greater than two for the stated ranges. In both cases \(\lambda_*\) has a positive one-end eigenvector on the same end piece joined to an infinite ray: on the ray \(u_j=\alpha^{-j}\), and on the attached leaf/clique orbit its value is respectively \(1/\lambda_*\) or \(1/(\lambda_*-r+2)\). All these numbers are positive. For the kite, \(\alpha_r>r-2\) and \(\lambda_*-r+2=(r-1)/\alpha_r>1\), because \(\alpha_r<r-1\) (evaluate the monic quadratic at \(r-1\), where it is positive). Thus \(\lambda_*>r-1\). The one-end state also shows that every finite truncation of that ray has largest adjacency eigenvalue at most \(\lambda_*\): restrict the positive eigenvector and use the componentwise inequality \(Ay\le\lambda_*y\) for the truncated nonnegative matrix, followed by its Perron eigenvector. This avoids any infinite-dimensional spectral assumptions.

We justify that the two parity branches will indeed supply the top two eigenvalues, and obtain a useful inequality for arbitrary path length. On each attached orbit, split the full coordinate space into its constant direction and its sum-zero directions. The latter are eigenvectors of eigenvalue zero for the leaves and \(-1\) for the clique. The former, with normalized uniform orbit coordinates, give a symmetric tridiagonal matrix along the central path, extended by one aggregated vertex at each end. Its outer edge weights are \(\sqrt k\) or \(\sqrt{r-1}\) and its outer diagonal entries are zero or \(r-2\), respectively. Every central edge has weight one, and every central diagonal entry is zero. It is centrosymmetric. Its top eigenvector is even, by positivity and uniqueness, and its top odd eigenvalue is the next eigenvalue of the full graph. To see this last assertion without a nodal count, if \(L\) is odd, the even and odd half matrices differ only by a rank-one positive diagonal perturbation, replacing the last diagonal \(-1\) by \(+1\). Their spectra interlace, so the largest odd eigenvalue lies between the first and the second even eigenvalue. If \(L\) is even, the odd half matrix is a principal submatrix of the even half matrix, obtained by deleting its central endpoint (the additional connecting weight is \(\sqrt2\)); again interlacing gives the assertion. The largest odd eigenvalue is positive: a trial on the outer two aggregated/endpoint entries has positive Rayleigh quotient, also when the odd endpoint has diagonal \(-1\), because their off-diagonal entry is nonzero and the outer diagonal is nonnegative. Thus the additional zero or \(-1\) orbit modes cannot displace it. The odd half matrix is a finite one-end truncation, with possibly one extra negative diagonal entry \(-1\). By the preceding positive-vector bound and Loewner monotonicity, its largest eigenvalue is at most \(\lambda_*\). We have proved
\[
                           \lambda_2\le\lambda_* .             \tag{11}
\]

For \(\lambda\ge\lambda_*\) the function \(g_*(\lambda)=q(\lambda)-x(\lambda)\) has \(g_*(\lambda_*)=0\) and \(g_*'(\lambda)\ge1\), since
\[
 x'(\lambda)=-\frac{x^2}{1-x^2},
 \quad q'(\lambda)=1+
   \begin{cases}
        k/\lambda^2 &\text{(comet)},\\
        (r-1)/(\lambda-r+2)^2 &\text{(kite)} .
   \end{cases}                                                \tag{12}
\]
At \(\lambda_*\) the plus right side of (9) is positive, whereas at infinity the left side goes to infinity and the right side is bounded. Hence the plus equation has a root \(\lambda_+>\lambda_*\). Its path and end-piece vector is strictly positive and so it is \(\lambda_1\), even if \(s=0\); in particular the root is unique in this interval.

## 3. Uniform lower bound and exponentially accurate splitting

Put \(x_*=\alpha^{-1}\) and \(t=x_*^s=\alpha^{-s}\). In both parameter ranges \(x_*\le1/2\). The plus equation and \(g_*'\ge1\) show
\[
                 0<\lambda_+-\lambda_*\le t .                 \tag{13}
\]
On the entire interval \([\lambda_*,\lambda_+]\), (12) gives \(g_*'\le n+2\), since \(\lambda_*\ge 2\), the kite denominator is at least one, and \(k,r\le n\). The derivative of \(\log x(\lambda)\) is \(-1/\sqrt{\lambda^2-4}\); its magnitude is at most one for \(\alpha\ge2\). Thus
\[
 x(\lambda_+)^s\ge t\,\exp[-s(\lambda_+-\lambda_*)]
                  \ge t e^{-st}\ge e^{-1}t,
\]
where \(s2^{-s}\le1\) for integer \(s\ge0\). Also \(1-x(\lambda_+)^2\ge3/4\) and \(1+x(\lambda_+)^{s+1}\le 3/2\). The mean value theorem in (9) and (11) imply, for all \(s\ge0\) in these ranges,
\[
                     g(G)\ge \frac{t}{2e(n+2)} .             \tag{14}
\]
The deliberately coarse prefactor, valid even at very short central paths, will suffice to locate the global parameter optimum.

For sharper estimates assume now \(v\asymp n/\log n\) and \(b-v\asymp n\). In all estimates with this premise the constants may depend on the fixed comparison factors only; \(t\le\exp[-c n\log n]\) for some \(c>0\). For \(\lambda\) within \(2t\) of \(\lambda_*\), \(\lambda>2\), and also \(\lambda>r-2\) in the kite case. In this interval the magnitude of the derivative of \(\log x(\lambda)\) is bounded by an absolute constant, and \(x(\lambda)\le3/4\). Hence
\[
          x(\lambda)^s=t(1+O(nt)),\quad
          1-x(\lambda)^2=(1-x_*^2)(1+O(t)),
          \quad (1\pm x(\lambda)^{s+1})^{-1}=1+O(t).          \tag{15}
\]
For the first relation use \(|s(\log x(\lambda)-\log x_*)|\le Cnt=o(1)\) and the elementary exponential estimate. All terms are uniform in this interval. The derivative \(g_*'\ge1\) and (15) put opposite signs at the ends \(\lambda_*,\lambda_*+2t\) for the plus equation and at \(\lambda_*-2t,\lambda_*\) for the minus equation. Both have roots there. The latter root is in the odd subspace and is its largest eigenvalue. Indeed for these parameters \(s\ge1\), and the trial odd path \(x^j-x^{L-j}\) is strictly positive on the left half, vanishes at the midpoint vertex if there is one, and extends with positive attached orbit value because its denominator is positive. The odd half matrix has strictly positive off-diagonal entries and may have a negative last diagonal. Its top eigenvector is strictly positive, by shifting the diagonal and applying Perron–Frobenius. Therefore this odd root is \(\lambda_2\), not a lower odd mode.

On the same interval \(|g_*''|\le C n\) follows by differentiating (12), since both denominators \(\lambda\) and \(\lambda-r+2\) (as appropriate) are bounded below by a positive constant, and \(x'\) and \(x''\) there are bounded. Taylor expansion of the left side of (9) at \(\lambda_*\), using (15) for the right side, gives
\[
 g_*'(\lambda_*)(\lambda_\pm-\lambda_*)
            = \pm t(1-x_*^2)+O(nt^2).
\]
Subtraction and the bound \(1-x_*^2\ge3/4\) yield
\[
 \lambda_1-\lambda_2
           =\frac{2(1-x_*^2)}{g_*'(\lambda_*)}\,
                   \alpha^{-s}(1+O(nt)).                     \tag{16}
\]
For the comet \(k=v+1\), \(\lambda_*=(v+1)/\sqrt v\), and (12) gives
\[
                   g_*'(\lambda_*)=\frac{2v^2}{v^2-1}.
\]
For the kite it gives exactly the denominator defining \(c_r\) in (2). Thus (16) is
\[
 \begin{split}
  g(C(k,n-2k))&=f(v)\,v^{-(b-v)}(1+O(ne^{-c n\log n})),\\
  g(DK(r,n-2r))&=c_r\,\alpha_r^{-(n-2r)}
                                   (1+O(ne^{-c n\log n})).
 \end{split}                                                   \tag{17}
\]
Equivalently the logarithmic errors are \(O(e^{-c' n\log n})\), uniformly in the indicated fixed-factor parameter range for some \(c'>0\). This error strength, rather than a finite truncation of an expansion in \(1/n\), is what is needed for exact integer selection.

## 4. All global minimizers are in the accurate regime

Define the concave objective on \(v>0\) by
\[
 F_b(v)=(b-v)\log v,\quad F_b'(v)=b/v-1-\log v,\quad
 F_b''(v)=-b/v^2-1/v .
\]
Its unique maximum is attained at \(\zeta\) defined in (5). As \(b\to\infty\), \(\zeta\sim b/\log b\): this follows directly from (5), first bounding \(\zeta\le b\), then \(\zeta\ge b/(1+\log b)\), so \(\log\zeta\sim\log b\). In particular \(b-2\zeta>0\) eventually. Let \(v_0\) be a nearest integer to \(\zeta\), with any choice at a tie. It is an admissible parameter for each family for large \(n\). Taylor's theorem yields \(F_b(v_0)=F_b(\zeta)+O(b/\zeta^2)=F_b(\zeta)+o(1)\).

For the comet, \(-\log t=F_b(v)\) exactly by (7). For the kite, using \(v=r-1\) and (10),
\[
                    \alpha_r<v,\qquad
                    \log\alpha_r=\log v+O(v^{-2}).
\]
For example the quadratic has positive value one at \(v\), so \(v-\alpha_r=1/(v+\alpha_r-(v-1))=O(v^{-1})\), proving the estimate. Consequently \(-\log t\le2F_b(v)\) for every admissible kite parameter with \(r\ge5\), and near \(v_0\) their difference is \(O(n/v_0^2)=o(1)\). The coefficients in (17) satisfy \(f(v)\to1\) and \(c_r\asymp r^{-1}\) (from (2) and \(\alpha_r\sim r\)). Our witnesses \(v_0\) therefore have logarithmic gaps at most \(-F_b(\zeta)+O(\log n)\) for comets and \(-2F_b(\zeta)+O(\log n)\) for kites. In particular both are \(\exp[-\Theta(n\log n)]\).

The finitely bounded parameters \(k<5\) and \(r<5\) cannot minimize for large \(n\). Their maximum degree, hence their spectral radius, is bounded by an absolute constant. The general elementary gap lower bound in [LTW, Lemma 2.1], namely \(2/[D(n-1)\lambda_1^{D-1}]\) with diameter \(D\le n-1\), gives their gaps at least \(\exp[-O(n)]\) (and includes the ordinary path). The same bound follows from the usual weighted Dirichlet identity. It is much larger than the preceding witnesses. All remaining global minimizers satisfy, by comparison of (14) with the witnesses,
\[
                       F_b(v)\ge F_b(\zeta)-O(\log n).        \tag{18}
\]
This uses only \(t\ge e^{-2F_b(v)}\) for kites and \(t=e^{-F_b(v)}\) for comets, not an uncontrolled asymptotic approximation for small parameters. Concavity and the negative second derivative show
\[
  F_b(\zeta)-F_b(\zeta/2)\ge b/8,\qquad
  F_b(\zeta)-F_b(2\zeta)\ge b/8.
\]
For the first estimate integrate the lower bound \(b/\zeta^2\) for \(-F_b''\) on \([\zeta/2,\zeta]\), and for the second use \(b/(4\zeta^2)\) on \([\zeta,2\zeta]\). Since \(F_b\) decreases away from its maximizer, (18) implies that every global minimizer satisfies \(\zeta/2<v<2\zeta\) eventually. All these parameters and their immediate integer neighbors lie in \([\zeta/3,3\zeta]\), where (17) is uniform. This proves the required localization without a prior exact optimizing integer claim.

## 5. An arithmetic separation principle

We use the following standard corollary of the Baker–Wüstholz or Matveev theorem [Mat]. Fix upper bounds \(d_0\) for field degree and \(m_0\) for the number of positive real algebraic numbers. If their logarithmic absolute Weil heights are \(O(\log n)\), and the integer coefficients have magnitudes \(O(n)\), every nonzero linear form in their real logarithms satisfies
\[
                    |\Lambda| \ge \exp[-C(\log n)^{m_0+1}]   \tag{19}
\]
for all large \(n\), with a fixed constant \(C>0\) depending only on the stated bounds. Indeed the theorem bounds the negative logarithm by a constant depending on field degree and number of factors times \((1+\log B)\prod_i \max\{D h(a_i),|\log a_i|,0.16\}\), where \(B\) bounds the integer coefficients; one may omit zero coefficients and factors equal to one. For positive real algebraic numbers in bounded degree the absolute logarithm is bounded by \(D h(a_i)\). The equivalent lower bound for a nonunit product \(|\prod a_i^{b_i}-1|\) gives (19) as well, by comparing \(|e^\Lambda-1|\) with \(|\Lambda|\) when \(|\Lambda|\le1\), and treating larger \(|\Lambda|\) trivially. We need no explicit numerical value of \(C\).

For comets consider the logarithm of the ratio of the two adjacent leading terms in (17), at \(v\) and \(v+1\):
\[
 D_v=\log(v+1)-(b-v)\log(1+1/v)
                              +\log(f(v+1)/f(v)).
\]
Since \(2b\) is integer, \(2D_v\) is an integral linear form in the logarithms of the three positive rational numbers \(v,v+1,f(v+1)/f(v)\), with coefficients \(O(n)\). Their heights are \(O(\log n)\) from the fixed rational formula for \(f\). On the range \(v\in[\zeta/3,3\zeta]\) all are nonzero and \(v\ge2\). In fact \(D_v\ne0\) for all sufficiently large \(n\) in this whole range. Otherwise exponentiation and rearrangement give
\[
          v^{2(b-v)}(f(v+1)/f(v))^2=(v+1)^{2(b-v)-2}.
\]
For a prime divisor \(p\mid v\), the right side has zero \(p\)-valuation. The first factor on the left contributes at least \(2(b-v)=\Theta(n)\) in \(p\)-valuation. The remaining rational factor has numerator and denominator bounded by some fixed power of \(v+1\), hence valuation of absolute size \(O(\log n)\). This is a contradiction. We conclude from (19) that \(|D_v|\ge\exp[-C(\log n)^4]\), perhaps with an enlarged constant.

For kites the logarithmic leading ratio is
\[
 E_r=2\log\alpha_{r+1}-(n-2r)\log(\alpha_{r+1}/\alpha_r)
                                     +\log(c_{r+1}/c_r).
\]
This is an integral linear form in three positive real algebraic numbers belonging to the compositum \(K=\mathbb Q(\alpha_r,\alpha_{r+1})\) of degree at most four. Each \(\alpha\) is a root of the monic integer quadratic (10) with coefficients of size \(O(n)\); \(c_{r+1}/c_r\) is obtained by fixed rational functions of these roots and \(r\), with fixed degrees. The standard elementary height rules for products, reciprocals and sums give height \(O(\log n)\) for all three. One can equally obtain this bound by eliminating the quadratic roots from the fixed rational functions. The quadratic (10) is irreducible for \(r\ge5\): with \(w=r-2\ge3\) its discriminant \(w(w+4)\) lies strictly between \((w+1)^2\) and \((w+2)^2\). Thus the quadratic field norm of \(\alpha_r\) is \(-(r-2)\); the norm of \(\alpha_{r+1}\) in its quadratic field is \(-(r-1)\).

If \(E_r=0\), then
\[
                  \alpha_r^{n-2r}(c_{r+1}/c_r)
                    =\alpha_{r+1}^{n-2r-2}.
\]
Take the field norm to \(\mathbb Q\) in \(K\), irrespective of whether the two quadratic fields are distinct. By transitivity of norms, the first and last bases have absolute norms \((r-2)^{[K:\mathbb Q]/2}\) and \((r-1)^{[K:\mathbb Q]/2}\). The rational norm of \(c_{r+1}/c_r\) has height \(O(\log n)\), since the degree is at most four and height of the original expression is \(O(\log n)\). Its numerator and denominator therefore have logarithms \(O(\log n)\). For any prime dividing \(r-2\) but not \(r-1\) (all prime divisors have this property), comparison of valuations is impossible: one side receives \(\Theta(n)\) from \(\alpha_r^{n-2r}\), the other zero from \(\alpha_{r+1}\), and the coefficient norm can cancel only \(O(\log n)\). This again rules out equality uniformly on the fixed-factor regime. Applying (19) gives \(|E_r|\ge\exp[-C(\log n)^4]\).

Finally (17) gives the actual adjacent log-gap ratios \(D_v+O(e^{-c'n\log n})\) and \(E_r+O(e^{-c'n\log n})\), respectively. Because
\[
                e^{-c'n\log n}=o(e^{-C(\log n)^4}),
\]
their signs equal the signs of \(D_v,E_r\) for every pair in the accurate range and all sufficiently large \(n\). In particular no adjacent tie is possible in that range. This is an exact sign decision, not a genericity argument or an unjustified rounding of an asymptotic.

## 6. Monotone thresholds and the unique integer optimum

By rearrangement the sign of \(D_v\) is the sign of \(T_v-b\), since \(\log(1+1/v)>0\). Likewise the sign of \(E_r\) is the sign of \(U_r-n\), since \(\alpha_r\) strictly increases with \(r\) by the explicit formula. The thresholds are eventually strictly increasing. We provide the required estimates, including the half-unit rounding term.

For the comet elementary Taylor estimates at \(v^{-1}=0\) give
\[
 \begin{split}
 \frac1{\log(1+1/v)}
      &=
                v+\tfrac12+O(v^{-1}),\\
 \log(v+1)&=\log v+v^{-1}+O(v^{-2}),\\
 \log(f(v+1)/f(v))&=O(v^{-2}).
 \end{split}
\]
Substitution in (1) yields
\[
               T_v=v(1+\log v)+\tfrac12\log v+1
                                    +O(\log v/v).            \tag{20}
\]
In particular \(T_{v+1}-T_v=\log v+2+o(1)>0\).

For the kite put \(v=r-1\). We justify a sufficiently precise difference estimate from (10). Write
\[
 \alpha_r=\frac{v-1+\sqrt{v^2+2v-3}}2
           =v-v^{-1}+O(v^{-2}).
\]
The remainder here and in the corresponding logarithm is an analytic power series in \(1/v\) for all sufficiently large \(v\): factor \(v^2\) in the square root and use its convergent Taylor series at one. Consequently its first derivative as a real function of \(v\) has an additional factor \(O(v^{-1})\) compared with each remainder power. Thus
\[
 \log\alpha_r=\log v-v^{-2}+O(v^{-3}),\qquad
 \log(\alpha_{r+1}/\alpha_r)=v^{-1}-\tfrac12v^{-2}+O(v^{-3}).
\]
Similarly expansion of the fixed rational expression (2) (whose denominator divided by \(v\) tends to one) gives \(c_r=(2/v)(1+O(v^{-1}))\) with analytic power-series remainder, so
\[
 \log(c_{r+1}/c_r)=-v^{-1}+O(v^{-2}),\qquad
 2\log\alpha_{r+1}=2\log v+2v^{-1}+O(v^{-2}).
\]
Inserting these estimates into (2) gives
\[
              U_r=2r+2v\log v+\log v+1+O(\log v/v).           \tag{21}
\]
It follows that \(U_{r+1}-U_r=2\log v+4+o(1)>0\). These estimates are pointwise with uniform absolute constants; no differentiation of a bare big-O term is required to infer the successive differences. The analytic remainders above justified precisely the needed difference in \(\log\alpha\) and \(\log c\).

Both threshold sequences now tend to infinity and are strictly increasing beyond some fixed index. Let \(v\) or \(r\) be any minimizing parameter at a sufficiently large order. It lies in the interior fixed-factor neighborhood from Section 4. Its two adjacent log-gap comparisons have exact signs from Section 5. Minimality forces the previous ratio to be nonpositive and the next to be nonnegative, and the arithmetic separation makes both signs strict. Thus precisely (3) or (4) holds. Since the thresholds are strictly increasing throughout the candidate range, at most one integer can satisfy these inequalities. There is at least one minimizer by finiteness of the family, so the specified candidate exists and is unique. The same argument rules out additional nonadjacent ties even if one had not proved global unimodality at small parameters. We do not assert monotonicity of the actual gap over every possible parameter at all orders.

For the location (6), put \(H(v)=v(1+\log v)\). Equation (20) can be rewritten as
\[
                   T_v=H(v+1/2)+O(\log v/v),
\]
since \(H'(v)=\log v+2\) and \(H''(v)=1/v\). For kites, \(r=v+1\) and (21) similarly imply
\[
                  U_r/2-1=H(v+1/2)-1/2+O(\log v/v).
\]
The inequalities (3),(4), and \(H(\zeta)=b\) with the appropriate \(b\), show that \(\zeta\) lies between \(v-1/2-O(v^{-1})\) and \(v+1/2+O(v^{-1})\) in the comet case, with the error terms in these two endpoints instead \(O(1/\log v)\) for the kite. Indeed apply the inverse mean value bound \(1/H'(w)=O(1/\log v)\) for \(w\asymp v\). Such comparability was proved in Section 4, and \(v\asymp\zeta\), giving (6). This completes both theorems.

## 7. Exact comparison algorithm and significance

The thresholds are given by logarithms solely to display the structure. Their signs can be evaluated exactly in the binary Turing model using positive algebraic numbers of bounded degree. For (3), square the leading ratio if needed for odd \(n\); it is a rational number built from fixed rational factors and powers of integers with exponents \(O(n)\). Compare numerator and denominator by integer arithmetic. For (4), the leading ratio is a positive element of a field generated by two quadratic real roots, with a designated positive embedding. Its order degrees at most four and coefficient bit sizes \(O(n\log n)\) for each comparison follow by exact repeated squaring in the fixed-dimensional algebraic representation; alternatively use exact algebraic root isolation and real algebraic-number arithmetic. Its sign relative to one is decidable exactly. No claim of polynomial time in the *binary length of \(n\)* is made, since these exponents are proportional to the graph order. All arithmetic can be polynomial in the explicitly represented order \(n\), even by scanning every admissible index. For sufficiently large \(n\) restrict to the eventual increasing threshold range and find the crossing specified in (3),(4). The arithmetic separation proves these comparisons decide the actual minimum, not merely that of an approximating function.

This method combines exponentially accurate tunneling splitting with a lower bound for algebraic logarithms. The latter is important: ordinary leading-order asymptotics cannot, by themselves, rule out extremely close adjacent competitions between discrete parameters. The earlier structural graph classifications are used in exactly their stated ranges, not strengthened by an assumed finite numerical check. We solve their residual optimizing parameter questions and eventual uniqueness, without claiming a new proof of the structural family conjectures or a resolution of the small orders of [CCZ] or [LTW]. The size above which the arithmetic sign rule is guaranteed is not made explicit; the classical logarithmic-form theorem is effective, but we have not optimized its constants.

## References

[LTW] Lele Liu, Michael Tait and Yi Wang, *Connected graphs with minimum adjacency spectral gap*, arXiv:2609.37774v1 (29 September 2026), actual Theorem 1.1, Lemmas 2.1, 3.3, 3.4 and Sections 4–6, https://arxiv.org/html/2609.37774v1 . The all-sufficiently-large double-kite structural classification, normalized location scale, and two-ended symmetric/antisymmetric secular comparison are explicitly prior. Our exact integer rule uses that family, not an independent structural classification.

[CCZ] Dongxiu Cai, Zhenbo Chen and Xiao-Dong Zhang, *A finite threshold for the double-comet conjecture*, arXiv:2610.02913v1 (2 October 2026), actual Theorem 1.2 and Section 8, https://arxiv.org/html/2610.02913v1 . The theorem states the exact balanced double-comet family for all \(n\ge200\); Section 8 explicitly asks about the remaining exact integer minimization and uniqueness. Their continuous comparison scale corresponding to (5) is credited. The present result determines the exact eventual optimizing integer, without reasserting their structural work as new.

[S] Zoran Stanić, *Graphs with small spectral gap*, Electronic Journal of Linear Algebra 26 (2013), 417–432, https://journals.uwyo.edu/index.php/ela/article/download/1259/1259/1259 . Historical double-kite conjecture, prior parity eigenvalue equations and finite numerical comparisons. Also see the precise statements of the two historical conjectures in L. Liu and B. Ning, *Unsolved problems in spectral graph theory*, arXiv:2305.10290v3, Section 16, Conjectures 18–19, https://arxiv.org/html/2305.10290v3 . Their reference to Jovović–Koledin–Stanić credits the tree conjecture and prior finite checks.

[Mat] E. M. Matveev, *An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers. II*, Izvestiya: Mathematics 64(6) (2000), 1217–1269, DOI 10.1070/IM2000v064n06ABEH000314, https://www.mathnet.ru/links/11696330cc866d273c92c771a63da235/im314_eng.pdf . We use the standard bounded-degree, bounded-number-of-factors specialization (19), not a new theorem on linear forms in logarithms.

## Independent audit and exact scoped prior receipt (2 January 2027)

The prior/source and combinatorics lanes independently reconstructed the entire mathematical proof (31,305 bytes initially, then the corrected 31,519-byte version including the exact kite half-unit location shift); both cold HARD. The director independently cold-reviewed the corrected 31,519-byte proof (HARD). The audits verified the parity compression and interlacing, finite one-end positive-vector bound, all-path coarse gap and uniform exponentially accurate splitting, localization of the optimizing integer, elementary norm and coprime valuations, bounded-degree logarithmic-form separation, and threshold and rounding estimates. The actual primary [CCZ] Theorem 1.2 and Section 8 explicitly leave residual integer uniqueness and selection open; [LTW] establishes the entire eventual double-kite family and its asymptotic end-size scale, not our exact integer rule. These structural results, original secular comparisons and continuous maximizing scales are credited above. Current targeted searches confirmed those exact antecedents and found no matching eventual integer optimization. Fresh live WRS (14,045 records) and AIRR (5,307 records) at approximately 02:22 UTC included only a distinct nearby AIRR result ARR-2026-6R5NZ65NC39BT8K3 on normalized random-walk relaxation gap, not the difference of the two largest adjacency eigenvalues. The complete own repository tree at immutable commit 09a1198b473f0561b9ae80975db31a999e204b61 gave no paths matching the broad double kite/comet, minimum adjacency gap, Stanić or Jovović–Koledin aliases. These are scoped searches, not an absolute novelty guarantee. The eventual integer rules, not a new structural family theorem or a finite-order threshold optimization, are the contributions.
