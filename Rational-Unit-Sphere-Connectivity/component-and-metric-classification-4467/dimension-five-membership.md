# Exact connected-component membership on the rational 4-sphere

**Theorem (independently internally audited).** For rational 0<q<4 and d=v2(q)≥2, put c=1−q/2, which is an odd 2-adic integer. Let ε∈{1,−1} be its residue mod4, and m=v2(c−ε)≥2 (finite since −1<c<1 real). Then two rational unit vectors x,y in Q^5 belong to the same connected component of Γ_(5,q) iff
- if ε=1, <x,y>≡1 mod2^m;
- if ε=−1, <x,y>≡1 or −1 mod2^m.
Equivalently, if d≥3 (ε=1,m=d−1), iff v2(||x−y||²)≥d; if d=2 (ε=−1,m=v2(4−q)−1), iff one of ||x−y||²,||x+y||² has 2-valuation at least v2(4−q). Zero has valuation ∞. Together with independently audited n5 connectedness for d≤1, this gives exact component membership in dimension five, not just their number or denominator bounds. For d≥2 there are countably infinitely many components by Yang–Lei–Dai Theorem5.5; the new result identifies them.

## 1. Scalar prerequisites and necessary local restriction

Use the independently audited scalar-transition lemma from n5 connectivity 1158. With e=(1,0,0,0,0), any scalar t=<e,x> in [−1,1] rational occurs as a unit vector x, by four squares. Its entire slice is transitively permuted by the rational orthogonal stabilizer of e (quaternion norm isometries on last4 coordinates). For interior t,s, a scalar transition exists iff D≥0 and D representable by three rational squares, where
 D=(1−t²)(1−c²)−(s−ct)^2.
This is the quaternion calculation in 1158, including D=0 allowed through zero pure part. Positive D admissible iff not in −Q2^{×2} (Legendre); especially valuation even and normalized odd unit7 mod8 forbidden. Every nonempty dyadic open condition on s can be met simultaneously in any real open interval by rationals with large odd denominators.

Put h_c=v2(1−c²)=m+1, since c≡ε mod4, c+ε valuation1. Consider the proposed set of slices: t≡1 mod2^m if ε=1, or t≡±1 mod2^m otherwise; define sign δ∈{±1} by t≡δ mod4. Such t odd integral. For interior t, j=v2(t−δ)≥m, and h_t=v2(1−t²)=j+1≥m+1. Every vector in this slice has all coordinates 2-adically integral: its perpendicular four-vector v satisfies N(v)=1−t² of valuation≥3. A primitive integral 2-adic four-vector (at least one odd coordinate) has norm valuation at most2: number of odd coordinates 1 or3 gives odd norm, 2 gives val1, 4 gives norm≡4 mod8 val2. If v had negative minimum coordinate valuation k<0, scale by 2^(−k) to primitive, giving norm valuation 2k+≤2≤0, contradiction. Endpoints ±e trivially integral.

For d≥2, primary Lemma5.3 and Theorem5.4 of Yang–Lei–Dai arXiv:2612.34316 prove any adjacent vector to an odd-denominator (2-adically integral) vector again integral. Such integral unit vectors in Q2^5 each have exactly one odd coordinate (their mod8 square sum1; number odd must ≡1 mod4, all five odd gives5 mod8 impossible). Since t odd, x's odd coordinate is the first; adjacency inner product c odd forces the neighbor y's odd coordinate also first, hence s odd integral.

Suppose x in our proposed set, interior, y adjacent with scalar s. If v2(s−ct)<m, then it is ≥1 since s,c,t odd; put b=v2(s−ct). First term of D has valuation h_t+h_c≥2m+2, so gap h_t+h_c−2b≥4. Therefore D has valuation exactly2b and odd part ≡−1 mod8, forbidden by Legendre. (It cannot be zero because valuations unequal.) Thus s≡ct≡εδ mod2^m. If x endpoint ±e included, its neighbors have s=±c by adjacency, which obey the same congruence. Starting at e therefore never leaves the proposed set: for ε=1 sign always+; for ε=−1 signs may alternate but still ±. This proves necessity, including that −e excluded for ε=1.

## 2. Sufficiency of the local congruence

All interior t in proposed set have j≥m. We first reduce to j=m.

If j>m, choose s with exact v2(s−ct)=b=floor((j+m+1)/2), which is at least m+1. This specifies nonempty dyadic open condition. Let H=h_t+h_c=j+m+2. As b=floor((H−1)/2), H−2b is1 or2. Thus D has valuation2b and normalized odd part is −1+2^(H−2b)u mod8 with u odd: residue1 or5 if gap1, residue3 if gap2, all admissible. Pick such rational s in an interval near ct where D>0 (possible since D(t,ct)>0 for interior t). Since c has deviation from sign ε of exact valuation m and t deviation from δ of larger valuation j, ct−εδ has valuation exactly m. Perturbation s−ct of valuation≥m+1 leaves v2(s−εδ)=m. This reaches an exact-m slice of appropriate sign in one step.

Now t exact j=m. For any s satisfying v2(s−εδ)=m, we have v2(s−ct)=m: write c=ε(1+2^m u), t=δ(1+2^m v) with u,v odd, so ct≡εδ mod2^(m+1), whereas s−εδ has exact m. Because H=2m+2, D normalized by 2^(2m) is −1+4·odd≡3 mod8, admissible whenever positive. Thus within exact-m slices, transitions require only sign product ε and real D>0.

Choose η=(1+|c|)/2 strictly between |c| and1. From any such t (nonzero, since odd integral), choose s in exact-m dyadic class with sign εδ and real sufficiently close to ct that D>0 and |s|<η|t|. Dyadic approximation guarantees existence. Repeating brings |t| below any fixed δ0>0. Choose δ0 small enough that D(t,s)>0 whenever |t|,|s|<δ0, by continuity and D(0,0)=1−c²>0. Choose rational interior anchor t_+ very small real with v2(t_+−1)=m, and if ε=−1 another t_- with v2(t_-+1)=m. Both exist by approximation; take magnitudes<δ0. If ε=1, every contracted slice connects directly to t_+ (same sign). If ε=−1, every contracted slice connects to opposite-sign anchor, and anchors themselves adjacent (both small, correct sign product). Hence all exact-m allowed slices lie in one component of slices. Since c has exact m and is neighbor scalar from e, this component is reachable from e. The j>m reduction connects all other interior allowed slices. Endpoint e already included; −e included only ε=−1 and adjacent to reachable −c slice. Stabilizer transitivity makes entire slices reachable, completing sufficiency for e.

## 3. All components and equivalent norm criterion

For arbitrary x,y, rational orthogonal transitivity gives g∈O5(Q) sending e to x; graph automorphism. Then y lies in C(x) iff g^−1 y lies in C(e), its scalar =<x,y>. This proves exact stated criterion without requiring choice of g in output. If d≥3, c=1−q/2≡1 mod4 and m=d−1, so dot≡1 mod2^m iff v2(2−2dot)≥d. If d=2, c≡−1 mod4 and m=v2(4−q)−1, so dot≡±1 iff one of 2±2dot has valuation≥v2(4−q). This confirms equivalent distances expression.

Novelty gate: primary Yang–Lei–Dai arXiv:2612.34316v1 Lemma5.3/Theorem5.4 and Theorem5.5 give parity preservation and infinitely many components, not this exact membership; our earlier n5 proof treats d≤1 only. Independent cold audit passed; the separate direct dominance proof also avoids needing primary parity preservation. External peer review remains outstanding.
