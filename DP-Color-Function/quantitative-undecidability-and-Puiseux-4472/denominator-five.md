# Sextic DP optimizer: pure quintic field and Puiseux denominator five
 
**Theorem (independently internally audited).** There exist finite connected simple graphs with clique fundamental group C6 whose normalized ordinary DP-color functions on multiples of 6 (i) have first nonrational asymptotic coefficient at rank72 generating a pure degree-five number field, or (ii) have all rational integer-power coefficients through rank73 and a genuine fractional-power term at rank 72+6/5=366/5. This extends [the quartic and quintic optimizers](../algebraic-degree-optimizers-4470/theorem.md) and [the first Puiseux construction](denominator-three.md): denominator5, not just denominator3. No arbitrary-degree theorem asserted.
 
## 1. Exact symmetric sextic seed
 
Use exhaustive disjoint face, L=13 balanced modules, d0=12, common arm amplitude λ~−t^12, t=1/q. Let v=μ2=r(1−r), X=1_a−r, μ_j=E X^j. A signed hub with p positive, m negative arms at shift0 has factor F=1+Σ_{j≥2} e_j λ^j μ_j, e_j coefficients of (1+x)^p(1−x)^m. Combine each hub with its all-sign-flipped copy; the aggregate log is even in λ and symmetric under r↔1−r. Expansion through λ^6 is
 2e2 λ² v
 + λ⁴(2e4 μ4−e2² v²)
 + λ⁶(2e6 μ6−2e2e4 v μ4−e3² μ3²+(2/3)e2³ v³)
 + O(λ⁸)
uniformly. Identities μ4=v−3v², μ6=v−5v²+5v³, μ3²=v²−4v³ follow by substitution r(1−r). Thus λ⁴ coefficient is 2e4 v+Y v², Y=−6e4−e2²; λ⁶ cubic-in-v coefficient Z=(30e6+18e2e4+12e3²+2e2³)/3.
 
Choose these symmetrized hub pairs with indicated nonnegative multiplicity:
 - p=4,m=1, one copy: e2=2,e3=−2,e4=−3,e6=0; Y=14; 3Z=−44.
 - p=2,m=0, six copies: e2=1,e3=e4=e6=0; Y=−1; 3Z=2.
 - p=1,m=1, eight copies: e2=−1,e3=e4=e6=0; Y=−1; 3Z=−2.
Then Σe2=2+6−8=0, ΣY=14−6−8=0, ΣZ=(−44+12−16)/3=−16. The lower sextic coefficient is 8v² (from first pattern, −2e2e4−e3²=8); there is no v coefficient at sextic since e6=0. Exact aggregate log through λ^6 is
 −6 λ⁴ v+λ⁶(8v²−16v³)+O(λ⁸).
This cancellation is formal in the same exact λ, so all nonlinear terms at t-order<72 vanish, even though λ has a nontrivial power series.
 
## 2. Correction and target at rank72
 
The residual quadratic v at ranks48..71 can be canceled successively using ordinary same/opposite balanced pairs with neutral path length k−24, whose first action-dependent term is ±v t^k. Their log higher powers begin rank2k≥96>72, so every correction introduces only v through rank72. Clear rational denominators by uniform positive integer duplication as needed; scaling does not change any cancellations.
 
At rank72 the remaining coefficient has cubic-in-v leading term −C v³ with C>0 (initial16 times scaling), plus rational v² and v terms; all earlier variable terms vanish. A paired four-arm symmetric hub of [the quartic optimizer](../algebraic-degree-optimizers-4470/pure-cubic.md) with each arm path length6 has first variable rank4(12+6)=72, exactly −2μ4=−2v+6v². The opposite-pair product helper of [the quartic optimizer](../algebraic-degree-optimizers-4470/pure-cubic.md) with neutral length12 has first variable rank2(24+12)=72, exactly −v². These allow either sign of adjustment of v² (with further uniform denominator clearing); pair helper then tunes v. Hence construct first variable coefficient
 C(1/4−v)^3 = C(r−1/2)^6
up to rational additive constant. All factors used so far are exactly r↔1−r symmetric, so at every subsequent rank the derivative in r at1/2 is zero until asymmetry is deliberately introduced.
 
Realize topology as all previous examples: C6 marks a=g³,b=g²,c=ab, separate rank3 even4 c and rank6 odd7 balanced score force exhaustive disjoint face in every large minimizing action on q multiples6. All optimizer individual nonnull cycles rank≥12, so no interference with integer-gap domination. Long bridges >74 and generator cycles, audited collar locality through74, finite-group flat minimizer repair. Exact count formulas depend only on r, grid mesh O(t) across [0,1], uniform IE Taylor remainder.
 
## 3. Pure degree-five field
 
Add separate unary odd73 cycle (mark b, yielding variable leading coefficient r plus rational constant; alternatively even/sign variant with same slope). This contributes +r at rank72 and does not affect earlier terms. By duplicating the symmetric construction first by a sufficiently large integer m, choose C so 6C>32 and 6C not a rational fifth power, e.g. multiply by a large prime outside numerator/denominator of 6C; this preserves all cancellations. The leading variable coefficient, with s=r−1/2, is C s⁶+s+1/2 plus rational constant. Unique interior minimizer s=−(6C)^(-1/5), value 1/2−5C(6C)^(-6/5). Dense grid and uniform error imply this continuous minimum as coefficient. It generates Q((6C)^(1/5)); since 6C not a rational fifth power, this field has degree5 (standard prime-degree binomial irreducibility, or valuation at chosen prime: exponent1 forces ramification index divisible5). All coefficients at earlier ranks rational.
 
## 4. Fractional exponent denominator five
 
Alternatively add separate unary **even74 cycle** marked a, so first variable coefficient +r is at rank73. All existing rank73 contributions symmetric, giving total B'(1/2)=1. Uniform normalized log objective has form
 A(t)+t^72[C s⁶+t B(r)+O(t²)]
with A rational analytic, B rational polynomial. Subtract A(t)+t^73 B(1/2) and divide by t^72:
 F_t(s)=C s⁶+t s+O(t s²+t²).
A grid point with s=O(t) gives value O(t²), implying for a minimizer C s⁶≤C1 t|s|+C2 t², hence s=O(t^(1/5)). Scale x=s/t^(1/5); uniformly bounded x the rescaled objective t^(-6/5) F_t tends to Cx⁶+x (error O(t^(1/5))). Grid mesh rescales to O(t^(4/5)), so min tends to −5C(6C)^(-6/5), obtained at x=−(6C)^(-1/5). Therefore minimizing normalized log and normalized count both have rational integer-power coefficients through73 and first fractional term
 −5C(6C)^(-6/5) t^(72+6/5)+o(t^(72+6/5)).
Analytic exponentiation preserves this coefficient because leading normalized count1. This gives exact nonzero Puiseux denominator5. Independent cold audit passed signed hub arithmetic, correction feasibility and rank/sign of unary cycles, degree-five irreducibility and scaled minimization. External review outstanding.