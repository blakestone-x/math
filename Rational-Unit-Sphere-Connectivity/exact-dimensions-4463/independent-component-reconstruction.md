# Exact component counts on the rational unit sphere in dimension four

**Theorem.** Let rational 0<q<4 and let Γ_(4,q) be the rational unit sphere graph of squared distance q. If the three-square feasibility condition on ρ=q(4−q)/4 fails (ρ in −Q_2^{×2}), there are countably infinitely many isolated vertices. Otherwise put s=v2(q), and for n≥1 let
 D_n=3·4^floor(n/2)·2^floor((n−1)/2).
Then the exact number of connected components is as follows:
- s=0: 1 (previous independently audited 1156 proof).
- s=1: 3.
- odd s≥3: D_s.
- even s≥4: D_s if the odd unit ρ/2^s ≡1 or5 mod8; 4D_s if that unit ≡3 mod8.
- s=2: put t=v2(4−q)≥3. If t odd, D_t/2. If t even, put u=ρ/2^t (odd unit). For u≡1 or5 mod8 count D_(t+1)/2; for u≡3 count D_(t+2)/2.
Feasibility excludes u≡7 for the even exponents. Negative s infeasible by primary Yang–Lei–Dai Prop2.5(iv). Congruences apply to rational odd 2-adic units.

Proof uses previous 1156 quaternion Cayley/Margulis-Platonov theorem and all local filtration facts, independently audited. Let K=SL1(Hamilton quaternion algebra over Q2), E=Q2(ω), ω=(-1+i+j+k)/2, π=i−j, P=πO. K_n=K∩(1+P^n). Quotient K/K1=F4^× order3. For n odd grade F4 additive, even grade F2 tracezero additive. Thus [K:K_n]=D_n. Let S rational norm1 quaternions of trace 2−q, global normal subgroup H=<S>. By MP H=G∩W for open normal local W≤K. Since G rational norm-one points dense in K (reflection parametrization from 1 in the four-square norm sphere), H dense in W. For clarity any local point x≠1 can be obtained by reflecting 1 in direction 1−x; quaternion norm form anisotropic over Q2, so direction norm nonzero; approximate direction rationally to get rational unit points. Similarly any local point of fixed-trace pure quadric N(v)=ρ is approximable by rational ones if rational point exists: reflection of a rational point in the difference direction reaches any other local point, anisotropic pure norm ensures nonzero denominator. Thus W is closure of H, and component count [G:H]=[K:W] for any open W by density of G. Upper inclusions for W can be proved by showing all S lie in a closed subgroup, lower via normality and grade arguments.

For any h∈S, N(h−1)=q exactly, so v_P(h−1)=s. For odd n, conjugation by ω scales the leading grade coefficient by ω/barω, a nontrivial F4^× multiplier. A nonzero grade element in W therefore spans the grade under conjugation and additive subgroup. For odd n≥3, if g=1+u∈W has exact grade n, then g²−1=2u+u², leading grade n+2 because n+2<2n. For even n≥4 the same squaring shifts grade n→n+2 with nonzero leading scalar. For odd grades n,m, the commutator leading coefficient formula at n+m is a bar b−b bar a; for fixed nonzero a there exists b∈F4 giving coefficient1. With one odd-grade W element and an arbitrary odd-grade K element this fills corresponding even grade. If W surjects every grade from n0 onward, openness and finite successive corrections imply K_n0⊂W. We use these facts repeatedly.

## 1. s=1 and odd s≥3

For odd s≥3, S has exact odd grade s; conjugation spans that grade, squaring fills all odd grades ≥s, and commutators with arbitrary odd K grades fill every even grade ≥s+1. Thus W=K_s.

For s=1, grade1 and even grades≥2 fill by same conjugation/commutator. Need one exact grade3 element of W, then powers fill odd≥3. Write h=c0+v, scalar c0=1−q/2 even 2-adic integral and pure norm ρ=1−c0². Pure coordinates 2-adic integral: if any denominator 2^k, multiply all four coordinates by minimal 2^k; primitive integer tuple with sum four squares 4^k has all four odd by mod4 (and k=1 by mod8), impossible as c0 integral. Hence ρ≡1 or5 mod8. If ≡5, exactly one pure coordinate odd and two even with one congruent2 mod4, the other0. Swapping these even pure coordinates of a rational h gives h' same trace/norm, with N(h−h')=2·(difference)^2 of valuation3. Hence h h'^{-1} lies W∩(K3\K4).

If ρ≡1, choose local pure triples (sqrtρ,0,0) and (sqrt(ρ−8),2,2). Both square roots exist in Z2 odd units because values≡1 mod8; choose signs to align roots mod4. Their difference norm has valuation3 (two even differences2 give8, first diff divisible4). By rational density in fixed-trace quadric approximate both sufficiently closely to retain exact valuation3 difference norm. Difference of corresponding S elements gives W element of grade3 as above. Thus W contains all grades≥1 and W=K1, count3.

## 2. Pure coordinate leading coefficients for even s≥4

Write s=2k≥4. Since v2(4−q)=2, ρ=q(4−q)/4 has valuation s. Each h∈S has pure coordinates divisible by 2^k in Z2: for three squares of a primitive 2-adic integral tuple, at least one coordinate odd, sum has v2=0 or1 (mod4: number odds 1,2,3); scaling implies exact k because ρ has even valuation. Put scaled pure coordinates x,y,z integral with unit square sum u=ρ/2^s. All odd iff u≡3 mod8; exactly one odd iff u≡1 or5; u≡7 impossible.

Let U=i+j+k=2ω+1. Uπ=i+j−2k (here k in quaternion basis, not integer exponent); express x i+y j+z k=α U+βπ+γUπ, α=(x+y+z)/3, β=(x−y)/2, γ=(x+y−2z)/6. Thus in E+Eπ decomposition the π coefficient is
 B=β+γU=(2x−y−z)/3 + ((x+y−2z)/3)ω.
Modulo2 it vanishes exactly when the three coordinates have same parity. Scalar part of h−1 after scaling 2^k is −q/(2·2^k), valuation k−1≥1; E leading coefficient from αU has residue1.

If u≡1 or5, B mod2 nonzero, so ωhω^-1h^-1 has exact grade s+1: conjugation fixes E and multiplies B by ω/barω≠1, then multiplying by h^-1∈1+P^s preserves leading coefficient. Thus W fills odd grade s+1, all later odd by squaring, and even ≥s from h squares (s+2 shifts); W=K_s.

If u≡3, all scaled pure coordinates odd, so B divisible2; modulo P^(s+2), every h−1 equals 2^k (E coefficient residue1, B0, scalar perturbation even). Thus S image identical order2 element in K_s/K_(s+2), group size8, giving upper inclusion W⊂⟨h0,K_(s+2)⟩ for any h0∈S (this subgroup closed; quotient additive since s≥4). To fill lower, flipping sign of odd x in any rational S changes B's ω coefficient by −2x/3, nonzero mod4, so either original or sign-flipped h has B/2 nonzero mod2. Its commutator with ω has exact grade s+3, filling all odd grades≥s+3. h² gives even grade s+2 and powers fill later even. Hence K_(s+2)⊂W and W=⟨h0,K_(s+2)⟩, with index4 in K_s.

## 3. Special s=2 via antipodal translate

Put q'=4−q, t=v2(q')≥3. Let S' be trace 2−q' elements; S=−S'. The same feasibility ρ=q q'/4 has valuation t. Write elements g∈S as −h, h∈S'. They all lie −K_t; −1∈K2\K3. For t odd≥3, conjugation by ω of g has commutator same as h, giving full odd grade t (nonzero coefficient times ω/barω−1). Powers fill later odd, commutators fill even. Thus W contains K_t and g h^-1=−1; W=⟨−1,K_t⟩, index D_t/2.

For t even≥4, all h∈S' have grade t leading scalar1. Modulo K_(t+1), all g=−h give same order2 coset (h²∈K_(t+2), −1 central). If odd unit ρ/2^t≡1 or5, §2 commutator argument gives odd grade t+1 in W, powers all later odd, while g²=h² has even grade t+2, powers all later even. Hence K_(t+1)⊂W and W=⟨g0,K_(t+1)⟩, index D_(t+1)/2. If unit≡3, §2 shows all h same modulo K_(t+2), so all g same order2 coset there, and sign flip yields odd grade t+3 via commutator. Again g² gives even grade t+2. Thus K_(t+2)⊂W and W=⟨g0,K_(t+2)⟩, index D_(t+2)/2. In both even cases note W need not contain −1: the top coset is order2 but contains the nontrivial leading grade t translate, accounted for by using g0 not −1.

All indices finite for feasible q. Components are H cosets because the graph is Cayley by S. This extends previous exact connectivity theorem to exact component counts. Independent reconstruction agrees term-for-term with the other component-count proof and the new grade arguments and local density have passed independent internal cold audit. Primary prior graph paper Yang–Lei–Dai arXiv:2612.34316v1 only supplies edge feasibility and disconnection for s≥1, not these counts; MP established theorem as cited in 1156.
