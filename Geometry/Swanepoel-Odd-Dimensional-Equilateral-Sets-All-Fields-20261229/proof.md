# Odd-dimensional equilateral sets over all fields, explicit norm and dyadic-square criterion (frozen candidate 2026-12-29)

## Source and novelty scope

Konrad J. Swanepoel, *Equilateral simplices over general fields*, arXiv:2611.14845v1 (10 Nov 2026), §7 Problem 7.3 requests a simple characterization of existence of an ℓ-equilateral set of size d in (F^d,Σ x_i²) for odd d and characteristic ≠2. Source Definition3.1 defines ℓ-equilateral by q(a−b)=ℓ for distinct points and ℓ∈F*; squared length, not length, and not assumed affinely independent. Surrounding Prop7.2 explicitly d>=3 odd gives three Witt-isometry criteria but leaves simple arithmetic open. For d=1, a singleton is vacuously ℓ-equilateral for any nonzero ℓ, so treat separately.
Kominers, arXiv:2605.12268, *Squared edge lengths of regular simplices with rational vertices*, Theorem1 codimension-one case for affine dimension d−1 and ambient d gives exact rational norm criterion for a=ℓ/2>0: a in N_{sf(d)} when d≡1 mod4, N_{−sf(d)} when d≡3. This is exactly the rational specialization of the theorem below; no new rational classification claim. Lorenz–Zimmermann, *Cliques in representation graphs of quadratic forms*, J Algebraic Combin63 (2026), article8 DOI10.1007/s10801-025-01493-5, Theorem6.5 (arXiv2306.07108 older version Theorem5.5) proves char0 unit-length case (ℓ=1) in odd dimension, using norm form ⟨1,2(d−1)⟩ representing d; this is an earlier equivalent unit special case, not new. Swanepoel himself and preceding literature treat various finite-field/size d+1/d+2 special cases. Our contribution: exact general arithmetic criterion for every ℓ, all fields of char≠2, including positive characteristic infinite fields and char dividing d; proof uses a single classical structural quadratic-form theorem after Gram reduction. No new claim for the already known special cases.

## Theorem (complete simple criterion)
Let F be a field of characteristic not 2, let d>=3 be an odd integer, and ℓ∈F*. Put c=ℓ/2. Denote integers in F by their natural images; congruences and valuations of d and m are taken as ordinary integers.

If d=0 in F (i.e. char F=p>2 divides d), an ℓ-equilateral set of size d always exists, for every nonzero ℓ.

If d≠0 in F, define
  m = d−1 and δ=d ∈F if d≡1 (mod4);
  m = d+1 and δ=−d ∈F if d≡3 (mod4).
Then m positive divisible by4; let r=v_2(m)>=2, i.e. 2^r exactly divides m.
There exists an ℓ-equilateral set of size d if and only if BOTH explicit arithmetic equations are soluble over F:
(1) c=x²−δ y² for some x,y∈F;
(2) c=∑_{j=1}^{2^r} z_j² for some z_j∈F.
Zeros among variables allowed; c≠0. Equation(1) is a norm condition from quadratic algebra F[t]/(t²−δ), including split case δ square, where every c≠0 is represented. In characteristic p>2, equation(2) is automatic, so only binary norm condition remains when p∤d. In characteristic0, the dyadic sum-of-squares condition is essential to the statement (no universal four-square assumption for F). For F=Q every positive c is sum four rational squares, yielding the known Kominers norm condition, while negative c impossible.

## Proof ingredients and explicit notation

Use standard Witt ring W(F) of nondegenerate quadratic forms over F modulo hyperbolic planes; write ⟨a⟩ for 1d class and additive sums for orthogonal sum, products tensor; integer multiplication mα means m-fold orthogonal sum in W, NOT coefficient scaling. [−q]=−[q]. Forms of the same dimension and same Witt class are isometric by Witt decomposition/cancellation. These are standard consequences of the source's Theorem2.1 (Lam, *Introduction to Quadratic Forms over Fields*, GSM67 (2005), Witt cancellation).
Let I⊂W be the fundamental ideal of even-dimensional classes. Use Arason–Pfister Hauptsatz: every nonzero anisotropic form whose Witt class lies in I^j has dimension at least 2^j. Standard precise citation Lam, Chapter X, Hauptsatz5.1; original Arason–Pfister theorem. This gives ∩_{j>=1}I^j=0, because every nonzero class has a fixed finite-dimensional anisotropic representative. No use of unproved stronger invariant classification.

Two consequences (prove here so no separate torsion/roundness citation needed):
A. Multiplication by odd positive integer b is injective on W. If b α=0 then α=−(b−1)α. Since b−1 even and 2=⟨1,1⟩∈I, starting α∈W=I^0 inductively α∈I^j all j. Hence α=0 by separation.
B. If Q is a t-fold Pfister form (tensor t binary forms ⟨1,a_i⟩) and c≠0, then (1−⟨c⟩)[Q]=0 iff Q represents c. Necessity: Witt equality [Q]=[cQ] with equal dimensions implies Q≅cQ. Since Q represents1 (all first coordinates), cQ represents c, so Q does. Conversely if Q represents c, the (t+1)-fold Pfister Q⊥−cQ=Q⊗⟨1,−c⟩ is isotropic (use a vector representing c in Q, and vector representing1 in Q), hence its anisotropic part has dimension <2^{t+1}. Its class belongs to I^{t+1} since tensor factors all even; AP implies anisotropic part zero, so class zero. This holds also for split/hyperbolic Q, with no anisotropy assumptions. For us Q either binary ⟨1,−δ⟩ or repeated unit form 2^r⟨1⟩=(⟨1,1⟩)^{⊗r}.

## Nondegenerate d≠0 case

Translate one of the d points to 0. Let v_1,...,v_{d−1} be differences to remaining points. Equilateral q(x−y)=ℓ means q(v_i)=ℓ and dot(v_i,v_j)=ℓ/2=c for i≠j. Gram matrix is c(I_{d−1}+J_{d−1}), diagonal 2c, offdiagonal c. Its determinant c^{d−1}d (matrix determinant lemma or direct eigen-subspace identity). Since d≠0 and c≠0, Gram nonsingular, so vectors necessarily independent (linear relation would give a Gram kernel vector). Conversely a representation by independent vectors with this Gram gives d points equilateral and distinct. Thus equivalent to embedding nondegenerate form B with Gram c(I+J) into d⟨1⟩.

Let H⊂F^d be sum-zero hyperplane in the standard quadratic form. Basis e_i−e_d gives Gram I+J. Vector (1,...,1) has q=d≠0, spans orthogonal complement, so as Witt classes B=⟨c⟩(d⟨1⟩−⟨d⟩). Any embedding has orthogonal line complement ⟨u⟩; determinant class in F*/F*² gives u≡d, since ambient det1, Gram det=c^{d−1}d and d−1 even. Thus exact isometry criterion B⊥⟨d⟩≅d⟨1⟩. Conversely this isometry yields required embedding. Equal dimensions translate to Witt equality
    (1−⟨c⟩)(d⟨1⟩−⟨d⟩)=0.                 (A)
No determinant sign confusion: both are ordinary determinants of Gram matrices, no discriminant convention needed.

For d≡1 mod4, write d⟨1⟩−⟨d⟩ = m⟨1⟩+⟨1,−d⟩ with m=d−1. For d≡3 mod4, write d⟨1⟩−⟨d⟩ = m⟨1⟩−⟨1,d⟩ with m=d+1. Thus (A) is equivalent to
  m P ± Q=0 in W,
where P=⟨1,−c⟩, Q=⟨1,−δ⟩⊗P (plus for d≡1, minus for d≡3).
Because m multiple4, mP=(m/4)(⟨1,1⟩⊗⟨1,1⟩⊗P) ∈ I³. Consequently if mP ± Q=0, then Q∈I³. Q has dimension4<8, so AP implies Q=0 (if nonzero its anisotropic representative has dimension <=4). Hence (A) is equivalent to simultaneous Q=0 and mP=0; converse trivial. By consequence B with t=1, Q=0 exactly equation(1). Write m=2^r b with b odd; by consequence A, mP=0 exactly 2^r P=0. Since 2^r⟨1⟩=(⟨1,1⟩)^{⊗r} is an r-fold Pfister, consequence B gives equivalence with equation(2). This proves both directions of claimed criterion.

In characteristic p>2, in prime field F_p the set of squares including zero has (p+1)/2 elements, as does its translate a−squares, so they intersect for every a, in particular −1=x²+y². Every c∈F has c=((c+1)/2)²−((c−1)/2)². Replacing −1 in second square by x²+y² writes c as sum of at most three squares of F. Since 2^r>=4, equation(2) automatic (pad zeros). Finite fields also have surjective binary norm for nonsquare δ, and split norm covers all c, hence all ℓ in the finite-field specialization; no first finite-field claim.

For rational F, equation(2) iff c>0 because 2^r>=4 and Lagrange four-square theorem for rational positive c (write integer numerator times denominator as four squares, divide by denominator²), and equation(1) is exactly Kominers Theorem1 codimension-one norm with squarefree part of ambient d and sign according to parity of d−1/2. The source's unit char0 prior also must be credited; no first unit-case result.

## Degenerate d=0 in F, positive odd characteristic (direct proof)

Now p|d. It is enough to construct d−1 equilateral points 0,v_1,...,v_{d−2} with differences independent and Gram B'=c(I_{d−2}+J_{d−2}). This Gram is nonsingular since its determinant is c^{d−2}(d−1)=−c^{d−2}≠0. The sum-zero hyperplane argument inside standard (d−1)-dimensional form gives
 [B']=⟨c⟩((d−1)⟨1⟩−⟨d−1⟩)
      =(d−1)⟨c⟩−⟨−c⟩=d⟨c⟩ in W.
In odd positive characteristic, the four-square form 4⟨1⟩=(⟨1,1⟩)^{⊗2} is isotropic (−1 sum2 in prime field above, so vector (x,y,1,0) isotropic), and AP forces it hyperbolic. Thus 4⟨1⟩=4⟨c⟩=0 in W. If d≡1 mod4, [d⟨1⟩]−[B']=⟨1,−c⟩; if d≡3 mod4, it is ⟨−1,c⟩. Both are represented by actual nonsingular binary forms. Adding the corresponding binary form to B' produces rank d, with same Witt class as d⟨1⟩, hence isometric by Witt cancellation. This embeds B', giving the desired independent d−2 vectors in F^d.

Define z=−∑_{i=1}^{d−2} v_i; this is the centroid of the d−1 constructed points because d−1=−1 in F. Direct Gram calculations, writing d=0 in F, give
 q(z)=c(d−2)(d−1)=2c=ℓ,
 dot(z,v_i)=−c(d−1)=c,
 hence q(z−v_i)=ℓ+ℓ−2c=ℓ for every i.
Together 0,v_1,...,v_{d−2},z are d equilateral points, all distinct because every pair's distance value is ℓ≠0. Affine dependence is allowed by source. Thus all ℓ≠0 are possible in degenerate case. This proves the theorem without trusting the source's omitted proof of Prop7.2(3).

## Prior screen (provisional Dec29)

Exact source page and Definition3.1 / Prop7.2 / Problem7.3 verified from arXiv HTML v1; exact latest version needs final independent check. Own GitHub source ID 2611.14845 returned zero. Direct WRS full live index 13,749 entries (Dec29 ~17:43), string checks on exact source and Swanepoel/equilateral simplex topics zero. Recent rolling90d + broader exact source/problem, alternate arithmetic norm/Pfister terminology and Trure/IIS/aiXiv/WRS/Hexagon/IRSI/LTS/GitHub alias searches locate source, adjacent unit-case Lorenz–Zimmermann and rational Kominers (actual primary papers inspected). No exact arbitrary-field norm-plus-dyadic-squares result located so far. Must independently gate direct registry/author-linked source repositories, complete dual mathematical audits before public release. AP Hauptsatz is classical and fully credited, no new Pfister theory claimed.