# Independent reconstruction of the eight-coordinate obstruction

**Verdict on the mathematical argument: PASS.** This is an internal
reconstruction from the theory author's outline. It uses a new exact
enumeration and includes the signs, rank checks and the derivative
calculation. No claim of external review or formal verification is made.

**Statement.** Five pointwise orthonormal real columns P,D,A,Q,B on the
standard three-torus, each with frequencies entirely on its indicated
squared shell 32,33,441,2466,2467 respectively, cannot take values in
seven real coordinates. Zero padding excludes fewer. This leaves 8, 9
or 10 possible for the minimum, with the upper bound supplied by separate
cosine and sine planes. A claim about stochastic transport requires the
corresponding independent reduction to this frame problem.

Use the usual bilinear complex extension of the dot product and a
Hermitian norm for Parseval. Denote complex conjugate transpose of a
Laurent-polynomial matrix on the torus by a dagger. Thus each monomial
is inverted under the conjugation in this definition.

## 1. Completing a real orthonormal five-frame

Put S=I−Σ FFᵀ and let J be the skew matrix of the oriented unit normal
bivector (the Hodge star of the wedge of the five columns). In an oriented
orthonormal basis of the normal plane, J is a quarter-turn up to sign.
Thus H=S+iJ is Hermitian positive semidefinite of rank one and trace two,
independently of the sign convention. The rank identity holds over the
Laurent fraction field since all two-row minors vanish on the torus.

A direct primitive factor argument requires no analytic factorization
theorem. Divide a nonzero column by the gcd of its entries in the
complex Laurent UFD to obtain w. Every column of H is a fraction-field
multiple of w. In reduced form the denominator must divide each entry of
w, so all such multiples are Laurent polynomials. Write H=w vᵀ.
Hermitian symmetry identifies the fraction-field lines spanned by
w and the conjugate of v. Consequently H=h ww†, where h is a Laurent
polynomial by the same denominator argument. Trace gives h(w†w)=2.
The self-adjoint unit h must be a constant, positive by this equality.
Absorb its square root into w. This argument needs gcd one, not a
multivariate Bézout identity.

Translation by τ=π(1,1,1) multiplies each field on shell s by (−1)^s.
The sum of the shells is 5439, odd. Therefore H(x+τ)=conjugate(H(x)).
The two primitive columns w(x+τ) and conjugate(w(x)) span the same
line. Applying the denominator argument in both directions gives
```
 w(x+τ)=c exp(iν·x) conjugate(w(x)),    ν integral, |c|=1.
```
The modulus follows from w†w=2. Applying the shift twice gives
exp(iν·τ)=1. Take a unit λ with λ²=exp(iν·τ/2)/c and set
u=λ exp(−iν·x/2) w. Direct substitution gives u(x+τ)=conjugate(u(x)).
Half-integer modes are allowed at this intermediate step on the doubled
torus. At each mode q this says conjugate(û(−q))=exp(iq·τ) û(q),
so the support is symmetric.

At maximal norm q in this support, the coefficient of S at 2q is
exp(iq·τ) û(q)û(q)ᵀ. In fact S=(uu†+(uu†)ᵀ)/2, strict convexity gives
only the pair q,−q in uu†, and that outer product is symmetric.
It cannot vanish. Thus |q|²≤2467. At 2b for any active b of B, S has
nonzero coefficient −B̂(b)B̂(b)ᵀ. The radius bound forces b itself in the
support of u. Since the support lies in one translate of the integer
lattice, ν is componentwise even. Thus u is an ordinary Laurent vector.

Write u=K+iN with K,N real. Since H vanishes on the original five-frame
and w spans its complex normal eigenline, K,N are normal. Moreover
KKᵀ+NNᵀ=S, a rank-two orthogonal projector, so K,N are orthonormal.
K is invariant and N changes sign under τ. The odd shell 2467 can occur
only in N. The outer-product identity at 2b now gives N̂(b)=±i B̂(b)
for each b on 2467. Normalized Parseval and the unit norms force all
of N onto that shell. K has squared radius at most 2466.

## 2. If K has only shell 2466

At 2a for an active a of A the square-frame identity forces a midpoint
on 2466 or 2467. The union has 78 signed frequencies. All 936 sums with
shell 32 are distinct, *including across the two different midpoint
sets*. Therefore all coefficients of A are orthogonal to all those of P.

At 2d for an active d of D the only possible partners are on 2466.
Neither 441 nor 2467 has d as midpoint, and 32 is too small.
The total possible endpoint set on 2466 has 144 members. Every sum
with shell 32 is distinct within the product of these sets. For use in
the orthogonality argument one must also test for a repeated sum with
an endpoint outside the set. The independent replay tests uniqueness
against the entire shell 2466. Thus the relevant coefficients of Q and
K are orthogonal to the coefficient space of P. Projecting the 2d matrix
identity onto that space annihilates all terms except the transpose
outer product of the projected D̂(d). It must vanish, so the projection
itself is zero.

A positive-shell unit column in at most three coefficient dimensions
must be a single, by the signed-order argument in the completion
theorem. Two distinct-shell unit columns together require four
coefficient dimensions. Indeed otherwise both would be singles, with
orthogonal planes by strict radius separation. Thus D,A leave at most
three coefficient dimensions for P. It is a single.

Use J₀ for a quarter-turn of that fixed plane. B,N project trivially
there since no point of shell 32 is a midpoint of shell 2467.
In general a column on shell s orthogonal to P projects to f J₀P
with real scalar f. The complex monomial representation and the two
signs of each scalar frequency require f on shell s−32 and perpendicular
frequency to that of P. Put f=Q·J₀P, g=K·J₀P. Completeness gives
J₀P=fQ+gK and f²+g²=1. Both f,g are on 2434. Then L=−gQ+fK is a unit
column orthogonal to the plane, and
```
 Q=f J₀P−g L,  K=g J₀P+f L.
```
Projecting onto the fixed complement shows both gL and fL lie on 2466.
The product rule in g(−Δ)(gL)+f(−Δ)(fL) yields
2466 L=2434 L−ΔL, since g∇g+f∇f=0. Thus L lies on shell 32.
The five columns L,D,A,B,N form an orthonormal basis in that complement.
Now A must use only midpoints of 2467, so its coefficients are orthogonal
to L's by the same signed-sum test. Within five dimensions this makes
A a single, forcing L,D into its three-dimensional coefficient complement
by radius separation, impossible.

## 3. If K has any energy below 2466

Parseval supplies p on 2466 with q=Q̂(p), k=K̂(p) and ‖q‖²>‖k‖².
Then qqᵀ+kkᵀ≠0. At 2p a chord of 2467 is necessary, hence p is a signed
permutation of (0,21,45). Use coordinates with p=(0,21,45), e=(1,0,0).
Only p+e,p−e can occur. Write v=B̂(p+e), w=B̂(p−e). If the signs
of the corresponding N coefficients are the same then the two
ordered cross terms cancel. Thus both coefficients are nonzero with
opposite signs and
```
 qqᵀ+kkᵀ=−2(vwᵀ+wvᵀ).
```
Evaluating on a variable z factors this as
((q+ik)·z)((q−ik)·z)=−4(v·z)(w·z).
Unique factorization gives the two linear factors proportional to those
on the right, up to interchange. The real part of the Hermitian pairing
of q+ik and q−ik is ‖q‖²−‖k‖²≠0. Hence v·conjugate(w)≠0, including
the case of proportional factors.

Choose σ with N̂(p+e)=iσv. Reality and the opposite sign at p−e give
N̂(e−p)=iσ conjugate(w). The column B−iσN has bilinear square zero,
and each coefficient is twice the corresponding coefficient of B or
zero. Its square at 2e therefore requires another distinct pair e±r
of nonzero B coefficients with nonzero bilinear pairing. The signed
set X of B-shell frequencies with first coordinate 1 has eight members
and accounts for all four unordered decompositions of 2e.
All sums between different pairs are unique in the full B shell.
By the unit condition on B these mixed pairings vanish. Each coefficient
is isotropic by doubling. Thus the four chosen coefficients have Gram
matrix consisting of two blocks with zero diagonals and nonzero paired
off-diagonal entries. Their span is nondegenerate of dimension four over
the complex numbers. No assertion of conjugation invariance is needed.

Every sum in P+X is unique even in the full P+B. Thus this block is
orthogonal to the complexified coefficient space of P, which has
dimension at most three. Again P is single. Its fixed orthogonal
complement W has dimension five, and in its complexification the
orthogonal complement of the nondegenerate four-space is a nondegenerate
line. At every mode d of D its projection to the P plane is isotropic
or zero. Indeed the plane projection is f J₀P with f on shell 1 and
the two translates of this scalar support by the signed P frequency
are disjoint since their centers have distance 2√32>2. The W projection
of D̂(d) is therefore also isotropic by subtraction.

In the full D+B table, sums d+x with x in X have collisions only for
d₁=−1 or d₁=4. One of d and −d avoids both. For that sign the W projection
is orthogonal to the four-space, so its isotropy forces it to vanish on
the nondegenerate residual line. By reality the opposite sign vanishes
too. Thus D lies in the P plane, contrary to the four-dimensional lower
bound for two distinct unit columns. This closes the second case.

## Reproduction

Use `python3 -B audit_eight.py` and compare with `audit_eight.log`.
The checker generates the signed shells in one integer cube, constructs
all midpoint sets by unordered sums including repetitions, and tests
the relevant cross sums. No restrictions on the number of active modes
or numerical feasibility assumptions are imposed.

## Manuscript audit

The manuscript Eight.tex with SHA-256
`c875764d7dc4984f911cc60e77c3e8b1214df3edb61eba7106bd9d52aa0163f8`
and its lattice checker pass this review. The manuscript simplifies the
second-pair step by using B·B=1 directly at 2e. This works since the
first unordered pair contributes twice a nonzero dot product and no
diagonal decomposition can occur. I also checked each individual x in
X, for which four exceptional sums use d₁=−1 and two use d₁=4,
each of multiplicity two. In the first attempt at my independent
replay the P+endpoint test used only the restricted endpoint set.
That weaker test was replaced with uniqueness in the full P+Q table
before concluding this review.

The final source above was read again after the attribution and typesetting
edits. The explicit 2a comparison in W and the displayed invertible
Gram blocks agree with this reconstruction. No mathematical change
affects the verdict. The exact replay still matches its log byte for byte.
The citation is supplementary to the self-contained factorization proof.
