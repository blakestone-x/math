# An absolute radius for the exact maximal Gaussian hyperplane section of every cube

January 2, 2027. Complete mathematical proof, independently reconstructed; companion to the previously proved uniform logarithmic radius [P]. The existing fixed-dimension theorem and proof idea of Eriksson are expressly credited.

## 1. Exact strengthening

Let \(B_\infty^n=[-1,1]^n\), and let \(\gamma_E\) denote the standard Gaussian probability of a Euclidean subspace \(E\), normalized in its own dimension. For \(u\in S^{n-1}\) put
\[
 G_{n,r}(u)=\gamma_{u^\perp}(rB_\infty^n\cap u^\perp),\qquad
 \bar u=n^{-1/2}(1,\ldots,1).
\]
The old Gaussian cube section problem asks for the maximizing normal at every dilation. The exact small-radius optimizer is known; for the large-radius regime Eriksson [E, Theorem 1.5(iii)] proves for each fixed \(n\ge3\) eventual exact uniqueness of the signed main diagonal, with a dimension-dependent threshold. Our previous paper [P] improves that threshold to \(C\sqrt{\log(n+1)}\), with a quantitative gap, crediting Eriksson's leading-tail/Hessian proof motif. We now remove all dimension dependence in the sufficient radius.

**Theorem 1.** There exists one absolute finite constant \(R>0\) such that for every integer \(n\ge3\), every \(r\ge R\), and every \(u\in S^{n-1}\),
\[
                         G_{n,r}(u)\le G_{n,r}(\bar u),            \tag{1}
\]
with equality if and only if
\[
                             |u_i|=1/\sqrt n\quad(1\le i\le n).
                                                                    \tag{2}
\]
The result is uniform in dimension. We make no assertion that \(R\) is optimal, nor about every radius below it, nor about a first qualitative eventual-diagonal theorem.

The proof uses the earlier logarithmic-radius theorem [P] only when \(n\) is at most a fixed constant times \(r^2\). The central new mechanism is the exact conditional-density representation by independent truncated normal variables. This avoids dimension-dependent union-tail derivative counting and controls global localization by conditioning on a largest coordinate. For \(n\) larger than a constant times \(r^2\), the proof also yields an explicit normalized quadratic gap on a fixed cap of the squared-normal parameter simplex (formula (27) below).

## 2. Conditional-density representation and notation

Let \(\varphi(x)=(2\pi)^{-1/2}e^{-x^2/2}\), let \(\overline\Phi(r)=\int_r^\infty\varphi(x)\,dx\), and for \(r\ge1\) write
\[
                  q=2\overline\Phi(r),\qquad p=1-q.
\]
Let \(T_1,\ldots,T_n\) be independent copies of a standard normal conditioned on \([-r,r]\). Write \(s_i=u_i^2\); by coordinate-sign symmetry all functions of \(u\) below depend only on \(s=(s_1,\ldots,s_n)\) in the closed simplex \(\sum s_i=1,\ s_i\ge0\). Let \(F_r(s)\) denote the density at zero of \(\sum_i\sqrt{s_i}T_i\). Then
\[
                       G_{n,r}(u)=p^n\sqrt{2\pi}\,F_r(s).         \tag{3}
\]
Here the density at zero has its ordinary continuous-at-zero version. To verify this, let \(X=(X_1,\ldots,X_n)\) be a standard Gaussian in \(\mathbb R^n\). The scalar \(S=u\cdot X\) has standard normal density and is independent of the orthogonal Gaussian projection onto \(u^\perp\). The conditional law of \(X\) given \(S=t\) is \(Y+tu\) with \(Y\) standard Gaussian in \(u^\perp\). On the event that all coordinates of \(X\) lie in \([-r,r]\), the independent coordinate law is the product of the truncated normals and the event probability is \(p^n\). Thus the joint density in \(t\) of that event and \(S=t\) is both \(p^n\) times the truncated weighted-sum density and \(\varphi(t)\Pr(Y+tu\in rB_\infty^n)\). Both sides have continuous versions at zero. For the second this follows by dominated convergence: the coordinate boundary hyperplanes have Gaussian measure zero in \(u^\perp\) unless the coordinate is identically zero on that subspace, in which case it is strictly within \([-r,r]\) at \(t=0\). For the first, at least one weight \(s_i>0\) has a bounded density continuous except at its two truncation endpoints; convolution with any other nondegenerate truncated summand gives a continuous density, and the possible single-summand case is directly continuous at zero. Evaluating gives (3).

Define the one-coordinate excluded probabilities
\[
          q_s=2\overline\Phi\left(\frac{r}{\sqrt{1-s}}\right)
             \quad (0\le s<1),\qquad q_1=0,\qquad
          A_r=-q'_0=r\varphi(r).
                                                                    \tag{4}
\]
The subscript \(s\) in \(q_s\) is a single coordinate. For \(r\ge\sqrt 6\), direct differentiation gives
\[
 \begin{split}
      q'_s&=-r(1-s)^{-3/2}\varphi(r/\sqrt{1-s}),\\
      q''_s&=\frac r2(1-s)^{-5/2}\varphi(r/\sqrt{1-s})
                     \left(\frac{r^2}{1-s}-3\right)>0
                     \quad(0\le s<1).
 \end{split}                                                        \tag{5}
\]
At \(s=1\) the function extends continuously, and its first derivative tends to zero, so it is convex on the whole interval. Thus
\[
                    0\le q-q_s\le A_r s \quad (0\le s\le1).
                                                                    \tag{6}
\]
The ordinary Mills upper bound \(q\le 2\varphi(r)/r=2A_r/r^2\) follows by integrating \(x\varphi(x)\) on \([r,\infty)\). We also use
\[
                 \int_{|x|>r}|x|^j\varphi(x)\,dx
                         \le C_j q r^j \quad(r\ge1,\ j=2,4)
                                                                    \tag{7}
\]
with absolute constants for the indicated fixed integers. These follow by integration by parts and the elementary lower Mills estimate \(\overline\Phi(r)\ge c\varphi(r)/r\) for \(r\ge1\) (integrate on \([r,r+1/r]\)). In particular \(q\le C e^{-r^2/2}/r\). We will compare exponentially small errors to \(A_r\) and to the curvature in (5).

## 3. Fourier estimates with no growing dimension factors

Let the even characteristic function of the truncated normal be
\[
                         \chi_r(z)=p^{-1}
                        \int_{-r}^r \varphi(x)\cos(zx)\,dx .
\]
For all sufficiently large \(r\) there are absolute \(c_1,c_2>0\), independent of \(r,z\), such that
\[
  |\chi_r(z)|\le e^{-c_1\min(z^2,r^2)},\qquad
  |\chi_r(z)|\le (1+c_2 z^2)^{-1/2}.                               \tag{8}
\]
Here are direct proofs of the bounds, including the far-tail part. If \(|z|\le1\), the variance of the truncated centered normal is at most the untruncated variance one (conditioning excludes largest \(|x|\)), so \(\chi_r(z)\ge1-z^2/2\ge1/2\). On the other hand
\[
   1-\chi_r(z)=\mathbb E(1-\cos(zT))
       \ge c z^2\mathbb E[T^2{\bf1}_{|T|\le1}]\ge c' z^2
\]
for \(r\ge1\), using \(1-\cos w\ge c w^2\) for \(|w|\le1\) and the fixed positive second moment on the inner unit interval. This gives the exponential bound for small \(z\). For \(1\le |z|\le r/2\), the exact tail subtraction gives
\[
       |\chi_r(z)|\le p^{-1}(e^{-z^2/2}+q)
                \le e^{-z^2/4}
\]
for large \(r\): \(q/e^{-z^2/2}\le C e^{-3r^2/8}\) and \(p^{-1}=1+o(1)\), while \(e^{z^2/4}\ge e^{1/4}\). For \(|z|\ge r/2\) the same first bound is at most \(p^{-1}(e^{-r^2/8}+q)\le e^{-r^2/10}\) for large \(r\). Taking \(c_1\) smaller than the constants in these three regimes proves the first bound. For the second, integration by parts absolutely gives \(|\chi_r(z)|\le C/|z|\) for \(z\ne0\), since
\[
     |\text{boundary terms}|+\int_{-r}^r|\varphi'(x)|\,dx
\]
is bounded by an absolute constant, and \(p^{-1}\le2\). The small-\(z\) exponential bound above controls \(|z|\le1\); on any fixed compact interval \(1\le|z|\le Z\), the first bound is bounded strictly below one for all large \(r\); for \(|z|\ge Z\), choose \(Z\ge\sqrt2 C\) and \(c_2\le1/(2C^2)\) so that \(C/|z|\le(1+c_2 z^2)^{-1/2}\). Reducing \(c_2\) once more controls the intervening compact interval. This proves (8) with fixed absolute constants.

Choose an absolute frequency cutoff factor \(B>1\) so large that
\[
                              c_1 B^2/4\ge 4
\]
and then choose one absolute \(s_0\in(0,1/8)\) sufficiently small that
\[
        s_0B^2\le 1/4,\qquad
        M_0:=\frac{1-2s_0}{4s_0}>10.                             \tag{9}
\]
Only the fixed constants will matter, and \(s_0\) can be arbitrarily decreased to meet these inequalities. Work first on the closed cap of the parameter simplex
\[
                            \Omega=\{s:\max_i s_i\le s_0\}.
\]
If it is empty no local argument is needed. For any set \(J\) of at most two indices, taking geometric means of the two bounds in (8) gives
\[
 \prod_{i\notin J}|\chi_r(\sqrt{s_i}t)|
    \le \exp\{-\tfrac{c_1}2(1-2s_0)
                                  \min(t^2,r^2/s_0)\}
                          (1+c_2s_0t^2)^{-M_0}.                  \tag{10}
\]
Indeed for \(s_i\le s_0\),
\[
 \min(s_i t^2,r^2)\ge s_i\min(t^2,r^2/s_0),
 \qquad
 \log(1+c_2s_i t^2)\ge
                    (s_i/s_0)\log(1+c_2s_0t^2).
\]
The latter is the chord bound for the concave logarithm on \([0,s_0]\). The remaining mass \(\sum_{i\notin J}s_i\) is at least \(1-2s_0\); summing both inequalities gives (10). This estimate is uniform even if most coordinates are much smaller than \(s_0\), and there is no count of nonzero indices. On \(|t|\ge Br\), its exponential factor is at most \(e^{-4r^2}\) by (9) and the choice of \(B\), since \((1-2s_0)\ge1/2\) and \(r^2/s_0\ge B^2r^2\). The polynomial factor is integrable even after multiplying by any polynomial of degree at most eight.

To justify derivatives of the characteristic product on the entire cap, put \(b_i(s_i,t)=\chi_r(\sqrt{s_i}t)\). Each is twice continuously differentiable in \(s_i\ge0\), including one-sided derivatives at zero. For an elementary bound on these derivatives, for real \(a\) and \(s\ge0\),
\[
 \begin{split}
 \partial_s\cos(a\sqrt{s})
      &=-\tfrac{a^2}2\int_0^1\cos(a\sqrt{s}v)\,dv,\\
 \partial_s^2\cos(a\sqrt{s})
      &=\tfrac{a^4}4\int_0^1v^2
                     \int_0^1\cos(a\sqrt{s}vw)\,dw\,dv.
 \end{split}
\]
These follow from \(\sin z/z=\int_0^1\cos(zv)\,dv\), and extend continuously at zero. Since the second and fourth moments of \(T\) are bounded absolutely, uniformly for large \(r\), this gives
\[
      |b_i|\le1,\qquad |\partial_{s_i}b_i|\le C t^2,\qquad
                   |\partial_{s_i}^2 b_i|\le C t^4.              \tag{11}
\]
We differentiate along a tangent vector \(\xi=(\xi_i)\) with \(\sum_i\xi_i=0\), since our parameter is the simplex. A cancellation removes any factor depending on the number of coordinates. Put
\[
             a(t)=\left.\partial_s\chi_r(\sqrt{s}t)\right|_{s=0},
                 \qquad e_i=b'_i-a b_i .
\]
Here prime denotes derivative in \(s_i\), not frequency. The constant \(a\) is independent of the coordinate, \(|a|\le Ct^2\), and \(e_i(0,t)=0\). From (11), \(|\partial_{s_i}e_i|\le Ct^4\), so \(|e_i|\le Cs_i t^4\). Write \(\mathcal B=\prod_i b_i\). Differentiating algebraically without division by \(b_i\) gives
\[
 \begin{split}
 D_\xi^2\mathcal B
    &=\sum_i \xi_i^2(b_i''-a^2b_i-2a e_i)
                                  \prod_{j\ne i}b_j\\
    &\quad+\sum_{i\ne j}\xi_i\xi_j e_i e_j
                                  \prod_{\ell\ne i,j}b_\ell .
 \end{split}                                                        \tag{12}
\]
To derive this, expand each \(b_i'=a b_i+e_i\) in the differentiated product. The \(a^2\) terms give \(a^2\mathcal B\sum_{i\ne j}\xi_i\xi_j=-a^2\mathcal B\sum_i\xi_i^2\). The terms with exactly one \(e_i\) give \(-2a\sum_i\xi_i^2 e_i\prod_{j\ne i}b_j\), again using \(\sum_j\xi_j=0\). The remaining cross terms and original diagonal terms yield (12). In particular this identity remains valid at zeros or sign changes of the characteristic factors. Cauchy–Schwarz and \(\sum s_i^2\le1\) show
\[
         \sum_i|\xi_i||e_i|\le Ct^4\|\xi\|_2.
\]
Combining with (11),(12) yields
\[
 |D_\xi^2\mathcal B|
   \le C(1+|t|^8)\|\xi\|_2^2
               \max_{|J|\le2}\prod_{i\notin J}|b_i| .             \tag{13}
\]
The coefficient \(2a e_i\) is bounded by \(Cs_i|t|^6\), covered by this polynomial. The same estimates give \(|D_\xi\mathcal B|\le C(1+t^4)\|\xi\|_2\max_{|J|\le1}\prod_{i\notin J}|b_i|\), because \(\sum_i\xi_i a\mathcal B=0\). Thus (10) dominates the product and its two tangent derivatives by integrable bounds, uniform in dimension on the cap. Fourier inversion and differentiation along any segment in the cap are legitimate:
\[
                 F_r(s)=\frac1{2\pi}
                           \int_{\mathbb R}\prod_i
                                 \chi_r(\sqrt{s_i}t)\,dt.         \tag{14}
\]
At simplex faces one can use the one-sided derivatives just established, or differentiate on relative interiors of segments (coordinates identically zero contribute no derivative). In particular the integrals on \(|t|\ge Br\) of the product and its second tangent derivative are bounded respectively by
\[
                  C e^{-4r^2},\qquad
                           C e^{-4r^2}\|\xi\|_2^2,               \tag{15}
\]
by integrating (10),(13). All constants now may depend on \(s_0,B\), which are absolute fixed numbers.

## 4. Exact first-order Fourier expansion and uniform Hessian control on the cap

For a scalar \(0\le s\le s_0\) put
\[
 \begin{split}
           h(s,t)&=\chi_r(\sqrt{s}t)-e^{-s t^2/2},\\
           d(s,t)&=e^{s t^2/2}h(s,t).
 \end{split}
\]
The exact tail subtraction formula is
\[
      h(s,t)=p^{-1}\left(qe^{-s t^2/2}
              -\int_{|x|>r}\varphi(x)\cos(\sqrt{s}tx)\,dx\right). \tag{16}
\]
It gives \(h(0,t)=0\), \(|h|\le Cq\), and by the differentiations used for (11) and (7),
\[
        |\partial_s h|\le C q r^2t^2,\qquad
                    |\partial_s^2 h|\le C q r^4t^4,\qquad
        |h|\le C q r^2 s t^2 .                                   \tag{17}
\]
The last bound integrates the first derivative from zero. These formulas are uniform on the whole cap.

Let \(d_i=d(s_i,t)\). Then by (17) and differentiation of \(e^{s t^2/2}\), for \(r\ge1\),
\[
 \begin{split}
   \sum_i |d_i|
        &\le C q r^2 t^2 e^{s_0t^2/2},\\
   |d_i'|+|d_i''|
        &\le C q r^4(1+t^4)e^{s_0t^2/2}.
 \end{split}                                                        \tag{18}
\]
For example the term \(t^4 h\) in the second derivative uses the bound \(|h|\le Cq\), avoiding any extra power of \(t\). Enlarge the constant and write the common upper bound for the first line and the second line as
\[
                    D_r(t)=C q r^4(1+t^4)e^{s_0t^2/2}.
\]
Throughout \(|t|\le Br\), this is uniformly \(o(1)\) as \(r\to\infty\) by \(s_0B^2\le1/4\) and \(q\le C r^{-1}e^{-r^2/2}\). Choose \(r\) large enough that \(D_r(t)\le1\) on this interval. All products formed from any subset of \(1+d_i\) then have absolute value at most \(e\), and their differences from one have absolute value at most \(e\sum_i |d_i|\), by expanding the product or telescoping. The exact expansion of the characteristic product is
\[
   \prod_i \chi_r(\sqrt{s_i}t)
        =e^{-t^2/2}\left(1+\sum_i d_i+\mathcal R(s,t)\right),
 \qquad
          \mathcal R=\prod_i(1+d_i)-1-\sum_i d_i .
\]
On the cutoff interval,
\[
      |\mathcal R|\le C D_r(t)^2,\qquad
                     |D_\xi^2\mathcal R|
                         \le C D_r(t)^2\|\xi\|_2^2
                 \quad\left(\sum_i\xi_i=0\right).                \tag{19}
\]
For the first bound use the familiar estimate by the sum of terms of degree at least two in \(\prod(1+d_i)\), at most \(e(\sum|d_i|)^2\). For completeness the second bound has the important tangent cancellation as follows. Its diagonal derivative terms are
\[
           \sum_i\xi_i^2d_i''
                           \left(\prod_{j\ne i}(1+d_j)-1\right),
\]
with bound \(C D_r(t)^2\|\xi\|_2^2\) by (18). In its off-diagonal terms write
\[
               d_i'=\alpha(1+d_i)+\eta_i,\qquad
               \alpha=d'_0,\qquad
               |\eta_i|\le 2D_r(t)s_i .
\]
The last estimate follows by differentiating \(d'(s)-\alpha(1+d(s))\) on \([0,s_0]\): it vanishes at zero and its derivative has absolute value at most \(D_r(t)+|\alpha|D_r(t)\le2D_r(t)\). As in (12), the common \(\alpha^2\) contribution equals \(-\alpha^2\|\xi\|_2^2\prod(1+d_i)\), the mixed terms equal \(-2\alpha\sum_i\xi_i^2\eta_i\prod_{j\ne i}(1+d_j)\), and the remaining terms have bound \(e(\sum_i|\xi_i||\eta_i|)^2\le C D_r(t)^2\|\xi\|_2^2\). These give (19). The derivative control uses \(s_i\)-weighted differences and the tangent condition, not a bound by \(\sum_i|\xi_i|\), which would grow with dimension.

Integrating the errors on the cutoff interval, and enlarging the integral to the entire real line in the absolute bound, gives
\[
 \int_{|t|\le Br} e^{-t^2/2} D_r(t)^2\,dt
        \le C q^2 r^8
            \int_{\mathbb R}(1+t^4)^2 e^{-(1/2-s_0)t^2}\,dt
        \le C q^2 r^8 .                                          \tag{20}
\]
Thus these local errors, in both value and tangent Hessian, are dimension-free. To complete the expansion, the tail of the original product was bounded in (15). The tails of its first-order terms also are uniformly negligible: since \(e^{-t^2/2}d_i=e^{-(1-s_i)t^2/2}h(s_i,t)\), (17) gives
\[
 \begin{split}
 \sum_i |e^{-t^2/2}d_i|
       &\le C q r^2t^2 e^{-(1-s_0)t^2/2},\\
 \left|\sum_i \xi_i^2 \partial_{s_i}^2
              [e^{-t^2/2}d_i]\right|
       &\le C q r^4(1+t^4)e^{-(1-s_0)t^2/2}\|\xi\|_2^2.
 \end{split}
\]
Use \(|h|\le Cq\) for the derivative terms. Along tangent segments \(\sum s_i=1\), the leading full Gaussian factor \(e^{-t^2/2}\) is constant in \(s\), so these are precisely its needed derivative bounds for the linear-in-\(d_i\) part. Since \(B\) can be chosen arbitrarily large at the start, the integrals over \(|t|\ge Br\), including the constant Gaussian term for the value, are at most \(C e^{-2r^2}\) times \(1\) or \(\|\xi\|_2^2\) respectively. For instance use \(e^{-(1-s_0)t^2/2}\le e^{-(1-s_0)B^2r^2/4}e^{-(1-s_0)t^2/4}\), and absorb the fixed powers of \(r\) into the exponential margin. Together with (15),(20) this proves the exact leading expansion
\[
       \sqrt{2\pi}\,F_r(s)
            =1+\frac1p\sum_i(q-q_{s_i})+\mathcal E_r(s),
       \qquad
       |\mathcal E_r(s)|\le C(q^2r^8+e^{-2r^2}),                  \tag{21}
\]
on \(\Omega\), and
\[
           |D_\xi^2\mathcal E_r(s)|
                \le C(q^2r^8+e^{-2r^2})\|\xi\|_2^2
                       \quad\left(\sum_i\xi_i=0\right).           \tag{22}
\]
To identify the exact coefficient in (21), the Fourier integral of \(e^{-(1-s)t^2/2}h(s,t)\), divided by \(2\pi\), is the difference of the densities at zero of \(\sqrt{s}T+\sqrt{1-s}G\) and a standard normal, where \(G\) is an independent ordinary standard normal. Conditioning the corresponding pair of ordinary Gaussian variables on their weighted sum being zero gives variance \(1-s\) for the coordinate that is truncated. The density of the sum after truncating only that variable, at zero, therefore is \((1-q_s)/(p\sqrt{2\pi})\). This is also immediate by multiplying the two Gaussian densities and integrating the truncated variable. Its difference from \(1/\sqrt{2\pi}\), multiplied by \(\sqrt{2\pi}\), is \((q-q_s)/p\), as in (21). This identification is valid also at \(s=0\), where the difference is zero. On the present cap \(s_0<1\), all these one-variable densities have ordinary smooth Fourier inversion.

By (5), on \(0\le s\le s_0\) and for \(r\ge\sqrt6\), there is an absolute \(c>0\) such that
\[
                   q_s''\ge c r^3 e^{-r^2/[2(1-s_0)]}.          \tag{23}
\]
Since \(s_0<1/8\) the exponent coefficient \(1/[2(1-s_0)]<1\). The error bound (22) is \(O(r^8 e^{-r^2})\) by the Mills upper bound; hence for all \(r\ge R_1\), with one absolute sufficiently large \(R_1\), that error is at most half of (23). Differentiating (21) along simplex tangents gives strict uniform concavity:
\[
        D_\xi^2(\sqrt{2\pi}F_r(s))
            \le -c_* r^3 e^{-r^2/[2(1-s_0)]}\|\xi\|_2^2
              \quad(s\in\Omega,\ \sum_i\xi_i=0,\ r\ge R_1).
                                                                    \tag{24}
\]
The positive constant \(c_*\) is absolute. This is a genuine finite-dimensionality-free Hessian estimate on the full cap, including segments touching zero coordinates as discussed after (14).

The density \(F_r\) is permutation invariant. If \(\Omega\) is nonempty, then \(\bar s=(1/n,\ldots,1/n)\) lies in it. Averaging the permutations of any \(s\in\Omega\) gives \(\bar s\). Strong concavity (24) on this convex symmetric cap therefore implies
\[
     \sqrt{2\pi}[F_r(\bar s)-F_r(s)]
         \ge \tfrac{c_*}{2} r^3e^{-r^2/[2(1-s_0)]}
                             \|s-\bar s\|_2^2,\qquad s\in\Omega. \tag{25}
\]
This follows by applying Jensen to \(F_r\) after adding a fixed multiple of \(\|s\|_2^2\), or integrating the second derivative on the segments. Thus the maximizer within the cap is exactly the uniform vector. No large-\(n\) approximation is used in (24),(25).

## 5. Global exclusion by conditioning on the largest coordinate

It remains to exclude the complement of the cap with a dimension-free bound. This is where a different argument is needed; it is not valid to extrapolate the Fourier Hessian estimates beyond \(s_i\le s_0\). Suppose \(b=\max_i s_i\ge s_0\), and choose \(j\) with \(s_j=b\). Define
\[
       Y=\sum_{i\ne j}\sqrt{s_i}T_i,\qquad
            g_b(x)=\frac1{\sqrt{2\pi b}}e^{-x^2/(2b)} .
\]
The density of \(\sqrt b T_j\) is \(p^{-1}g_b(x){\bf1}_{|x|\le r\sqrt b}\). Hence the exact zero-density convolution gives the upper bound
\[
                  F_r(s)
                      =p^{-1}\mathbb E[g_b(Y)
                                  {\bf1}_{|Y|\le r\sqrt b}]
                      \le p^{-1}\mathbb E g_b(Y).                \tag{26}
\]
If all the other weights are zero then \(Y=0\) almost surely and the same formula is immediate; otherwise \(Y\) has a continuous distribution, so the cutoff endpoints cause no ambiguity. Dropping the largest-coordinate truncation is permitted for this *upper* bound. The largest-coordinate Gaussian test is smooth and its second and fourth derivatives have supremum norms bounded by constants depending only on the fixed \(s_0\), since \(b\in[s_0,1]\).

For each \(i\ne j\), let \(\mu_i\) and \(\nu_i\) be the respective laws of \(\sqrt{s_i}T_i\) and \(\sqrt{s_i}G_i\) with standard Gaussian \(G_i\), and let \(\Delta_i=\mu_i-\nu_i\) be their signed difference. These signed measures have mass zero and first moment zero by symmetry; if \(s_i=0\) they are identically zero. Formula (7) and the densities of the unscaled truncated and ordinary variable give
\[
                 \int x^2\,d|\Delta_i|(x)
                    \le s_i\left(\frac q p\int_{|x|\le r}
                           x^2\varphi(x)\,dx
                         +\int_{|x|>r}x^2\varphi(x)\,dx\right)
                    \le C s_i q r^2. 
\]
The absolute second moment, not the total variation alone, is the relevant quantity here. If \(\Delta\) is any finite signed measure of mass and first moment zero with finite absolute second moment, Taylor's theorem gives uniformly in the base point
\[
 \left|\int f(x+y)\,d\Delta(y)\right|
     \le \tfrac12\|f''\|_\infty\int y^2\,d|\Delta|(y).
\]
For two such measures \(\Delta,\Delta'\) and \(C^4\) test \(f\), apply this estimate twice, once to the function \(f''\) for the second convolution, or differentiate under the finite integrals, to get the bound
\[
  \left|\iint f(x+y+z)\,d\Delta(y)d\Delta'(z)\right|
      \le \tfrac14\|f^{(4)}\|_\infty
                      \int y^2\,d|\Delta|(y)
                      \int z^2\,d|\Delta'|(z).
\]
Convolution with any probability distribution preserves these uniform supremum derivative bounds. These facts give an exact first-order replacement expansion of \(\mathbb E g_b(Y)\) with a remainder bounded by \(C q^2r^4\), uniformly in the number of summands. More explicitly, telescope the product of all \(\mu_i\) against all \(\nu_i\) by replacing one factor at a time. Subtract the sum of first-order terms in which exactly that factor differs and all others are \(\nu\). For each first-order difference, telescope the other already changed factors once again. Every resulting error term then consists of precisely two signed factors \(\Delta_i,\Delta_l\), \(i\ne l\), convolved with probability factors. The two-measure Taylor bound above gives \(C s_i s_l q^2r^4\) for each error term in the fixed smooth test, and \(\sum_{i<l}s_i s_l\le1/2\). This proves the asserted uniform bound without using the exponentially many terms of a full product expansion.

The ordinary Gaussian convolution baseline is \(1/\sqrt{2\pi}\) since the total variance of \(Y_G+\sqrt b G_j\) is one. The first-order replacement of coordinate \(i\ne j\) gives exactly \((q-q_{s_i})/(p\sqrt{2\pi})\), by the same single-truncation density identity used in (21). Consequently (26) and (6) yield the dimension-free upper estimate
\[
            \sqrt{2\pi}F_r(s)
             \le \frac1p+\frac1{p^2}\sum_{i\ne j}(q-q_{s_i})
                         +Cq^2r^4
             \le \frac1p+\frac{(1-b)A_r}{p^2}+Cq^2r^4.           
\]
We absorbed \(p^{-1}\le2\) in the remainder constant. This bound holds on the entire complement, no restriction on the other squared coordinates or their count.

Now choose one absolute constant \(C_0\) so large that if \(n\ge C_0 r^2/s_0\), then \(\bar s\in\Omega\) and
\[
                \sum_{i=1}^n(q-q_{1/n})
                       \ge (1-s_0/4)A_r .
\]
Indeed (5) also gives the elementary upper bound \(q_s''\le C A_r r^2\) on \([0,s_0]\): the bounded powers of \(1-s\) and the bound \(\varphi(r/\sqrt{1-s})\le\varphi(r)\) suffice. Taylor about zero gives \(n(q-q_{1/n})\ge A_r-C A_r r^2/n\); choose \(C_0\) accordingly. Thus (21) at the diagonal gives
\[
           \sqrt{2\pi}F_r(\bar s)
                      \ge 1+\frac{(1-s_0/4)A_r}{p}
                                     -C(q^2r^8+e^{-2r^2}).
\]
Subtract the preceding largest-coordinate upper estimate. Since \(b\ge s_0\), the gap is at least
\[
                -q/p +\frac{A_r}{p^2}
                          [\,3s_0/4-q(1-s_0/4)\,]
                             -C(q^2r^8+e^{-2r^2}).
\]
For sufficiently large absolute \(r\), the bracket is at least \(s_0/2\); the first term is \(o(A_r)\), since \(q\le 2A_r/r^2\); and the error is \(o(A_r)\), since \(A_r=r\varphi(r)\) and \(q^2r^8=O(r^6e^{-r^2})\). Thus by increasing the absolute radius once more,
\[
              \sqrt{2\pi}[F_r(\bar s)-F_r(s)]
                    \ge c_3 A_r>0
         \quad\left(n\ge C_0r^2/s_0,\ \max_i s_i\ge s_0\right)
\]
for an absolute \(c_3>0\). All constants are fixed independently of dimension, including \(s_0,B,C_0\). This excludes every parameter outside the cap in this range of dimensions.

Combined with (25) and (3), this already yields a global normalized gap when \(n\ge C_0 r^2/s_0\):
\[
        G_{n,r}(\bar u)-G_{n,r}(u)
          \ge c_4 p^n r^3 e^{-r^2/[2(1-s_0)]}
                 \big\| (u_1^2,\ldots,u_n^2)-\bar s\big\|_2^2.  \tag{27}
\]
For \(s\in\Omega\) this is (25),(3); outside, \(\|s-\bar s\|_2^2\le1\) and the just-proved gap \(p^n c_3 A_r\) is at least the right side for large enough \(r\), after decreasing \(c_4\), because
\[
        A_r/(r^3 e^{-r^2/[2(1-s_0)]})
          =(2\pi)^{-1/2}r^{-2}
                      \exp(r^2s_0/[2(1-s_0)])\longrightarrow\infty.
\]
No relative-error upper claim in the exponentially small total Gaussian probability regime is needed; (27) is directly a normalized density gap multiplied by the exact common factor \(p^n\).

## 6. Complete all dimensions using the established logarithmic radius

For \(n\ge C_0r^2/s_0\), Sections 4–5 prove the theorem. For \(3\le n<C_0r^2/s_0\), use the already established all-dimension logarithmic-radius result [P, Theorem 1], which says that a fixed absolute \(C_{\log}\) suffices in the hypothesis \(r\ge C_{\log}\sqrt{\log(n+1)}\) for exact uniqueness of the signed diagonal. In this remaining range,
\[
             C_{\log}\sqrt{\log(n+1)}
                  \le C_{\log}\sqrt{\log(C_0r^2/s_0+1)}
                  \le r
\]
for all sufficiently large absolute \(r\), since the left side grows only as \(\sqrt{\log r}\). This last bound introduces another fixed absolute lower radius, not one depending on \(n\). Taking \(R\) to be the maximum of it and the finitely many absolute thresholds in Sections 2–5 proves (1)–(2) in every dimension \(n\ge3\). \(\square\)

The new use of the previous logarithmic theorem is only for dimensions at most quadratic in the radius. In particular no circular step uses a dimension-free conclusion in its proof. The difficult regime is \(n\) arbitrarily larger than \(r^2\), where the original unnormalized union-tail Hessian has large combinatorial factors and is handled here by the normalized product (21),(22) and large-coordinate conditioning (26). The proof establishes existence of a finite absolute radius; we have not optimized any of its constants and make no assertion about a best threshold or the intervening phase diagram.

## 7. Historical and current source scope

[Z] Artem Zvavitch, *Gaussian measure of sections of dilates and translations of convex bodies*, Advances in Applied Mathematics 41 (2008), 247–254, actual author's PDF https://www.math.kent.edu/~zvavitch/zvavitch_sections_translations_dilates.pdf#page=6 , §3, together with the 2007 AIM problem list Problem 15 and 2013 AIM problem-list §1.5, actual https://aimath.org/pastworkshops/sectionsconvexproblems.pdf#page=2 . The previous asymptotic inradius comparison and known small-dilation results of König–Koldobsky are credited in [P], and not claimed new here.

[E] Lluis Eriksson, *Sharp Dimension-Free Upper Bounds and Phase-Transition Geometry for Gaussian Hyperplane Sections of the Cube*, December 14, 2026 working deposit, AIRR ARR-2026-3TSPHGNZ1V8Y7T9E, actual v1 PDF https://airr.science/papers/ARR-2026-3TSPHGNZ1V8Y7T9E/ARR-2026-3TSPHGNZ1V8Y7T9E-v1.pdf , Theorem 1.5(iii), §7.3 pp. 18–21. Its exact fixed-dimension eventual main-diagonal optimizer and the leading-union-tail/Hessian proof motif are expressly prior. Its large-radius uniqueness threshold is dimension dependent; its local sufficient radius includes \(\sqrt{5n}\). No first eventual-diagonal assertion is made by [P] or this companion.

[P] *A uniform logarithmic radius for exact maximal Gaussian cube sections: quantitative strengthening of Eriksson's eventual-diagonal theorem*, January 2, 2027, actual immutable main `8ae1b507f9f507953bb15a655dd5608c332d5214`, proof blob `2e142bbb9927ddb030cc879260d9f14e187bf7af`, PDF blob `108d0a5974b3094df50a3204d493e21dd6937424`, path `Geometry/ZvavitchAIM2007-KoenigKoldobsky-GaussianCubeCentralSections-ExactLargeDilationMaximizer-UniformLogRadius-20270102/proof.md`. Theorem 1 there proves sufficiency of \(C_{\log}\sqrt{\log(n+1)}\) in all dimensions and is expressly imported for the small-dimension-relative-to-radius case in Section 6. The present improvement is the absolute finite radius, with a different normalized conditional-product treatment of arbitrarily high dimensions. The direct conditional-density identity, Gaussian tail and moment estimates, elementary Fourier inversion, tangent product cancellation, and Taylor bounds for signed measures are given in full at the points of use. No numerical certificate or conjectural regularity claim is used.

The geometry, combinatorics, discovery, prior and Director lanes independently reconstructed the exact proof and found no mathematical gap. The Director checked the conditional truncated-normal representation, uniform characteristic function bounds, removal of at most two factors with mass controlled by the fixed cap, tangent Hessian cancellations (12) and (19), exact single-coordinate Fourier coefficient, error-versus-leading curvature exponents, largest-coordinate conditioning and twice telescoped signed-measure replacements with zero mass/mean, global high-dimensional localization, and the use of the earlier logarithmic threshold only in \(n=O(r^2)\). Fresh exact current direct and native dual rankings at 18:13 UTC (AIRR 5,412, WRS 14,045) found no dimension-independent absolute large-radius optimizer theorem; the actual Eriksson fixed-dimension result and the exact own logarithmic threshold are fully credited. Exact own canonical main `bbb74b178def7f6a93fd6088a0c5922c34f3b27d`, complete untruncated Geometry 7,902, Convex-Geometry 191, Analysis 4,284, Functional-Analysis 351, Harmonic-Analysis 35, Mathematical-Physics 3,771, Statistics 119: broad Gaussian cube/normal truncation/optimizer aliases returned only the earlier published logarithmic-radius parent and unrelated Gaussian probe or heat-kernel files. Probability recursive transport was unavailable on this newer pin; exact comparison of its complete first-level tree with the previously screened `8962f7149d4efea8de6a69879d49df18b7d01e71` (Probability 14,438 recursive entries) showed only four changed/new subtrees, three Eulerian-circuit papers and a range-domination paper, unrelated to cube sections. Thus the new absolute dimension-free threshold is distinct on the checked scope. These are internal independent mathematical audits, not external referee acceptance. The theorem does not claim the logarithmic threshold as a first result, nor a first qualitative fixed-dimension optimizer, nor an optimal universal radius.
