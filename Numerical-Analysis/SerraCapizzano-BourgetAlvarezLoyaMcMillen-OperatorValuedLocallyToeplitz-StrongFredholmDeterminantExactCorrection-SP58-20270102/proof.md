# A strong Fredholm determinant formula for operator-valued locally Toeplitz band matrices

Blake Stone — January 2, 2027.

## Abstract

For a finite-band midpoint-sampled locally Toeplitz matrix with smoothly varying trace-class coefficients acting on an arbitrary separable Hilbert space, under uniform strict positivity of the finite sections and the Laurent symbols, we prove the existence of its strong logarithmic Fredholm determinant correction. An explicit absolutely convergent series gives the correction in terms of the original operator-valued symbol, with a uniform \(O(n^{-1})\) remainder for coefficients twice continuously differentiable in trace norm. This answers the exact editorial problem SP-58 in the Open Problems in Numerical Linear Algebra catalogue, within the broader operator-valued GLT program of Serra-Capizzano (RP 5). The proof controls the entire trace-log series directly on the infinite-dimensional block space, using finite-band locality and trace-class comparison of contractive powers. Neither an internal dimension truncation nor a commutativity assumption is required. The formula includes endpoint and bulk first-order terms, and recovers the usual scalar smooth midpoint boundary formula. It does not address singular symbols, general nonpositive matrix sequences, or the full broader GLT program.

## 1. Precise statement

Let \(\mathcal H\) be a separable complex Hilbert space, \(b\ge0\) an integer, and \(F_j:[0,1]\to\mathfrak S_1(\mathcal H)\), \(|j|\le b\), twice continuously differentiable in trace norm. Set \(F_j=0\) outside this band,
\[
 F(x,t)=\sum_{j=-b}^{b}F_j(x)e^{ijt},\qquad
 K_n=\big[F_{i-j}((i+j)/(2n))\big]_{0\le i,j<n}
      :\mathcal H^n\to\mathcal H^n.                      \tag{1}
\]
Assume \(I+F(x,t)\) and \(I+K_n\) are Hermitian and uniformly bounded below by \(\delta I>0\). It suffices that the finite-section inequality hold for all sufficiently large \(n\); finitely many exceptions do not affect the conclusion. The symbol and section operator norms are uniformly bounded: each band is a weighted shift times the maximum coefficient norm on that band, and there are finitely many bands. Both \(F\) and \(K_n\) are trace class on their respective spaces, so the real logarithm of the positive Fredholm determinant is defined.

Our theorem evaluates
\[
 \mathcal R_n=\log\det_F(I+K_n)-
       \frac{n}{2\pi}\int_0^1\int_{-\pi}^{\pi}
          \log\det_F(I+F(x,t))\,dt\,dx.                    \tag{2}
\]
This is the exact definition in NLA SP-58, current December 30, 2026 problem statement. The broader primary source [SC], RP 5, asks about operator-valued GLT theory and further continuous-operator questions; it does not pose (2) in this literal form. The narrower determinant specialization is explicitly an editorial formulation of the NLA catalogue. We solve that specialization, not all of RP 5.

Choose any fixed real \(C>1\) greater than the uniform operator upper bound for \(I+K_n\) and \(I+F(x,t)\). Define \(r=1-C^{-1}\) and
\[
 T_j(x)=r\mathbf1_{j=0}I-C^{-1}F_j(x),\quad
 T(x,t)=\sum_jT_j(x)e^{ijt},\quad
 (T_n)_{ij}=T_{i-j}((i+j)/(2n)).
 \tag{3}
\]
Thus \(T_n=I-(I+K_n)/C\) and \(T(x,t)=I-(I+F(x,t))/C\). All these selfadjoint operators, including \(rI\), have norm at most a fixed \(0<\rho<1\), increasing \(\rho\) slightly if necessary.

For every integer \(m\ge1\), enumerate all closed paths \(s=(s_0,\ldots,s_m)\) on integers with
\[
 s_0=s_m=0,\qquad |s_{l+1}-s_l|\le b.
\]
Put \(u=\min_l s_l,\ v=\max_l s_l,\ h_l=s_l-s_{l+1},\ d_l=(s_l+s_{l+1})/2\) for \(0\le l<m\). For the zero path (all \(s_l=0\)) interpret
\[
 f_s(x)=\operatorname{Tr}_{\mathcal H}
       \left(\prod_{l=0}^{m-1}T_{h_l}(x)-r^mI\right),
\]
and for every other path interpret \(f_s(x)=\operatorname{Tr}_{\mathcal H}\prod_l T_{h_l}(x)\). These traces exist: if the path is nonzero, some factor has \(h_l\ne0\) and is trace class; in the zero path \(T_0-rI\) is trace class, and telescoping the power proves the difference trace class. Products are in increasing \(l\) order.

For each path set
\[
 g_s(x)=\sum_{l=0}^{m-1}d_l\operatorname{Tr}_{\mathcal H}
          [T_{h_0}(x)\cdots T_{h_{l-1}}(x)\,
            T'_{h_l}(x)\,T_{h_{l+1}}(x)\cdots T_{h_{m-1}}(x)].
 \tag{4}
\]
The derivative factor is trace class, and for the zero path each \(d_l=0\). Define the finite sum
\[
 B_m=\sum_s\left[
       \left(\frac12+u\right)f_s(0)
       -\left(\frac12+v\right)f_s(1)
       +\int_0^1 g_s(x)\,dx\right].                         \tag{5}
\]

**Theorem.** Under the assumptions above,
\[
 \boxed{\displaystyle
   \mathcal R_n=-\sum_{m=1}^{\infty}\frac{B_m}{m}+O(n^{-1}) .}
 \tag{6}
\]
The series of the aggregated coefficients \(B_m/m\) is absolutely convergent. The error constant depends only on \(b,\delta,C\) and the uniform trace norms of \(F_j,F_j',F_j''\), not on the dimension of \(\mathcal H\). In particular the limit in (2) always exists. Formula (5) retains the ordering of noncommuting factors. The limit is real and independent of the auxiliary choice \(C\), by (2), (6). No term symbolized by a trace of the bare identity on infinite-dimensional \(\mathcal H\) is used.

The series is also directly approximable: the proof establishes \(|B_m|\le C_0(1+m)^3\rho^{m-1}\), for some \(C_0\) independent of \(\dim\mathcal H\). The sum (5) is finite for each \(m\); we make no claim that summation of its individual path **absolute values** across all \(m\) converges.

## 2. Trace-log reduction

The identity for a positive trace-class perturbation \(I+L\) of the identity is
\(\log\det_F(I+L)=\operatorname{Tr}\log(I+L)\). It follows from the spectral theorem for compact selfadjoint \(L\) and absolute convergence of the sum of logarithms of \(1+\lambda_j(L)\), by the positive lower bound. If \(A=I-(I+L)/C\) is a contraction as in (3), then
\[
 \log(I+L)=-\sum_{m\ge1}(A^m-r^m I)/m
 \tag{7}
\]
in trace norm. Indeed the usual operator-norm power series for \(\log(I-A)\) and \(\log(1-r)\) cancel the scalar \(\log C\), and
\[
 \|A^m-r^mI\|_1\le m\rho^{m-1}\|A-rI\|_1
 \tag{8}
\]
by telescoping. This proves the trace-norm convergence without ever separating divergent traces.

Define for the finite section and symbol
\[
 \begin{split}
 P_{n,m}&=\operatorname{Tr}_{\mathcal H^n}(T_n^m-r^m I),\\
 a_m(x)&=\frac1{2\pi}\int_{-\pi}^{\pi}
                \operatorname{Tr}_{\mathcal H}(T(x,t)^m-r^mI)\,dt,\\
 R_{n,m}&=P_{n,m}-n\int_0^1a_m(x)\,dx.
 \end{split}                                                  \tag{9}
\]
Since the trace norm of \(K_n\) is at most a constant times \(n\), and that of \(F\) is uniformly bounded, (8) allows termwise integration and subtraction for each \(n\):
\[
                    \mathcal R_n=-\sum_{m\ge1}R_{n,m}/m .
 \tag{10}
\]
To obtain its constant term one cannot merely use (8), since its section bound grows with \(n\). The necessary improvement is supplied by the local power comparison below.

## 3. Fixed-power constant

Expanding diagonal block entries of \(T_n^m\) as finite-band closed paths gives exactly
\[
 P_{n,m}=\sum_s\sum_{i=-u}^{\,n-1-v}
  \operatorname{Tr}_{\mathcal H}
     \left[\prod_{l=0}^{m-1} T_{h_l}\!\left(\frac{i}{n}+
                                             \frac{d_l}{n}\right)
                    -\mathbf1_{s=0}r^m I\right] .
 \tag{11}
\]
An empty range contributes zero. Here the path sites are \(i+s_l\); both extremal offsets determine their permitted starting indices. The midpoints lie in \([0,1]\) for every permitted start. On the zero path the subtracted identity is exactly the baseline diagonal correction in (9).

For fixed \(m\) the sum over paths is finite. The trace-valued product in (11) has first-order Taylor expansion
\[
 f_s(i/n)+n^{-1}g_s(i/n)+O_m(n^{-2})
 \tag{12}
\]
uniformly over permitted \(i\). One can expand the finite product by telescoping, inserting one trace-class derivative and bounding the remainder by the trace-norm Taylor bounds and the other factors' operator norms. For the all-zero path the equality is exact, as no argument shift occurs. All constants can depend on fixed \(m\) in this step.

Under the Fourier integral in (9), the zero total displacement paths are precisely the constant Fourier coefficient of the product \(T(x,t)^m\). Thus
\[
                  a_m(x)=\sum_s f_s(x).                      \tag{13}
\]
For a fixed scalar \(C^2\) function \(f\), the left Riemann rule gives
\[
 \sum_{i=0}^{n-1} f(i/n)
       =n\int_0^1 f(x)\,dx+\tfrac12 f(0)-\tfrac12 f(1)+O(n^{-1}).
\]
Removing the first \(-u\) and last \(v\) terms (where \(u\le0\le v\)) gives the endpoint coefficients \(1/2+u\) and \(-1/2-v\). The scaled sum of \(g_s\) in (12) converges to its integral; the finitely many omitted endpoints have vanishing scaled contribution for fixed \(m\). It follows that
\[
                      R_{n,m}\longrightarrow B_m              \tag{14}
\]
with exactly (5). This establishes the constant for each power. We next give bounds adequate to pass through the entire logarithmic expansion and obtain the rate.

## 4. Uniform local comparison of contractive powers

Write \(\mathscr L_x\) for the translation-invariant Laurent operator on \(\ell^2(\mathbb Z;\mathcal H)\) with blocks \(T_{p-q}(x)\). Under the unitary Fourier transform it is multiplication by \(T(x,t)\); consequently \(\|\mathscr L_x\|\le\rho\) and its diagonal \(m\)-th power block, minus \(r^m I\), has trace \(a_m(x)\). Every finite interval compression of \(\mathscr L_x\) is a contraction of norm at most \(\rho\). The same holds for \(T_n\) and any of its compressions, or for the operator obtained by adjoining the diagonal operator \(rI\) on omitted sites.

For two contractions \(A,B\) of norms at most \(\rho\) whose difference is trace class, telescoping gives
\[
 \|A^m-B^m\|_1\le m\rho^{m-1}\|A-B\|_1 .
 \tag{15}
\]
Also, compressing the difference to a single block cannot increase its trace norm. We use these facts on finite spatial intervals but on the entire \(\mathcal H\) in every block. All stated bounds are therefore independent of internal dimension.

For a fixed site \(i\in[0,n-1]\), put \(x_i=i/n\) and \(J=[i-bm,i+bm]\cap\mathbb Z\). The diagonal \(m\)-th power block at \(i\) of any band-\(b\) operator is determined entirely by its compression to \(J\): every \(m\)-step path starting and ending at \(i\) stays within that interval. On \(J\), let \(A\) be the compression of \(T_n\) padded by \(rI\) on sites outside \([0,n-1]\), and let \(B\) be the compression of \(\mathscr L_{x_i}\). The two are contractions. There are \(O_b(1+m)\) potentially nonzero band entries in each, all nonidentity entries being trace class after canceling the scalar common diagonal \(rI\). A block-embedded trace-class operator has its own trace norm in the larger interval, so the full trace norm of a difference is bounded by the sum of its block trace norms.

If \(i\) is at distance at least \(bm\) from both ends, every relevant midpoint differs from \(x_i\) by at most \(bm/n\). By the bounded trace-norm derivative of the coefficients,
\[
           \|A-B\|_1\le C_1(1+m)^2/n .                       \tag{16}
\]
For arbitrary \(i\) the differences of entries where one operator is padded contribute at most \(C_1(1+m)\), because after subtracting the common identity the coefficients are uniformly trace class. The remaining midpoint differences are bounded as in (16) whenever \(bm<n\), and a crude bound \(C_1(1+m)\) always suffices. Thus for every boundary site, \(\|A-B\|_1\le C_2(1+m)\) (use the uniform bounded coefficient norms in every entry, not a derivative across padding).

There are at most \(\min(n,2bm+2)\) boundary sites. Combining (15)–(16) and the compression observation bounds the trace difference between the finite diagonal block and its frozen Laurent version for each site. Summing over all sites yields
\[
     \left|P_{n,m}-\sum_{i=0}^{n-1}a_m(x_i)\right|
       \le C_3(1+m)^3\rho^{m-1}.                            \tag{17}
\]
Here the interior-site \(1/n\) factor cancels their number, and the boundary-site number is \(O_b(1+m)\), even if \(m\ge n/b\) and there is no interior. For \(b=0\) the statement follows directly with identical diagonal blocks and no boundary issue.

Trace differentiation under the finite Fourier symbol expression in (9) gives
\[
        \|a'_m\|_\infty\le C_4 m\rho^{m-1}.                 \tag{18}
\]
Indeed the derivative of \(T(x,t)^m\) is a sum of \(m\) products with one trace-class derivative; all other factors have norm at most \(\rho\). The left Riemann rule with a bounded derivative gives
\[
 \left|\sum_{i=0}^{n-1}a_m(i/n)-n\int_0^1a_m(x)\,dx\right|
     \le \|a'_m\|_\infty .
\]
Together with (17), this proves
\[
               |R_{n,m}|\le C_5(1+m)^3\rho^{m-1},\qquad
               |B_m|\le C_5(1+m)^3\rho^{m-1}.                \tag{19}
\]
The second bound follows by (14). Dominated convergence in (10) proves (6) with \(o(1)\) already under \(C^1\) coefficients, using the fixed-path first-order expansion with \(o_m(1/n)\) in place of (12). In particular the aggregated series is absolutely convergent as asserted.

## 5. Error \(O(n^{-1})\) with twice differentiable coefficients

We give a quantitative local refinement to (17), since counting the exponentially many paths in (11) individually would not establish a uniform remainder on the trace-log series.

For an interval \(J\) fully inside the finite section, translate its center to offset zero. Its frozen compression is \(B\), and let \(E_x\) be the band matrix on offsets \(p,q\in[-bm,bm]\) with blocks
\[
                (E_x)_{pq}=\frac{p+q}{2}\,T'_{p-q}(x).
\]
Its trace norm is at most \(C_6(1+m)^2\), its operator norm at most \(C_6(1+m)\), by the entry count and the uniform finite-band row and column sums of block operator norms. Similarly the trace-norm derivative in \(x\) and the operator norm of that derivative have these bounds, using \(F_j''\). For \(x=x_i\) the true compression satisfies
\[
      A=B+\frac1n E_{x_i}+W,\qquad
      \|W\|_1\le C_7(1+m)^3/n^2,\quad
      \|A-B\|\le C_7(1+m)/n.                              \tag{20}
\]
These estimates are simply Taylor with trace-norm second derivative in each band entry, and a band row/column norm bound for the last inequality. The midpoint shifts are at most \(bm/n\). In particular \(\|A-B\|_1\le C_7(1+m)^2/n\).

For any such contractive \(A,B\), expanding telescoping once more gives
\[
 \left\|A^m-B^m-\sum_{l=0}^{m-1}B^l(A-B)B^{m-1-l}\right\|_1
 \le \tbinom m2 \rho^{m-2}\|A-B\|\|A-B\|_1.                \tag{21}
\]
For \(m=1\) the remainder is zero. To verify (21), use the exact telescoping sum with \(A^l\) on one side instead of \(B^l\), then \(\|A^l-B^l\|\le l\rho^{l-1}\|A-B\|\) on that side. Summing \(l\) proves the bound; no assumption about intermediate Taylor paths or commutativity is needed. Replacing \(A-B\) in the linear term by \(E_x/n\) costs at most \(m\rho^{m-1}\|W\|_1\).

Define the bulk correction as the trace of the central block of the derivative expression
\[
 g_m(x)=\operatorname{Tr}_{\mathcal H}
       \left[\sum_{l=0}^{m-1}B^l E_x B^{m-1-l}\right]_{00}.
 \tag{22}
\]
Here \(B\) is always the centered compression of \(\mathscr L_x\) of radius \(bm\), so it depends smoothly on \(x\). The expression equals \(\sum_s g_s(x)\) from (4) by expansion of the central block (all paths remain inside this interval). In particular no unbounded position operator on the infinite lattice enters its definition. From (20)–(21) and contraction,
\[
 \left|\operatorname{Tr}(A^m-B^m)_{ii}
             -\frac1n g_m(x_i)\right|
        \le C_8(1+m)^5\rho^{m-2}/n^2
 \tag{23}
\]
at each interior site. Also
\[
 \|g_m\|_\infty\le C_8(1+m)^3\rho^{m-1},\qquad
 \|g'_m\|_\infty\le C_8(1+m)^4\rho^{m-2}.                  \tag{24}
\]
For the second bound differentiate each product in (22): differentiating \(E_x\) costs \(O(m^2)\) in trace norm and \(m-1\) undifferentiated contraction factors, or differentiating one of the \(m-1\) factors costs a uniform operator norm \(\|B'\|\) and retains \(E_x\) in trace norm. These are exactly the displayed polynomial factors. Similarly from (18) and differentiating the symbol a second time,
\[
                    \|a_m''\|_\infty\le C_8(1+m)^2\rho^{m-2}.
 \tag{25}
\]
All negative exponents of \(\rho\) in these bounds for \(m=1\) are harmless overestimates with \(\rho>0\) fixed.

It remains to quantify the boundary contribution. Set \(b\ge1\) for discussion; \(b=0\) is ordinary scalar-in-space Riemann summation of the diagonal trace logarithm and follows directly. Restrict to powers \(m\) with \(4bm+4\le n\), so the two boundary groups are disjoint and a localized interval of radius \(bm\) near either one cannot reach the other. At a left boundary site \(i=d<bm\), replace the actual padded operator on \(J=[i-bm,i+bm]\) by the compression of the frozen left half-line model: \(\mathscr L_{0}\) on indices \(\{0,1,\ldots\}\), with \(rI\) padding on negative indices and no connections across the edge. Both are contractions; the trace-norm difference is at most \(C_9(1+m)^2/n\), since all actual midpoints inside the left section are at most \(2bm/n\). The same comparison between the full Laurent operator at \(x_i\) and at 0 has the same bound. Therefore their central-power trace difference, compared with the frozen boundary defect at distance \(d\), differs by at most \(C_9(1+m)^3\rho^{m-1}/n\) by (15). The right boundary is identical using the half-line \(\{\ldots,-1,0\}\), translate site \(n-1\) to 0, and freeze \(x=1\); all actual midpoints differ from 1 by at most \((2bm+1)/n\). At each edge the summed error over all boundary distances \(0\le d<bm\) is at most \(C_9(1+m)^4\rho^{m-1}/n\).

For clarity the resulting two frozen edge terms have the following exact finite-path form:
\[
 H_m^L=-\sum_s(-u) f_s(0)=\sum_s u f_s(0),\qquad
 H_m^R=-\sum_s v f_s(1).
 \tag{26}
\]
In the full line every path is present. At the \(d\)-th site from the left edge, the half-line compression omits precisely those paths with \(u<-d\); summing over \(d=0,\ldots,bm-1\) counts each omitted path \(-u\) times. For the right edge the criterion is \(v>d\), so it is counted \(v\) times. The zero path is never omitted, making (26) trace-class without a baseline issue.

Now sum (23) over the at most \(n\) interior sites, the two boundary comparisons over their boundary sites, and then extend the interior sum of \(g_m(x_i)/n\) to all sites: the latter extension costs at most \(C_{10}(1+m)^4\rho^{m-1}/n\) by (24) and the number omitted. This gives
\[
 \left|P_{n,m}-\sum_{i=0}^{n-1}a_m(x_i)
               -(H_m^L+H_m^R)-\frac1n\sum_{i=0}^{n-1}g_m(x_i)\right|
 \le C_{11}(1+m)^5\rho^{m-2}/n.                            \tag{27}
\]
Apply the first-order left Riemann correction to \(a_m\), with an \(O(\|a_m''\|_\infty/n)\) error by (25), and the ordinary left Riemann estimate to \(g_m/n\) with error \(O(\|g'_m\|_\infty/n)\) by (24). Equations (13), (22), (26) show that the total constant is exactly
\[
          (a_m(0)-a_m(1))/2+H_m^L+H_m^R+\int_0^1g_m(x)dx
                   =B_m.
\]
Hence for \(4bm+4\le n\),
\[
                  |R_{n,m}-B_m|
                        \le C_{12}(1+m)^5\rho^{m-2}/n .    \tag{28}
\]
The finite number of powers excluded when \(n\) is very small is immaterial for the asymptotic assertion. For larger powers \(4bm+4>n\), use (19). Their sum divided by \(m\) is exponentially small in \(n\) for fixed \(b,\rho\), in particular \(O(n^{-1})\). Summing (28) divided by \(m\) over the remaining powers gives \(O(n^{-1})\), since the series of polynomial times \(\rho^m\) converges. This proves the full (6).

## 6. Special cases and prior distinctions

For constant \(F_j\), all derivatives vanish, and \(a_m(0)=a_m(1)\). Formula (5) then consists solely of the two ordinary half-line Toeplitz power defects; it is consistent with classical strong Szegő-type results, which are antecedents, not claimed novel here.

In the scalar case the integrated term in (5) cancels identically after summation over paths: reverse the order of the step sequence \(h_0,\ldots,h_{m-1}\) without changing their signs. The new vertex offsets are the negatives of the original offsets traversed in reverse order, because their sum is zero. Thus the \(d_l\) weights reverse and change sign. Products and derivative insertions of scalar functions commute, so each path's \(g_s\) is paired with its negative; a self-paired path contributes zero. The same argument applies to mutually commuting coefficient and derivative operators when all the relevant trace factors commute. In the scalar midpoint case, (5) reduces to its usual endpoint constant structure. The power-walk treatment and scalar endpoint expressions are already in the KMS literature; the novelty is the general noncommutative operator-valued trace-class formula and the uniform internal-dimension error control.

As a simple exact noncommutative check, when \(b=0\), the finite matrix is the direct sum of \(I+F_0(i/n)\). Equation (6) reduces to the Euler–Maclaurin rule
\[
 \mathcal R_n=\tfrac12\big(\log\det_F(I+F_0(0))
                   -\log\det_F(I+F_0(1))\big)+O(n^{-1}).
\]
Indeed there is just the zero path in (5), so (7) gives exactly this sign and factor.

### A genuinely noncommutative bulk contribution

The middle term in (5) is not in general expressible using only the two endpoint symbols. Here is an exact two-dimensional family demonstrating it even when the two endpoints are identical. Put \(Z=\operatorname{diag}(1,-1)\), \(N=e_{12}\), take \(0<c<1\), and set
\[
 u(x)=1+c\cos(2\pi x),\qquad v(x)=\sin(2\pi x),\qquad
 F_0(x)=\lambda v(x)Z,\quad F_1(x)=\lambda u(x)N,\quad
 F_{-1}(x)=\lambda u(x)N^* .
 \tag{29}
\]
For sufficiently small real \(\lambda\), both finite sections and symbols have perturbation norm strictly less than one and hence meet the uniform positivity assumptions. Compare this varying symbol to the constant endpoint symbol \(F(0,t)=F(1,t)\); their separate extensive leading terms in (2) are subtracted. For this example use the direct series \(\log(I+L)=\sum_{m\ge1}(-1)^{m+1}L^m/m\) instead of (7); the proof of (5)–(6) applies with \(T_j=F_j\), \(r=0\), and the corresponding signed coefficients of the direct series. This follows either by applying the very same telescoping and path estimates to the contractions \(F\) and \(K_n\), or by taking \(C=1\) with \(T=-F\), which meets the actual norm-contraction condition of (7). Write \(\widetilde g_m\) for the aggregate (4) with \(T_j=F_j\).

The boundary terms are identical for the varying and constant symbols because their endpoints are identical. Their bulk terms at orders 1 and 2 are zero: the one-step path is zero, and the two-step opposite shifts cancel upon exchanging the two cyclic trace factors. At order 3 only permutations of the steps \((0,1,-1)\) contribute; summing their six midpoint derivative weights gives
\[
 \widetilde g_3(x)=\operatorname{Tr}
  \left(F'_0[F_1,F_{-1}]
          -\tfrac12 F_0 [F_1,F_{-1}]'\right).
 \tag{30}
\]
For example the step order \((1,0,-1)\) contributes a coefficient \(-1\) on \(F_0'\), and \((-1,0,1)\) a coefficient \(+1\); the other four have zero coefficient on it. Cyclically putting \(F_0\) first in the remaining derivative terms gives the negative half derivative of the commutator. This checks the sign for the convention \(T_{i-j}\) in (1).

Since \([N,N^*]=Z\), formula (30) for (29) is
\(\widetilde g_3=\lambda^3(2v'u^2-2vuu')\). The endpoint product \(vu^2\) has the same value at 0 and 1, so integration by parts gives
\[
 \int_0^1\widetilde g_3\,dx
 =3\lambda^3\int_0^1 v' u^2\,dx
 =6\pi c\,\lambda^3.
\]
All higher-order terms are \(O(\lambda^4)\) in the summed correction: by the local bound (24) applied to the unscaled bounded band family in (29), the aggregate derivative at order \(m\) is \(O((1+m)^3|\lambda|^m C_1^m)\), since all \(m\) factors including the derivative scale linearly in \(\lambda\), and \(|\lambda| C_1<1/2\) suffices. Therefore the difference between the two strong corrections is
\[
                  2\pi c\,\lambda^3+O(\lambda^4),             \tag{31}
\]
which is nonzero for sufficiently small positive \(\lambda\). Thus one can have identical endpoint symbols and a genuinely nonzero interior contribution in the Hermitian midpoint convention. This is a variation effect in noncommuting blocks, whereas the scalar cancellation above shows why scalar midpoint formulas involve only endpoints. The leading integral remains the one for each actual symbol; (31) refers to the constant after that integral is subtracted, not the raw determinants.

An independent all-orders calculation confirms (31). Under a permutation of the \(2n\) basis vectors the finite matrix in (29) splits into \(n-1\) two-dimensional blocks on pairs \((i,1),(i-1,2)\), \(1\le i<n\), and two unpaired endpoints. With \(x=(i-1/2)/n\) and \(v_i=v(i/n)\), each pair determinant is
\[
 (1+\lambda v_i)(1-\lambda v_{i-1})-\lambda^2u(x)^2
 =D(x)+\lambda v'(x)/n+O(n^{-2}),\qquad
 D(x)=1-\lambda^2(u(x)^2+v(x)^2).
\]
Here \(D\) stays uniformly positive for fixed small \(\lambda\), so its logarithm is \(\log D(x)+\lambda v'(x)/(nD(x))+O(n^{-2})\). The unpaired factors \(1+\lambda v(0)\), \(1-\lambda v((n-1)/n)\) both tend to one. The symbol determinant is \(D(x)\), independent of \(t\). Summing the pair logarithms uses the full midpoint Riemann sum except its last point, so yields the correction \(-\log D(1)+\lambda\int_0^1 v'/D\). The constant endpoint symbol has correction exactly \(-\log D(1)\). Their strong correction difference is therefore exactly \(\lambda\int_0^1 v'/D\), whose expansion is \(2\pi c\lambda^3+O(\lambda^5)\); the \(v^2\) term integrates to zero. This direct block factorization does not use the closed-walk formula and confirms both the sign and nonzero coefficient.

## References and scope

[SC] Stefano Serra-Capizzano, *Spectral theory of matrix-sequences: perspectives of the GLT analysis and beyond*, arXiv:2509.19544v1, September 23, 2025, https://arxiv.org/html/2509.19544v1, actual §3 RP 5, first question on operator-valued symbols and subsequent continuous-operator questions. This is the broader program, not a literal Fredholm determinant conjecture.

[NLA] Open Problems in Numerical Linear Algebra catalogue, SP-58, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/eigenvalues-and-inverse-problems/SP-58/README.md , exact statement as checked December 30, 2026: operator-valued finite-band trace-class coefficients, smooth in trace norm, midpoint sections, uniform positivity, and the correction (2). It explicitly describes its formulation as an editorial specialization. The theorem above resolves that statement, and provides an explicit rate.

[BAM] Alain Bourget, Allen Alvarez Loya and Tyler McMillen, *Spectral asymptotics for Kac-Murdock-Szegő matrices*, arXiv:1610.00084 (2016), https://arxiv.org/html/1610.00084v1 . The established scalar strong trace and determinant formulas, §3, include the midpoint endpoint corrections; §2.3 treats fixed-size block symbols at first-limit level. Their discussion §3.3 credits Ehrhardt and Shao for variable-coefficient strong formulas in the different row-sampling convention and Shao for block extensions. The basic finite closed-walk expansion and Euler–Maclaurin correction are prior. We do not assert the first block strong trace theorem. The essential additional proof here is the uniform contractive-power comparison in trace norm before taking the log series, including infinite internal block size and the genuine midpoint sampling.

[ES] T. Ehrhardt and B. Shao, *Asymptotic behavior of variable-coefficient Toeplitz determinants*, J. Fourier Anal. Appl. (2001); [S] B. Shao, *A trace formula for a class of variable-coefficient block Toeplitz matrices*, Integral Equations Operator Theory 45 (2003), 359–374. Both are credited antecedents. Their corresponding trace formulas and classical Szegő–Widom ordinary block determinants are not reproved as new. Infinite-dimensional translation-invariant Toeplitz/Fredholm theory is also prior; our exact target is varying symbol and midpoint finite sections under trace-class and positivity hypotheses.

No claim is made on the singular-symbol Fisher–Hartwig problem, nonsmooth jumps, unbounded coefficients, lack of uniform positivity, or general non-Hermitian GLT eigenvalue distributions. The actual [BAM, §4 Problems 5 and 7] also discuss regularity and improved error: the \(C^1\) sufficient result and \(C^2\) rate here apply to the narrower uniformly-positive finite-band regime (and in particular its scalar specialization), not their unrestricted necessary-and-sufficient question or a first finite-dimensional rate. 

Independent mathematical and source receipt. Prior and combinatorics independently cold-reconstructed the exact 23,850-byte main proof, including trace-log subtraction and fixed walks, spatial compression on the full block Hilbert space, uniform telescoping domination, first-order bulk insertion and the two frozen edge defects, quadrature and the (O(n^{-1})) bound. Both HARD. Prior and Director separately cold HARD the integrated 27,565-byte manuscript with the cubic noncommutative example and its sign. The further independently derived block-factorization check above is an exact finite-dimensional reduction of the same example. The actual NLA SP-58 statement and [SC] RP5, [BAM] §2.3 and §3.3/§4 source scope were directly checked. Fresh 08:12 UTC raw registry scan covered WRS 14,045 and AIRR 5,366 records, with no matching operator-valued KMS trace-class varying determinant correction; adjacent ordinary block Toeplitz, radial Fredholm, Fock averages and unrelated KMS terms excluded. Targeted current searches likewise retrieved classical finite-block and translation-invariant results, not the precise operator-valued midpoint result. Own canonical full-tree gate at 37bb485de12a772200df3ae0cc8c354ea0b020d6 found no matching KMS/strong determinant aliases (only unrelated SP54). Internal audits are not external peer review; bounded source checks do not establish exhaustive priority.
