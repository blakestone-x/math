# Exact equivalence relation of rational five-dimensional fixed-distance components
Primary Yang–Lei–Dai arXiv:2612.34316v1, Theorems5.4–5.5, prove for rational 0<q<4 with v2(q)≥2 the graph is disconnected, indeed infinitely many components, each bounded in dyadic denominators. They do not characterize which vertices share a component. Earlier internally audited d5 proof settles the converse for v2(q)≤1. This is an exact new characterization in the disconnected regime.

## Theorem
Let X5={x∈Q^5:||x||=1}, adjacency ||x−y||²=q, with a=v2(q)≥2, c=1−q/2, D=1−c²>0, and d=v2(D)≥3. Then x and y lie in the same connected component exactly as follows:
* If a≥3: ⟨x,y⟩≡1 mod 2^(d−1), where d=a.
* If a=2: ⟨x,y⟩≡1 or −1 mod 2^(d−1), where d=v2(4−q).
Congruences are in Q2, i.e. v2 of the indicated difference at least d−1. This is a concrete pairwise test for all rational vertices (no bound on individual dyadic denominators required).
In particular for a≥3, equivalent formulation is v2(||x−y||²)≥a, with x=y included; for a=2, either v2(||x−y||²)≥d or v2(||x+y||²)≥d.

## 1 Quaternion tail local facts
Use the dyadic Hamilton division algebra B=(-1,-1)_Q2, with N(u)=sum of four squared coordinates. The local facts are standard and were audited in d4 connectivity/explicit component proofs: maximal order O and unique maximal ideal P, residue F4; for u≠0, u∈P^j iff v2(N(u))≥j, with P²=2O, and P^j/P^(j+1) a four-element group for any integer j. One can see the general valuation statements from the usual division valuation v_B(u)=v2(N(u)); a uniformizer is 1+i of norm2. The reduced trace of every integral element O is in Z2 (also from the integral characteristic polynomial). Therefore if u,v∈P^d, then conjugation preserves the valuation, ūv∈P^(2d)=2^d O, and
       ⟨u,v⟩=Tr(ūv)/2 ∈ 2^(d−1)Z2.
This also holds if a tail is zero. Pairwise tail differences from distinct P^(d+1) cosets in P^d have norm valuation exactly d.

## 2 Necessity
Rational O5(Q) acts transitively on X5 via rational reflection, so it suffices to classify the component of e=e1. Write a point x=(h,u) with u a four-coordinate quaternion tail. Set
 B+={x∈X5:h≡1 mod2^(d−1)}, B−=−B+.
If x∈B+ or B− then N(u)=1−h² has valuation at least d (because h near one sign and the other difference has valuation1; d−1≥2). Thus u∈P^d. If h≠−1, the rational matrix
       g_x = [[h, −u^T],[u, I−u u^T/(1+h)]]
is orthogonal and sends e to x, by multiplying blocks and using u^T u=1−h². If h=−1 then real positivity gives u=0, and diag(−1,1,1,1,1) works with the same first row (h,−u^T). For any q-neighbor y of x, g_x^(-1)y=(c,v) has N(v)=D, hence v∈P^d. Its original first coordinate is h c−⟨u,v⟩≡h c mod2^(d−1). If a≥3, v2(c−1)=a−1 and v2(c+1)=1, so d=a and c≡1; therefore edges cannot leave B+. If a=2, c≡−1 mod4 and d=v2(c+1)+1=v2(4−q); c≡−1 mod2^(d−1), so edges exchange B+ and B−. In each case the component of e is contained in the asserted set.

## 3 Simultaneous real and dyadic rational approximation
The rational parametrization of the unit sphere given by f(t)=((1−N(t))/(1+N(t)), 2t/(1+N(t))), t a rational four-vector, is a bijection onto all points except −e over R, and from the open domain 1+N(t)≠0 over Q2 onto all dyadic points with h≠−1 (inverse t=u/(1+h); at such inverse 1+N(t)=2/(1+h)≠0). The two targets we use have h≠−1, and local approximations remain in the open nonzero-denominator domains. For any real sphere point other than −e and any Q2 unit point other than −e, choose rational t simultaneously near their real and dyadic parameters by weak approximation on Q. Elementary proof of this density: to approximate prescribed dyadic t0 with precision 2^k, fix sufficiently large denominator power of 2 times arbitrary odd integer B, then choose a numerator in the required residue class modulo a fixed power of 2; as B→∞ the resulting real progression of rational values has mesh tending to zero. Apply independently to coordinates. Continuity yields a rational sphere point in any prescribed real/dyadic open neighborhoods. For a real target −e approximate a nearby real point first. Consequently B+ is dense on the real sphere, and any further open dyadic conditions inside B+ are simultaneously approximable in real space.

## 4 Sufficiency inside B+
Take x,y∈B+ with real Euclidean distance <sqrt(D), say. (Any positive threshold ensuring simultaneous r<4D suffices.) They have tails u_x,u_y∈P^d. Choose a dyadic tail w in P^d whose class mod P^(d+1) differs from both tail classes; there are four classes and at most two exclusions. Since N(w) divisible by2^d, it follows 1−N(w)≡1 mod8, so choose dyadic square root b≡1 mod4. It satisfies v2(b−1)≥d−1 (since (1−b)(1+b)=N(w) and v2(1+b)=1). Thus z0=(b,w) is a Q2 unit point with positive-ball congruence and z0≠−e. For each x,y, tail difference from w has norm valuation exactly d, whereas scalar difference squared has valuation at least 2d−2>d. Thus v2(||x−z0||²)=v2(||y−z0||²)=d (the norm formula is rational polynomial evaluated dyadically).

Now choose a rational z by simultaneous approximation: dyadically close enough to z0 that it lies in B+ and the two squared-distance valuations remain d; real close enough to x (or their real midpoint) that 0<r_x=||x−z||²<4D and 0<r_y=||y−z||²<4D. For example choose real distance z−x <sqrt(D)/2; then distance z−y<1.5sqrt(D)<2sqrt(D). Positivity follows already from finite dyadic valuations.

For any pair of rational five-unit vectors at squared distance r∈(0,4D) with v2(r)=d, they have a common q-neighbor. This is the earlier d5 bridge calculation: rotate first to e, second t e+u, t=1−r/2, identify u∈B rational Hamilton tail, and write common neighbor c e + c u/(1+t)+u h where h is pure rational quaternion. It has norm one iff N(h)=R/(1+t)², R=4D/r−1. Positivity by r<4D, and v2(D/r)=0 gives R≡3 mod8. Positive rational dyadic unit of residue3 is three rational squares (clear odd denominator by its square and Legendre), so h exists. Thus x is linked to z by two q-edges and z to y by two q-edges. Both links are within actual graph; necessity already protects the component.

For arbitrary x,y∈B+, join their real points by a continuous great-circle path and subdivide it so consecutive targets are <sqrt(D)/2 apart. Approximate internal real points by rational points in B+ via §3 sufficiently closely to ensure consecutive actual distances <sqrt(D). Endpoints already belong. The previous argument provides graph paths between successive rational points. Hence B+ lies wholly in one component.

If a≥3 necessity and sufficiency identify component of e as B+. If a=2, B− is also internally connected by negation (graph automorphism), and there is a q-edge from e into B− because one may choose rational tail of norm D by Lagrange's four-square theorem (clear denominator). Hence B+∪B− is connected and is precisely the component of e. Transporting by rational orthogonal transformation yields the stated inner-product test. No claim about a component's exact graph diameter in this note, though the real-path proof gives uniform O(1/sqrt(D)) within each component.

## Scope/prior art
Source §5.1, Theorem5.5 and line740 establish only disconnection/infinite many, not components. This exact test strengthens those conclusions and combines with already audited complete connectivity for v2(q)≤1. Targeted novelty search is still needed. This is not a proof of higher-dimensional different quadratic forms or graph diameter classification. Cold audit requested.

ST independent cold PASS, 20:10, including local norm valuations, rational rotation, simultaneous approximation, bridge and sign case; stereographic domain correction above incorporated. Prior-art targeted exact title/distinctive congruence search found no matching result (priority provisional).
