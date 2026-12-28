# Global shuffle decompositions over fixed alphabets: ternary full/primitive and five-letter partial

Two independent mathematical/source audits passed. Historical priority and external review remain provisional; no binary global or minimum alphabet classification claim. Fixed alphabet solution of the three global decision classifications in Jugé–Vialette §7; the root forcing, iterated-shuffle hardness and arithmetic lifting toolkit are explicitly prior-derived.

## 1. Exact source and scope

Vincent Jugé and Stéphane Vialette, *On the Structure and Complexity of Shuffle Decompositions*, ISAAC 2026, LIPIcs 399, article 43, DOI 10.4230/LIPIcs.ISAAC.2026.43 (published 2 December 2026), https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ISAAC.2026.43 and full 13-page PDF https://drops.dagstuhl.de/storage/00lipics/lipics-vol399-isaac2026/LIPIcs.ISAAC.2026.43/LIPIcs.ISAAC.2026.43.pdf .

Section 2 defines a k-shuffle as a word partitionable into k identical subsequences, and the three global classes using proper divisors 1<k<n of length n. For composite lengths, full means all, primitive none, partial some but not all. Our hardness constructions have composite lengths; conventions at n=0,1 or primes can be checked separately in membership algorithms. Source Theorems 12,18 establish NP, coNP, DP completeness respectively but allow alphabets growing with the instance. Final §7 p43:13 explicitly asks whether these classifications persist over fixed alphabets, particularly binary. Source also asks about spectrum and enumeration; a partial two-pass spectrum theorem is linked below, not a general answer. The source's fixed-pair Proposition 17 is not fully settled for every fixed pair by this note.

**Theorem A.** For every fixed alphabet of size at least three, full shuffle decomposability is NP-complete and shuffle primitivity is coNP-complete. Both hardness claims hold for lengths p² where p is a prime varying with input. At these lengths deciding p-shufflability is NP-complete.

**Theorem B.** For every fixed alphabet of size at least five, partial shuffle decomposability is DP-complete. Hardness holds for lengths p³, with p prime varying with input, and uses only the two proper multiplicities p,p². Consequently the three global decision classifications all hold on every fixed alphabet of size ≥5. No claim of minimum threshold or binary case.

## 2. Mandatory classical hardness dependency

Manfred K. Warmuth and David Haussler, *On the complexity of iterated shuffle*, JCSS 28(3) (1984), 345–358, DOI 10.1016/0022-0000(84)90018-7, https://www.sciencedirect.com/science/article/pii/0022000084900187 . Given words v,w, deciding if w is the iterated shuffle of copies of the GIVEN word v is NP-complete, including binary alphabets. Their direct 1981 technical report https://spl.cde.state.co.us/artemis/ucbserials/ucb51110internet/1981/ucb51110201internet.pdf has Theorem 3.2 (ternary), Lemma 4.5 (shuffle-resistant binary encoding), and Corollary 1 after Lemma 4.5 explicitly extending Theorem 3.2 to binary. For published corroboration Rizzi–Vialette, *On recognising words that are squares for the shuffle product*, TCS 956 (2023) 111156, DOI 10.1016/j.tcs.2023.111156, source https://www.sciencedirect.com/science/article/pii/S0304397517303134 explicitly cites identical-root fixed-alphabet hardness. Their text only notes ternary; the older report gives binary directly.

Use binary input (v,w), v nonempty, |w|=m|v|, m≥1. Trivial malformed/empty cases can be mapped to constant YES or NO well-formed instances, so hardness persists on this promise. For example v=01,w=01 is YES, v=01,w=10 is NO. Given SAT formula choose polynomial such reduction, with m bounded by output length.

WH report Lemma 4.1(iv) already contains one-marker root forcing for multiplicity m+1. We explicitly credit that idea; the needed uniform larger-multiplicity version repeats initial forced copies.

## 3. One-marker forced-root lemma with arbitrary larger multiplicity

Fix binary v,w as above. Let a be a third letter, ℓ>m. Set
  X(v,w;ℓ) = (a v)^(ℓ−m) a^m w .
It contains precisely ℓ occurrences of a, begins with a, and has length ℓ κ where κ=|v|+1 is independent of ℓ.

Claim: X is an ℓ-shuffle iff w is a shuffle of m copies of v.

Forward: split w into m given v copies, assign one of last m a's to each, use each first ℓ−m av block as a separate copy. All roots av.

Reverse: every equal root begins with a because first letter of X is a; each contains exactly one a by count. Before second a only one copy has started, so every letter of first av block belongs to it. Its length equals root length κ, so that copy is complete and root exactly av. Repeat for remaining ℓ−m isolated av blocks, since all later copies are unstarted until their own a. Suffix a^m w decomposes into m copies of av. Remove markers. Construction has polynomial size when ℓ is polynomially bounded; no arbitrary fixed ℓ hardness is claimed.

## 4. Ternary prime-square hardness: padding without extra alphabet

For nonempty binary v, choose x distinct from its last letter. For r≥0 put v'=v x^r, w'=w x^(mr). Then
  w' ∈ Shuffle_m(v') iff w ∈ Shuffle_m(v).
Forward append r trailing x's to each v. Conversely each copy's initial v segment ends with a letter other than x, hence occurs entirely within w, before trailing x run. These m initial segments consume exactly m|v|=|w| positions, so partition w into v copies. This remains true if w itself ends in x: original |w| determines boundary.

Select prime p>max(m,|v|+1). Bertrand's postulate bounds p by twice that maximum (which is ≥2); trial division polynomial in this polynomial-size range. Put r=p−|v|−1≥1. Define Z=X(v',w';p) with a single third symbol a. Its length p(|v'|+1)=p². Then Z is p-shuffle iff original iterated-shuffle instance YES. Only proper divisor p, so full exactly YES, primitive exactly NO. This strengthens source Corollary 11/Theorem 12 to ternary, avoiding extra padding symbol.

## 5. Contiguous separator lemma

Let U,V use any same alphabet not containing c, L≥1. For any d≥1 with d|L,
  U c^L V is a d-shuffle iff U and V are both d-shuffles.
Forward append c^(L/d) between separate root pairs. Necessity: each root has L/d≥1 c's. All c's ambient in the one contiguous block, so no root has a non-c letter between two c's. Every root has common form u c^(L/d) v, u,v c-free. Its u positions precede its first c and cannot be in c block or V; its v positions follow its last c and cannot be in c block or U. Therefore partition U into the u portions and V into v portions. This allows exact conjunction even sharing alphabets. Source Lemma 10 used disjoint factor alphabets instead.

## 6. Five-letter prime-cube DP hardness

Use canonical DP-complete SAT-UNSAT (Papadimitriou–Yannakakis 1984). From φ,ψ independently obtain binary iterated-shuffle inputs (v_j,w_j), m_j=|w_j|/|v_j|, κ_j=|v_j|+1, YES iff associated formula satisfiable.

Choose prime p>max(m_φ,m_ψ, κ_φ+κ_ψ+2), polynomially bounded/computable. Put X_j=X(v_j,w_j;p), sharing fixed alphabet {0,1,a}. Length |X_j|=pκ_j; each p-shuffle iff formula satisfiable.

Choose fourth letter b, fresh to both X_j. Write X_φ=x y, y last single letter. Define
  U = x b^(p−1) y b X_φ^(p−1) b^(p(p−1)),
  V = (b^p X_ψ)^p.
Exactly source square lift Wsq and divisible lift Wdiv, Lemmas 13 and 15 with ℓ=k=p. y≠b and p divides |X_φ| as required. Their results:
  U p-shuffle iff U p²-shuffle iff X_φ p-shuffle;
  V always p-shuffle, and V p²-shuffle iff X_ψ p-shuffle.
Sizes |U|=p|X_φ|+p²=p²(κ_φ+1), |V|=p|X_ψ|+p²=p²(κ_ψ+1).

Let q=p−κ_φ−κ_ψ−2>0. Choose fifth letter c, fresh, and set Z=U c^(p²q) V.
Length exactly p³, alphabet {0,1,a,b,c}. By separator lemma with d=p and p² (both divide p²q):
  Z p-shuffle iff φ satisfiable;
  Z p²-shuffle iff both φ,ψ satisfiable.
Thus partial iff φ satisfiable AND ψ unsatisfiable. The reverse combination p² positive and p negative cannot occur in this family. Since p prime, exactly these two multiplicities proper, no extraneous ones. All length parameters polynomial in formulas. This is source Theorem 18 scheme with ternary root oracle and shared-alphabet separator replacing disjoint alphabets. No DP first claim for arbitrary alphabet.

For independent verification, the source lifts can be reconstructed from ordered rectangle witnesses: sort each equal-letter column independently; strict row order preserved by order statistics (source Prop 4). Wdiv always p-shuffle by its p identical blocks. If X is p-shuffle, each of its p copies contributes p roots, attaching corresponding b to each. Conversely any p²-root begins with b and contains exactly one b; last p roots start in final b^p block and their combined length equals that whole suffix b^p X, forcing X p-shuffle after stripping b.

Wsq: if X is p-shuffle with root r, its p copies provide p² ordered rows, each first p−1 row in first X ends before final letter y (ordered rectangle last column), last row ends at y. Attach each b in order to get p² roots r b. Also group r copies of matching rank across X blocks to get p roots r b r^(p−1) b^(p−1). If U p²-shuffle, every root ends with b, contains exactly one b. First p roots finish within prefix x b^(p−1) y b whose length equals their combined lengths; stripping b gives X p-shuffle. If U p-shuffle, the final p(p−1) b's force root to end with b^(p−1): one copy receives at least p−1 of these b's, all making a suffix. Root has p b's, hence form F b H b^(p−1), |FH|=|X|. One of first |X| input positions is b, so |F|<|X| (first b needs completed F prefix), H nonempty. First b of each row cannot occur in final all-b block, because later H is nonempty and b-free. Thus first p b's are all distinct first b's of rows, while all other b's suffix occurrences. All x positions before first b belong to F portions. All later X^(p−1) positions after first p b's cannot belong to F. Only y undecided: if not in F, p|F|=|x|=|X|−1 contradicts p|X|. Hence x,y partition exactly into p F portions, giving X p-shuffle. This is source Lemma 13 with explicit nonempty-H argument.

## 7. Membership and limits

For word length n enumerate proper divisors by trial division ≤n. Each d-shufflability certificate assigns positions to copies, verified in polynomial time. Full NP (certificates all admissible d), primitive coNP (complement certifies one positive d for composite lengths; prime/tiny predetermined), partial DP (at least one positive and at least one negative, equivalently complement primitive ∩ complement full with trivial conventions handled). Uniform for every fixed alphabet. Thus Theorems A/B give completeness.

Binary square result Bulteau–Vialette 2020 DOI 10.1016/j.tcs.2019.01.012 separate k=2, not needed. Simpler ternary primitivity reduction from binary squares appending exactly two fresh markers is possible, weaker prime-square promise and redundant. Binary global full/partial classification not settled, nor all source Proposition 17 fixed pairs. No general spectrum or enumeration claims.

Priority gate: exact repository code search "On the Structure and Complexity of Shuffle Decompositions" on blakestone-x/math default branch returned zero. Conventional exact title plus fixed alphabet yields original source and earlier classical hardness, no matching fixed-alphabet global classification found. Specialized registry search separately requested; no first priority guarantee. Mandatory credit WH 1984 and 1981 root forcing and binary hardness, JV 2026 own square/divisible lifts and original Theorem 18 reduction.


[Geometry audit](Audit-Geometry.md) · [Prior audit](Audit-Prior.md).

## Structural companion: all multiplicities of two alphabet-ordered passes

For W=(a₁^A₁…aₘ^Aₘ)(a₁^B₁…aₘ^Bₘ), all shuffle multiplicities are given by a floor/ceiling arithmetic criterion, not just k=2. Increasing-root versus unique descent provides an exact dichotomy, with divisibility bands and examples of both upward and downward failures in the general class. The prior binary four-run square theorem is explicitly credited. This is a partial answer to the source spectrum question, not arbitrary-word classification.

[Full theorem](Two-Pass-Shuffle-Spectrum.md) · [Energy audit](Audit-TwoPass-Energy.md) · [Director audit including 18,249 finite checks](Audit-TwoPass-Director.md) · [Reproducer](check_two_pass.js). Two independent internal audits, priority provisional.
