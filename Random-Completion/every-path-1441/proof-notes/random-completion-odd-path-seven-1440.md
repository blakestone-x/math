# Exact random completion for the seven-edge path
Dec22. Independent proof supplement to Boyer1435 all odd m≥9. Uses audited 1409 energy bound and 1436 path spectral word estimate. Exact finite certificate random-completion-odd-path-seven-checker-1440.js, freshly replayed 828 energy and 78 spectral coefficients strictly positive. Independent audit requested. This closes m=7 for all p, equality precisely regular. Remaining m=5 and general trees open.

Let p∈(0,1), q=1−p, r=q^(1/6), h(e)=(p+qe)^7−e^7, Λ=p^7/(1−r^7)^6, ρ sole scalar maximizer. For graphon W let e=mean degree and V=degree variance. Audited 1409 gives Ψ≤h(e)+3(7q²−e^6)V, valid all q. If e≥a=(7q²)^(1/6), this is ≤Λ and e=rho required for equality. If V>0, the actual entropy lower bound e^7 exp(6V/(2e)) strictly exceeds its linear approximation in 1409, so equality further requires V=0. Regular realizes equality.

Suppose e<a. Split at r=19/30.
## 1. Small branch r≤19/30
Since 7^(1/6)<7/5 (7·5^6<7^6), a=7^(1/6)r²<7r²/5, so e=7r²x/5 with x∈[0,1). Because V≤e(1−e) and 7q²−e^6 positive, gain is bounded by
 E=h(e)+3(7q²−e^6)e(1−e).
Prove E<Λ by clearing denominator 5^8(1−r^7)^6>0. The difference polynomial is exactly
 P(r,x)=5^8(1−r^6)^7−(1−r^7)^6{5[(5−5r^6+7r^8x)^7−(7r²x)^7]+3[7·5^6 r^12−(7r²x)^6](7r²x)(5−7r²x)}.
Strip its positive factor r^7 (exact first nonzero exponent). Result F(r,x) has bidegree (91,8). Substitute r=19u/[30(1+u)], x=v/(1+v) and multiply by 30^91(1+u)^91(1+v)^8. Its coefficient at u^i v^j is exactly
 Σ_{k≤i,l≤j} [r^k x^l]F ·19^k·30^(91−k)·binom(91−k,i−k)·binom(8−l,j−l).
All 92·9=828 coefficients strictly positive by supplied exact BigInt checker. Thus F>0 for finite nonnegative u,v; endpoints r=19/30 and x=1 by positive leading coefficients/limits (joint corner top coefficient positive). Since r>0, P>0, whence Ψ<Λ whenever e<a on branch.

## 2. Large branch r≥19/30
Audited 1436 spectral proof gives Ψ≤E[h(Y)+2(1−q^7)Y^7 1_{X<0}], with spectral X at1, Y=|X|, negative magnitude≤1/2. Positive part ≤Λ. Function g(y)=(p+qy)^7+(1−2q^7)y^7 increasing y≥0 since derivative /7 ≥(1−q^7)y^6≥0. Thus bound g(1/2)<Λ. Clear 2^7(1−r^7)^6; exact difference
 P_l(r)=2^7(1−r^6)^7−(1−r^7)^6[(2−r^6)^7+1−2r^42].
Set z=1−r∈(0,11/30], strip leading zero coefficients from P_l(1−z) (positive z-factor). Remaining degree77 polynomial F_l(z). Substitute z=11u/[30(1+u)], multiply by 30^77(1+u)^77; all 78 coefficients positive by checker. Then P_l>0 including r=19/30 endpoint. Negative spectral mass strictly below Λ, positive part equality only X=ρ. Hence equality forces X=ρ almost surely, i.e. A1=ρ1. Conversely regular leaf integration. Graphon limit and finite asymptotic regularity as 1436/1409.

## Scope
This proves all p at m=7 precisely, including extremizer characterization, with exact algebraic finite certificate. Combined with primary even paths, separate m3 1407, and m≥9 1435, only m=5 remains among all nontrivial path lengths. General tree Conj6.1 unproved. Prior target Zhao–Wang–Zhou arXiv:2612.25514v1 §6 Conj6.1. No claim of external peer review.
