# Quartic optimizer: first nonrational coefficient can generate a pure cubic field

**Theorem (independently internally audited).** There is a finite connected simple graph with clique fundamental group C6 whose ordinary DP-color function, normalized by q^n and restricted to multiples of6, has rational asymptotic coefficients through rank47 and first nonrational coefficient at rank48 of algebraic degree3. More generally for every positive rational D<1 which is not a rational cube, the first nonrational coefficient can generate Q(D^(1/3)). This goes beyond quadratic/multiquadratic optimizer [the multiquadratic theorem](multiquadratic.md).

## 1. Four-module hub exact moment formula

Use exhaustive disjoint face for a,b marks in C6 as in earlier optimizer: δ_a(x)+δ_b(x)=1 for every label x; write r=u_a and X(x)=δ_a(x)−r, so centered δ_b=−X. Let L odd, d0=L−1. A balanced module consists of one a-L-cycle and one b-L-cycle sharing root. Its root conditional count constant C0=A(A−1), A=A_L. At a mark one edge from root on a chosen cycle g, conditional count exactly C0+D0(δ_g−u_g), with D0/C0~−q^(−d0) (audited prior marked-star formula). Let λ_0=D0/C0; identical q-function for choosing mark a or b, only sign of centered variable changes.

Join that marked vertex to a new common hub by a neutral path of length d≥0 (d=0 identify mark with hub). Conditional count of this arm given hub label y:
 Σ_x (J−I)^d_(y,x) [C0+D0(δ_g(x)−u_g)]
 = (q−1)^d C0 + (−1)^d D0(δ_g(y)−u_g),
since centered term sums0 and (J−I)^d=A_d J+(−1)^d I. After dividing by q-only factor (q−1)^d C0, arm normalized weight is 1+σ λ_d X(y), σ=+1 for a mark, −1 for b, where λ_d=(−1)^d λ_0/(q−1)^d has leading order t^(d0+d) with coefficient ±1. This formula is exact for every face action, not merely asymptotic.

Take four such independent arms at one common hub, all same d, sign pattern (+++−). Summing over hub label and dividing q gives action factor E[Π_i(1+σ_i λ_d X)]=1−2 λ_d³ μ3−λ_d⁴ μ4, because elementary symmetric sign sums e2=0,e3=−2,e4=−1, and μ1=E X=0. Here
 μ3=E X³ = r−3r²+2r³,
 μ4=E X⁴ = r−4r²+6r³−3r⁴.
All-flipped sign pattern gives 1+2 λ_d³ μ3−λ_d⁴ μ4. These are separate simple cactus gadgets (for d=0 marks identified, otherwise hub paths attach at marks).

Combining one hub of each pattern as disjoint components, normalized log action-dependence is log of product
 (1−2λ³ μ3−λ⁴ μ4)(1+2λ³ μ3−λ⁴ μ4)
 =1−2λ⁴ μ4−4λ⁶ μ3²+λ⁸ μ4².
Thus first variable log coefficient occurs at rank4(d0+d), exactly −2μ4=6r⁴−12r³+8r²−2r, no lower variable coefficients. In addition a **single** four-arm hub of either pattern has first variable cubic coefficient at rank3(d0+d) of either sign ±2μ3 (sign controlled by pattern including leading ± of λ³), and quartic starts later. This is the central new ingredient.

## 2. Target quartic with all lower-degree terms at same rank

Set L=13, d0=12. Use paired four-hub base above with d=0. First variable rank48 coefficient 6r⁴−12r³+8r²−2r.

To tune cubic at this exact rank, use single four-arm hubs each arm path d=4, so first cubic rank3·16=48 and quartic beyond cutoff. Choose sign giving +2μ3=4r³−6r²+2r. Add three copies. Sum so far 6r⁴−10r²+4r.

To tune quadratic at rank48, use the prior paired balanced marked modules connected by neutral path length24 (first variable rank2d0+24=48), choose sign giving −r(1−r)=r²−r. Add ten copies. Sum 6r⁴−6r. This is explicit objective 6(r⁴−r), with D=1/4 in C(r⁴−4D r). No earlier variable coefficient from any helper: cubic hubs' e2=0 at all q, pair helper's correction begins exactly48. For any rational D∈(0,1), duplicate all current gadgets by positive integer clearing denominator of required linear change, add unary cycles of length49 with either mark to adjust linear to −4C D r (first variable rank48). Cubic/quadratic remain zero, quartic C>0 scaled. Hence target exact leading variable coefficient C(r⁴−4D r).

## 3. Graph topology and minimization

Let Γ=C6 generated g, marks a=g³,b=g²,c=ab=g^5. Include separate even4 c test and balanced odd7 a,b score star as in the [many-one optimizer](../many-one-recognition-undecidability-4459/theorem.md), preceding all rank≥12 modules above. Long neutral bridges length>48 separate all gadgets; add long generator cycles and complete by audited collar to clique π1=C6 preserving low-rank log coefficients through48. Finite-group repair gives exact actions for all large minima.

On q multiples6, pure transitive orbit types sizes3 and2 (stabilizers <a>,<b>) realize arbitrary exhaustive disjoint face marginals within O(1/q) by orbit borrowing/grid or fixed size6 blocks. Stage rank3 c-free penalty integer ≥t^4 dominates all later variable terms rank≥6; stage rank6 balanced-score deficit integer ≥t^7 dominates later modules (earliest individual cycles rank12; even though face optimizer cancellations only after constraints, no earlier dependence). Thus every minimizing action on progression exactly exhaustive disjoint face. All newly computed hub counts exact on this face. Uniform series remainder O(t^49).

For target C(r⁴−4D r), derivative4C(r³−D) gives unique minimum at r=D^(1/3)∈(0,1). Continuous minimum −3C D^(4/3) attained asymptotically by feasible grid. Thus rank48 coefficient = rational shift −3C D·D^(1/3), which generates Q(D^(1/3)) and has degree3 when D not rational cube. Lower coefficients rational, as all earlier log coefficients independent of r. In explicit D=1/4 case the field is Q(cuberoot2). No transcendental coefficient or all algebraic fields claim.

## 4. Useful opposite quartic gadget

Two prior paired balanced modules of same path length, one using same marks, one opposite, have normalized factors 1+f(t) r(1−r) and 1−f(t)r(1−r), exact same f up to indicated sign. Product 1−f(t)² r²(1−r)²; logarithm first variable at twice their common leading rank, quartic coefficient negative. This may be useful for higher-degree tuning; no general m-degree optimizer claimed yet.

Independent cold audit passed the common-hub conditional formula, elementary symmetric cancellation at every q, and each helper rank. All foundational marked-module and collar identities previously independently audited.
