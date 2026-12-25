# The arithmetic Shub comparison is reversed in dimension two: exact convex and stochastic orders for both determinant components

Blake Stone · AI-assisted mathematical candidate, 25 December 2026. Priority preliminary; no human referee or formal verification.

## Source and statement

Joshua Paik, *The Single Ring Theorem and a Question of Shub*, arXiv:2509.10358v1 (12 September 2025), Conjecture 1.1, equations (1)–(3), proposes a comparison of averaged products of the leading eigenvalue moduli under Haar left rotations in SO(d) with averaged k-dimensional volume distortion, and conjectures that its constant can be one. We consider the arithmetic part (1), together with the unit constant in (3), in the first nontrivial dimension d=2, k=1. The paper subsequently uses the norm of Av for its k=1 right-hand side, e.g. Theorems 1.3–1.5, and that is the intended distortion considered here. The displayed Gram-determinant notation in Conjecture 1.1 appears to omit the square root; interpreted literally, it has mismatched homogeneity even under scaling. Our result is not based on that ambiguity: it strictly disproves even the dimensionally consistent norm interpretation on determinant-one real matrices. It also strictly disproves the literal squared-norm arithmetic inequality for the same counterexamples.

The earlier Dedieu–Shub and Burns–Pugh–Shub–Wilkinson question concerns **logarithmic Lyapunov exponents**, not this arithmetic strengthening. In particular Avila and Bochi (2002) proved the equality of the relevant logarithmic averages for SL(2,R). We use that equality with credit and independently recover it by elementary integration. We do not claim a disproof of the original logarithmic question nor a negative answer for Haar O(2) itself. Indeed the answer on O(2) is positive.

**Theorem.** Let M be any invertible real 2×2 matrix, R Haar on SO(2), O Haar on O(2), and v uniform on the unit circle. Put

  c=|det M|^(1/2),  ε=(1/2)log(s₁(M)/s₂(M))≥0,
  L=log(||Mv||/c),  X=log(ρ(RM)/c),  Z=log(ρ(OM)/c),

with s₁≥s₂ its singular values. If ε=0 all these random variables are zero. If ε>0, the following statements hold.

1. For det M>0, X is smaller than L in convex order, strictly for every strictly convex test function. In particular, for every real r≠0,

   E[ρ(RM)^r] < E[||Mv||^r].

   The logarithmic expectations are equal and both are log c+log cosh ε. Thus Paik's conjectured arithmetic inequality with constant one is reversed for EVERY nonconformal M in SL(2,R), not merely for an isolated numerical instance. The universal unit constant in Conjecture 1.1(3) is false already in d=2,k=1.

2. For det M<0, X strictly stochastically dominates L, in the sense of a strict tail difference on a nontrivial interval. Consequently E[ρ(RM)^r]>E[||Mv||^r] for r>0 and the inequality reverses for r<0.

3. For either determinant sign, the entire normalized Haar orthogonal spectral-radius law has the simple identity

   Z =_law max(L,0),   equivalently   ρ(OM) =_law max(||Mv||,c).

   In particular the positive-moment arithmetic comparison is true, strictly unless M is conformal, for Haar O(2), and reversed for negative powers. This gives the exact orientation-component distinction.

We also give the first nonzero local difference: for fixed r≠0 and M=diag(e^ε,e^−ε), as ε→0,

   E||Mv||^r−Eρ(RM)^r = (r²/4)ε²+O_r(ε³).          (A)

In particular the simple example M=diag(2,1/2) is a fully explicit strict counterexample without a numerical approximation.

## 1. Exact elementary laws

Singular values of M are c e^ε and c e^−ε. The real singular value decomposition may be arranged with orientation-preserving left and right factors and a signed diagonal: for det M>0 use c diag(e^ε,e^−ε), for det M<0 use c diag(e^ε,−e^−ε). To see this, insert a diagonal reflection on either side of c diag(e^ε,e^−ε) as required to make both orthogonal factors rotations, moving the resulting sign to the second diagonal (if both are reflections, two signs cancel). The law of ||Mv|| is unchanged by these factors. For spectral radius, cyclic similarity moves the fixed right rotation from the right of RM to the left; multiplying the Haar rotation by the two fixed rotations preserves its law. The same reduction holds for Haar O(2). Scaling by c removes c from all subsequent normalized expressions. Thus it suffices to work with

  M_+=diag(e^ε,e^−ε),    M_−=diag(e^ε,−e^−ε).

Write θ uniform on [0,2π), and write R_θ for rotation by θ. Direct calculation of trace and determinant gives, for positive determinant,

  tr(R_θ M_+)=2cosh ε cos θ, det=1.

If |cosh ε cos θ|≤1 the eigenvalues either are conjugate unit-modulus or a repeated real unit eigenvalue; outside this interval the two real eigenvalues reciprocal in absolute value give

  X_+ = 0 if cosh ε |cos θ|≤1,
  X_+ = arcosh(cosh ε |cos θ|) otherwise.

For the negative determinant,

  tr(R_θ M_−)=2sinh ε cos θ, det=−1,

and the roots are real of opposite signs, yielding

  X_− = arsinh(sinh ε |cos θ|).

Finally the squared norm of M_± applied to a uniform circle vector equals

  e^{2ε} cos² θ +e^{−2ε} sin² θ
  =cosh(2ε)+sinh(2ε) cos(2θ),

so

  L=(1/2)log(cosh(2ε)+sinh(2ε) cos(2θ)).          (1)

Both X_± lie in [0,ε], and L lies in [−ε,ε]. Define S_Y(x)=P(Y>x). For 0≤x≤ε the tail functions are therefore

  S_+(x)=(2/π) arccos(cosh x /cosh ε),
  S_−(x)=(2/π) arccos(sinh x /sinh ε),
  S_L(x)=(1/π) arccos((e^{2x}−cosh2ε)/sinh2ε).    (2)

At x=0 these strict upper tails are valid even though X_+ has a point mass there: the positive part is exactly the hyperbolic-eigenvalue set. At x=ε all three tails vanish. The argument of arccos in the final expression lies in [−1,1] throughout the support, with no extra branch. These formulas follow from the elementary angle distribution of |cos θ| and cos(2θ).

## 2. Tail comparison and exact sign mixture

For 0≤x<ε let

  α=arccos(cosh x/cosh ε),
  β=arccos(sinh x/sinh ε).

Both are in [0,π/2], and α<β: indeed cosh x/cosh ε > sinh x/sinh ε is equivalent to tanh x<tanh ε. In particular α+β is in [0,π] and 2α<α+β<2β.

Using cosh² ε−cosh² x=sinh² ε−sinh² x and the positive square root on this range, the cosine addition identity gives

  cos(α+β)
   =[cosh x sinh x−(sinh² ε−sinh² x)]/(cosh ε sinh ε)
   =(e^{2x}−cosh2ε)/sinh2ε.

Since α+β∈[0,π], this identifies the principal arccos exactly. Combining with (2),

  S_+(x)<S_L(x)<S_−(x),       0≤x<ε,             (3)
  [S_+(x)+S_−(x)]/2=S_L(x),   0≤x≤ε.             (4)

For −ε<x<0, X_±≥0 implies S_±(x)=1>S_L(x). At thresholds outside the supports the tails agree where appropriate. Equation (3) and the negative-threshold observation prove stochastic dominance of X_− over L. Haar O(2) assigns each orientation component mass 1/2 and multiplying by a fixed reflection exchanges the two components. Therefore log normalized spectral radius under Haar O(2) has the equal mixture of X_+,X_− laws regardless of det M. For x≥0 (4) gives exactly the tail of L; for x<0 the mixture has tail 1. This is precisely the tail distribution of max(L,0), including its atom at zero. We have thus proved the entire orthogonal-law assertion, and the strict positive/negative-moment comparisons follow immediately by monotonicity and the nontrivial negative part of L.

## 3. Logarithmic equality and convex order in the positive component

For det M>0 the logarithmic mean equality E X_+=E L is the established n=1 case of the Avila–Bochi rotation formula for SL(2,R) (see prior references below). For self-containedness, first note

  ||M_+ v_θ||=|cosh ε e^{iθ}+sinh ε e^{-iθ}|.

As tanh ε<1, factoring cosh ε and expanding the convergent logarithm of 1+tanh ε e^{-2iθ} shows all nonconstant Fourier terms average to zero, so E L=log cosh ε. Also by the nonnegative tail formula and Fubini,

  E X_+ = (2/π) ∫_0^ε arccos(cosh x/cosh ε) dx.

A direct derivative of this integral has an integrable terminal singularity. To avoid any differentiation under a singular endpoint, use instead

  arccos(cosh x/cosh ε)
   = ∫_{x}^{ε} [cosh x sinh u]/[cosh u sqrt(cosh² u−cosh² x)] du

for 0≤x≤ε, with the integrand nonnegative. This is the fundamental theorem of calculus in u (as an improper but finite integral at u=x; at x=0 the expression reduces to 1/cosh u for u>0). Tonelli then gives

  E X_+ = (2/π) ∫_0^ε tanh u
                 [∫_0^u cosh x /sqrt(sinh² u−sinh² x) dx] du
          = ∫_0^ε tanh u du
          = log cosh ε,

since substitution y=sinh x makes the inner integral π/2 for u>0. Thus the equality is independently verified including constants.

For any differentiable convex f on an interval containing [−ε,ε], the elementary tail identity

  E f(L)−E f(X_+) = ∫_{−ε}^{ε} f'(x)[S_L(x)−S_+(x)] dx

holds by the fundamental theorem and Fubini. Equal means imply the integral of the tail difference is zero, so we can subtract f'(0). For x<0 both f'(x)−f'(0) and the tail difference are nonpositive; for x>0 both are nonnegative by (3). Hence the difference is nonnegative. It is strictly positive for differentiable strictly convex f, since the tail inequalities are strict on both open subintervals and the derivative of a differentiable strictly convex function is strictly increasing. For general convex test functions, use an a.e. increasing derivative on compact interior intervals and any subgradient at zero; either the functions are finite convex on an open neighborhood of the support (and hence Lipschitz on the support) or use standard truncation by tangent approximations. The same argument gives convex order; for the strict claim one can also use mollification preserving strict increase on subintervals, or directly a.e. derivatives for a strictly convex finite test function. All tests needed for moment conclusions are smooth strictly convex.

Now f(x)=exp(r x) is strictly convex for every real r≠0, regardless of whether monotone increasing or decreasing. Consequently E exp(rX_+)<E exp(rL) for every such r, and multiplying by c^r yields the theorem. For r=1 the arithmetic proposed unit bound is strictly reversed. If the source's Gram determinant is interpreted literally as squared length then Eρ<E||Mv|| for det-one matrices and Jensen gives E||Mv||≤(E||Mv||²)^1/2; more directly E||Mv||≥1 by exp Jensen and its positive log mean, so E||Mv||²≥(E||Mv||)²≥E||Mv||. Thus the squared-length right-hand side is also strictly greater than Eρ, without using scale mismatch.

## 4. Local deficit coefficient

At small positive ε, (1) gives uniformly in θ

  L=ε cos(2θ)+O(ε²).

Thus E L²=ε²/2+O(ε³); both L and X_+ are bounded in absolute value by ε. Also the nonzero-probability of X_+ is (2/π)arccos(sech ε)=O(ε), since arccos(sech ε)=arctan(sinh ε); hence E X_+²=O(ε³). For fixed r, uniformly over these bounded logs, exp(r y)=1+r y+r² y²/2+O_r(ε³). The exactly equal means cancel, leaving (A). This also confirms the sign with explicit leading discrepancy and explains why comparing only logarithmic means cannot justify arithmetic ordering.

## 5. Prior and limitations

- Primary Paik, arXiv:2509.10358v1, §1 Conjecture 1.1(1),(3), and §1.1 Theorems 1.3–1.5 (k=1 norm convention). The asymptotic high-dimensional theorem under its stated uniform singular value hypotheses is not contradicted by a two-dimensional fixed-matrix example.
- Armentano, Chinta, Sahi and Shub, *Random and mean Lyapunov exponents for GL_n(R)*, ETDS 44 (2024), 2063–2079, DOI 10.1017/etds.2023.106, arXiv:2206.01091v3, Theorem 1 and Corollary 1 compare logarithmic exponents, with dimension-dependent lower constant. Their §1 explicitly attributes the n=2 special case to Dedieu–Shub and Avila–Bochi. Their statement is not contradicted.
- Jean-Pierre Dedieu and Michael Shub, *On random and mean exponents for unitarily invariant probability measures on GL_n(C)*, Astérisque 287 (2003), 1–18, DOI 10.24033/ast.586, treats logarithmic averages and asks real extension, not an arithmetic-power statement. No first claim for logarithmic equality or original logarithmic conjecture.
- Artur Avila and Jairo Bochi, *A formula with some applications to the theory of Lyapunov exponents*, Israel J. Math. 131 (2002), arXiv:math/0104103, proves the general rotation-product logarithmic identity which directly implies E X_+=E L above. Our self-contained elementary calculation is included only to verify that prerequisite; no priority claim for it.
- The actual primary 2025 source, rather than the historical Shub question's broader wording, is the target of the arithmetic disproof. The corrected norm comparison is not the literal Gram-squared notation, but both interpretations fail for the same determinant-one example. SO and O are explicitly distinguished; for O(2) the exact law proved here shows the positive arithmetic comparison holds. Higher d, k>1 and the sharp best arithmetic constant strictly below one in orientation-preserving d=2 are not settled here.

Priority gate (25 December 2026): direct WRS full title/summary queries exact 2509.10358 and Dedieu Shub returned zero; full text Dedieu Shub spectral radius zero (12,447 papers, 94,357 pages). Direct Hexagon live search Shub gave nine unrelated works (mostly Blum–Shub–Smale complexity, other names/background) and exact source ID 2509.10358 returned zero. Direct Evidence Press JSON release index 454 full metadata records matched only unrelated Beltrán–Shub Francis QR and Markov-ring word overlap under Dedieu/Shub/ID/single ring. Indexed search for Paik conjecture arithmetic spectral radius SO(2) counterexample and Dedieu–Shub arithmetic norm counterexample returned only Paik and classical logarithmic works. Internal GitHub exact ID and related phrases zero. Novelty provisional pending wider expert knowledge and external review; no claim of first priority from empty searches alone.

Primary links:
https://arxiv.org/html/2509.10358v1
https://arxiv.org/html/2206.01091
https://arxiv.org/abs/math/0104103
https://doi.org/10.24033/ast.586
