# Independent review of the filtered functional calculus estimate

I checked operator.tex (SHA-256 prefix 189f067608e2) in conjunction with profile.tex (d3f1e376cd60). The proof passes. I found a simplification strengthening the converse to every fixed bandwidth, and an intrinsic converse using only commutative unital subalgebras as the tested low-degree spaces. I would distinguish the general filtered theorem from the ordinary bandwidth upper estimate, which has a short derivation from existing approximation methods for automorphism groups.

## Independent tests

A Lipschitz scalar function need not be operator Lipschitz, so the scalar modulus cannot be substituted in the full theorem. Trying to realize a bad pair of selfadjoint matrices by long-range coupling gives exactly the two-end-block argument below. Conversely, using only the universal operator modulus instead of the one inside the given algebra would throw away the commutative strength. A general filtration need not be induced by conjugation by a one-parameter unitary group. This is where the polynomial argument has a genuine advantage over band-specific estimates.

Some necessary conventions are explicit in this version. If constants were missing from a filtration, the assertion could fail for \(A=0\) and constant \(g\). If \(W_m(A)=0\), then \(E_0(A)=0\) and the closed degree-zero subalgebra contains the full continuous functional calculus of \(A\). The statement need not assume that \(A\) is approximable to arbitrary accuracy as the degree grows. A continuous function on the line can have infinite global modulus at every positive scale even for scalars. The estimate then has the indicated extended-real interpretation and still covers \(W=0\).

## Detailed verification

* Lines 4–25. Taking norm closures preserves multiplication, linearity and adjoints, including at degree zero. The real part of any approximant to a selfadjoint element belongs to the same closed subspace and has no larger error. Segment subdivision gives \(\Omega(s)\le(1+s/t)\Omega(t)\) in the given algebra without changing representation or dimension. Only scalar multiples of the unit are needed to dominate the scalar modulus.
* Lines 34–56. For \(A'=A/R\), \(g'(x)=g(Rx)\) interpreted as a changed function, the product \(\Omega_{g',\mathfrak A}(W_m(A'))\) equals the original expression by scalar rescaling of both inputs. The first-moment convolution estimate in profile.tex works for the complex even function \(g(4\cos\theta)\) and gives an ordinary polynomial of degree at most \(2(\lfloor n/2\rfloor-1)\le n\). Even when \(g\) is unbounded off the compact interval, the convolution uses only this interval. The constants \(C_c\) are allowed since \(c\) will be fixed absolutely.
* Lines 58–78. With \(X,H\) selfadjoint as stated, both spectra lie in \([-4,4]\). The quotient norm for \(1/(4n)\le |t|\le1\) is bounded by \(\Omega((1+2 C_c)/|t|+1/W)\), writing \(\Omega\) for the number at scale \(W\). The even part on the variable \(t^2\) has degree at most \(\lfloor(n-1)/2\rfloor\). The affine image of zero has modulus \((16n^2+1)/(16n^2-1)=\cosh(2\operatorname{atanh}(1/(4n)))\), so extrapolation to zero costs an absolute constant, including at \(n=2\). The derivative at zero is the full Fréchet derivative tested on \(H\), with all positions of \(H\) in each power. For nonselfadjoint \(H\) split into two selfadjoint elements of norm at most \(\|H\|\). This step uses no divided-difference estimate for an ordinary scalar Lipschitz function.
* Lines 80–92. Real \(s,t\) in the square ensure \(\|S+sU+tV\|\le3\). After scaling the real interval to \([-1,1]\), the two test arguments are \(2r\) and \(2r\mathrm i\). The former lies in the ellipse of parameter \(\operatorname{arsinh}(2r)\) because its semimajor axis is \(\sqrt{1+4r^2}\). The latter is on its minor axis. Scalar testing of the polynomial taking values in bounded linear maps and two successive applications of the ellipse bound prove the displayed exponential. The estimate at displacement zero follows directly from the real bound.
* Lines 94–109. One can choose all selfadjoint dyadic approximants with \(\|p_b\|\le2\) as described. Their increments obey \(\|v_b\|\le4E_{\lfloor b/2\rfloor}(A)\), with the first increment charged to \(E_0\). For \(b\ge4\) dyadic, summing \(E_k\) over \(b/4\le k<b/2\) pays a constant fraction of \(bE_{b/2}\). Hence \(\sum b\|v_b\|\lesssim mW\). The unmodulated segment is contained in the selfadjoint ball of radius two. A common radius \(r(\theta)\) works on the full modulated segment by convexity of the norm. Products of the complex coefficients at frequencies \(j_1,\ldots,j_s\) belong to \(V_{\sum j_i}\) in every order, since \(V_0\) is allowed at cost zero. Complex norm-one annihilators of \(V_m\) give a scalar polynomial divisible by \(w^{m+1}\). On the radius \(e^{1/b}\), its Poisson bound at one after dividing out that zero gives
  \[
    E_m(P(p_b)-P(p_{\lfloor b/2\rfloor}))
     \le C_c(\Omega/W)\|v_b\|\exp((C n mW-m)/b).
  \]
  The absolute \(C\) in the exponent does not involve \(C_c\). Choose \(c\) small so this exponential is at most \(e^{-m/(2b)}\lesssim b/m\). Summing gives \(O_c(\Omega)\). The final selfadjoint approximant of dyadic degree in \((m/2,m]\) differs from \(A\) by at most \(4W\) by monotonicity. Integrating the real derivative controls this final difference. The estimate applies even if the largest degree equals \(m\).
* Lines 112–163. Finite-dimensional tests of the universal modulus suffice by simultaneous compression, strong convergence for uniformly bounded selfadjoints, polynomial approximation on a common compact interval, cancellation of \(g(0)\) off the compression, and lower semicontinuity of the norm. These arguments apply to nonseparable Hilbert spaces using a net, without assuming any global bound on \(g\). The off-diagonal block is exactly \((g(S)-g(T))/2\) by unitary conjugation. All distances between the two end blocks are at least \(m+1\), so every \(m\)-banded approximant has zero corner there. The stated estimate for sufficiently large \(m\) is valid.

## Stronger converse at prescribed bandwidth

Given any fixed \(m\ge1\) and \(\|S-T\|\le2t\), simultaneously conjugate \(S,T\) by the same unitary diagonalizing \(S+T\). The off-diagonal deletion in the construction now leaves a diagonal matrix. Thus every \(E_k(A)\), \(0\le k\le m\), equals \(\|S-T\|/2\) by the opposite corner bound and this deletion. The same lower test for \(g(A)\) is unchanged. The result is the stronger lower estimate \(\Omega_g(2t)/2\) at each prescribed bandwidth. This elementary choice also avoids any growth condition on \(m\) relative to \(\|S\|\) or the matrix size.

## Converse inside a single algebra

For any fixed nonscalar unital algebra \(\mathfrak A\), \(m\ge1\), let \(B(t)\) be the supremum of \(E_m(g(T))\) over \(T=T^*\) and filtrations with \(W_m(T)\le t\). It is enough to test filtrations \(V_0=\cdots=V_m=C^*(1,S)\), \(V_{m+1}=\mathfrak A\). For this restricted family
\[
             \Omega_{g,\mathfrak A}(t)/6\le B(t)
                               \le \Omega_{g,\mathfrak A}(t).
\]
The upper bound uses \(W_m(T)=E_0(T)\) and nearest selfadjoint approximants, with a limiting argument at distance \(t\). More precisely a candidate \(S'\) within \(t+\epsilon\) can be replaced by \(S''=S'+\epsilon(T-S')/(t+\epsilon)\) in the modulus comparison. Then \(\|S''-T\|\le t\), and \(\|g(S'')-g(S')\|\to0\) uniformly as \(\epsilon\to0\) since the spectra lie in a common compact interval and ordinary polynomial approximation gives uniform continuity there in operator norm. The general theorem bounds the larger family by \(C\Omega_{g,\mathfrak A}(t)\).

For the lower bound, take any selfadjoint \(S,T\) within \(t>0\) and \(Y\in C^*(1,S)\). At each \(\lambda\in\sigma(S)\), extend the character to a state \(\phi\) of \(\mathfrak A\). In its GNS representation the state vector \(\xi\) satisfies \(S\xi=\lambda\xi\), hence the spectral law of \(T\) in this state has second moment about \(\lambda\) at most \(t^2\). By scalar subdivision and Cauchy–Schwarz,
\[
       |\phi(g(T))-g(\lambda)|\le2\omega_g(t)
\]
for the ordinary global scalar modulus \(\omega_g\). Taking the supremum over characters gives
\(\|Y-g(S)\|\le\|Y-g(T)\|+2\omega_g(t)\), so
\(\Omega_{g,\mathfrak A}(t)\le2B(t)+2\omega_g(t)\). To test the scalar modulus choose \(S=0\), hence scalar \(V_0\), and normalize a nonscalar selfadjoint to have spectrum in a prescribed interval of length at most \(t\) with both endpoints present. Approximation of its image by scalars costs at least half the difference of the endpoint values. Therefore \(\omega_g(t)\le2B(t)\). In the infinite-modulus case the same argument either gives \(B(t)=\infty\) at once or reduces to finite scalar modulus. The nonscalar assumption matters because every unital filtration of \(\mathbb C\) is constant.

## Prior work and degree of novelty

The search used arXiv, Crossref and OpenAlex. Some requests hit throttling or timed out. I read the following primary papers and survey sections, with no claim of exhaustive priority.

* K. Gröchenig and A. Klotz, [Noncommutative Approximation: Inverse-Closed Subalgebras and Off-Diagonal Decay of Matrices](https://arxiv.org/abs/0904.0386), DOI [10.1007/s00365-010-9101-z](https://doi.org/10.1007/s00365-010-9101-z). Section 4 gives the general algebraic approximation scheme and Corollary 4.4 the inverse-closedness of band approximation spaces. Section 5 proves Jackson–Bernstein statements for automorphism groups, especially Theorem 5.9 and Proposition 5.12. The degree-zero convention there differs. This is a direct antecedent of the setting. Their general inverse-closedness does not give the stated operator modulus at the arithmetic mean of the errors for arbitrary continuous functions.
* A. B. Aleksandrov and V. V. Peller, [Operator Hölder–Zygmund functions](https://arxiv.org/abs/0907.3049), Theorem 7.1 and Corollaries 7.2–7.5, estimate changes under selfadjoint perturbations in terms of the scalar modulus or its integral transform. [Estimates of operator moduli of continuity](https://arxiv.org/abs/1104.3553), DOI [10.1016/j.jfa.2011.07.009](https://doi.org/10.1016/j.jfa.2011.07.009), Section 5, explicitly treats the operator modulus, commutator modulus and their equivalence within factor two. [Operator Lipschitz functions](https://arxiv.org/abs/1611.01593), Theorem 1.3.1 and Section 1.4, covers the commutator equivalence and operator Bernstein inequalities. In particular the operator modulus itself and its equivalence to commutator control are prior art.
* M. Benzi and V. Simoncini, [Decay bounds for functions of matrices with banded or Kronecker structure](https://arxiv.org/abs/1501.07376), DOI [10.1137/151006159](https://doi.org/10.1137/151006159), Sections 3–4, give decay estimates for entries under structured input and function hypotheses. A. Cortinovis, D. Kressner and S. Massei, [Divide and conquer methods for functions of matrices with banded or hierarchical low-rank structure](https://arxiv.org/abs/2107.04337), Theorem 11, give operator-norm control of a specific algorithm from scalar polynomial approximation when the input is exactly banded. These differ in hypothesis and dependent quantity from \(E_m(g(A))\) for generally approximable inputs. Related references from the bibliographic search include Benzi–Boito, [Decay properties for functions of matrices over C*-algebras](https://doi.org/10.1016/j.laa.2013.11.027), and Bickel–Lindner, [Approximating the inverse of banded matrices by banded matrices](https://doi.org/10.1137/S0040585X97985224).

For clarity, the bandwidth upper estimate alone is a short consequence of existing tools. Set \(U(t)=\operatorname{diag}(e^{ijt})\) and \(\alpha_t(A)=U(t)AU(t)^*\). For a bandwidth-\(k\) approximant the orbit has trigonometric degree \(k\). Decompose \(A\) into the diagonal term, dyadic differences of approximants and final remainder as in the profile lemma. The first term is fixed. Bernstein on the differences gives
\[
  \sup_{|t|\le1/m}\|\alpha_t(A)-A\|
       \le C W_m(A).
\]
Functional calculus commutes with \(\alpha_t\), so the same modulus of the orbit of \(g(A)\) is at most \(C\Omega_{g,M_N}(W_m(A))\). Jackson convolution yields a bandwidth-\(m\) approximant with this order of error. This is the mechanism of the automorphism-group results cited above. Thus the general theorem should be foregrounded for filtrations with no given group realization, retaining the modulus in the original algebra. I did not locate that full statement or the precise fixed-bandwidth converse as a prior theorem in the sources checked.

## Independent check of the GNS argument

I also derived the block representation in gns.tex before seeing it. The norm estimate for a column gives the required state by finite separation, and Riesz gives a representing vector of norm exactly one because the functional has norm one. Orthogonal differences may be zero. Both triangular restrictions for the banded matrices follow from adjoint stability, including the last complement. The universal operator modulus is essential in this proof since the diagonal unitary of the block decomposition need not normalize the represented algebra.

The last averaging step can be shortened. At the single time \(t=\pi/(m+1)\), the two tested levels see phases \(1\) and \(-1\), so
\[
 2|\Lambda(g(A))|
  \le \|U_t\pi(g(A))U_t^*-\pi(g(A))\|
  \le C\Omega_g(W_m(A)).
\]
The Jackson average is also valid, with the prescribed degree and first moment.

The updated operator.tex and intrinsic.tex follow the two strengthened converse arguments above. In the first the simultaneous unitary change leaves \(S+T\) diagonal and the norms of both differences unchanged. In the second the GNS spectral second-moment bound is valid for every state extension of the character. Both verifications pass.
