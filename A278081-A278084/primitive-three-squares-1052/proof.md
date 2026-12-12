# Primitive quadruple laws for A278081 and A278084

## Results and literal-source qualifications
For odd positive m=2n-1 let Q_2(m) count ordered primitive integer quadruples with sum0 and squared norm2m², and let Q_5(m) count those with sum2m and squared norm6m². Coordinates may be negative or zero; primitive means gcd1. The canonical definitions are

    A278081(n)=Q_2(m)/12,  A278084(n)=Q_5(m)/24.

Extend b_2(m)=Q_2(m)/12 and b_5(m)=Q_5(m)/24 to be0 at positive even m. Then for t=2,5 and positive odd m,

    b_t(m)=m product_(p|m)(1-(-t/p)/p),

where (-t/p) is the Legendre symbol, including value0 when p divides t. Both extensions are multiplicative and

    b_t(p^e)=p^(e-1)(p-(-t/p))    (p odd, e>=1).

Sources: https://oeis.org/A278081 and https://oeis.org/A278084, including their /internal pages. Both are Colin Mallows entries from November2016. The latter formula confirms the A278084 conjecture, including b_5(5)=5 and its listed residue classes modulo20.

**A278081 requires correction rather than literal confirmation.** Its displayed conjecture has b(3)=3, whereas its own second term and explicit example give b(3)=2. The theorem yields b_2(3^e)=2*3^(e-1). For other odd primes the listed mod24 residue rules agree with (-2/p). The literal expression b(p*k)=p^(k-1)b(p) is also not a valid general identity as written: e.g. p=5,k=3 gives b(15)=12, not150. The proved prime-power identity uses p^k, not p*k. These discrepancies are identified, not silently corrected.

Main-repository and entry-specific web searches found no proof for these two entries; this is a bounded provenance check. The general representation theorem below is classical, so no novelty is claimed for that theorem or for the Legendre-symbol product itself. The contribution here is its explicit application and primitive-preserving bijections resolving the entry formulas with the stated A278081 corrections.

## Classical dependency
Shaun Cooper and Michael Hirschhorn, *On the number of primitive representations of integers as sums of squares*, Ramanujan Journal13(2007),7–25; DOI https://doi.org/10.1007/s11139-006-0240-6 ; primary author paper https://web.maths.unsw.edu.au/~mikeh/webpapers/paper139.pdf . Theorem2, equation(1.19) and factor(1.22), applied to the squarefree t=2 or5 and odd m, gives

    r_3^primitive(t*m²)=r_3^primitive(t)*m product_(p|m)(1-(-t/p)/p).

The 2-adic factor is1 because4 does not divide t*m². The squarefree base values are r_3^primitive(2)=12 and r_3^primitive(5)=24, by the signed permutations of (1,1,0) and (2,1,0). Counts include signs and ordering, as in the source. This established theorem is the only non-elementary mathematical dependency.

## Unified bijection
Let c=0 for t=2 and c=m for t=5. The quadruples in question have sum2c and squared norm c²+t*m². Send

    (a,b,c0,d) -> (x,y,z)=(a+b-c,a+c0-c,a+d-c).

Expansion gives x²+y²+z²=t*m². Conversely set

    (a,b,c0,d)=(c+x+y+z,c+x-y-z,c-x+y-z,c-x-y+z)/2.

For t=2 the triple has exactly two odd entries, since its norm is2 modulo4, and c=0. For t=5 it has exactly one odd entry and c=m is odd, since its norm is1 modulo4. Hence all four numerators are even in both cases. Direct expansion verifies the sum and norm, and the two maps are inverse.

The positive gcd is preserved. The quadruple norm is2m² or6m², congruent to2 modulo4, so its gcd g is odd. If an odd prime power p^e divides all quadruple coordinates, p^(2e) divides their norm. The constants2 and6 are squarefree, so valuation comparison gives p^e|m. Thus g|m, and g divides c and x,y,z. Conversely, if h=gcd(x,y,z), h² divides t*m² with t squarefree, so h|m. In particular h is odd, and the inverse numerators are divisible by h. Dividing by2 preserves their divisibility by h. Hence h divides the four coordinates. These two divisibilities prove equality of gcds; zero coordinates cause no exception.

Therefore Q_t(m)=r_3^primitive(t*m²). Substitution of the classical formula gives the claimed products. Multiplicativity on odd arguments follows by disjoint prime factors; at even arguments both sides of the coprime multiplicativity identity vanish. Empty products cover m=1. The residue-class descriptions follow from quadratic reciprocity, or directly from the familiar characters (-2/p) modulo8 and (-5/p) modulo20.

## Replay
Run `python3 check.py`; stdout must match replay.txt. Python3.10+ standard library only, no network. For each entry it compares all64 displayed terms; enumerates every integer triple for odd m<=127 and checks inverse equations and exact gcds; independently enumerates primitive quadruples for odd m<=51; checks multiplicativity for coprime u,v<=150. It also checks the corrected3-power clause through exponent14. Finite checks validate conventions and algebra; the infinite theorem uses the credited classical representation result. No Lean formalization or external submission is claimed.
