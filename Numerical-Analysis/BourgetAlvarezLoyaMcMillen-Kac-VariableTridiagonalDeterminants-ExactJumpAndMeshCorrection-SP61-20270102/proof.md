# Exact mesh-dependent determinant corrections for positive tridiagonal Kac–Murdock–Szegő matrices with variable off-diagonal coefficients

Blake Stone — January 2, 2027.

## Abstract

We give an explicit strong determinant formula for real symmetric, uniformly diagonally dominant tridiagonal matrices with piecewise \(C^2\) diagonal and midpoint-sampled off-diagonal coefficients. The correction consists of two endpoint terms and a closed scalar factor for each jump, with the latter depending on whether the mesh's single interface edge is sampled to the left or right of that jump. The formula includes simultaneous jumps in both coefficients, zero or sign-changing off-diagonals, and an arbitrary grid shift between the natural left and right conventions. The remainder is \(O((\log n)^2/n)\); in the smooth case it can in particular be sharpened to \(O(1/n)\). This solves the precise SP-61 editorial formulation of the tridiagonal KMS jump-correction problem, a positive symmetric specialization of Bourget–Alvarez Loya–McMillen (2016), Problem 6. Their exact earlier constant-off-diagonal jump theorem is recovered with its same arithmetic convention and credited. The proof uses a scalar contractive determinant-ratio recurrence and a closed interface transmission factor.

## 1. The explicit formula

Let \(b,c\) be real functions on \([0,1]\), right-continuous on \([0,1)\), with finitely many jumps and piecewise \(C^2\) up to the endpoints of their pieces. Derivatives on each smooth piece are bounded with one-sided limits when needed. One may insert any other finitely many breakpoints of piecewise smoothness in the jump list; their contributions below are zero when the values agree. Assume
\[
                b_*=\inf_{[0,1]}b>2 c_*,
                    \qquad c_*=\sup_{[0,1]}|c| .
 \tag{1}
\]
For fixed \(0\le\gamma\le1\), let \(x_i=(i+\gamma)/n\), \(0\le i<n\), and define the symmetric tridiagonal matrix
\[
 (J_{n,\gamma})_{ii}=b(x_i),\qquad
 (J_{n,\gamma})_{i,i+1}=(J_{n,\gamma})_{i+1,i}
          =-c((x_i+x_{i+1})/2).
 \tag{2}
\]
The case \(\gamma=1\), after reindexing by \(1\le j\le n\), is exactly NLA SP-61: \(b(j/n)\) on the diagonal and \(-c((j+1/2)/n)\) off the diagonal.

Write
\[
 \lambda(x)=\frac{b(x)+\sqrt{b(x)^2-4c(x)^2}}2,\qquad
 \beta(x)=\frac{c(x)^2}{\lambda(x)^2},\qquad
 f(x)=\log\lambda(x).
 \tag{3}
\]
These have positive \(\lambda\), \(0\le\beta<1\), and bounded smooth one-sided derivatives. Write \(0<a_1<\cdots<a_s<1\) for the union of breakpoints. At a breakpoint \(a\) use superscript \(+\) or \(-\) for the right or left value of a function. Define
\[
 \theta_{a,n}=\lceil na-\gamma\rceil-(na-\gamma)\in[0,1),\qquad
 D_{a,n}=
 \begin{cases} (c^-)^2,&0\le\theta_{a,n}<1/2,\\
               (c^+)^2,&1/2\le\theta_{a,n}<1 .
 \end{cases}                                                  \tag{4}
\]
In the second formula all one-sided values refer to \(a\). The weak inequality at \(1/2\) is required by right-continuity of the edge coefficient, just as \(\theta=0\) places the first sampled diagonal exactly at the jump on its right side.

Use the interior endpoint limits at 0 and 1. If \(\gamma=1\) and the value \(b(1)\) differs from \(b(1^-)\), put
\[
     E_{\mathrm{end}}=\log\left(
          \frac{\lambda(1^-)+b(1)-b(1^-)}{\lambda(1^-)}
                              \right);
 \tag{5}
\]
in all other cases put \(E_{\mathrm{end}}=0\). This accommodates even an isolated endpoint value discontinuity allowed by right-continuity only on \([0,1)\). The value of \(c(1)\) is never sampled in (2). The numerator in (5) is positive by (1), or by the lower bound on determinant ratios proved below.

**Theorem.** Under (1), for every fixed \(\gamma\in[0,1]\),
\[
\boxed{
\begin{aligned}
 \log\det J_{n,\gamma}-n\int_0^1\log\lambda(x)\,dx
  ={}&(\gamma-\tfrac12)\log\frac{\lambda(1^-)}{\lambda(0^+)}
       -\frac12\log[(1-\beta(0^+))(1-\beta(1^-))]\\
     &+\sum_{a}
       \left[
       (\tfrac12-\theta_{a,n})\log\frac{\lambda^+}{\lambda^-}
       +\log\left(1-\frac{D_{a,n}}{\lambda^-\lambda^+}\right)
       -\frac12\log[(1-\beta^-)(1-\beta^+)]
       \right]\\
     &+E_{\mathrm{end}}+O((\log n)^2/n).
\end{aligned}}                                                 \tag{6}
\]
The sum is over the fixed finite breakpoint list; the error constant may depend on the coefficients, their smoothness bounds, and their breakpoint locations, but does not depend on the phases \(\theta_{a,n}\). It vanishes in the limit. Every logarithm in (6) has a positive argument. In the globally \(C^2\) case with no endpoint discontinuity the error is \(O(1/n)\).

For one irrational breakpoint, (6) specifies the entire limit-point set: the mesh angle \(\theta_{a,n}\) is dense in \([0,1]\) by irrational rotation, so one takes the union of the closed value intervals of the two affine pieces in \(\theta\) in (6), with the common endpoint term added. In particular the determinant correction generally has no limit, even though the leading integral is unaffected by the grid shift. At rational breakpoints the phase sequence is periodic; if all breakpoints are rational the limiting correction is correspondingly a finite periodic list. The formula also handles arbitrary mixtures of rational and irrational locations without independent-phase assumptions.

## 2. A uniform contractive recurrence

The strict diagonal dominance (1) implies \(J_{n,\gamma}>0\), since its quadratic form is bounded below by \((b_*-2c_*)\|z\|^2\) using \(2|\overline z_i z_{i+1}|\le |z_i|^2+|z_{i+1}|^2\). All principal leading determinants are positive. For convenience set \(r_i\) equal to the ratio of the determinant of the leading \((i+1)\)-by-\((i+1)\) block to that of the leading \(i\)-by-\(i\) block (the determinant at size zero is one). Continuant expansion gives exactly
\[
       r_0=b(x_0),\qquad
       r_i=b(x_i)-\frac{c(x_i-1/(2n))^2}{r_{i-1}}\quad(1\le i<n),
       \qquad
       \log\det J_{n,\gamma}=\sum_{i=0}^{n-1}\log r_i .
 \tag{7}
\]
This holds whether or not an off-diagonal vanishes.

Set
\[
         L_*=\frac{b_*+\sqrt{b_*^2-4c_*^2}}2>c_*,
             \qquad B_*=\sup_{[0,1]}b .
\]
By induction \(L_*\le r_i\le B_*\): the map \(r\mapsto b(x)-c(y)^2/r\) sends \([L_*,B_*]\) into this same interval, by the defining quadratic identity for \(L_*\); the initial value does also. Likewise \(L_*\le\lambda(x)\le B_*\), by monotonicity of the larger root in \(b\) and inverse monotonicity in \(c^2\). This proves \(\beta\le(c_*/L_*)^2<1\) and positivity of \(1-D_{a,n}/(\lambda^-\lambda^+)\) in (6).

Choose a slightly smaller \(L_0<L_*\) still exceeding \(c_*\), and a fixed \(0<\rho<1\) with \((c_*/L_0)^2<\rho\) (also possible when \(c_*=0\)). On the enlarged interval \([L_0,B_*+1]\), each of these maps has Lipschitz constant at most \(\rho\), by its derivative \(c(y)^2/r^2\). All logarithms on that interval have a bounded derivative too. We use this uniform contraction repeatedly; there is no difficulty when an off-diagonal is zero.

## 3. The smooth first-order ratio and its integrated correction

Within a single smooth piece let \(d(x)=c(x)^2\), so that \(\lambda=b-d/\lambda\). Define
\[
  u(x)=\frac{ d'(x)/(2\lambda(x))-d(x)\lambda'(x)/\lambda(x)^2}
                  {1-d(x)/\lambda(x)^2}
       =\frac{\lambda(x)\beta'(x)}{2(1-\beta(x))}.            \tag{8}
\]
The second equality follows by differentiating \(d=\beta\lambda^2\). Here \(\lambda,\beta\) are \(C^2\) with uniformly bounded derivatives on the closed piece via their one-sided extensions and the uniform positive gap (1); \(u\) is \(C^1\) with bounded derivative. In particular \(\lambda(x)+u(x)/n\) lies in the enlarged contraction interval for all sufficiently large \(n\).

Whenever \(x_{i-1},x_i\) belong to the same piece, the intervening midpoint belongs to that same piece. Set \(s_i=\lambda(x_i)+u(x_i)/n\). Taylor expansion gives
\[
          s_i=b(x_i)-d(x_i-1/(2n))/s_{i-1}+O(n^{-2}).
 \tag{9}
\]
To see the exact coefficient, writing the unmarked \(\lambda,d,u\) for the functions at \(x_i\), one has
\[
       d(x_i-1/(2n))=d-\frac{d'}{2n}+O(n^{-2}),\qquad
       s_{i-1}=\lambda+\frac{u-\lambda'}n+O(n^{-2}).
\]
The right-hand side of (9) is then
\[
       b-d/\lambda+\frac1n
                  \left[d'/(2\lambda)+d(u-\lambda')/\lambda^2\right]
                       +O(n^{-2})=\lambda+u/n+O(n^{-2})
\]
by (8). The error is uniform all the way to the smooth piece endpoints when approached from within, including any phase in (4).

Let \(i_0\) be the first sample of one smooth piece. The exact ratio recurrence (7), the approximate one (9), and the uniform contraction on the enlarged interval show by induction, regardless of the first ratio in the piece, that
\[
                  |r_i-s_i|\le C(\rho^{i-i_0}+n^{-2})
                    \qquad(i\text{ in this piece}).        \tag{10}
\]
Indeed the initial discrepancy is bounded, and thereafter the recurrence for its absolute value has multiplier \(\rho\) and additive \(O(n^{-2})\); sum the geometric series. Each piece has a length bounded below by a fixed positive constant in the physical coordinate, so its last sample is separated from its first by \(\Omega(n)\) steps for all large \(n\). Accordingly just before an interior breakpoint \(a\),
\[
                  r_{i_0-1}=\lambda(a^-)+O(n^{-1}),        \tag{11}
\]
where now \(i_0\) denotes the first sample at or after \(a\). This holds regardless of all earlier jump phases, by (10) on the preceding piece and the \(O(n^{-1})\) displacement of its last sample from \(a\).

For each piece discard an initial window of \(w=\lceil A\log n\rceil\) mesh sites, with \(A\) fixed sufficiently large that \(\rho^w=O(n^{-2})\). The remaining sites satisfy \(r_i=s_i+O(n^{-2})\), hence
\[
       \log r_i-\log\lambda(x_i)
                       =\frac{u(x_i)}{n\lambda(x_i)}+O(n^{-2}).
\]
Their accumulated error is \(O(n^{-1})\). Extending this smooth first-order sum to the whole piece changes it by \(O(w/n)\), since \(u/\lambda\) is uniformly bounded and there are only \(w\) omitted sites. Extending the scaled piece Riemann sums to the exact physical piece integral adds \(O(n^{-1})\) by bounded derivative and \(O(n^{-1})\) endpoint displacement. Thus the smooth contribution, excluding the initial transients that will be treated next, is
\[
 \int_{\mathrm{piece}} u(x)/\lambda(x)\,dx
       =-\tfrac12[\log(1-\beta)]_{\text{left}}^{\text{right}} .
 \tag{12}
\]
This anticipates the cancellation of the smooth profile correction with the interface denominators in the eventual closed formula.

## 4. Exact frozen interface transients and their asymptotic transfer

We first compute a general constant-coefficient recurrence. Fix \(b>2|c|\), put \(\lambda=(b+\sqrt{b^2-4c^2})/2\), \(\mu=b-\lambda=c^2/\lambda\). Start a positive ratio \(v_0\) and iterate \(v_j=b-c^2/v_{j-1}\). In our uses the starting ratio lies in \([L_*,B_*]\). Let \(M_0=1,\ M_1=v_0\), and \(M_{\ell+1}=bM_\ell-c^2M_{\ell-1}\), so that \(M_\ell=\prod_{j=0}^{\ell-1}v_j\). The two roots \(\lambda,\mu\) are distinct, and the explicit solution is
\[
        M_\ell/\lambda^\ell
           =\frac{v_0-\mu}{\lambda-\mu}
              +\frac{\lambda-v_0}{\lambda-\mu}
                                  (\mu/\lambda)^\ell .     \tag{13}
\]
This follows by checking \(M_0,M_1\) and the recurrence. It covers \(c=0\) with \(\mu=0\) and the usual convention that the zeroth power at \(\ell=0\) is one. The limiting first coefficient is strictly positive for our starts because \(v_0\ge L_*>c_*\ge\mu\), and the difference from the limit is \(O(\rho^\ell)\), uniformly over all endpoint and interface types below. The same is true after applying the logarithm once \(\ell\) is sufficiently large; the positive limiting values are bounded away from zero by the fixed margins. In particular the total infinite transient logarithm is the log of that first coefficient.

### The left boundary

At the first sample \(x_0=\gamma/n\), the coefficients tend to \(b(0^+),c(0^+)\), and \(r_0=b(0^+)+O(n^{-1})\). Freeze the subsequent recurrence at those endpoint values with initial \(v_0=b(0^+)=\lambda+\mu\). Formula (13) gives limiting normalized product
\[
                         \frac{1}{1-\beta(0^+)} .           \tag{14}
\]
We justify using this frozen result for the first \(w\) actual ratios. Within this window the sampled arguments have displacement \(O(w/n)\) from the endpoint, so the true recurrence coefficients differ from their frozen ones by \(O(w/n)\). The initial ratios differ by \(O(n^{-1})\). The frozen and true ratios both lie in the contraction interval, so iterating the Lipschitz comparison bounds their discrepancy uniformly by \(O(w/n)\). The same holds for their logarithms and for \(\log\lambda(x_i)-\log\lambda(0^+)\) on the window. After summing \(w\) sites, the actual transient sum of \(\log r_i-\log\lambda(x_i)\) therefore differs by \(O(w^2/n)\) from the log of the frozen product divided by \(\lambda^w\). Applying (13)–(14) yields the initial boundary contribution \(-\log(1-\beta(0^+))\), with error \(O(w^2/n+\rho^w)\).

### An interior interface

Fix a breakpoint \(a\in(0,1)\) and let \(i_0=\lceil na-\gamma\rceil\). For large \(n\) this lies between 1 and \(n-1\). Its first right sample has
\[
 x_{i_0}=a+\theta_{a,n}/n,\qquad
       (x_{i_0-1}+x_{i_0})/2=a+(\theta_{a,n}-1/2)/n .
\]
The exact sign of this midpoint relative to \(a\) selects the interface coefficient in (4). At equality the right-continuous value is used. Every earlier nearby edge lies strictly to the left and every subsequent nearby edge lies to the right. The preceding ratio is (11) and the first right diagonal is \(b^++O(n^{-1})\). Thus the first right ratio is
\[
        r_{i_0}=b^+-D_{a,n}/\lambda^-+O(n^{-1}).             \tag{15}
\]
Set the frozen initial ratio to \(v_0=b^+-D_{a,n}/\lambda^-\) and freeze all following ratios at the constant right coefficients \(b^+,c^+\). The initial value lies in \([L_*,B_*]\) by (1) and \(D_{a,n}\le c_*^2\), and each following frozen ratio remains there by §2. The exact product limit in (13), with the right \(\lambda^+,\mu^+=\beta^+\lambda^+\), becomes
\[
             \frac{1-D_{a,n}/(\lambda^-\lambda^+)}
                        {1-\beta^+}.                        \tag{16}
\]
This is the interface transmission factor. It depends on the actual sampled edge, not an arbitrary one-sided choice.

The \(w\)-site window comparison is exactly as at the first boundary: for every site after \(i_0\) within this window, all relevant coefficient midpoints are in the right piece within \(O(w/n)\) of \(a\); the first ratio difference is \(O(n^{-1})\) from (15). Contraction and Lipschitz logarithms give \(O(w^2/n)\) total difference between the actual normalized transient sum and its frozen finite one. Formula (13), with \(\ell=w\), gives the error \(O(\rho^w)\) for replacing the finite one by the log of (16). All constants are phase-independent: there are only the two choices of \(D_{a,n}\), each uniformly bounded, and (11) has a uniform contraction margin. Each window lies inside the respective smooth piece for all sufficiently large \(n\), because the breakpoints are fixed and \(w/n\to0\).

### Combining transients with the smooth profile

Sum (12) over all pieces, (14) for the initial boundary, and (16) for every interior jump. The errors are \(O(w^2/n+\rho^w)+O(n^{-1})\) per piece or jump, and there are finitely many. At the exterior endpoints, the sum of the initial boundary term and the endpoint terms of (12) is
\[
           -\tfrac12\log[(1-\beta(0^+))(1-\beta(1^-))].
\]
At each interior breakpoint the smooth contribution in (12) supplies
\(\frac12\log(1-\beta^+)-\frac12\log(1-\beta^-)\); adding the log of (16) gives
\[
 \log\left(1-\frac{D_{a,n}}{\lambda^-\lambda^+}\right)
       -\tfrac12\log[(1-\beta^-)(1-\beta^+)] .               \tag{17}
\]
Consequently (7) yields the exact determinant correction relative for now to \(\sum_i\log \lambda(x_i)\), with the endpoint and interface terms above, up to \(O((\log n)^2/n)\). The next section computes the remaining mesh quadrature term.

## 5. Quadrature, isolated endpoint, and the smooth-case error

For any right-continuous piecewise \(C^2\) scalar function \(f\) with endpoint values equal to its interior one-sided limits, the shifted mesh quadrature identity is
\[
 \sum_{i=0}^{n-1} f((i+\gamma)/n)-n\int_0^1 f(x)\,dx
   =(\gamma-\tfrac12)(f(1^-)-f(0^+))
      +\sum_a(\tfrac12-\theta_{a,n})(f(a^+)-f(a^-))
      +O(n^{-1}).                                          \tag{18}
\]
Here is a proof that includes the exact equality convention. Subtract from \(f\) every jump height times the step \(\mathbf1_{x\ge a}\), obtaining a continuous piecewise \(C^2\) function. For a continuous such function, Taylor expansion in every grid cell not straddling a breakpoint gives the first-order cell-center correction \((\gamma-1/2) f'(x_i)/n\) to \(f(x_i)-n\int_{i/n}^{(i+1)/n}f\); equivalently the sum of these corrections tends to \((\gamma-1/2)\int f'\), with error \(O(n^{-1})\). Cells straddling the finitely many breakpoints have \(O(n^{-1})\) error per cell by bounded derivative and continuity; omitting their scaled derivative terms costs the same. The derivative integral is the total endpoint difference by piecewise integration. For a single step, the exact count of mesh sites at or above \(a\) is \(n-\lceil na-\gamma\rceil\) for large \(n\). Subtracting its integral \(n(1-a)\) gives \(\gamma-\theta_{a,n}\). The step already contributes \(\gamma-1/2\) through its endpoint difference in (18); the remaining term is \(1/2-\theta_{a,n}\). Adding all subtracted steps proves (18).

Apply (18) to \(f=\log\lambda\). Its exterior endpoint coefficient and its mesh jump coefficient are exactly the previously outstanding terms in (6). This proves (6) when the value at 1 is the interior limit.

If \(b(1)\ne b(1^-)\) and \(\gamma=1\), run the entire preceding proof first with \(b(1)\) changed to its left limit. No other sample of \(b\) is affected and no off-diagonal sample is affected. The determinant ratio at the final site of this modified matrix satisfies \(r_{n-1}=\lambda(1^-)+O(n^{-1})\) by (10) on the last smooth piece. Changing \(b(1)\) to its actual value changes only that last ratio, adding \(b(1)-b(1^-)\) by (7). The ratio of the two full determinants is therefore
\[
 \frac{\lambda(1^-)+b(1)-b(1^-)+O(n^{-1})}
      {\lambda(1^-)+O(n^{-1})}.
\]
Its numerator is bounded below by \(L_*\) for every \(n\) from §2, hence also in the limit. Taking logarithms gives (5) plus \(O(n^{-1})\), and the leading integral is unaltered by the point change. This verifies the endpoint assertion. If \(\gamma<1\) the final sample never lies at 1, so its actual endpoint value is irrelevant.

For completeness with globally \(C^2\) coefficients the error can be improved to \(O(1/n)\), without the logarithmic-width loss used to treat interfaces. We give the detail, since the only initial transient is then at the beginning of the single segment. Let \(r_i\) be the actual ratio and \(s_i\) the smooth approximation of §3. Define \(v_i\) to be the frozen left-boundary recurrence of §4 with \(v_0=b(0)\), and \(L=\lambda(0)\). Put \(e_i=r_i-s_i\) and \(z_i=v_i-L\). Exact subtraction of the rational ratio maps gives
\[
 e_i=A_i e_{i-1}+O(n^{-2}),\quad
 A_i=\frac{c(x_i-1/(2n))^2}{r_{i-1}s_{i-1}},
 \qquad
 z_i=B_i z_{i-1},\quad
 B_i=\frac{c(0)^2}{v_{i-1}L}.
 \tag{19}
\]
All multipliers are at most \(\rho\). The coefficients satisfy \(|A_i-B_i|\le C(i+1)/n\): first compare \(r_{i-1}\) to \(v_{i-1}\) directly by contraction under variable vs frozen coefficients, whose differences are \(O((i+1)/n)\), starting at \(O(1/n)\); second compare \(s_{i-1}\) to \(L\) by bounded derivatives. Uniform lower bounds on denominators justify this coefficient comparison, even for \(i\) near \(n\) where the inequality is merely a large constant. Also \(|z_i|\le C\rho^i\) and \(e_0-z_0=O(n^{-1})\). Subtracting (19) yields
\[
       |e_i-z_i|\le\rho|e_{i-1}-z_{i-1}|
                     +C(i+1)\rho^{i-1}/n+C/n^2 .
 \tag{20}
\]
Summing this inequality over \(i<n\) and dividing by \(1-\rho\), using the geometric weighted sum, proves \(\sum_{i<n}|e_i-z_i|=O(n^{-1})\).

To compare transient logarithms, one has
\[
 \log r_i-\log s_i=\log(1+e_i/s_i),\qquad
 \log v_i-\log L=\log(1+z_i/L).
\]
The ratio arguments \(r_i/s_i,v_i/L\) stay in a fixed compact positive interval by the uniform bounds, so the difference is at most a constant times
\[
              |e_i-z_i|+|z_i|\,|s_i-L|
                 \le |e_i-z_i|+C(i+1)\rho^i/n .
\]
Summing gives \(O(n^{-1})\). The frozen transient summed to \(n\) differs by exponential order from its infinite value (14), and the smooth sum \(\sum_i(\log s_i-\log\lambda(x_i))\) is (12) plus \(O(n^{-1})\) by Taylor and Riemann summation. Combining with (18) proves the smooth-case improvement. This additional argument does not involve any jump phases.

## 6. Checks and precise prior comparison

When \(c\equiv0\) the determinant is simply the product of sampled \(b\) values. Then \(\lambda=b,\ \beta=0,\ D=0\) and (6) reduces exactly to (18) plus the possible isolated endpoint correction, as required.

For globally constant \(b,c\) with no isolated endpoint, all jumps are absent and \(\lambda,\beta\) are constant. Formula (6) gives normalized determinant constant \((1-\beta)^{-1}\). This agrees exactly with the continuant solution \(D_n=(\lambda^{n+1}-\mu^{n+1})/(\lambda-\mu)\), which follows by the same two-root recurrence and agrees also when \(c=0\).

To check the classical discrete Schrödinger case, let \(c\equiv1\), put \(L=\lambda(a^-),R=\lambda(a^+)\) at any jump and \(\Delta_\pm=\sqrt{(b^\pm)^2-4}=\lambda^\pm-1/\lambda^\pm\). The factor from (17) multiplied by its quadrature factor in (6) is
\[
   \frac{1-1/(LR)}{\sqrt{(1-1/L^2)(1-1/R^2)}}
       (R/L)^{1/2-\theta_{a,n}}
   =\frac{L-1/R}{\sqrt{\Delta_-\Delta_+}}\,(R/L)^{1-\theta_{a,n}}.
 \tag{21}
\]
For \(\gamma=1\), the last exponent equals \(1+na-\lceil na\rceil\), precisely the modified fractional part of [BAM, Theorem 3.9(ii), equation (3.13)]. The other scalar factor is
\((b^- -b^+ +\Delta_-+\Delta_+)/(2\sqrt{\Delta_-\Delta_+})\),
again their same formula. The exterior factor for \(\gamma=1\) reduces to \(\lambda(1)/\sqrt{\Delta(0)\Delta(1)}\). More generally the smooth exterior factor at shift \(\gamma\) is
\(\lambda(0)^{1-\gamma}\lambda(1)^\gamma/
    \sqrt{\Delta(0)\Delta(1)}\),
exactly [BAM, Theorem 3.7, equation (3.12)] for the corresponding shift. Thus the new factor is consistent with the actual strong theorem, including the sensitive arithmetic convention at rational jumps. The novelty here is variable off-diagonal coefficients with midpoint interface selection, the full explicit formula and rate for this positive symmetric class, not the earlier constant-coefficient or constant-off-diagonal theorem.

[BAM] Alain Bourget, Allen Alvarez Loya and Tyler McMillen, *Spectral asymptotics for Kac-Murdock-Szegő matrices*, arXiv:1610.00084v1 (2016), https://arxiv.org/html/1610.00084v1 . Actual §3.4 Theorems 3.7 and 3.9 (equations 3.12, 3.13) give the smooth and jump discrete Schrödinger determinant with constant off-diagonal \(-1\), including shift and right/left seam conventions. Their §4 Problem 6 explicitly requests an extension of those formulas to tridiagonal KMS matrices. Problem 7 asks about improving the error in the banded strong theorem. Our result concerns the positive symmetric tridiagonal specialization, and does not resolve arbitrary nonsymmetric tridiagonal KMS. Their earlier exact closed correction and the classical scalar Kac approach are fully credited.

[BM] Alain Bourget and Tyler McMillen, *Asymptotics of determinants of discrete Schrödinger operators*, arXiv:1609.04125, published 2018. Essential antecedent of the [BAM] constant-off-diagonal formulas. Their smooth and jump results are not claimed new here.

[NLA] Open Problems in Numerical Linear Algebra catalogue, SP-61, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/eigenvalues-and-inverse-problems/SP-61/README.md, exact December 30, 2026 statement for \(\gamma=1\) in (2), right-continuous piecewise C² data and (1), asking for the correction including mesh phase. Formula (6) solves that stated target.

This proof uses no new Toeplitz factorization theorem. It is a direct contractive scalar ratio analysis, independent of the operator-valued trace-power companion. No claim is made for vanishing spectral gap, nonpositive or arbitrary complex coefficients, or all higher bandwidths with jumps. Current-source and independent mathematical verification receipts pending.

## Independent reconstruction and exact mesh diagnostic

The frozen mathematical body (24,695 UTF-8 bytes) received independent cold HARD audits from the Director, prior-art lane and combinatorics lane. All independently reconstructed the uniformly contractive ratio interval, first-order midpoint correction, two-root interface transient, exact phase threshold at one half, step quadrature, possible isolated endpoint, smooth O(1/n) estimate, and algebraic agreement with the previously published scalar jump formula when the off-diagonal coefficient is constant. No gap was reported.

The separately supplied deterministic checker, `BourgetAlvarezLoyaMcMillen-Kac-VariableTridiagonalDeterminants-SP61-InterfaceDiagnostic.js` (2,309 bytes), was executed in the JavaScript V8 runtime. Its exact rational two-root interface identity tests, plus numerical piecewise smooth mesh tests, reported:
```json
{"exactCount":10514,"numericCases":12,"maxErr":0.000013961925202532477,"lastErr":0.000002068090063644945}
```
The numerical tests corroborate only the asymptotic formula; the analytic proof does not depend on them. Fresh title/abstract WRS (14,045 records) and AIRR (5,366 records) at 08:12 UTC found no matching variable positive tridiagonal interface correction; direct current-source queries located the classical scalar KMS, previous fixed off-diagonal jump theorem, and finite block results explicitly credited above. Canonical own full-tree path gates at 37bb485de12a772200df3ae0cc8c354ea0b020d6 and 46c80e69a65bbc9ae0c49d61fb45b06d394fd5c3 found no duplicate. These are scoped audits, not universal priority claims.
