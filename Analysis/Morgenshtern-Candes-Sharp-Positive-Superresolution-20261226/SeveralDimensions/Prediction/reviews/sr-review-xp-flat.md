# Review of the rational Hankel extension, spectral multiplicities and final decision

26 December 2026. I examined the several-dimensional Fourier prediction manuscript at the following SHA-256 prefixes. The principal proof files are flat.tex (cb43f6832c51), spectrum.tex (9b244daa8dd9), and finish.tex (9072d944c8fa). The surrounding statements and lemmas are in paper.tex (7ad8ab4dcca3), local.tex (06ce224453b0), charts.tex (11c06922912b), moderate.tex (7fca8d692158), and small.tex (71b440c7ae16). Line numbers below refer to those files.

I contributed earlier work on the polynomial solver, mask approximation, and a different extension argument using univariate projections. This report is an internal mathematical review. The new argument comparing the **dimension** of each invariant space with the number of nearby sites is stronger than a bound on the nilpotent order alone. I examined this comparison separately, including the case of a nondiagonalizable local algebra and badly conditioned spectral projections. I have not assessed priority or obtained external peer review.

## Assessment

I find no substantive mathematical gap in the rank, spectral, or switching arguments. The two most consequential checks are as follows.

* The restriction of \(Q(T)\) to a joint generalized eigenspace admits a quantitative inverse in the ambient Euclidean norm on that space. No change to a Jordan basis, no bound on a spectral projection, and no assumption of normality is needed. If the true matrix has too small a rank, its kernel must meet that space. The comparison error is smaller than the lower bound on every unit vector in the space. This controls the actual dimension, including for a local algebra requiring several generators.
* Rejection of the rational candidate at small noise gives a lower bound on the noise by reading one Fourier coefficient at the enlarged cutoff. For large noise, acceptance changes the approximate result by less than the noise in every target norm. The two tests are compatible with one simultaneous choice for all norms, cutoffs and admissible interpretations of the data.

Two minor expository clarifications would help. In flat.tex lines 45–51 state explicitly that \(Y'\) is only defined on the observed monomial box while \(Y^0(p)=\mu(X^{-f\mathbf1}p)\) is defined on all polynomials. The later auxiliary columns use that larger domain. In spectrum.tex line 109 explicitly take the Euclidean norm inherited from \(\mathbb C^{R_0}\) on \(E_w\), which makes the independence from basis conditioning immediate. These are the interpretations already used in the proof.

## 1. The rank test and commuting shifts

### Interpolation, flat.tex lines 3–41

The choice \(B_k=64b\) allows \(F_0=\lfloor(f-1)/2\rfloor\ge f/4\ge4br\), and the charts at \(F_0\) have side at most \(16br/f\). Multiplying any measure \(\lambda\) on the true sites by \(X^{F_0\mathbf1}\) preserves its support. Its flat low coefficients are \(\lambda(X^{F_0\mathbf1+j})\), with all indices in \(D\), including for even \(f\). The coefficient of index \(\gamma-F_0\mathbf1\) of the enlarged Fejér image has gain at least \(2^{-k}\). Thus the lemma at \(p=1\) and the low coefficient sum yield the advertised bound for every complex \(\lambda\).

This has the exact dual consequence needed here. Define a functional on the subspace of vectors \((\lambda(X^a))_{a\in D}\) by the value \(\lambda(X^\gamma)\). The inequality makes it well-defined, even before any rank assertion. Extend it in the maximum norm to the whole coordinate space. The dual coefficient sum is bounded by the same constant. Testing on each point mass gives the identity on all sites simultaneously. There is no cost from nearly dependent columns. For \(|\gamma|_\infty\le A\), \(h\le 4A\), and the logarithm of this bound is \(O_k(A\log(2A))<A^4\) after the stated choice of the effective constant.

For unrestricted \(\gamma\) the same reasoning gives existence with a bound that may depend on \(\gamma\). Consequently all polynomial restrictions on the finite true support belong to the span of the \(D\)-monomials. For each site one may form a polynomial vanishing at every other site by selecting one separating coordinate per other site and multiplying the corresponding linear factors. This proves \(\#\mathcal S\le f^k\), independent of the numerical conditioning of that interpolation problem. The stability lemma used here was proved from local jet interpolation and a filter contraction before the rational section. There is no dependence on the final algorithm or the rank test.

### Four types of rank checks, flat.tex lines 43–90

The shift by \(f\mathbf1\) turns the observed box into \(\{0,\ldots,2f\}^k\). Dividing triangular gains loses at most \((f+1)^k\) entrywise. A zero full matrix forces every observed coefficient to be zero because \(F+F\) is the entire shifted box. In this case the zero candidate has error controlled by the stability lemma on the negative truth, as claimed.

For \(E=D+e_j\), the exponents to be represented before multiplying by \(X_j\) are \(a-e_j\), which can be negative on the \(j\)-th axis. The interpolation lemma allows all such indices. For \(E=D\) no shift is needed. With the rows of \(V_E\) indexed by \(F\), the congruence \(H_F^0=V_EH_E^0 V_E^{\mathsf T}\) uses the same coefficient identity in each factor. Complex symmetry is crucial. A conjugate transpose would be wrong. Each row has absolute sum at most \(2^{A^4}\). Each entry of the difference between the rational matrices in the comparison is bounded by
\[
                 (1+2^{2A^4})(f+1)^k\delta .
\]
Converting to Euclidean operator norm costs at most \(\#F\le A\). This fits \(2^{A^5}\delta\), without a factor depending on a true weight.

The proposed common denominator works in the triangular case because each factor \(f+1-|\gamma_j|\) divides \((f+1)!\). The product of the input denominators costs at most \(B\) bits and the additional factorials cost at most \(k(f+1)\log_2(f+1)\) bits. Clearing all entries needs at most \(A^3\) bits. The cleared entries have modulus at most \(2^{A^4}\). For a square submatrix of size \(d\le A\), every determinant or cofactor of the cleared matrix has modulus at most \(d! 2^{d A^4}\). Nonzero determinants have modulus at least one. Restoring the denominator in the inverse gives operator norm at most \(2^{A^6}\), with room for the dimension factor.

A nonsingular rank-size minor need not be principal here. Restrict both matrices in the comparison to that minor. Any lower-rank competitor has a right kernel vector of norm one. Applying the difference to it costs at least \(2^{-A^6}\), contradicting \(2^{A^5-P}\). The upper and lower rank bounds then agree since \(H_E\) is itself a submatrix of \(H_F\). This argument applies independently to the inner box and every translated inner box.

### Shift construction, flat.tex lines 92–133

If columns \(I\) of \(H_D\) are a basis, the corresponding rows span its row space by transpose symmetry. A combination of columns \(I\) vanishing on rows \(I\) therefore vanishes everywhere, proving nonsingularity of \(G\). This remains valid for indefinite complex symmetric forms, including ones with isotropic vectors. Since the rank of \(H_F\) is the same, \(G\) is also a full-rank minor there. Its column reduction gives the identity
\[
                    v_a^{\mathsf T}Gv_c=Y'(X^{a+c})
                         \quad (a,c\in F).
\]
For the shifts \(G T_j\) has entries \(Y'(X^{i+i'+e_j})\), symmetric in \(i,i'\in I\). For \(c,c+e_j\in F\) we therefore have
\[
  v_i^{\mathsf T}G T_jv_c
    =v_{i+e_j}^{\mathsf T}Gv_c
    =Y'(X^{i+c+e_j})=v_i^{\mathsf T}Gv_{c+e_j}.
\]
The basis and nondegenerate pairing give the shift rule. For \(j\ne l\), \(i+e_j+e_l\in F\), so both orders of applying shifts agree on every basis vector. The translated rank condition implies that the \(v_c\) for \(c\in D+e_j\) span all of the quotient. They lie in the image of \(T_j\), proving invertibility. The induction \(v_c=T^c v_0\) stays inside \(F\).

The offset in the extension is correct. On the measured box, split \(\gamma+f\mathbf1=a+c\) with \(a,c\in F\), and move \(T^a\) through the pairing by transpose symmetry. The result is the unweighted observed coefficient. Negative powers required for other indices use invertible rational matrices. With one denominator for each matrix or inverse, a product of \(O(k(H+f))\) factors has a denominator dividing the product of their denominators. The numerator bit bound follows by expanding matrix paths, with only the logarithm of their number entering. There are polynomially many output indices at fixed dimension.

## 2. Rigidity near the true support

### Comparison with true Hankel matrices, spectrum.tex lines 20–66

Let \(G_c\) be the cleared \(G\). Each shift column is \(G_c^{-1}\) times a cleared column, using exactly the same common denominator. Its coordinates are ratios of Gaussian integer determinants. A common positive denominator is \(|\det G_c|^2\). The bound \(d!2^{d A^4}\) above puts this denominator and the cleared shift entries below \(2^{A^7}\). In particular \(\|T_j\|\le2^{A^8}\). The entries of the true columns can be large individually. On \(F\) only the **difference** \(b_a-v_a\) is estimated, using the error of monomial measurements and the inverse bound, at cost at most \(2^{A^7}\delta\).

For \(\gamma\ge0\) of total degree at most \(A\), the same coefficients \(c_a\) represent the two columns in lines 38–39 because the underlying pointwise identity may be multiplied by each further test and by \(X_j\). Every \(a+e_j\) stays in \(F\) for \(a\in D\). The difference after one shift is
\[
 b_{\gamma+e_j}-T_jb_\gamma
  =\sum_{a\in D}c_a\big((b_{a+e_j}-v_{a+e_j})
                                  -T_j(b_a-v_a)\big).
\]
Consequently its norm is at most \(2^{A^4}(1+2^{A^8})2^{A^7}\delta\le2^{A^9}\delta\). A path of at most \(A\) steps contributes at most another \(A\) terms and a product of norms bounded by \(2^{A^9}\). This is within \(2^{A^{11}}\delta\), including the initial discrepancy.

For \(j\in I\), the \(j\)-th column of \(M_Q\) is \(G\sum_\gamma Q_\gamma b_{\gamma+j}\). The corresponding column of \(G Q(T)\) is \(G\sum_\gamma Q_\gamma T^{\gamma+j}v_0\). Every required total degree is at most \(kf+f^k\le A\), since the comparison uses the true functional on all polynomials. The coefficient sum \(2^A\), the factor \(\|G\|\le2^{A^5}\), and a dimension factor at most \(\sqrt A\) fit inside the bound \(2^{A^{13}}\delta\). For each true site, its contribution to \(M_Q\) is a scalar times the outer product of its monomial column with itself. The scalar includes \(Q(X(t))\), so only sites where that value is nonzero can contribute rank. This is the point at which killing a specified subset, rather than all sites, allows a dimension bound.

### Separation and unit modulus, spectrum.tex lines 68–94

The spectra of the two Kronecker matrices follow from triangularizing the coordinate shift and, for the second matrix, its complex conjugate. No diagonalizability assumption is made. The second spectrum includes \(\lambda\bar\lambda-1\), which is exactly the number needed to force a unit modulus after proximity has been proved. Both matrices have size \(d=R_0^2\le A^2\). The first has denominator dividing \(D_1\), so \(D_1^2\) clears both. Their norms are bounded by \(2^{A^9}\). If zero has algebraic multiplicity \(q\), the coefficient of \(x^q\) in the characteristic polynomial is up to sign the product of all nonzero eigenvalues with algebraic multiplicity. Multiplying by \(D_1^{2d}\) gives a nonzero Gaussian integer. Bounding all but one factor by \(2^{A^9}\) therefore gives the stated bound for any nonzero eigenvalue. The exponent loss is at most \(2A^9+A^{11}<J_0\). When the spectrum consists only of zeros the conditional assertion is vacuous.

Two distinct joint labels differ in at least one coordinate by more than \(2^{-J_0}\), and \(2\rho<2^{-J_0}\). Hence their assigned true-site sets are disjoint even if some coordinate projections coincide. No assertion of unit modulus has been used at this stage.

### Dimension comparison, spectrum.tex lines 95–125

Successively decomposing by generalized eigenspaces works since all other commuting shifts preserve each space obtained. Their intersections form a direct sum. For one joint block, every unassigned true site has some coordinate at chord distance at least \(\rho\), including equality. The chosen polynomial \(Q\) has degree at most \(\#\mathcal S\), coefficient sum at most \(2^{\#\mathcal S}\le2^A\), and vanishes on all those sites. An empty product is one. Extra zeros among assigned sites only decrease the rank of \(M_Q\).

Each factor restricted to \(E_w\) is \(\lambda I+N_j\) with \(|\lambda|\ge\rho\) and \(N_j^{R_0}=0\). In the inherited Euclidean norm its inverse is
\[
        \sum_{a=0}^{R_0-1}(-1)^a\lambda^{-a-1}N_j^a .
\]
Its norm is at most \(R_0\rho^{-R_0}(1+\|N_j\|)^{R_0-1}\). The estimate \(\|N_j\|\le2^{A^8+1}\) uses \(|w_j|\le\|T_j\|\) and the restriction to an invariant subspace. It does not use a bound on an eigenvector matrix. There are at most \(A\) factors, so the logarithm to base two of the product of these inverse bounds is at most
\[
             A\log_2 A + A^2 J_0^2 + A^2(A^8+2) < J_0^3 .
\]
Thus \(Q(T)\) on \(E_w\) has minimum gain at least \(2^{-J_0^3}\). Multiplication by \(G\) on the entire ambient space has minimum gain at least \(2^{-A^6}\). If \(\dim E_w>\#\mathcal S_w\), then \(M_Q\) restricted to \(E_w\) has nontrivial kernel by its global rank bound. A unit vector there contradicts the comparison since \(A^{13}-P<-A^6-J_0^3\). This proves the dimension claim, also excluding a nonzero block with no assigned site. In particular every \(w\) lies within \(\rho\) of some true point in each coordinate. It follows that \(\big||w_j|^2-1\big|\le(2+\rho)\rho<2^{-J_0}\), and the second Kronecker estimate forces exact unit modulus.

This proof controls the dimension even when the largest nilpotent order of a single generic linear combination is strictly smaller. For example a four-dimensional algebra with independent square-zero generators \(U,V\), \(UV\ne0\), has all cubic products zero. The maximal single-combination nilpotent order is only three. The comparison above still charges four true sites to such a block. A proof using only a scalar minimal polynomial would need more work to obtain the same dimension claim.

### Jets and the geometry, spectrum.tex lines 127–168

The common kernel argument by successive restriction and then quotient gives a common strictly upper triangular basis for the centered shifts. Products of \(d_w=\dim E_w\) such matrices vanish. On each block the binomial identity therefore applies to arbitrary integer powers by a finite nilpotent expansion. Substituting \(\gamma+f\mathbf1\) costs only a fixed scalar \(w^{f\mathbf1}\) and shifts the polynomial arguments. The degree remains below \(d_w\). Since \(w=X(t_w)\) with \(t_w\in\mathbb T^k\), each monomial factor in \(\gamma\) is obtained by applying the corresponding derivative to \(X^\gamma\), with powers of \(-2\pi i\). The complex jet coefficients need no norm bound.

A chart of side \(2/n\le4br/f\) enlarged by \(\rho/4\) on each side has side at most \(4br/f+\rho/2<64br/f\), since \(A\ge f\) and \(\rho\) is much smaller than \(1/f\). The coordinate chord inequality gives the required enlargement across any torus seam. The sum of \(d_w\) over all spectral sites in the chart is at most the number of true sites in the enlargement, by the disjoint allocations and the dimension comparison. This is at most \(r\). Adding the true measure contributes at most another \(r\), including coincidences. The residual meets the jet lemma. Exact low agreement of the extension gives low image \(z\), with the same triangular or flat gains, and hence the claimed bound through \(4H\).

## 3. The final choice and matching lower bounds

### Decision and Fourier RMS, finish.tex lines 3–42

The moderate precision \(q=2P^3\) is polynomial in \(H\) and the input size for fixed \(k\). Its degree is large. The log of \((2f+1)^k\max|y_\gamma|\) is at most \(B+O_k(\log(2f+1))\) when nonzero. The log of the amplification through \(4H\) is \(O_k(A^2)\). The entire additive error is therefore at most \(2^{-P^3}\). Rational squared-modulus comparison implements the stated test exactly, including equality.

If \(\delta>2^{-P}\), then \(\|z\|_p\ge\delta\) by a single Fourier coefficient. The acceptance cost on any image through \(2H\) is at most \((4H+1)^k2^{-P^2}\) by summing the coefficient differences. If \(\delta\le2^{-P}\), the rational candidate always satisfies the correct estimate. On rejection in this regime, reading a discrepant coefficient at \(4H\) is legitimate because both full candidates are available there. The minimum gain for indices through \(2H\) exceeds \(2^{-k}\). The inequality of lines 25–28 follows by the triangle inequality and enlargement of the exponential constant. Thus on rejection \(\|z\|_p\) is at least \(2^{-P^2-O_k(A^2)}\), absorbing the additive term for every \(p\). Exact rejection at zero noise is impossible. The output through \(2H\) preserves every asserted spatial inequality there. Finally the gain at \(2h\) through \(h\) and Parseval give the displayed factor \(((2f+1)/(2h+1))^{k/2}\), canceling the extra spatial exponent after absorbing \(2^{2r-1+k/2}\).

### Sharpness, finish.tex lines 44–113

For \(h\ge8r\) the difference of order \(s=2r-1\) uses \(2r\) distinct sites with \(r\) in each sign. In the copy case \(d=(K+1/2)/f<1/8\), and the first-axis span is at most \(2r/h\). Distinct copies are farther than \(B_k r/f\) apart along some axis since \(K\ge(B_k+6)r+24\). Even the total first-axis span is less than \(1/2\), excluding a shorter gap across the torus cut. All copy weights are positive.

The copy multiplier is \(2e(-jd)(1+\cos(2\pi jd))\), with zeros at both low endpoints. Derivatives of the difference factor in \(j/f\) retain the gain \((f/h)^s\), since a differentiated first-order difference contributes a factor \(f/h\) and an undifferentiated one is \(O(f/h)\). The second derivative for \(s=1\) is still within this bound. The factors polynomial in \(s\) and \(fd\) are absorbed at fixed dimension. After extension by zero, continuity and piecewise second derivative control bound the absolute sum of second differences by the displayed \(O(1/f)\) factor. Tensoring the resulting one-axis kernels yields the low image bounds. The same bounds in the one-copy case cost only the factor \((2f+1)^k\) with \(f=O_k(r)\).

In the copy case the integer mesh in \(jd\) sweeps at least \(d(h/8-2)>2\). A length-\(1/6\) favorable subinterval contains at least \(\lfloor1/(6d)\rfloor\ge1/(12d)\) mesh points. Whole periods therefore supply a positive fraction of the available frequencies. On the first axis \(j/h\in[1/8,1/4]\) gives the stated sine lower bound. Parseval and the total variation and kernel supremum bounds yield the lower \(L^p\) estimates by Hölder with exponent \(p'\), including both endpoints. For smaller \(h\) the point-mass comparison has bounded ratio \(h/f<8\) and \(f=O(r)\), sufficient after adjusting the exponential base.

The observations of the constructed measures need not be rational. The lower argument selects one common rational input arbitrarily close to their midpoint. Its perturbation in every low image norm is bounded by the sum of the coefficient perturbations. It can be chosen smaller than any fixed positive multiple of \((f/h)^s\), simultaneously preserving the RMS and all spatial upper bounds on the two input errors. No continuity of the estimation algorithm is required. For either chosen loss at least one of the two truths has the requisite large error by the triangle inequality.

## 4. Supporting estimates and checks

* **local.tex.** The simplex formula uses volume \(1/j!\). Vanishing to the listed multiplicities follows from the product bound on the remainder and Taylor's theorem, which also works on a closed cube by restricting to interior directions. \(C^d\) suffices and all jet tests have this regularity. The Markov mesh has nearest distance \(1/(4kM^2)\) per coordinate, so the claimed loss is at most \(1/4\). The LP is linear in the unknown matrices. Its right products have degree at most \(2r-1\), and the polynomial quotient after the affine simplex substitution has degree at most \(M-r\). This last inclusion prevents truncation errors from entering the annihilating identities. No positivity assumption on the computed moments enters.
* **charts.tex.** The Bernstein plateaus annihilate the first \(J\) endpoint derivatives. The difference representation of the derivatives gives the low estimates independently of \(J\). The product probability kernel has first weighted moment \(O_k(1/F)\), and the independent-shift formula spends \(r\) derivatives in addition to the required \(s\). These bounds are independent of the subsequently chosen \(b\). The local-to-global jet proof uses the pointwise and integrated estimates with the same matrix of summable chart weights. Multiplication by a mask preserves jet orders. The factor \(F/n\le2br\) enters only the final constant.
* **moderate.tex.** The Fourier tail for the chart tests uses the derivative bound through \(J\) in a single maximum-frequency coordinate. The polynomial factors in \(J\) and \(J/r\) are absorbed by the exponential tail for the indicated \(J\). Taylor truncation after changing to local variables works for either sign of frequency. Its normalized derivative cost \((1+V/r)^s\le e^{2V}\) is absorbed by increasing the constant multiplying \(V+J\). The feedback error on each chart is split before estimating. The term involving the actual unknown measure uses the jet estimate with the **initial local low moments**. It never uses a bound on variation or individual amplitudes. The matrix of ones has norm \(n^k\), and the factor \((2H_0+1)^k\xi n^k\) at the output is still \(O_k(2^{-q} C_0^{-r})\). Rational meshes, rational mask coefficients, polynomial guard precision and fresh rounding support the bit claim.
* **small.tex.** The two signs of the rational parametrization of a semicircle cover the whole circle. The angular derivative of this parametrization is at most two, so the proposed mesh is norming for the Laurent box. Subtracting at a unit coordinate and dividing a negative monomial by \(X_j-a_j\) preserves the original Laurent box. The annular maximum bound therefore iterates. All shifted products in the LP lie in the common moment box of radius \(2H+2r\). A common exact comparator is feasible at every cutoff, with rational complex sampling entries and polynomially many constraints. Some output functional coordinates outside the requested box can be free. A feasible rational LP bounded below in its objective still has a polynomial-bit optimum.

## 5. Reproducible checks of the algebraic implementation

I ran the supplied optimized exact-arithmetic script against its receipt. The comparison produced no differences. I also tested a rank-six example consisting of two distinct joint points, one with a quadratic polynomial in the frequency variables whose associated block has dimension four, the other with a linear polynomial whose block has dimension two. All 529 extrapolated and observed entries in each of the two gain models agreed with the independent generating formula. Taking sixth powers of the centered shifts yielded nullities four and two for each axis. These checks concern the flat-algebra code only. They do not test the tiny-noise hypothesis, the LP or the complete combined procedure.

Run the following from the directory containing flat.py.

~~~sh
python3 -OB flat.py | diff -u flat.txt -
python3 -B - <<'PY'
from flat import Flat, G, indices, mm, gain, identity, eliminate

a, b = G(3,4,5), G(-5,12,13)
c, d = G(-12,-5,13), G(-3,4,5)

def truth(j, k):
    return (a**j * b**k * (2+j+3*k+2*j*j+4*j*k+7*k*k)
            + d**j * c**k * (1+2*j+k))

f = 4
for triangular in (False, True):
    y = {t: truth(*t) * (gain(t,f) if triangular else 1) for t in indices(2,f)}
    model = Flat(y, 2, f, triangular)
    assert model.rank == 6
    assert all(value == truth(*t) for t,value in model.box(11).items())
    U, V = model.T
    I = identity(model.rank)
    for z, T, dim in ((a,U,4), (b,V,4), (d,U,2), (c,V,2)):
        D = [[x-z*i for x,i in zip(xs,rs)] for xs,rs in zip(T,I)]
        K = I
        for _ in range(6):
            K = mm(K,D)
        assert model.rank - len(eliminate(K)) == dim
    print("passed", triangular)
PY
~~~
