# Two linear programs for signed local moment prediction

26 December 2026. This solves the line prediction problem for variable r. The second program returns a **single signed grid measure**, independent of the eventual smooth test, with simultaneous prediction guarantees. It need not itself be sparse. Neither program requires the noise level, any amplitude bound, real-root constraints, or a separation bound. The proof uses complex polynomial division, but neither complex root extraction nor evaluation of functions away from the grid is needed in the algorithm. I make no literature priority claim.

## Statement

Let \(t_1<\cdots<t_N\) lie in \([-1,1]\), and let v be an unknown real signed vector supported on at most r grid sites, \(r\ge1\). Let
\[
     y_j=\sum_i v_i t_i^j+e_j,\qquad
     \max_{0\le j<2r}|e_j|\le\delta .
\]
There is an algorithm with two linear programs of size polynomial in \(N,r\), producing a vector w such that simultaneously
\[
  \left|\sum_i(w_i-v_i)g(t_i)\right|
    \le C_r\delta\max_{0\le j\le2r-1}\|g^{(j)}\|_{\infty,[-1,1]}
        \quad\text{for every }g\in C^{2r-1}([-1,1]).
\]
This includes analytic tests and works for real and complex g. For rational sites and data the bit complexity is polynomial in the input bit length and \(N,r\). The constant is uniform in the sites and amplitudes. At zero noise w equals v exactly. A known total variation bound or known signs on the true weights can be imposed as additional convex constraints on w.

## First program

With \(\|p\|_{\rm coeff}\) the sum of the absolute monomial coefficients, solve
\[
  \min\ \max_{0\le j<r}\left|\sum_{\ell=0}^r q_\ell y_{\ell+j}\right|
     \quad\text{subject to}\quad
  q(t)=\sum_{\ell=0}^r q_\ell t^\ell,\quad q_r=1,\quad
                      \|q\|_{\rm coeff}\le 2^r.
\]
The product of the true linear factors \(t-t_i\) on the support of v, padded by powers of t to degree r, is feasible with objective at most \(2^r\delta\). Thus every optimizer satisfies
\[
       \left|\sum_i v_i q(t_i)t_i^j\right|\le 2^{r+1}\delta
                    \qquad(0\le j<r). \tag{1}
\]
The roots of the computed q may be complex, repeated, or far from the support.

## A discrete smoothness matrix

For a grid vector h let D contain all consecutive divided differences of orders \(0,\ldots,\min(r-1,N-1)\). Its rows act by
\[
    (Dh)_{i,j}=[t_i,\ldots,t_{i+j}]h,\qquad 1\le i\le N-j.
\]
The order-zero rows are the identity. There are at most rN rows. Every divided difference on **any** subset of at most r grid points is a convex combination of rows of D of the same order. To verify this insert a missing grid node t between the extreme nodes \(x_0,x_j\) of a nonconsecutive list. Let \(z_0,\ldots,z_{j+1}\) be the sorted augmented list. Then
\[
    [x_0,\ldots,x_j]h=
     \frac{t-x_0}{x_j-x_0}[z_0,\ldots,z_j]h+
     \frac{x_j-t}{x_j-x_0}[z_1,\ldots,z_{j+1}]h .
\]
This follows from the divided-difference recursion or the explicit barycentric formula. Both lists on the right have strictly smaller grid span. Induction terminates at consecutive lists, and the algorithm never needs to perform these expansions.

## Second program

Put \(A_r=2^{r+1}(2^r-1)\), \(Q=\operatorname{diag}(q(t_i))\). With w real and u a real row-indexed vector, solve
\[
  \begin{split}
       &\min \tau\\
       &Qw=D^{\mathsf T}u,\qquad \|u\|_1\le A_r\tau,\qquad \tau\ge0,\\
       &\left|\sum_i w_i t_i^j-y_j\right|\le\tau
                                      \quad (0\le j<r).
  \end{split} \tag{2}
\]
Use any optimizing w as the prediction measure.

To see why v is feasible with \(\tau=\delta\), interpolate arbitrary h on the unknown support \(a_0<\cdots<a_{d-1}\), \(d\le r\), by Newton's polynomial
\[
  H(t)=\sum_{j=0}^{d-1}[a_0,\ldots,a_j]h
                              \prod_{\ell<j}(t-a_\ell).
\]
For empty support take \(H=0\). Integration against \(Qv\) gives the exact identity
\[
  \langle Qv,h\rangle=\sum_{j=0}^{d-1}
            [a_0,\ldots,a_j]h
            \sum_i v_i q(t_i)\prod_{\ell<j}(t_i-a_\ell).
\]
The absolute value of the inner sum is at most \(2^j 2^{r+1}\delta\) by (1). Expressing each divided difference as a convex combination of rows of D exhibits a single u with \(Qv=D^{\mathsf T}u\) and \(\|u\|_1\le A_r\delta\). This reasoning certifies feasibility and uses the actual support only in the proof. In particular the optimum in (2) is at most \(\delta\), and for the output w,
\[
   \max_{0\le j<r}\left|\sum_i(w_i-v_i)t_i^j\right|\le2\delta,
   \qquad
   |\langle Q(w-v),h\rangle|
          \le2A_r\delta\|Dh\|_\infty. \tag{3}
\]
This bound also holds for complex h by the real coefficient representation.

## Uniform division on the real interval

**Lemma.** For every monic q of degree r with \(\|q\|_{\rm coeff}\le2^r\) and every \(g\in C^{2r-1}([-1,1])\), there are a polynomial p of degree at most \(r-1\) and \(h\in C^{r-1}([-1,1])\) with
\[
       g=p+qh,\qquad
       \|p\|_{\rm coeff}+\|h\|_{C^{r-1}}\le C_r\|g\|_{C^{2r-1}}. \tag{4}
\]

For a single factor \(t-z\) and \(F\in C^n\), \(n\ge1\), write \(a=\operatorname{proj}_{[-1,1]}(\operatorname{Re}z)\) and let T be the Taylor polynomial of order \(n-1\) of F at a. Put \(c=T(z)\) and
\[
  H(t)=\frac{T(t)-T(z)}{t-z}+\frac{F(t)-T(t)}{t-z}.
\]
The first quotient is a polynomial with \(C^{n-1}\) norm bounded by \(C_{n,R}\|F\|_{C^n}\) for \(|z|\le R\), by the difference of powers formula. The same bound holds for c. For the second quotient, \(|t-z|\ge |t-a|\) on the interval. For \(0\le j<n\),
\[
        |(F-T)^{(j)}(t)|\le
              \|F^{(n)}\|_\infty |t-a|^{n-j}/(n-j)! .
\]
Leibniz's rule bounds the derivative of order \(l<n\) of this quotient by \(C_n \|F\|_{C^n}|t-a|^{n-1-l}\) away from a. If z does not belong to the real interval, continuity gives the same bounds at a. For \(z=a\) the whole H is the removable quotient \(\int_0^1 F'(a+s(t-a))\,ds\), also at an endpoint. This proves \(F=c+(t-z)H\) with one derivative lost and no dependence on distance to the real interval.

Now factor q over the complex numbers. All roots obey \(|z|\le1+2^r\) by the monic coefficient bound. Apply the one-factor identity r times, starting with \(n=2r-1\) and decreasing by one each time. The remainder after r divisions is a \(C^{r-1}\) function h. The polynomial p is the sum of the successive constants multiplied by the preceding products of linear factors, each of coefficient norm bounded by \((2+2^r)^r\). This proves (4), including multiple roots. For real g and q take real parts if desired.

## Concluding the error and algorithmic claims

For h as in (4), every divided difference of order j is bounded by \(\|h^{(j)}\|_\infty/j!\) by the simplex integral formula, including complex h. Apply (3) to p and h to get
\[
  |\langle w-v,g\rangle|
      \le 2\delta\|p\|_{\rm coeff}
            +2A_r\delta\|h\|_{C^{r-1}}\le C_r'\delta\|g\|_{C^{2r-1}}.
\]
At exact data all polynomial tests agree, hence \(w=v\) by interpolation on the full grid. Equivalently, \(Qw=Qv=0\) then places both vectors on the at most r grid roots of q, with weights forced by their first r moments.

Both linear programs have polynomially many rows and variables after standard linearization of absolute values. Rational rows of D use products of at most \(r-1\) differences in their denominators, of polynomial bit length even if the grid gaps are very small. Coefficients \(2^r,A_r\) have \(O(r)\) bits. Standard rational linear programming returns an optimizer of polynomial bit length, so evaluating q on the grid for (2) and solving (2) are also polynomial. For arbitrary real data the claim is a reduction to polynomial-size real linear programs. It is not a claim of strongly polynomial exact LP over arbitrary reals. The prediction is a single dot product against w. If function values are rounded, the extra error is at most \(\|w\|_1\) times the maximum rounding error, with a polynomial bit-length bound on the required extra precision in the rational LP model. Unknown signed amplitudes can make this precision necessary.

## Strengthening 1. A single exponential in r for the stated smooth norm

The same two LPs actually give a bound by \(C^r\delta\|g\|_{C^{2r-1}}\) with C absolute. It suffices to bound \(\|p\|_{\rm coeff}+\max_{j<r}\|h^{(j)}\|_\infty/j!\) in (4), since only the divided differences of h enter (3).

Process all roots z of q at distance at most two from the interval first. For a single such factor use \(c=T_a^{n-1}F(z)\) as in the lemma, where \(T_x^l\) denotes the degree-l Taylor polynomial centered at x. Then \(|c|\le e^2\|F\|_{C^n}\) and
\[
    H^{(l)}(t)=\frac{(-1)^l l!}{(t-z)^{l+1}}
                 \{T_t^l F(z)-c\}\qquad(0\le l<n).
\]
Split the braces at \(T_a^lF(z)\). The difference \(T_t^lF(z)-T_a^lF(z)\) is
\[
       \int_a^t F^{(l+1)}(u)(z-u)^l/l!\,du .
\]
Throughout this segment \(|z-u|\le|z-t|\), and \(|t-a|\le|t-z|\), so the contribution to \(H^{(l)}\) costs at most \(\|F\|_{C^n}\). The remaining Taylor tail costs at most
\[
   \|F\|_{C^n}\sum_{i=l+1}^{n-1}\frac{l!}{i!}2^{i-l-1}
          \le e^2\|F\|_{C^n}.
\]
The bounds extend to removable points. Thus each close-root division costs at most \(1+e^2\) in the unscaled derivative norm with the differentiability order lowered by one. Those linear factors have coefficient norm at most four since \(|z|\le3\), giving \(\|p\|_{\rm coeff}\le C^r\|g\|_{C^{2r-1}}\).

If roots remain, the residual F after these divisions has at least \(r-1\) derivatives. Divide directly by each far factor with zero polynomial term. In the norm \(\max_{j<r}\|F^{(j)}\|_\infty/j!\), direct division costs at most one since Leibniz bounds the j-th normalized derivative by
\[
   \sum_{i=0}^j
      \frac{\|F^{(i)}\|_\infty}{i!}2^{-(j-i+1)}.
\]
This proves the single-exponential claim without any root bound for q.

## Strengthening 2. Analytic tests at the physical super-resolution scale

Suppose \(R\ge1\), g is holomorphic on a neighborhood of the closed \(2/R\)-tube around \(I=[-1,1]\), and its supremum there is at most B. The same w satisfies
\[
      |\langle w-v,g\rangle|\le C^r\delta B R^{2r-1}.
\]
Thus for a degree H trigonometric test in a chart of physical radius \(O(r/f)\), where \(R=H/f\), the tube sup is at most the real-axis sup times \(\exp(O(r))\) by the complex Bernstein bound, so the entire loss is \(C^r R^{2r-1}\). No extra \(r^{2r}\) appears.

For \(r\ge2\), choose \(u\in[1,2]\) such that on the boundary \(\Gamma\) of the tube of radius \(u/R\),
\[
          |q(z)|\ge(c/R)^r .
\]
Indeed for each root \(z_j\), \(|z-z_j|\ge |u-R\operatorname{dist}(z_j,I)|/R\), by the 1-Lipschitz property of distance to I. The integral of \(\log|u-a|\) over \([1,2]\) is bounded below by \(-1-\log 2\) uniformly in real a. Sum over the r roots and choose u by averaging.

Cauchy's formula gives \(g=p+qh\) with
\[
  p(t)=\frac1{2\pi i}\int_\Gamma
      g(z)\frac{q(z)-q(t)}{(z-t)q(z)}\,dz,\qquad
  h(t)=\frac1{2\pi i}\int_\Gamma
      \frac{g(z)}{(z-t)q(z)}\,dz.
\]
The first integrand is polynomial in t of degree at most \(r-1\). Since \(|z|\le3\), \(\|q\|_{\rm coeff}\le2^r\) and the contour length is bounded, \(\|p\|_{\rm coeff}\le C^r B R^r\). The bound for h uses
\[
    \int_\Gamma |z-t|^{-j-1}|dz|\le C R^j\quad(j\ge1).
\]
For the two line segments extend the integral to the whole real line and scale by the tube radius. The two caps have total length \(2\pi u/R\) and distance at least \(u/R\). For \(j=0\) the crude bound \(C R\) suffices. Therefore \(\max_{j<r}\|h^{(j)}\|_\infty/j!\le C^r B R^{2r-1}\) for \(r\ge2\). For \(r=1\) the smooth bound and Cauchy's first derivative estimate suffice. This proves the stated prediction rate from (3).

## Possible use as an iterative local decoder

Here is an immediate application for the one-dimensional **large absolute density constant** regime. This paragraph describes the analytic error recursion, separate from the local rational LP complexity proof above. Use the partition of several.tex on the rescaled circle of length \(\ell=f/(2br)\), \(b\) a sufficiently large fixed absolute constant and every arc of length \(40br/f\) containing at most r sites. Map each chart to \([-1,1]\) by \(t=(y-z_i)/2\), and denote the true localized measure by \(v_i=\chi_i\mu\) in that chart. Assume low data s with discrepancy at most \(\delta>0\). Let \(g_{ij}(y)=\chi_i(y)((y-z_i)/2)^j\) for \(0\le j<2r\). A global estimator at iteration n is the sum of the signed local LP outputs \(w_i^{(n)}\) returned to the original circle. Start with all outputs zero. Use a fixed smooth low cutoff S at rescaled frequency br as in several.tex. Update the local moment data for the next LP calls by
\[
       y_{ij}^{(n+1)}
          = \langle s,Sg_{ij}\rangle
                + \left\langle\sum_l w_l^{(n)},(I-S)g_{ij}\right\rangle .
\]
Here the first term uses the normalized data pairing for ideal low observation. For triangular data apply the bounded low-subband inverse to the first test only. Let \(E_n\) be the sum over charts of their maximum input moment errors. In particular \(E_0=\sum_i\max_j|\mu(g_{ij})|\) and the zero output is a valid LP estimate from zero data.

To bound \(E_{n+1}\), combine the maximizing rows into a single signed sum \(G=\sum_i\pm g_{ij_i}\). Its supremum is at most one and its derivatives through \(p=4r+6\) are bounded by \((Cr)^p\) at order p, using the p-mollifier partition. The noise contributes at most \(C\delta\) by the bounded convolution norm of S and the triangular inverse if used. The remainder is tested against \((I-S)G\). Decompose this smoothly by telescoping successive cutoffs at frequencies \(2^l br,\ l\ge0\). The l-th increment has degree at most \(2^{l+1}br\ell\) in the original coordinates, and supremum at most
\[
               C^r(2^l b)^{-4r}.
\]
For example the Fourier-tail estimate in several.tex applies with \(b\mapsto2^lb\) in the cutoff while keeping the same torus and taking derivative order zero. Directly, in one dimension its integral estimate gives \(C^r r(2^l b/2)^{1-p}\), which suffices. In a chart this increment is analytic in t and has tube norm at radius \(2/(2^l b)\) at most its sup norm times \(\exp(Cr)\), by the complex Bernstein bound. Thus Strengthening 2 applied to each increment on each chart, followed by the geometric sum over l, gives
\[
          E_{n+1}\le C\delta+(C'/b^2)^r E_n .
\]
This argument does not require the iterated estimates to be sparse or positive. Choose b once so the contraction factor is at most \(1/2\). In bounding the starting value, the local estimates from zero data already imply this same tail bound with \(E_0\). Testing G itself against the truth and splitting at S gives \(E_0\le C(\|s\|_1+\delta)+E_0/2\). Thus \(O(1+\log(1+\|s\|_1/\delta))\) iterations suffice for \(E_n=O(\delta)\). The analytic estimate for the final smoothed sign tests gives \(C^r(H/f)^{2r-1}\delta\).

This wrapper does not establish the sharp density regime \(\kappa>1\) and its numerical implementation would need a finite-precision account of the cutoff pairings. Rounding each chart's new moments to absolute precision \(O(\delta/\#\mathrm{charts})\) before the next LP would absorb that rounding into the same error recurrence. The local two-LP algorithm itself makes no extra density or precision assumptions beyond those in its statement.
