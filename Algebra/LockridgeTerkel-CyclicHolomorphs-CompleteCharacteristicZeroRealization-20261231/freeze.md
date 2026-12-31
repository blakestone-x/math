# Characteristic-zero realization of cyclic holomorphs: exactly n≡2 (mod 4)

Primary source: Keir Lockridge and Jacinda Terkel, *Fuchs' problem for linear groups*, arXiv:2401.11583v2 (February 2026), https://arxiv.org/pdf/2401.11583v2 ; journal DOI 10.1080/00927872.2024.2310166. Actual source §3.2 printed p.10 (PDF p.10) states that characteristic-zero realizability of Hol(Z_n) requires n=2m with m odd, gives positive examples n=2,6, and names n=10 as the first open case. Its Theorem1.2 classifies all positive-characteristic finite-ring cases precisely (equivalently n divides 12, Theorem1.3(A)–(B)). We complete the characteristic-zero classification by an explicit mixed-characteristic triangular ring construction, and give a short independent proof of necessity. Combined with the source's positive-characteristic classification this finishes the cyclic holomorph realizability problem over all rings.

## Theorem 1

For all positive integers n the following are equivalent:
1. Hol(Z_n) is the complete unit group of a unital associative ring of characteristic zero.
2. n≡2 (mod 4).

The sufficiency holds already for the endomorphism ring of the finitely generated abelian group Z⊕Z_(n/2). More generally for any finite abelian group A the classical triangular endomorphism ring End_Z(A⊕Z) has characteristic zero and unit group Hol(A)×C_2. We do not claim a classification of arbitrary (noncyclic) abelian-group holomorphs, nor novelty of triangular rings or the general automorphism matrix formula.

### Proof of the general construction

Let A be any finite abelian group, written additively. Let E=End_Z(A), a unital ring with identity map 1_A. Take R=End_Z(A⊕Z). Since every homomorphism A→Z vanishes and Hom_Z(Z,A) is identified with A by evaluating at 1, every endomorphism is uniquely determined by a triple (a,x,b) with a∈E, x∈A, b∈Z:
  (u,k) ↦ (a(u)+kx,bk).
Addition is componentwise and composition reads
  (a,x,b)(a',x',b')=(aa', a(x')+b'x,bb').
This proves that R is a unital associative triangular ring, with identity (1_A,0,1). Its characteristic is zero because the third coordinate of the identity has infinite additive order. In particular no finite-ring theorem is being applied to this infinite ring.

The two diagonal projections R→E and R→Z are unital ring homomorphisms. Therefore an invertible triple requires a∈Aut(A) and b=±1. Conversely such a triple has a two-sided inverse
  (a^{-1},−b^{-1} a^{-1}(x), b^{-1}),
as follows immediately by multiplication on either side. Thus these are precisely all units.

Write eps_b for multiplication by b∈{−1,1} on A (automorphism central in Aut(A)). Set
  y=b^{-1}x,   u=eps_(b^{-1}) a.
Then y∈A and u∈Aut(A). Since b and b' are ±1, the multiplication formula yields
  (bb')^{-1}(a(x')+b'x)=u(y')+y,
  eps_((bb')^{-1})aa'=uu'.
Consequently the map
  (a,x,b) ↦ ((y,u),b)
is a homomorphism from R^× to (A⋊Aut(A))×{±1}, with the usual affine group law (y,u)(y',u')=(y+u(y'),uu'). It is bijective, since its inverse sends ((y,u),b) to (eps_b u,by,b). This proves R^× ≅ Hol(A)×C_2, including A=0, where R=Z and Hol(A) trivial. One may equivalently observe that the sign change (−1_A,0,−1) equals the central scalar −1 of R, providing the direct factor.

For m≥1 take A=Z_m=Z/mZ. Then End(A)=Z_m acting by multiplication, and R is the explicit mixed ring
  R_m={(a,x,b):a,x∈Z_m, b∈Z}, 
  (a,x,b)(a',x',b')=(aa',a x'+b'x,bb'),
with reduction of b' in the middle coordinate understood. If m is odd, the Chinese remainder isomorphism Z_(2m)≅Z_2⊕Z_m is a direct decomposition into characteristic coprime factors. Every automorphism respects the two factors, and all automorphisms of Z_2 are identity. Therefore Hol(Z_(2m))≅Hol(Z_2)×Hol(Z_m)≅C_2×Hol(Z_m)≅R_m^×. For m=1 this is just Z^×={±1}. This proves sufficiency for every n=2m with m odd. In particular all the remaining source cases n=10,14,18,... are realized, including arbitrary odd composite m. There is no restriction to m prime, prime powers, or m−1 with small prime factors.

### A direct obstruction to all remaining n

First observe the center of the cyclic holomorph. For n≥2 write elements as pairs (a,b) where a∈Z_n and b∈Z_n^×, with law (a,b)(a',b')=(a+ba',bb'). If (a,b) is central, commute it with (1,1) to obtain b=1, and with (0,−1) to obtain 2a=0. Conversely b=1 and 2a=0 imply centrality, since every unit acts trivially on the unique subgroup of order two if n is even, and the only such a when n is odd is zero. Hence the center is trivial for n odd and has exactly two elements for n even. The same trivial-center conclusion holds for n=1 directly. A characteristic-zero ring has distinct central units 1 and −1, so no odd n can occur, even if the ring is infinite or has additive torsion.

We record the following elementary obstruction. Suppose an associative unital ring of characteristic zero has a finite group of units and contains units h,s satisfying
  h²=−1,   s²=1,   shs=−h.
Set p=(1+s)h(1−s), q=(1−s)h(1+s). Because (1+s)(1−s)=0, both p and q have square zero. Hence 1+p and 1+q are units, with inverses 1−p and 1−q respectively. Finite order of these units implies p and q are additively torsion: for k a positive multiple of the order, (1+p)^k=1+kp=1, and similarly for q. On the other hand the relation sh=−hs gives
  p=2(1+s)h,  q=2(1−s)h,
so p+q=4h. A sum of additive torsion elements is additive torsion, and therefore some positive integer K satisfies 4Kh=0. Right multiplication by h^{-1} gives 4K·1=0, contradicting characteristic zero. This obstruction requires no assumption that additive torsion vanishes.

Now suppose 4 divides n and the entire unit group of a characteristic-zero ring is isomorphic to Hol(Z_n). Under that isomorphism −1, a nonidentity central unit, is the unique nonidentity central element, namely translation by n/2. Let h correspond to translation by n/4 and s correspond to multiplication by −1 on Z_n. Then h² is translation by n/2 and hence equals −1 in the ring. Also s²=1 and shs=h^{-1}=−h, using h²=−1. The obstruction just proved excludes this case. Thus n must be even but not divisible by 4. Together with the explicit ring this proves Theorem 1, without relying on the source's necessary-condition argument.

## Corollary 2: all characteristics and cardinalities

Hol(Z_n) is the complete unit group of an associative unital ring (any characteristic, finite or infinite) if and only if either n divides 12 or n≡2 (mod 4). The exact positive characteristic possibilities are the source's Theorem1.2 table. To apply that finite-ring result to an arbitrary positive-characteristic ring R with finite unit group, replace R by its unital subring generated by R^×. It consists of the additive span of finitely many units over the finite characteristic subring Z/cZ, since products of units are units. Thus this subring is finite, has the same characteristic, and its unit group is the original full group (it contains each unit and its inverse; conversely any subring unit is an original unit). This is a standard unit-generated reduction. The zero-ring case c=1 corresponds only to the trivial group n=1. The characteristic-zero theorem above is independent of that reduction.

In particular Theorem1.2's original positive-characteristic list and the source's known examples n=2,6 in characteristic zero are credited. The prior source §3.2 proves the necessary condition by its maximal-abelian and dihedral arguments, whereas here the square-zero calculation is a direct alternative. Classical facts about endomorphisms and automorphisms of direct products of abelian groups underlie the positive construction; no novelty is claimed for those general principles. The new application is the exact previously omitted n=2m odd family and its resulting full cyclic-holomorph classification.

## Priority scope (preliminary targeted search)

Actual arXiv2401.11583v2 p3 Theorem1.2, Theorem1.3, p8 Proposition3.1(B), and p10 §3.2 checked. The latter is the explicitly open classification and names Hol(Z10). Direct historical/current searches for Lockridge–Terkel holomorph characteristic zero, Hol(Z10) realizability, Fuchs holomorph triangular ring, and End(Z⊕C_n) automorphism holomorph formula found the source (latest v2 still open), general classical automorphism matrix representations, and unrelated holomorph papers. The standard block-matrix mechanism is credited; no first result about Aut(A⊕Z) claimed. Raw WRS14,045 and AIRR5,021 exact bounded-word holomorph(s), Lockridge, Terkel, Fuchs problem, 2401.11583 patterns zero. Own exact source ID was zero when the coordinated investigation started; explicit Hol(Z_n) characteristic-zero file search returned no matching packet. No exact prior application found in targeted sources, pending independent priority check. No external outreach or upload.
