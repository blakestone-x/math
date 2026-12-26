# Independent route to exponential interpolation

26 December 2026

These are checks I worked out before reading the proposed interpolation proof. The aim is to interpolate the transit time near an interior transition for the fixed geometric model. Write \(B=C/\sqrt{p-p_c}\), \(z=r/B\), \((X,Y)=(r x,r^2 h)\), \(\eta=1/r\), and use fixed positive compact intervals of \(f\).

## Modified vector field

On a sufficiently large fixed polydisk define
\[
 M_\eta(X,Y)=(X+\eta Y,Yw(\eta X+\eta^2Y)),\qquad U_\eta g=g\circ M_\eta.
\]
The map is analytic and differs from the identity by \(O(\eta)\). For \(N=\lfloor c r\rfloor\) with \(c\) small, consider the field whose coordinates are
\[
 V_\eta=\eta^{-1}\sum_{k=1}^N \frac{(-1)^{k+1}}k(U_\eta-I)^k(X,Y).
\]
For \(|\eta|\le c_0/N\) the sum is analytic and bounded on a smaller fixed polydisk. A single difference costs a factor \(C|\eta|/\delta\) on shrinking the disk by \(\delta\ge C'|\eta|\), by Cauchy's inequality. Spend a fixed amount of radius for each of the first two differences and \(O(1/N)\) per difference thereafter. This gives, for \(k\ge2\), a bound \(C|\eta|^2(CN|\eta|)^{k-2}\) before division by \(\eta\). Since every term vanishes on \(Y=0\), on a further smaller disk
\[
 V_\eta=Y(A_\eta,B_\eta),\quad
 A_\eta=1+O(\eta),\qquad B_\eta=2\alpha X+O(\eta).
\]
The exact values are \(A_\eta(0,0)=1,\ B_\eta(0,0)=0,\ \partial_X B_\eta(0,0)=2\alpha\), by the lowest weights.

The time-\(\eta\) map agrees formally through degree \(N\) in \(\eta\) with the original map. Indeed modulo \(\eta^{N+1}\), the binomial formula for \(U_\eta^t\) is a polynomial in \(t\), multiplicative for nonnegative integers and therefore for all \(t\). Its derivative at zero is the truncated logarithm, a derivation. Exponentiation recovers \(U_\eta\) to this order. The analytic flow exists uniformly for \(|\eta|\le c_0/N\). Schwarz's lemma applied to the difference of the two maps at \(\eta=1/r\) gives \(O(e^{-\gamma r})\) after choosing \(c<c_0\). Moreover the coefficients at order \(j\) in \(\eta\) in the two components are weighted homogeneous of degrees \(j+1\) and \(j+2\) in \(X,Y\) with weights \(1,2\). This follows by conjugating with the weighted dilation. Thus the error also vanishes to any fixed high order in the space coordinates once \(N\) is sufficiently large. On a smaller disk it can be bounded by \(C e^{-\gamma r}(|X|+\sqrt{|Y|})^M\) for each fixed \(M\), with the corresponding derivative costs by weights. This extra vanishing makes sums on infinite critical tails harmless even after taking a transverse derivative.

## The invariant and its clock

Solve \(dY/dX=B_\eta/A_\eta\), \(Y(0)=E\), on a fixed complex neighborhood of the real crossing, with enough margin in the original polydisk. The solutions are \(Y=\mathcal Y(X,E)=E+\alpha X^2+O(1/r)\), uniformly with all fixed-order derivatives on smaller sets, and are locally invertible for \(E\) with derivative close to one. The inverse invariant \(\mathcal E(X,Y)\) has lowest weighted terms \(Y-\alpha X^2\). The map defect of this invariant is exponentially small with the vanishing just described.

Consider the actual incoming endpoint at generation \(r\), at \(\delta=C^2 z^2/r^2\), and the outgoing endpoint at offset \(-r\) when moving a distance \(q/r^2\) along the fixed-energy transverse coordinate used in allorders.tex. These two rescaled states are holomorphic and uniformly bounded on fixed small disks in \(z,q\) by the complex perturbation bounds. At \(z=0\) and \(q=0\), their invariant values are \(O(r e^{-\gamma r})\) by summing the defect in the respective tails, where \(X_j=O(r/j)\), \(Y_j=O((r/j)^2)\). The same estimate holds for the error in identifying the incoming derivative in \(z^2\) with \(C^2 e\), by the critical derivative estimates \(\partial_{z^2}X_j=O(j/r)\), \(\partial_{z^2}Y_j=O(1)\), taking \(M\ge5\). At the remote endpoint the difference from the derivative of \(r^2 I(x,h)\) vanishes, since the lowest weights agree. The outgoing derivative has a positive limiting lower bound by the corresponding real backward variation. The implicit equation equating the two invariant values after removing their exponentially small constant terms gives a uniformly bounded holomorphic \(q(z^2,f)\).

With \(E=E(z)\) the recentered incoming energy, the time integral
\[
 r\int_{X_-}^{X_+}
 \frac{dX}{A_\eta(X,\mathcal Y(X,E))\mathcal Y(X,E)}
\]
is accurate to exponentially small error at the matched real nodes with \(n\asymp Lr\), \(L\) large and fixed. On the real middle interval \(E\) is bounded below by a positive constant depending on \(L\), and errors of the approximate invariant and step maps contribute only polynomial factors in \(r\). At complex \(z\) near zero, deforming the central part of the path into the upper half-plane yields an analytic integral plus \(2\pi i\) times the residue at the upper root. That root depends holomorphically on \(z\) by the two simple roots after putting \(X=zv\) and dividing by \(z^2\). The residue has a simple pole with coefficient \(r/(2\pi i)\) up to exponentially small relative error, since \(\alpha e C^2=\pi^2\). Subtract the exact pole rather than \(r/z\) to get a uniformly \(O(r)\) holomorphic interpolation of \(n-B\) after adding the \(2r\) outside steps. At the matched nodes the difference between the two poles is absorbed into the exponentially small error.

## Recovering the leading inverse and extrapolating

An interpolant \(T_r(z,f)\) bounded by \(O(r)\) on a fixed complex neighborhood can be made uniformly close to \(\tau_{\rm out}(f)-\tau_{\rm in}\) on a smaller neighborhood using the already proved real asymptotic expansion. Compare \(T_r\) at its matched nodes to that expansion with \(B^{-1}=z/r\), to any fixed order \(N\). Interpolate their difference on \(O(\log r)\) quasi-uniform nodes in a small positive interval of \(z\) at distance comparable with its length from zero. The extrapolation coefficients grow only exponentially in the number of nodes, whereas the contour error decays geometrically times \(O(r)\). Choose the number of nodes first to make the latter as small a power of \(r\) as needed, and \(N\) afterwards to absorb the extrapolation coefficients. This gives convergence near zero with arbitrarily good polynomial error against the retained expansion. Repeating in \(f\) on a small real interval and using the prior holomorphic coefficients gives convergence on a smaller complex neighborhood as well. It follows that the inverse of \(T_r\) in \(f\) is uniformly holomorphic near each relevant leading inverse. If exponential accuracy at \(z=0\) is needed, compare \(T_r(z,f)\) to \(T_{2r}(2z,f)\) at their common actual nodes, now using a sufficiently small multiple of \(r\) interpolation nodes. Exponentially accurate nodal agreement survives extrapolation for a sufficiently small multiple. The resulting exponential estimate at zero telescopes over dyadic \(r\)'s to the already identified limit.

For \(B=n+\theta\) and bounded real \(\theta\), solve \(T_r(z,f)=-\theta\) and take \(z=r/(n+\theta)\). The matched estimate and inverse derivative bound give exponentially small errors in \(f=m^nF(p)\). Under a Gevrey hypothesis \(s<4\), Taylor polynomials of \(F\) of degree \(O(n/\log n)\) at \(p_c+C^2/n^2\) achieve any fixed exponentially small error after normalization on fixed real phase intervals. Indeed the displacement is \(O(n^{-3})\) and \(k!^{s-1}n^{-3k}\) decays like \(\exp(-(4-s+o(1))k\log n)\) there. The substitution of the phase variable and multiplication by \(m^B\) can be approximated by polynomials of the same order of degree by truncating in a complex phase disk of radius \(n^\varepsilon\) for small \(\varepsilon<4-s\). On that disk the composed Taylor polynomial is bounded before normalization and grows at most exponentially in \(n\) after normalization.

Finally the extrapolation weight from \(z_j=r/(n_j+\theta)\) to zero is
\[
 \prod_{k\ne j}\frac{-z_k}{z_j-z_k}
    =\prod_{k\ne j}\frac{n_j+\theta}{n_j-n_k}.
\]
Its \(\theta\)-dependence is a polynomial factor \((1+\theta/n_j)^{D-1}\) after factoring out the weight at zero, with \(D\) the number of nodes of order \(r\). This factor too can be replaced to any fixed exponential accuracy on a fixed phase interval by a polynomial of order \(r/\log r\) in degree, using the same growing-circle estimate. The leading inverse thus admits polynomial approximation with exponential error in \(r\) and degree \(o(r)\). Chebyshev coefficient estimates give an entire continuation, contradicting the Picard conclusion for the specified laws.
