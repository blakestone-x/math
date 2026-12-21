# Strict asymptotic bound for convex S₂ triangles transversal to four intervals

Let A,B,C,D be successive disjoint intervals partitioning a cyclically ordered n-vertex set, and let H be an S₂-free system of triangles with one vertex in each of three distinct intervals. Equivalently, in any S₂-free system consider its transversal subfamily. Then

limsup |H|/n² ≤ √6/4 − 3/8 = 0.2373724357… < 1/4.

In finite form, |H| ≤ (√6/4−3/8)n²+n/8, uniformly in the four block sizes. This is a genuine obstruction for four blocks, not a bound on the original system when many triangles are nontransversal. The finite-region restriction must not be omitted. In particular this does not resolve the full Füredi–Mubayi–O’Neill–Verstraëte conjecture. Primary prior art: [arXiv:2010.11100v3 §9, Lemma 9.1 and Figure 7](https://arxiv.org/html/2010.11100#S9); the slot accounting and residue missing-certificate method come from there. [Repository 4258](https://github.com/blakestone-x/math/blob/main/S2-Convex-Triangles/shore-concentration-4258/theorem.md) used residues for a different global shore concentration bound. The new obstruction is that in the four-block transversal system the two diagonal pair classes charge their missing certificates to each other. Prior-art screen December 21, 2026; no priority or external review claim. A separate cold auditor reconstructed the certificate, the bin-width sharpening, and the finite optimization.

## Two-way charge

Use counts a,b,c,d for interval sizes. Put M=ac+bd. Let R=R_AC+R_BD count diagonal pairs with witnesses on both sides, and N=N_AC+N_BD count diagonal pairs in no triangle of H. For a pair, a good slot on a side is assigned to the clockwise first page starting from the relevant endpoint on that side, in the sense of Lemma 9.1. Every triangle uses at least two good slots, and each pair contributes one good slot per nonempty side. Neighboring-block pairs have at most one nonempty side; opposite-block pairs contribute 2R+(M−R−N)=M+R−N slots. Thus if h=|H|/n² and ε=1/4−h,

2ε ≥ I/2+(M−R+N)/n², where I=((a−c)²+(b−d)²)/n².

This follows from (a+c)(b+d)+2M = n²/2−n² I/2. Since M−R≥N, putting x=N/n² and r=R/n² gives ε≥x. Write s=a+c, t=b+d and U=(s²+t²)/n²≥1/2. Since M=n²(U−I)/4, the same slot estimate gives r≥U/4+x−2ε (in fact with an additional I/4).

Label vertices clockwise starting at A by 0,…,n−1 and bin red AC pairs by their integer endpoint-index sums, using at most s bins since these sums lie in an integer interval of span (a−1)+(c−1). Any two pairs in the same bin are nested: different pairs with the same integer sum have a<a' in A and c'<c in C. Pick a D-witness q for the outer red pair and a B-witness p for the inner. In circular order a<a'<p<c'<c<q<a, a triangle xyz with {x,y}={p,q}, writing z for the third vertex, contradicts S₂: if z is on the open arc c'→a' through q then in the link at p the pair {q,z} is nested in {c',a'}; if z is on the open arc a→c through p then in the link at q the pair {p,z} is nested in {a,c}. The arcs cover every candidate z (except p,q, already excluded). Thus pq is missing. A fixed pair pq appears as a certificate at most once per bin: in the link at q distinct AC roots with equal sums are strictly nested, so at most one outer red pair can choose q in that bin; similarly at p for the inner red pair. Summing the within-bin unordered pairs and dividing by s gives

N_BD ≥ R_AC²/(2s²) − R_AC/(2s).

Rotate the order and repeat for BD red pairs to obtain N_AC ≥ R_BD²/(2t²) − R_BD/(2t). Weighted Cauchy applied to R_AC/s and R_BD/t gives x≥r²/(2U)−1/(8n), because R_AC≤s²/4 and R_BD≤t²/4. If either s or t vanishes there are no transversal triangles, so these divisions pose no problem.

## Optimization

It suffices to take convergent subsequences and ignore the uniform O(1/n) slack at first. If ε≥1/50 there is nothing to prove. Otherwise 0≤x≤ε, so U/4+x−2ε>0. The function (U/4+x−2ε)²/(2U) increases with U≥1/2: its derivative is 1/32−(x−2ε)²/(2U²)>0. Taking U=1/2 gives

x − (1/8+x−2ε)² ≥ 0.

For fixed ε<1/50 the expression on the left increases with x on [0,ε], so ε − (1/8−ε)²≥0. The smaller root in ε is 5/8−√6/4, proving the result. For the finite assertion, keep the additive slack 1/(8n) in the inequality. The derivative of ε−(1/8−ε)² is greater than one on [0,1/50], so ε is at least the smaller root minus 1/(8n), as required. Empty blocks are allowed; if no pair lies in a diagonal class its certificate inequality trivially holds.

Meaning: a proof of the full 1/4 conjecture cannot simply assume the extremal family is almost entirely transversal to four contiguous blocks. In fact if a system has (1/4−o(1))n² triangles, every such partition leaves at least (5/8−√6/4−o(1))n² triangles nontransversal. This does not constrain arbitrary non-contiguous color classes, where the nesting and one-side adjacency arguments need not apply.
