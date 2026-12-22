# Counterexample to Marashdeh's carry-slot conjecture (not Wilf's conjecture)

Primary M. F. Marashdeh, "Eliahou's number and Wilf's conjecture at depth four: the first level", arXiv:2612.31370v1 (17 Dec 2026), §6 Conjecture 6.1 explicitly asserts every depth-four first-level-profile numerical semigroup satisfies Ω≤V_all+A, with least-offset representations. See https://arxiv.org/html/2612.31370v1 text around lines 590–600. Conjecture 6.2 is W0+A≥0, and is NOT disproved by this work; main Wilf conjecture also untouched. Our explicit witnesses actually satisfy W0>0. A targeted prior-art search is still needed for this exact newly stated conjecture.

## The construction
Take any even integer k≥16. Put K=k³, δ=3K, γ=3K/2, m=3γ=9K/2, c=3m+δ. Define digit sets
 A0={0,1,...,k−1}, B0=k A0, C0=k² A0,
 Y=A0∪B0∪C0∪(K−A0)∪(K−B0)∪(K−C0).
Thus min Y=0, max Y=K and x=|Y|=5k−3: C0∪(K−C0) consists of k+1 multiples of k²; each of the other four sets contributes k−1 further elements, pairwise disjoint off these multiples (since k≥2).
Set X=γ+Y (so γ≤g≤γ+K=5K/2<δ), T=⟨m, {m+g:g∈X}⟩, and S=T∪[c,∞)∩Z. The latter is a numerical semigroup with multiplicity m, and c is its conductor: c−1=3m+δ−1 cannot be a sum of generators since with at most one generator it is too large; with two generators its offset would be m+δ−1>5K, exceeding max 2X; with three generators δ−1 cannot be in {0}∪X∪2X∪3X because max X<δ−1 and min 2X=δ; four or more generators total at least 4m>c−1. S is indeed closed under addition and cofinite. Every left primitive is m or m+g (all strictly below 2m), and no others because below c every element of S is in T. Hence depth q=ceil(c/m)=4 and first-level profile holds, in fact all non-m left primitives lie in its upper half.

## Exact additive-basis identity
The sumset 3Y is exactly [0,3K]∩Z, by four intervals covered by formal triple sums:
* A0+B0+C0 = [0,K−1].
* (K−A0)+B0+C0 = [K−k+1, 2K−k].
* (K−A0)+(K−B0)+C0 = [2K−k²+1,3K−k²].
* (K−A0)+(K−B0)+(K−C0) = [2K+1,3K].
Each is an integer interval because signed base-k digits of consecutive ranges fill their product box consecutively. These intervals overlap or touch consecutively (k≥2), so union covers all [0,3K]. Thus 3X=[m,m+δ]∩Z exactly.

## The wrap count, missing residues, and slot count
Use source definitions: for each m-residue t for which T has a representative below c+m, w_t is the least such element. Fix its least-offset representation, of maximal length ℓ in non-m left primitive generators. A wrap means floor((w_t−ℓm)/m)=1; Ω counts wraps. For every t∈[1,δ), 3X contains m+t, so T contains 4m+t<c+m. If t∉X, any least-element representation must have wrapped offset: no generator m can occur (would contradict minimality modulo m), and an unwrapped offset t is impossible because every sum of ≥2 elements of X is at least δ and a length-one offset would be in X. Hence Ω≥δ−1−x. In fact equality: all wraps have residues <δ at depth four by source Lemma 4.4 and proof of Theorem 4.2. Directly a wrap length ℓ can only be 2 or3, since length≥4 together with offset≥m gives ≥5m>c+m; for ℓ2, offset <2δ≤m+δ, for ℓ3 w<c+m forces offset<m+δ. Residue lies below δ; residues in X have unwrapped least element m+t. Therefore Ω=δ−1−x.

A is the number of residue classes modulo m absent in T∩[0,c+m), by Lemma 4.3(c) (or one representative from each class in [c,c+m)). All δ residues 0,…,δ−1 occur from 3X or w0=0; hence A≤m−δ=3K/2.

A slot (g,z), g∈X and z∈L=S∩[0,c), has z=w_t+(j−1)m for index j and value w_t+j(m+g). V_all counts those with value≥c+m=4m+δ (source §4, lines 310–316). We count all possible left residues:
- Residue 0, w0=0, j≤4: j=4 contributes all x since 4g≥6K>δ; j=3 contributes exactly one, g=maxX, since 3g≤15K/2=m+δ; j≤2 contributes none.
- A residue g0∈X, w=m+g0, j≤3: j=3 contributes all x (since g0+3g≥6K>δ), while j=2 only if g0=g=maxX because g0+2g≤15K/2=m+δ. j=1 none. Total x²+1.
- All other residues represented below c must come from two primitive generators with offset s∈2X⊂[δ,5K], hence w=2m+s≥2m+δ=c−m. Indeed the only sums of three generators below c have offsets below δ, therefore 0 or a single X offset, giving residues already treated; one generator or zero also treated. Such other w have just j=1. For a large slot its value w+(m+g)=3m+s+g must be ≥4m+δ; but s+g≤3 max X=m+δ, so equality forces s=2 max X, g=max X. Thus at most one further large slot (and it occurs: s−m=K/2, a low positive residue not in X, and no smaller value can represent it; w=3m+K/2 is least).
Collecting, V_all=x²+x+3 exactly. In particular Ω−V_all−A ≥ 3K−1−x−(x²+x+3)−3K/2 = (3/2)K−x²−2x−4. For x=5k−3 this equals (3/2)k³−25k²+20k−7, which is positive for k≥16: at k16 gives 57, and the derivative is positive thereafter (equivalently finite differences positive). Hence Conjecture 6.1 is false for infinitely many k, with cubic-scale violation versus V_all quadratic. The normalized gap divided by k³ has liminf≥3/2.

## Explicit witness and check
k=16 gives K=4096, m=18432, δ=12288, c=67584, x=77, and elementary bound Ω=12210, V_all=6009, A≤6144, so strict gap ≥57. Exact replay gives A=4725, gap=1476, n=2127, W0=117222.
A smaller concrete member k=12 also disproves it: K=1728, m=7776, δ=5184, c=28512, x=57, Ω=5126, V_all=3309, A=1815; gap=2. Here n=1211, D=5961, W0=48986>0 and W0+A=50801. Exact checker sibling marashdeh-conjecture61-digit-basis-checker-thin-1957.js. No smallest-counterexample assertion.
This is a disproof of the stronger technical carry-slot inequality, not of Wilf nor W0+A≥0.

## 19:58 sharp corrected inequality in the upper-half class
There is a stronger conceptual result accompanying the disproof: for every depth-four first-profile semigroup for which X⊂[δ/2,δ), the sharp universal constant multiplying A is 2:
             Ω ≤ V_all + 2A.
No constant λ<2 suffices, even restricted to this upper-half class.

Proof. Let x=|X|; if x=0 there are no wraps. Otherwise put γ=min X≥δ/2. Every wrap has residue t∈[1,δ), and none belongs to X, so Ω≤δ−1−x. The possible left residues w for t∈X have w=m+t, and w0=0, so the slots (g,3m+h) with g,h∈X and (g,3m) with g∈X all satisfy value≥c+m: respectively value 4m+h+3g and 4m+4g, with h+3g,4g≥2δ. They are pairwise distinct, hence V_all≥x²+x.

If no wrap has least-offset length 3, all wrap residues are values of pair sums modulo m, and Ω≤|2X|≤x(x+1)/2≤V_all. Otherwise some triple sum has value s<m+δ, so 3γ<m+δ. Consider J=[δ,3γ) within the interval [δ,m+δ). As in source Lemma 3.2, the decomposable elements in [c,c+m) after subtracting 3m are precisely the union Σ=(m+X0)∪2X∪(3X∩[0,m+δ)), with X0=X∪{0}. Indeed 3 generators require offsets≥δ, 4 generators offsets<δ and therefore either 0 or one element X, and no other generator count contributes. Within J no triple sum occurs, m+X0 contributes at most 1+max(0,2γ−m)≤1+2γ−δ points, and 2X contributes at most v=|2X\(m+X0)|≤x(x+1)/2 more. Consequently A≥|J\Σ|≥(3γ−δ)−(1+2γ−δ)−v =γ−v−1≥δ/2−v−1. Combining,
 V_all+2A ≥ x²+x+δ−2v−2 ≥ δ−2 ≥ δ−1−x ≥ Ω.
This establishes the corrected bound.

Optimality follows from the digit family: Ω=3K−1−x, V_all=x²+x+3, A≤3K/2, x=5k−3. For any fixed 0≤λ<2, Ω−V_all−λ A≥(3−3λ/2)k³−O(k²)>0 for all sufficiently large even k (negative λ trivially no better). Thus coefficient 2 is sharp. Exact statement concerns the upper-half class only; we do not claim Ω≤V_all+2A for mixed low/high profiles.

Prior-art gate: targeted web searches 22 Dec for exact Marashdeh title, Conjecture 6.1 wraps/slots, least-offset, counterexample found no matching result; trureturing has unrelated Marashdeh type inequality. Priority remains provisional. This corrected theorem is an independent strengthening of the counterexample and does not settle Conj6.2/Wilf.