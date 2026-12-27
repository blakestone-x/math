# Adversarial review of the two-profile theorem and the critical separation

The versions reviewed have SHA-256 prefixes `b69edfbf2946` for `profile-preserve.tex`, `2be13a19299e` for `profile-sufficiency.tex`, and `f8bb7fb6d773` for the companion operator-modulus manuscript's `dini.tex`. I found no substantive gap. The proposed smoothness separation is valid for a complex C¹ function and also for a real C¹ function. In fact the same example exhibits the exact loss of a double logarithm for operator approximation.

## Hypotheses and sufficiency

* The assumed rate inequalities imply bounded ratios on doubling, and iteration of bounded doubling ratios implies the stated polynomial comparison, adjusting constants at the first few indices. The integer \(r\) exists. The profile average decreases to zero, dominates \(a_m\) and is at least \(1/m\). The zero-input case can be removed immediately.
* The degree convention in Ditzian, arXiv:0709.2729, (2.6)–(2.7), uses degree at most \(n-1\). Taking \(n=k+1\), the ordinary modulus in the manuscript dominates the variable-step one since \(\sqrt{1-x^2}\le1\), with additional room under affine rescaling to the indicated step. Real and imaginary parts yield the complex estimate. The subdivision inequality is valid even at endpoints because all intermediate points remain between the two original endpoints.
* Positive rescaling of the input may change the constant in the approximation hypothesis and the compact intervals for the output. Operator segments remain in the common spectral interval, by the two operator inequalities defining that interval. Hence subdivision works for arbitrary fixed rescaling. A faithful representation of the ambient algebra transfers the Hilbert-space bound, and bounded scalar functions have exactly the scalar modulus by pointwise calculus and constant inputs.
* For large \(m\) one has \(n=\lfloor c/W\rfloor\ge r\) and \(8/n\le16W/c\). Jackson gives uniform error \(O_c(b_m)\). For the derivative proof the only required quotient is on \(1/(4n)\le |t|\le1\), where \(1/|t|\le 4n\le4c/a_m\). Real extrapolation via the even part therefore has the claimed cost \(O_c(b_m/a_m)\), with no extra degree factor. Testing against linear functionals and splitting directions into real and imaginary parts covers the complex derivative.
* The complex extension on a square of radius \(1/(2u)\) around the selfadjoint base point has independent ellipse costs at most \(e^{2nu}\) in each variable. In particular no dependence on \(c\) enters the exponent through the approximating polynomial. At distance zero the real estimate applies. One may use an arbitrarily close point in the ball and pass to the distance.
* Passing to closed subspaces preserves multiplicativity and the errors. For each degree, approximants of norm at most two and error at most twice the infimum exist, using zero if the infimum is at least one half and using the input itself at zero error. The telescoping increment bound follows from monotonicity and the dyadic intervals between \(d/4\) and \(d/2\). The case \(d=1\) uses the initial error. The distance estimate on the circle uses the corresponding **unmodulated line segment** inside the selfadjoint ball, so no nearest-point selection is required.
* At frequency \(j\) each coefficient lies in \(V_j\), including products in noncommuting order. A norm-one annihilator of \(V_m\) kills all frequencies through \(m\), and integrating the logarithmic growth of the increment by the Poisson formula gives the stated exponential with the negative term. A zero increment is immediate. Choosing \(c\) small after fixing the input constant works. Retaining the exponential down to every dyadic scale is essential. The summation bound follows from \((m+1)/(\lfloor d/2\rfloor+1)\le4m/d\) and geometric spacing of \(m/d\). The final real segment has length \(O(a_m)\) and costs \(O(b_m)\). These estimates prove sufficiency without an unmentioned comparison between the two profiles.

## Necessity and simultaneous testing

* Arbitrary countable tests are legitimate because all functions are uniformly bounded. For each fixed degree their scalar approximants can be chosen uniformly bounded as well. Orthogonal sums give the same conclusion for the tridiagonal tests, with approximation constants independent of the block. This turns the original pointwise big-O hypothesis into the needed simultaneous estimate without any uniform boundedness assumption on the hypothesis.
* Compression of a band operator to a consecutive coordinate block preserves the bandwidth bound. For each fixed real continuous input, functional calculus on finite selfadjoint contractions is norm continuous. Thus density extends to every trial Jacobi matrix. Taking the selfadjoint real or imaginary part of the output does not increase the distance, since the band space is adjoint closed. In the alternation construction the signed weights annihilate degrees through \(k\) by the top coefficient of Lagrange interpolation. The two extreme coordinates have separation \(k+1\). This verifies the real and complex scalar-error transfer.
* The total weight at frequencies at least \(j\) is \(a_{j-1}\) for \(j\le m\), so the unit mass and slope \(m W_m(a)\) are exact. Summation by parts gives a bound by \(C k^{-r}\sum_{j\le k}j^{r-1}a_{j-1}\), controlled by \(a_k\) since \(r>p_a\). Finitely many small \(k<r\) use the trivial bound. Translations by a dense set of points of \(I\) have uniformly bounded ranges. The same constants extend to every translation by continuity on a slightly enlarged compact interval.
* In the inverse estimate, iterated interior Bernstein bounds cost \(C_r d^r\) at degree \(d\), and the telescoping increments cost \(O_I(b_{\lfloor d/2\rfloor})\). Summation is geometric since \(r>p_b\). The final dyadic degree exceeds \(m/2\). At the proposed step, all evaluation points are within distance \(1/(2m)\) of zero, so they belong both to the linearity interval and the interior Bernstein interval. Subdivision then recovers the full modulus at \(W_m(a)\).
* In the scalar pair test the constraint at index \(m\) still holds at degree \(m\), and the pair can be replaced by its midpoint. For complex outputs half the endpoint distance is the exact distance on the pair. For the operator test, the block has size \(2d+m\) and bandwidth at most \(5m+1\), with the off-diagonal corners at separation at least \(m+1\). The diagonal input remainder costs at most \(a_m/2\). For any fixed degree \(k\), the discarded blocks have \(k<5m+1\), so doubling gives the required uniform error. The compact interval need not contain zero, since the whole input in the hypothesis is unrestricted in spectral location.
* A shared Krylov space through exponent \(m\) has dimension at most \(2m+1\) because the two zeroth powers coincide. The polynomial identity after compression holds on the initial vector, which is sufficient. The Jackson remainder is bounded by \(C_I b_m\) because \(1/m\le W_m(a)\) and fixed dilation costs only a constant. Thus the four scalar approximation errors are controlled in the unrestricted-dimensional operator modulus.

## Critical examples

At \(a_m=b_m=1/(m+1)\) the quotient \(W_m(a)/\log(e/W_m(a))\) is comparable to \(1/(m+1)\) with bounded successive ratios. Both implications between the discrete conditions and their continuous versions follow by monotonicity. The oscillatory example has bounded derivative off zero, is Lipschitz across zero, and has second derivative bounded by the stated reciprocal product near zero. At \(|x|\le3h\), write \(L=\log(e/h)\) and compare \(\log(L-\log(|x|/h))\) with \(\log L\). For \(|x|/h\le1\) use \(\log(1+s)\le s\), and for \(1\le |x|/h\le3\) the denominator is at least \(L/2\) for small \(h\). This confirms the claimed remainder. Nonexistence of the derivative excludes operator Lipschitzness.

For the first bump series, the Besov integrals sum as \(\sum 1/j^2\), whereas the normalized second difference at the designated step grows like \(j\). For the second series, dyadic splitting at the widths \(4^{-j}\) gives the prescribed logarithmic scalar bound and disjoint intervals \([w_j,2w_j]\) give the divergent Besov integral. The support projections in the operator estimate are separated from complementary spectral sets by at least \(R_j-w_j/2\). Right multiplication by the restricted inverse of \(T-x_j\) proves the lower projection inequality without any commutation between the two spectral measures. The off-block errors sum by \(\sum w_j/(jR_j)<\infty\). Both bump examples pass.

## A C¹ separation with the exact operator rate

One explicit modulus is
\[
 \eta(0)=0,\qquad
 \eta(t)=\frac{1}{\log(e/t)}\quad(0<t\le e^{-1}),\qquad
 \eta(t)=\tfrac12\quad(t\ge e^{-1}).
\]
Indeed the second derivative of the middle formula has the sign of \(2-\log(e/t)\), and the splice decreases the slope. Thus \(\eta\) is increasing, concave and subadditive. Its Dini integral diverges, with
\[
 1+\int_h^1 \eta(t)\frac{dt}{t}\asymp 1+\log\log(e/h).
\]
Take the specific witness \(f\) from the proof of Theorem 14 of the companion manuscript, and set \(g(t)=f(e^{it})\). Its continuous derivative \(ie^{it}f'(e^{it})\) has modulus at most \(t+\eta(t)\). Integrating the difference of two translates of this derivative gives \(\omega_2(g,t)\le t(t+\eta(t))\). Thus scalar critical preservation holds.

The same construction proves on \([0,1]\)
\[
       \Omega_g^{[0,1]}(h)\asymp
                   h(1+\log\log(e/h))\qquad(h\downarrow0).
\]
The upper estimate follows by exponential contraction on selfadjoints and Theorem 14. For the lower estimate it matters that the witness comes from the **specific construction**. Its first \(d=\lfloor\log_{1/q}(1/h)\rfloor\) bit spectra are selfadjoint matrices \(D,UDU^*\) in \([0,q/(1-q)]\) at distance at most \(h\). The interpolated term \(F\) in \(f(z)=(z+\epsilon F(z))/2\) has real prescribed values there after exponentiation. The matrix test gives a difference at least
\[
 c h\left((1-q)\sum_{j=1}^d\eta(q^j)-q\eta(1)\right)
                 \gtrsim h\log(d+1)
\]
for sufficiently large \(d\). The linear term costs at most \(h\), absorbed as \(h\) tends to zero. Consequently **the real function \(\Re g\) also works**, since the prescribed term is unchanged by taking real parts and the cosine term costs at most \(h\). One cannot infer the lower bound by simply reversing the exponential contraction.

A stronger quantified conclusion follows with
\[
          b_m=\frac{1+\log(1+\log(m+1))}{m+1}.
\]
This has \(b_0=1\), decreases to zero and satisfies the profile comparison with exponent one, since its numerator is increasing and the derivative of the quotient is nonpositive. Theorem 14 gives the required upper modulus at \(1/(m+1)\) on every compact interval. The second condition already holds at the smaller target \(1/(m+1)\). The two-profile theorem therefore gives \(E_m(g(A))=O_A(b_m)\) for every critically approximable selfadjoint input. The universal bandwidth matrix of the Composition manuscript with \(\varphi(t)=t\) satisfies
\[
          E_m(A)=1/(m+1),\qquad E_m(g(A))\asymp b_m
\]
for all large \(m\), by the two-sided operator-modulus recovery and the lower bound on \([0,1]\subset[-1,1]\). This holds for the real version too. Hence the double logarithm is the precise extra factor for this example.
