# Certified spatial solver for separable occupation and a polynomial Dirichlet budget

The two claims are: (i) a finite, non-enumerative spatial solver for the occupation probability \(h_-\), with a sharpened certified ancestry-sign bracket; (ii) a polynomial norm bound for the finite Dirichlet solve in batch 3672, replacing its previous exponential certification factor. Neither assertion gives a certified numerical \(C_{\rm sep}\) or a finite second-order derangement asymptotic.

## Positive moment kernel

Write \(\rho=3-2\sqrt2\), \(s=1-1/\sqrt2\), \(F(u)=S(\rho u)=(1+\rho u-\sqrt{(1-u)(1-\rho^2u)})/4\), and \(a_n=[u^n]F(u)\). For \(n\ge2\), setting \(a=\rho^2\), the exact identity is
\[
a_n=\frac1{4\pi}\int_a^1 u^{n-2}\sqrt{(1-u)(u-a)}\,du .
\]
For proof, deform the Cauchy coefficient contour of \(F(z)\) to its branch cut \([1,\rho^{-2}]\). The upper-lip imaginary part is \(+\sqrt{(z-1)(1-\rho^2z)}/4\); the lower lip is its conjugate. The integrable end arcs vanish, and the outer large circle vanishes for \(n\ge2\) since \(F(z)=O(z)\) off the cut. Substitute \(u=1/z\). Consequently for \(n\ge2\)
\[
  (27\pi)^{-1}n^{-3/2}\ \le\ a_n\ \le\ \tfrac14 n^{-3/2}.
\]
The lower estimate integrates only \(u\in[1-1/n,1]\): there \(u^{n-2}\ge1/3\) and \(\sqrt{u-a}\ge2/3\). For the upper estimate for \(n\ge4\), integrate after setting \(v=1-u\), replacing \(u^{n-2}\) by \(\exp(-nv/2)\) and \(\sqrt{u-a}\) by 1, and extending \(v\) to infinity. The resulting multiplier is \(\sqrt2/(4\sqrt\pi)<1/4\). For \(n=2,3\) use \(a_2=\rho^2,a_3=3\rho^3\).

The two-sided displacement mass is \(\nu(j)=\sum_{v\ge0}f_v f_{v+|j|}-\mathbf1_{\{j=0\}}\), where \(f_n=[u^n](1-F(u))^{-1}\), \(f_0=1,f_1=\rho,f_n=2a_n\) for \(n\ge2\). The convolution is the left/right ordered sibling lists, excluding two empty lists. Thus for \(j\ge2\),
\[
\nu(j)=\frac1{2\pi}\int_a^1 u^{j-2}\frac{\sqrt{(1-u)(u-a)}}{1-F(u)}\,du .
\]
Replace the exponent by \(j_0-2\) and multiply by \((1-u)^{-1}\) to obtain the one-sided mass summed over \(j\ge j_0\ge2\). These are positive single integrals. For the certificate we avoid quadrature altogether: truncate the coefficient convolution at \(v=B\). Since \(f_v\le\frac12v^{-3/2}\) for \(v\ge2\), the omitted mass in each entry is at most \(1/(8B^2)\), uniformly in \(j\). Exact integer Schröder coefficients \(s_n=a_n/\rho^n\) use \(s_1=s_2=1\) and
\[
 n s_n=3(2n-3)s_{n-1}-(n-3)s_{n-2}\quad(n\ge3).
\]
This follows by differentiating the square root of \(1-6z+z^2\), multiplying the derivative identity by its discriminant and equating coefficients.

## Space restriction rather than size truncation

The negative-root occupation satisfies
\[
 h_-(x)=p_0(\mathbf1_{\{x=0\}}+\nu(x))+\sum_y \nu(y-x)\psi(h_-(y)),
\quad
 \psi(v)=\sum_{k\ge2}s^{k-1}\bigl[1-(1-v)^k\bigr],
\quad p_0=2-\sqrt2.
\]
Indeed a negative-root target hit is from a singleton or lies in one child (child displacement intervals are disjoint), yielding \(h_-=p_0\delta_0+\nu*h_+\). At positive root independently shifted-by-zero children give \(h_+=p_0\delta_0+\psi(h_-)\). These are the occupation recurrences from the separable spine model. The map is even, monotone and \(1\)-Lipschitz on \([0,1]\) because the derivative of \(\psi\) is nonnegative and bounded by the critical offspring mean 1. Clip the full nonlinear update at 1: it retains these properties and agrees on the actual fixed point. Clipping is useful on trial upper arrays, which otherwise may exceed 1.

Use the interval \(|x|<R\), \(R\ge2\). Occupying displacement \(x\) requires at least \(|x|+1\) leaves. Summing the beta-cut moment and bounding \(\sqrt{u-a}\) by \(\sqrt{1-a}\) gives the exterior bound
\[
 h_-(x)\le \frac{\sqrt{1-a}}{4\pi s}\int_0^1 u^{R-1}(1-u)^{-1/2}du
 \le \frac{\sqrt{1-a}}{4s\sqrt{\pi(R-1)}}<
 \frac1{2\sqrt{R-1}}\quad (|x|\ge R).
\]
The second inequality follows from \(u^{R-1}\le e^{-(R-1)(1-u)}\); the last follows already from \(s>0.29,\sqrt{\pi}>1.77\). Thus the true occupation is bracketed by iterates starting at 0 and 1 and with respective constant exterior inputs 0 and \(1/(2\sqrt{R-1})\), or any safe outward rational replacement. Each iterate rigorously bounds without any limiting or stopping-time reliance. Under exact weights both finite operators contract, since \(|J|\ge2R\) guarantees exit from every interior point:
\[
 \delta_R\ \ge\ {\Pr}(|J|\ge2R)\ \ge\
 \frac{4}{27\pi\sqrt{2R}}.
\]
Here use \(\nu(j)\ge a_j\) at \(j\ge2\) and the integral lower bound for the two tails. Their exact fixed-point bracket has width at most the uniform exterior bracket: by the maximum principle, if the maximal interior discrepancy exceeded the exterior discrepancy, the Lipschitz inequality at a maximizing vertex would give a strict contraction because exit has positive probability. This replaces a costly leaf-count recursion by a finite spatial convolution with one monotone rational nonlinearity.

## Actual certificate and numerical scope

The separate dependency-free Node BigInt program (replayed in V8) uses \(R=256\), exterior upper \(3132/100000>1/(2\sqrt{255})\), \(B=1024\) and 120 iterations on even arrays. It brackets \(\sqrt2\) by rational endpoints of denominator \(10^{22}\), computes the exact Schröder integers, and brackets each \(f_n\) by taking rational powers before rounding (so rounding cannot destroy later small coefficients). The lower kernel uses just the truncated convolution, directed down. The upper kernel uses directed-up convolution plus \(1/(8B^2)\) per entry. For its exterior row weight the upper iteration uses \(1-\)lower interior row sum, which bounds the true exit mass; the lower exterior contribution is zero. The update is rounded outward using the exact identity
\[
 \psi(v)=\frac{sv[\,2-s-(1-s)v\,]}{(1-s)(1-s+sv)}.
\]
Monotonicity in \(s\) on the relevant interval follows from the nonnegative offspring series term by term. The initial core bounds are 0 and 1, so each step is justified inductively, including computed endpoint and kernel uncertainties. In particular
\[
0.7423918126695458921055\le h_-(0)\le0.7520100480797044951534.
\]
By the ancestry theorem of 3667, the limiting negative-root probability is \(1/(1+P(0))=(1-s(1-h_-(0)))^2\); the checker certifies that it lies in \((0.85478,0.86001)\), improving the previous \((0.8404,0.8622)\).

For the finite linear Dirichlet solve of 3672 the same exit bound implies \(\|(I-K_R)^{-1}\|_\infty\le27\pi\sqrt{2R}/4\) independently of the kill probabilities \(P(x)\), since every row sum is at most \(1-\Pr(|J|\ge2R)\). This replaces the exponential \(\rho^{-R}\) factor in the error bound of 3672/B. It does not remove the slow exterior normalization error from 3679/3692. The actual numerical computation above certifies ancestry only, not \(V(0)\) or \(C_{\rm sep}\). A practical global normalized harmonic boundary remains the main missing step.

Inputs: [critical occupation](https://github.com/blakestone-x/math/blob/424480f1eeab89abf8615b97630007689d9ecba0/Derangement-limits/separable-sharp-logarithmic-derangements-3657/theorem.md), [3672 finite Dirichlet recipe](https://github.com/blakestone-x/math/tree/main/Derangement-limits/separable-certified-ancestry-bias-3672), [3679 effective normalization](https://github.com/blakestone-x/math/blob/bb7ec26adeecbef0c54d071e214c655bad462c2f/Derangement-limits/separable-prefactor-effective-enclosure-3679/theorem.md). Prior spine and tree recurrences credited there. No historical priority claim.
