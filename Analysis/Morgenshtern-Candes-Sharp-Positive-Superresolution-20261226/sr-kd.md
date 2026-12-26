# Independent audit of the higher-dimensional and transport sections

I checked the 206-line several.tex and 114-line transport.tex drafts. I find no substantive gap. I give a simplification of the localization step below that yields absolute numerical dependence on dimension, in particular \(B_k=O(k)\) and a polynomial base \(C_k\) for the box test or flat observation under all stated conventions. For continuous, mass-one and direct grid output the same argument allows \(B_k=O(\sqrt{k}\log(2k))\). For triangular observations there is a variant with \(B_k=O(k\log(2k))\) and polynomial base. Neither dimension dependence is claimed optimal.

## Quantifiers and terminology

The cube criterion should explicitly count **points of the support**, including for signed measures. The word “sites” evidently intends this, since the next clause says “supports”. Counting only atoms in an otherwise arbitrary measure would allow diffuse probability truths, making even noiseless recovery false. For example, Haar measure and a density \(1+\tfrac12\cos(2\pi(f+1)t_1)\) give identical low data. An axis-parallel cube means a product of circular arcs and allows crossing the period boundary. Its side is at most one by \(f\ge B_k r\). A partition into r sets with gaps strictly larger than the side implies the cube condition. The converse need not hold and is unused.

Morgenshtern, arXiv:2005.06756 §2.2.8 explicitly leaves the arbitrarily fine grid 2D extension to future work. Morgenshtern–Candès, arXiv:1504.00717 Definition 1 and Theorems 1–2 cover 2D discrete direct error and use a partition into separated colors. Their numerical lengths for direct error are smaller than any provided in this audit. The new result in several.tex addresses the former higher-dimensional question with a dimension-dependent density requirement and all fixed dimensions. The 1D sharp density threshold should remain separate from this theorem.

## Verification of several.tex

1. Lines 42–65. The rescaled torus has side \(\ell=f/(2br)\ge20\) with \(B_k=40b\). An original admissible cube has rescaled side 20. Each local cube of side four lies inside such a cube. The mesh lies in \([1,20/19]\), so half a mesh plus the total mollifier radius one stays strictly below two. This leaves room inside each coordinate chart. Convolution of the cell indicators with the same smooth probability preserves the partition of unity. Each derivative can be assigned to a different convolution factor, with integral norm cost at most \(C_k r\) per derivative through the prescribed order. No density or overlap factor depends on b or r.
2. Lines 66–97. Interpret the directional derivatives in \(h_j\) as acting on g's argument with y fixed in their direction vectors. The simplex relation follows by holding the weights of A fixed and integrating the split between a and y along the segment of remaining mass. The Jacobian already enters through the length of that segment. There is no missing j or \(1/j!\) factor. For an empty preceding list this is the fundamental theorem of calculus. Repeated telescoping gives exactly the stated formula even for coinciding sites, with all evaluations inside the convex chart. Under the normalization \(\|\partial^\lambda g\|_\infty\le r^{|\lambda|_1}\), expansion of each directional derivative costs at most \(3kr\) in absolute coefficient sum in centered coordinates, divided by \(j!\) for the simplex integral. The sum grows at most exponentially in r for each k. The remainder uses the d-th derivative, \(1/d!\) and the product of distances, as stated.
3. Lines 99–118. For \(n\le r\) truth points the doubled list gives a polynomial through degree \(2n-1\), and the error is bounded by a constant at most exponential in r times the product of the n squared Euclidean distances. This product is a nonnegative polynomial of degree \(2n\) with coefficient sum at most \((9k)^n\), and its integral on the localized truth vanishes. Positivity of the unrestricted comparator therefore bounds its integral by its coefficient sum times the moment discrepancy. No separation enters. Empty truth cubes use the zeroth moment. For two discrete supports, take \(d=|\mathrm{union}|-1\). In the final simplex term replace its last argument by the remaining site, retaining y in the direction vectors. Each earlier site still annihilates that term through one zero direction. At the last site the term has the correct value by the formula. This gives exact interpolation of degree d with the same coefficient bound, including \(d=0\). Signed real measures may be used throughout this latter argument.
4. Lines 120–137. A monomial and a sign can be chosen for each cube since the list is finite. Their sum with bumps has supremum at most \(2^s\), even without an overlap count, by nonnegativity of the partition. The low multiplier on the rescaled torus is the periodized Schwartz convolution at physical frequency \(br\), corresponding to Fourier indices \(|j_i|\le\lfloor f/2\rfloor\) in original coordinates. Its operator norm on continuous sup norms is bounded by the unperiodized integral norm. There is no missing power of the torus length if convolution and Fourier coefficients use consistent Haar normalization.
5. Lines 138–176. The extra monomials from \(\partial^\eta G\), \(|\eta|_1\le k+1\), are in the centered chart, keeping coordinates bounded by two. Their product with the moment monomial has derivatives of order j bounded by \(C_k^r(C_k r)^j\). Integrating by parts \(p=4r+2k+4\) times in the largest coordinate, using the compact support strictly inside the cube, gives the displayed estimate. Derivatives on \((2\pi i\xi/r)^\lambda\) need an absolute estimate by \(C_k^r u^{|\lambda|_1}\) for \(u=|\xi|_\infty/r\ge1\). Such an estimate follows directly by differentiating each coordinate monomial. One should avoid claiming a relative derivative estimate by the original value, which may be zero on a coordinate hyperplane. The wording in the draft is valid with this absolute majorant. Cutoff derivatives are uniformly bounded independently of \(b\ge2\). The radial integral is
\[
   r^k\int_{b/2}^\infty u^{-2r-k-5}\,du
       =\frac{r^k(b/2)^{-2r-k-4}}{2r+k+4}
       \le (C_k/b^2)^r .
\]
Here \(r^k\le C_k^r\) for fixed k. Inverse transformation and \(k+1\) integrations in a largest spatial coordinate give summable decay. All periodic copies of all lattice centers form a single separated infinite lattice. Thus summation costs only a k-dependent constant, absorbable into the base. The bound on the omitted derivative tail is uniform in \(\ell,r,b\) apart from the displayed factor.
6. Lines 178–194. For the omitted global test, insert the partition once and apply the local inequality to each term. The coefficients \(C_k^r\) from that inequality and the Fourier estimate multiply, leaving the same form \((C'_k/b^2)^r\), so a single b chosen from k alone gives absorption by \(M_*/2\). There is no dependence on the number of charts. Applying Bernstein in each coordinate costs \(2\pi H/(\ell r)=4\pi b H/f\) per derivative after the prescribed scaling. Grid extension of a unit sign test has supremum bounded by \((1+2/(N+1))^k\) because the translated product Fejér average factors. The \(K_{N-1}\) product reproduces the grid signs. Duality and the triangular inverse cutoff tensorize since \(N>2f\) in each coordinate. The triangle inversion may cost \(C^k\), permissible in the theorem as stated.
7. Lines 195–205. For \(m=\max(1,\lfloor f/(4B_k r)\rfloor)\), a single layer replicated by the m-comb has period \(1/m\ge4B_k r/f\) when \(m>1\). For \(m=1\) it is a singleton. Thus a cube of side \(B_k r/f\) contains at most one point of each layer, including after tensoring with the additional combs. The odd layers always number r and the even ones number r when \(s=2r-1\). At \(s=2r\) the unrestricted side is permitted \(r+1\). The extra combs have mass one, and hence do not change the high Fourier coefficient with all extra coordinates zero. Frequencies in each extra coordinate are multiples of m, with at most \(1+2f/m=O_{k,r}(1)\) low modes. This controls rectangular and triangular data and therefore also the small-box discrepancy. For necessity one may instead hold f fixed and take exactly one axial difference of spacing \(1/H\) with the other coordinates zero, summing finitely many low Fourier modes. The grid examples take N sufficiently large divisible by the comb denominator and step denominator. For direct error use \(1/N\) instead. If a forced CVX output is wanted in this latter one-block construction, each zero extra coordinate is forced by testing \(|e(t_j)-1|^2\), and the first coordinate then reduces to the one-dimensional uniqueness proof.

## Explicit dimension bounds via a replacement for the Fourier-tail estimate

The following variant replaces lines 51–57 and 120–183 of several.tex. It uses repeated positive smoothing and elementary second differences, with no Fourier-tail integration or summation over distant cubes. All occurrences of C below denote absolute constants that can change from line to line. Put
\[
 L=\lceil\log_2(k+1)\rceil,\qquad q=Lr,\qquad p=2r+2q.
\]
For the small-box test theorem and flat physical observation with continuous, mass-one or direct grid output one may take
\[
   B_k=C\sqrt{k}\,L,\qquad C_k=C k^4 L^2.
\]
For literal sampled \(K_N\) at \(H=N\) one may use \(B_k=Ck, C_k=Ck^5\) instead. For the triangular physical observation one may either keep this same \(B_k\) with the extra \(C^k\) multiplier cost, or take \(B_k=CkL\) with \(C_k=Ck^5 L^2\) by the separate variant below. These are explicit *orders*, with a sufficiently large absolute numerical C.

### 1. Quantitative local bound

The factor in (local) may be taken as \((Ck^2)^r\). Indeed the absolute coefficient sum of a j-th simplex term is bounded by \((3kr)^j/j!\). Sum over \(j\le2r\), using \(k^j\le k^{2r}\) and \(e^{3r}\) for the remaining sum. In the doubled-node remainder use \(\|y-x\|_1\le\sqrt{k}\|y-x\|_2\) in every direction. Its prefactor is at most \((\sqrt{k}r)^d/d!\le k^r e^r\). Multiplication by the coefficient sum \((9k)^n\) of the n-fold squared-distance product costs at most another \((9k)^r\). This proves the claimed base.

### 2. Control all localized tests before any smoothing

Take the partition in the draft, with p convolution factors, each a product across coordinates of a fixed one-dimensional smooth probability bump rescaled to radius \(1/p\). For \(|\alpha|_1\le p\),
\[
       \sum_i|\partial^\alpha\chi_i(y)|\le (Cp)^{|\alpha|_1}
\]
with absolute C. Indeed assign each derivative to a different factor, whose first derivative in the chosen coordinate has integral norm at most Cp independently of dimension. Convolve the cell indicators with the absolute values of all those factors and sum the indicators before integrating. Their sum is one almost everywhere. On the support of each partition factor, any signed centered monomial \(P_i\) of degree at most \(2r\) satisfies \(|\partial^\eta P_i|\le 4^r r^{|\eta|_1}\), by differentiation on a cube of radius two. Consequently for \(g=\sum_i\chi_iP_i\) and \(D=C_0 Lr\) with a large absolute \(C_0\),
\[
   U_j(g):=\max_{|\alpha|_1\le j} D^{-|\alpha|_1}
                    \|\partial^\alpha g\|_\infty
   \le 4^r\qquad(0\le j\le p).
\]
The multivariate Leibniz sum is bounded by \(4^r(Cp+r)^{|\alpha|_1}\), with no separate overlap or dimension count.

### 3. Use a high-order difference of a positive contraction

On each coordinate use the probability density \(J=K_d^2/\int K_d^2\), with \(d=\lfloor f/4\rfloor\). Its degree is at most \(\lfloor f/2\rfloor\) and \(\int \|t\|_{\mathbb T}^2J(t)\,dt\le C/f^2\). Indeed \(K_d\lesssim\min(d,1/(d\|t\|_{\mathbb T}^2))\) and \(\int K_d^2\asymp d\) by Parseval. Let P be convolution with the product of these probabilities in the original variables, acting on functions of \(y=\ell t\). It is a contraction in every \(U_j\). By symmetry and the second difference bound in one coordinate, then telescoping the product,
\[
      U_j((I-P)u)
        \le Ck(\ell D/f)^2 U_{j+2}(u)
        \le (C kL^2/b^2)U_{j+2}(u).
\]
For one factor the second difference at step \(\ell t\) costs \(\ell^2\|t\|_{\mathbb T}^2\) times the sup norm of the second derivative. The other factors are contractions and commute with all derivatives, which proves the stated bound even for mixed derivatives.

Take \(S=I-(I-P)^q\). The expansion uses only positive powers of P, so S maps to the required frequency box and \(\|Sg\|_\infty\le2^q4^r\le(Ck)^r\). Applying the previous estimate q times gives
\[
  \max_{|\alpha|_1\le s}r^{-|\alpha|_1}
     \|\partial^\alpha(g-Sg)\|_\infty
  \le 4^r(C L)^{2r}(CkL^2/b^2)^{Lr}.
\]
There are exactly enough derivatives since \(s+2q\le p\). Multiplying by the quantitative local factor, the total error in testing \(\sigma\) is at most
\[
     [\,C k^2 L^2(C kL^2/b^2)^L\,]^r M_*.
\]
Taking \(b=C_1\sqrt{k}L\) with sufficiently large absolute \(C_1\) makes this at most \(M_*/2\) since \(k\le2^L\) and \(L\le2^L\). Thus \(M_*\le(Ck)^r\mathcal E_{\lfloor f/2\rfloor}\).

### 4. Output constants

Since \(N>2f\ge80br\) and \(b\gtrsim\sqrt k\), the translated product Fejér test costs at most \(\exp(Ck/f)\), which would grow faster than a polynomial if estimated by this route near \(f\asymp\sqrt k\). This factor occurs **only at \(H=N\)**. For continuous output or \(H<N\) it is one. For direct grid error at \(H=N\) it is also one by the \(K_{N-1}\) sign test. Therefore, for these conventions the final constant base is at most
\[
        (Ck)\,(Ck^2)\,(Cb^2)\le C k^4 L^2.
\]
For the literal sampled kernel \(K_N\) at \(H=N\) retain the additional factor \((1+2/(N+1))^k\), or normalize the sampled kernel to mass one. Choosing \(B_k=Ck\) uniformly ensures this factor is bounded even in the literal convention and satisfies the required lower bound on b since \(L\lesssim\sqrt k\). The same calculation gives \(C_k=Ck^5\). The endpoint mass issue is genuine under the literal unnormalized convention. For \(r=1,\mu=\delta_0,\nu=0,N=2f+1\), the low weak discrepancy equals one and the product high mass is \((1+2/(N+1))^k\). With \(f\asymp\sqrt k L\) this exceeds every polynomial in k.

### 5. Polynomial dimension dependence for physical triangular observation

In the same construction replace P by \(A_f^2\), where \(A_f\) is convolution with the product Fejér kernel in the original variables. For each coordinate the symmetric second difference of a rescaled function is bounded in the \(U_j\) seminorm by \(C\min(1,(\ell D\|t\|_{\mathbb T})^2)\,U_{j+2}\). Integration against \(K_f\) gives at most \(C\ell D/f\) since \(K_f(t)\lesssim 1/(f\|t\|_{\mathbb T}^2)\) and the integrand vanishes quadratically. Telescope products and use \(I-A_f^2=(I+A_f)(I-A_f)\) to get
\[
       U_j((I-P)u)\le(C kL/b)\,U_{j+2}(u).
\]
Set \(b=C_1kL\) so that \([C k^2 L^2(C kL/b)^L]^r\le 1/2\) uniformly. There is no need to invert the triangular multiplier. In each summand \(P^jg\) of S, \(j\ge1\), write
\[
     \int P^jg\,d\sigma
      =\int (A_f^{\,2j-1}g) (A_f\sigma).
\]
The test factor has sup norm at most \(4^r\) by positivity and mass one. Both factors on the right have degree at most f per coordinate, so the identity also holds by grid averaging for \(N>2f\). This is why the smoothing operator was squared. The total coefficient cost remains at most \(2^q4^r\), giving the advertised bound with \(C_k=Ck^5 L^2\) and \(B_k=CkL\).

The bounds in the introduction to this variant for the smaller \(B_k\) should therefore be read with the \(H=N\) qualification in point 4. In either construction, choosing \(L=\max(1,\lceil\epsilon\log_2(k+1)\rceil)\) reduces the contribution \(2^{Lr}\) to \((C k^\epsilon)^r\) at the cost of constants depending on \(\epsilon>0\) in the choice of b. With the larger side constant \(B_k=C_\epsilon kL\), both operators then allow \(C_k=C_\epsilon k^{4+\epsilon}L^2\).

## Transport audit

The sharp clipped cost bound is valid in both support settings and for both observation operators. The constants here are allowed to depend on r. I checked the following points separately.

* The charts of several.tex with \(k>1\) control \(\sum_i D_i\) by the local test bound and sum of discrepancies because \(r\ge1\). In dimension one the proposed length \(8f/r\) exceeds 20 by the main hypothesis. Cube diameter four there gives original arc length \(r/(2f)<\kappa r/f\), thus at most one point per color. The bump support lies compactly inside each local chart, so products with local smooth functions can be extended by zero. Finite sums of signed near-maximizers recover the sum of \(D_i\) by sending the total approximation error to zero at each fixed f. The overlap, Leibniz rule and scale conversion \(\ell/T=8\) give the needed derivative bound independent of f and of the number of charts. The lower test subband for the triangular case controls these smooth tests directly, independently of whether their own Fourier spectra have compact support.
* The constant test controls each mass imbalance. Proportional trimming discards at most \(D_i\) in each pair and alters every normalized test integral by at most \(D_i\). Any remaining pair with one mass zero has both masses zero. In the one-sided case the retained truth \(\rho_i\) is supported on \(1\le n\le r\) points of the chart. For \(d=\min_{x\in\mathrm{supp}\rho_i}\|y-x\|_\infty\), \(d^{2r}\le 4^{2(r-n)}\prod_x\|y-x\|_2^2\). The test polynomial has bounded derivatives through order \(2r\) on the chart, vanishes on the truth, and hence integrates against \(\eta_i\) to at most \(C D_i\). Nearest-site projection is a measurable choice on the finite list. Projection cost is already at the desired power.
* The minimum spanning tree may use local maximum distance. Removing an edge of length h separates the two components by at least h, since any shorter crossing edge would strictly improve total length. The stated smoothed indicator can be formed on Euclidean space in the local chart before restricting to the cube. Convolving with a probability bump of radius \(h/8\) gives value one within \(h/4\) of U and zero within \(h/4\) of V. As \(0<h\le4\), a bound \(C h^{-s}\) controls all derivatives through s, including the function itself, with a factor \(4^s\) absorbed in C. The crucial test comparison is valid because **the endpoint of every projection lies in U or V**. A projection of length \(<h/4\) leaves the cutoff unchanged. Longer moves total at most \(C h^{-s}D_i\) by Markov's inequality. This avoids losing a power through a first-derivative bound.
* The edge excess is the unique net flow needed across that cut. Orient edges by the sign of excess. Flow conservation at vertices follows from the identity for masses of the rooted subtrees. The graph is a finite tree, so paths from surplus to deficit decompose this flow without cancellation or cycles. The power cost of a path is at most \((2r-1)^{s-1}\) times the sum of the s-th powers of its edge lengths. Summing and using the cut bound over at most \(2r-1\) edges gives \(C D_i\) total. For a singleton the entire mass matches with zero cost. Joining the nearest-site projection costs a further factor \(2^{s-1}\) at most in the concatenated power inequality, allowed here.
* Under the coordinate conversion the clipped s-th power is bounded by \((f/\ell)^s\) times the local s-th power, with \(f/\ell\) depending only on fixed parameters. The partition gives the correct total marginals when trimmed and discarded parts are reassembled. Total discarded mass agrees on both sides since the original measures are probabilities and each retained pair has equal mass. Its arbitrary matching costs no more than that mass, bounded by \(\sum_iD_i\). At \(\beta<s\) Jensen applies to a probability coupling and at \(\beta>s\) monotonicity uses the unit clipping. The same coupling works simultaneously for all powers.
* For \(\beta\le s\), normalize the alternating difference to unit mass on either signed part by \(2^{1-s}\). At fixed sufficiently large f the low discrepancy is \(O_{k,r,f}(h^s)\) for either operator. When h tends through reciprocals of large integers, both parts satisfy the required support counts in their respective cases and every pair of opposing sites has distance at least h, including wraparound for sufficiently small h. Thus any coupling costs at least \((fh)^\beta\). For \(\beta>s\), choose the additional point at distance \(1/2\) along one coordinate and take f sufficiently large relative to the fixed density constant and r. Both distributions then satisfy even the two-support condition when \(r=1\). Exactly \(\epsilon\) mass must move clipped distance one and the discrepancy is \(O_f(\epsilon)\), ruling out any exponent exceeding one. No positive minimum gap at the target scale is presumed in these transport examples.
