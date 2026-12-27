# Exact injective chromatic number of every cylinder graph

Two independent internal mathematical/source audits passed; external priority and peer review remain provisional. This separately addresses the third cylinder question in Wehrmann–Koster Section 6. Dependency is their published torus upper bound; the sharp cylinder four-color classification is proved here.

## Source and statement

Moritz Wehrmann and Arie M. C. Koster, "Efficient total domination and related invariants in torus graphs", Discrete Applied Mathematics 389 (2026), 106–118, DOI 10.1016/j.dam.2026.03.047, https://www.sciencedirect.com/science/article/pii/S0166218X26001964 . Section 6 explicitly identifies efficient total domination, total domatic number, and injective chromatic number of cylinders P_m square C_n (m>=2,n>=3) as unresolved. The companion [efficient total domination companion](../Proof.md) covers the first.

An injective coloring assigns distinct colors to any pair of distinct vertices with a common neighbor, equivalently a proper coloring of the two-step graph N(G). This is the definition in the source §1.3, equation (1), including triangles, not the ordinary square or distance-exactly-two graph. The source's Theorem 12 gives a full classification for tori, in particular at most five except for the stated finite exceptional pairs. We use this established upper bound rather than claim it new. Song and Yue, "Injective coloring of some graph operations", Applied Math. Comput. 264 (2015),279–283, DOI10.1016/j.amc.2015.03.124, already treat path-grid products and general graph-product bounds. Their publisher abstract and accessible introduction do not give the following cylinder formula; the complete text was not accessible in the primary check, so priority remains provisional. Source Wehrmann–Koster explicitly distinguishes their path-grid result from the open cylinder question. Zhang–Zhang 2021, https://ccj.pku.edu.cn/Article/DownLoad?id=268625473&type=ArticleFile , treats the product of two cycles, not the present cylinder classification. Searches for cylinder injective coloring, exact path-cycle product formula, source authors, recent preprints and registries found these sources and papers on the distinct square chromatic number but no identified exact overlap. Live repository search for Wehrmann/Koster cylinder found none.

## Theorem

For m>=2,n>=3, write p=n/gcd(n,2).

If m=2, then chi_i(P_2 square C_n)=3 if 3 divides n, and 4 otherwise.

If m>=3, then

 chi_i(P_m square C_n) = 4 if p is even OR m<p,
                         5 otherwise.

Equivalently, for m>=3, circumference divisible by four always allows four colors. Odd circumference n allows four colors iff m<n. Circumference n congruent to 2 modulo 4 allows four colors iff 2m<n. Every remaining cylinder needs exactly five.

## Step 1. The height-two case

P_2 square C_n is cubic, so chi_i>=3. Any injective three-coloring partitions its vertices into three ETD sets because each open neighborhood has size three and sees all colors. The companion exact row-recurrence (or directly summing the two rows) gives necessity 3|n: if the two rows have respective counts s_1,s_2 in a fixed color, then 2s_1+s_2=2s_2+s_1=n, whence s_1=s_2=n/3. Sufficiency is the common row pattern j mod 3.

The two-step graph has exactly four distinct neighbors per vertex: same row with column j+2 and j-2, and the other row with j+1 and j-1, all indices modulo n. If n=4, the same-row neighbors j+2 and j-2 coincide, so degree is three, and the general upper bound Delta+1 gives four colors. For all other n>=3 these four are distinct. If n odd, steps of two connect every vertex of each row and diagonals connect the rows. If n even, there are two components, each with n vertices, consisting of a fixed parity in one row and the other parity in the second. The four-regular graph thus has components of size 2n>=6 for n odd and n>=6 even (excluding n=4); no component is K_5 or an odd cycle. Brooks' theorem gives chi<=4. This yields the exact height-two formula.

## Step 2. Reduction to a periodic king strip

Use cylinder vertices (i,j) with 1<=i<=m, j modulo n. On the infinite strip with j integer, all allowed two-step displacements between distinct vertices are

 (0,+/-2), (+/-2,0), (+/-1,+/-1),

provided both endpoints lie in the strip. Every displayed displacement has a genuine two-edge path within the strip, and these are all distinct nonzero displacements of two-step walks after projecting onto the cylinder. For n=3 a horizontal displacement of 2 gives an edge of the original triangle, as desired, because its endpoints share a neighbor; for n=4 opposite horizontal displacements project to the same neighbor, which has no consequence. No allowed displacement projects to the original vertex because n>=3 and the horizontal change is at most two.

On the parity substrip i+j even use integer coordinates

 u=(i+j)/2, v=(i-j)/2.

Then 1<=u+v<=m, and the displayed two-step displacements become horizontal, vertical, and diagonal unit steps of the integer lattice, i.e. the king graph induced by the strip. For the other parity use j-1 instead of j in this formula. The cylinder two-step graph is obtained on each parity substrip by quotienting by the translation (p,-p), where p=n/gcd(n,2). In detail, if n even, each original parity is well-defined and its strip quotient with translation n/2,-n/2 maps bijectively onto that parity component; if n odd, each original vertex has exactly one lift of even parity modulo 2n, so the single even strip quotient with translation n,-n maps bijectively onto the whole two-step graph. Every two-step walk can be lifted to the strip and the chosen parity, and its end remains of that parity; thus the quotient description is exact in both directions. The quotient does not identify endpoints of allowed unit king steps (would require p=1, excluded). For n=4,p=2, duplicate neighbors do not affect coloring.

Hence a four-coloring exists precisely when the king strip admits a proper coloring with period (p,-p). In the two-component case the two components have identical quotient structure, so one such coloring can be used independently on both.

## Step 3. Exact four-color structure of the king strip

Assume m>=3. Identify the four colors with the two-dimensional vector space F_2^2. A unit square with lower-left corner (u,v) and lower sum u+v in [1,m-2] is a clique K4 in the strip. Its colors must be all four vector values, whose sum is zero. Consequently opposite parallel edge differences agree.

For any fixed horizontal coordinate u, horizontal edges (u,v)-(u+1,v) exist for all integer v with 1<=u+v<=m-1. Successive such edges are opposite sides of one of those squares, so all their nonzero color differences equal a_u. Similarly all vertical edges (u,v)-(u,v+1) of fixed vertical coordinate v have common nonzero difference b_v. This uses m>=3 so the necessary adjacent squares exist; for m=3 there are exactly two edges in each equivalence chain. Put a_u,b_v in the set of three nonzero F_2^2 vectors.

A diagonal joining (u,v) to (u+1,v+1) exists for 1<=u+v<=m-2, and its difference is a_u+b_v, using two sides of the square. A diagonal joining (u+1,v) to (u,v+1) exists iff 0<=u+v<=m-1. For 1<=u+v<=m-2, its difference is again a_u+b_v by a two-edge path. At u+v=0 use the upper corner (u+1,v+1) with row sum 2; at u+v=m-1 use the lower corner (u,v) with row sum m-1. In either case the intermediate vertex lies inside the strip, and the difference is still a_u+b_v. Thus all diagonals are properly colored iff

 a_u != b_v whenever 0<=u+v<=m-1. (1)

The graph obtained by keeping only horizontal/vertical edges of the strip is connected: within any adjacent row pair a staircase of alternating horizontal and vertical steps realizes all shifts (1,-1) at a fixed row, and one can move between rows by a single horizontal or vertical step. Define antiderivatives A(u+1)-A(u)=a_u, B(v+1)-B(v)=b_v for all integers u,v, for example A(0)=B(0)=0. By edge connectivity, every coloring with these differences is of the form A(u)+B(v)+constant throughout the strip. Conversely such a formula gives the desired differences; (1) ensures proper coloring of every diagonal, while the nonzero differences ensure proper coloring of horizontal/vertical edges.

Periodicity with translation (p,-p) implies a,b individually p-periodic by shifting edges; for any p-periodic pair of sequences, the coloring formula is translation-invariant iff

 sum_{r=0}^{p-1} a_r = sum_{r=0}^{p-1} b_r  in F_2^2. (2)

Indeed translation changes A by the first sum, B by the negative second sum (equal to the second in characteristic two). The exact finite criterion is therefore p-periodic nonzero sequences satisfying (1) and (2).

## Step 4. Solve the exact finite criterion

Label the distinct nonzero vectors x,y,z, with x+y+z=0.

If p even, take every a_u=x and every b_v=z. Condition (1) holds and the two sums vanish. Therefore four colors work for every m in this phase.

If p odd and m>=p, each pair of residue classes u,v modulo p can be translated to representatives whose sum lies in [0,m-1], which contains an entire residue system. By (1) the alphabets of a and b are disjoint. They are nonempty subsets of three nonzero vectors; hence one is a singleton. Without loss its value is x, so its odd-length sum is x. The other sequence uses only y,z. An odd number of terms means exactly one of their two multiplicities is odd, so its sum is y or z, contradicting (2). Thus four colors are impossible.

If p odd and m<p, define a_u=x except when u=0 mod p, where a_u=y. Define b_v=z except when v=m mod p, where b_v=y. Each sequence has one y and an even number p-1 of its own other nonzero vector, so both sums equal y. The only equality a_u=b_v is when u+v=m mod p, which is never the case for u+v in the integer interval [0,m-1] because m<p. Thus (1) and (2) hold, and the antiderivative formula gives an explicit four-coloring of the quotient, including the boundary.

This is a constructive sharp characterization. It also gives a structural description of all four-colorings in terms of two finite one-dimensional nonzero step sequences satisfying (1),(2), apart from the independently chosen starting colors on the parity components.

## Step 5. Completing the five-color phase

For m>=3 the cylinder has degree-four interior vertices, so chi_i>=4. For all m,n choose M>m sufficiently large, e.g. a multiple of 12 greater than max(m,n,7). The cylinder is a subgraph of C_M square C_n via the first m consecutive rows. Every pair with a common neighbor in the cylinder has one in this torus. Wehrmann–Koster's published Theorem12 gives chi_i<=5 on this torus: no exceptional pair can occur since M>7. Restrict the coloring to the cylinder. In the phase excluding four colors, exact equality five follows.

No dependence on unproved graph-coloring conjectures. The known torus theorem supplies only the upper bound five; the complete sharp four-color threshold and its construction are the scoped contribution.

## Independent finite diagnostics, not proof dependencies

An independent direct search of the ordinary row coloring constraint generated initial rows and propagated the forced unique fourth color at each interior row, enforcing every boundary row and horizontal-distance-two restriction. For m=3,...,11, n=3,...,9, outcomes agreed with the threshold above.

An explicit integer check implemented the F_2^2 construction as xor of partial sums of the proposed residue-periodic sequences. It tested all m,n in 3,...,50 satisfying the four-color threshold, checking each vertex's actual original neighborhood colors for distinctness, including odd circumference wrap and n=4 quotient degeneracy: 827,912 vertex checks, all passed. The proof is independent of these diagnostics.

## Status and limitation

Named question in Wehrmann–Koster Section 6 answered for injective chromatic number, two independent mathematical/source audits passed; external priority provisional. No claim for the remaining total domatic problem, graph squares, proper injective coloring, list coloring, or external acceptance.
