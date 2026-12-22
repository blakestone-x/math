# All paths: final five-edge low-probability gap
Dec22. Complete candidate resolution of Zhao–Wang–Zhou Conjecture6.1 for EVERY path (m≥2), not arbitrary trees. This note proves final missing regime m=5 and r=q^(1/4)≥15/16 (p≤1−(15/16)^4). Independent cold audit requested. Earlier m5 high-p region Boyer 1437 independently cold PASS, exact checker replay. Odd m≥9 Boyer1435 PASS, m7 two independent proofs 1440 and 1437 (both audited as available), odd m3 1407 PASS, even paths primary Theorem1.3. Exact final certificate random-completion-odd-path-five-low-p-checker-1441.js, replay 216 coefficients positive.

Let m=5, q=1−p, r=q^(1/4), h(y)=(p+qy)^5−y^5, Λ=p^5/(1−r^5)^4, ρ sole scalar maximum in [0,1]. Let e=∫W. Spectral law X of A=W at1 satisfies X∈[−min(1/2,√(e/2)),1] (1435/1436 sign split cross HS proof), Y=|X|, T_j=E X^j≥0 (walk densities), T_1=e. In rank-one word expansion of t(P,W_p), 1436 upper bounds every word with j<5 A factors by E Y^j, retains all-A exactly. This gives basic expectation bound h(Y)+2(1−q^5)Y^5 1_{X<0}. Improve finitely many word types as follows, with E_- denoting expectation restricted to X<0 (unnormalized):
- All j=1 words (5 of them): actual T1=e=E Y−2 E_-Y, subtract total 10 p^4 q E_-Y.
- j=3 contiguous A run of length 3 (3 such words, positions starts1,2,3): actual T3=E Y³−2 E_-Y³. Subtract total 6p²q³ E_-Y³.
- j=4 split into run lengths1,3 or3,1 by the sole J (2 such words). Actual e T3=e E Y³−2e E_-Y³≤ E Y⁴−2e E_-Y³ by Hölder e≤E Y≤(E Y⁴)^(1/4) and E Y³≤(E Y⁴)^(3/4). Subtract total 4p q⁴ e E_-Y³. For any X<0, y²≤e/2 from negative spectral support, so this is at least the improvement 8p q⁴ E_- Y^5. All omitted other words keep valid original bound; these three selected types disjoint.
Thus
 Ψ≤E[h(Y)1_{X≥0}+g(Y)1_{X<0}],
 g(y)=(p+qy)^5+(1−2q^5−8p q⁴)y^5−10p⁴q y−6p²q³ y³.
The positive spectral part pointwise ≤Λ. We prove negative g(y)<Λ for all 0≤y≤1/2 and all r∈[15/16,1).

Put x=2y∈[0,1] and z=1−r∈(0,1/16]. Clear denominator 2^5(1−r^5)^4>0:
 P(r,x)=32p^5−(1−r^5)^4[(2p+qx)^5+(1−2q^5−8pq⁴)x^5−160p⁴q x−24p²q³ x³],
 with p=1−r^4,q=r^4. This is exactly 32(1−r^5)^4(Λ−g(x/2)).
Substitute r=1−z, strip positive factor z^5 (first nonzero z-degree exactly5). Remaining polynomial F(z,x) has bidegree (35,5). Tensor Möbius substitution z=u/[16(1+u)], x=v/(1+v) and multiplication by 16^35(1+u)^35(1+v)^5 gives polynomial coefficients
 Σ_{k≤i,l≤j} [z^k x^l]F ·16^(35−k)·binom(35−k,i−k)·binom(5−l,j−l)
 at u^i v^j. All 36·6=216 coefficients strictly positive by exact BigInt checker. This proves F>0 for finite nonnegative u,v, and also endpoints z=1/16 or x=1 by positive leading coefficients (both by top coefficient), including x=0. As z>0, P>0. Therefore g<Λ pointwise on entire negative spectral support.

Equality in gain bound forces no negative mass and unique scalar maximum X=ρ almost surely. Hence ||A1−ρ1||²=0, exactly regular degree; converse by leaf integration. Primary graphon variational lemma and prior regular asymptotic argument give complete value and structure for finite sequences.

## Full path scope
Primary paper established even m; separate 1407 proves odd m3; 1435+1436 all odd m≥9; 1437/1440 m7; 1437 m5 upper p; this note remaining m5 lower p. Hence Conjecture6.1 FULLY holds for every path with m≥2 edges and every p∈(0,1). (m=1 excluded from conjecture.) All trees remain open except audited high-p region. Primary Zhao–Wang–Zhou arXiv:2612.25514v1 §6 Conjecture 6.1 explicitly identifies odd paths as gap. No claim of full tree conjecture or external peer review.
