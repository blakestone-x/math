# Maximum directed graph frequency is strongly NP-complete

Primary source: Rasoul Shafipour, Ali Khodabakhsh, Gonzalo Mateos and Evdokia Nikolova, "A Directed Graph Fourier Transform with Spread Frequency Components," IEEE Transactions on Signal Processing 67(4), 946–960 (2019), arXiv:1804.03000v2 (23 September 2018), https://arxiv.org/pdf/1804.03000 . Definition (2), optimization (6), Proposition 1(2), and the Conclusions (arXiv printed p13; journal p958) are the exact relevant statements. The authors explicitly leave the computational complexity of maximum digraph frequency open, separately asking for the best approximation ratio. Their Proposition 1(2) gives the value on a directed cycle; Proposition 3 gives a 1/2 approximation on arbitrary weighted digraphs. We resolve the exact complexity question and prove a fully polynomial approximation obstruction, not the optimal constant approximation ratio.

## 1. Theorem and local equality gadget

The input is an N×N nonnegative rational adjacency matrix A, with zero diagonal without loss of generality, and a rational threshold T. The source defines D_A(x)=Σ_(i,j) A_ij [x_i−x_j]_+², where [z]_+=max(z,0), and f(A)=max_{||x||₂=1} D_A(x). Our decision problem asks f(A)≥T. We prove this decision problem is strongly NP-complete, even on complete bidirected graphs with positive integer weights of polynomial magnitude and antisymmetric differences supported on vertex-disjoint unit directed triangles. The decision reduction has an integer threshold K+2, an explicit universal upper bound K+2, and distinguishes equality from a deficit at least 1/(10⁶ M), where M=N/3. Consequently an FPTAS does not exist unless P=NP.

For a unit clockwise directed triangle, label the three coordinates (a,b,c) in clockwise order, and write H(a,b,c)=[a−b]_+²+[b−c]_+²+[c−a]_+². Then

    H(z) ≤ 2||z||², with equality precisely on the union R of
    the three closed rays s(1,−1,0), s(0,1,−1), s(−1,0,1), s≥0.

This includes the zero vector. The value 2 is the n=3 case of the source's Proposition 1(2); the equality characterization is the mechanism we need. If exactly one difference is strictly positive, say a−b, then H=(a−b)²≤2||z||² by Cauchy–Schwarz, with equality iff z=s(1,−1,0) and s>0. If exactly two differences are strictly positive, they are consecutive in cyclic order, say a−b=u>0 and b−c=v>0. Then H=u²+v²<(a−c)²≤2||z||². If none is positive, all coordinates equal and H=0, so equality requires z=0. This proves all cases.

A quantitative form, useful below, is

    dist(z,R)² ≤ 2(2||z||²−H(z)).

In the one-positive case, projection onto the corresponding nonnegative ray is also orthogonal projection onto its span (its coefficient is the positive difference divided by 2); the deficit equals twice that squared distance. In the two-positive case, subtract the coordinate mean, leaving z' with ||z'||²=(2/3)(u²+uv+v²). Thus 2||z'||²−H=(u²+4uv+v²)/3≥||z'||²/2. Adding the constant-coordinate mean part increases the deficit by twice its squared norm. Therefore the deficit is at least ||z||²/2, and projection onto the zero vector suffices. The no-positive case is immediate.

## 2. Encoding exact-one-in-three satisfiability

Use monotone (positive) exact-one-in-three SAT, the classical NP-complete Boolean problem in which every clause of three distinct variables requires exactly one true variable (Schaefer, STOC 1978, "The complexity of satisfiability problems", DOI 10.1145/800133.804350; equivalently its positive one-in-three relation). Let there be m variables and r clauses. We may assume m≥1. Construct M=m+1 disjoint triangle blocks of three coordinates each: block 0 is an anchor, blocks 1,...,m correspond to variables. Denote the jth coordinate of block i by x_ij for j=1,2,3, let S_i=x_i1+x_i2+x_i3, and let ℓ_i=x_i1−x_i3. Use the following homogeneous linear equations with integer coefficients:

    3x_03−S_0 = 0;
    ℓ_i−ℓ_0 = 0                         (1≤i≤m);
    ∑_(i in C) (3x_i1−S_i) −3ℓ_0 = 0   (each clause C).

Let B be the matrix of their coefficient rows, Q=B^T B. Since each row has coordinate sum zero, Q 1=0. The coefficient rows have Euclidean norms at most sqrt(36)=6: the first row is (−1,−1,2), variable row has four ±1 entries, and a clause row has three disjoint (2,−1,−1) blocks and an anchor (−3,0,+3), giving squared norm 36. The matrices are integral and all entries of Q have polynomial magnitude, at most 9(r+m+1) by bounding each coefficient magnitude by 3.

We claim that there is a nonzero x all of whose triangle blocks lie in R and with Bx=0 precisely when the SAT instance is satisfiable. All such blocks automatically have S_i=0. The anchor equation forces x_03=0, hence x_0=t(1,−1,0), t≥0. If t=0, every ℓ_i=0, but the three nonzero rays have ℓ respectively s,s,−2s for s>0. Thus all blocks would be zero, contradiction. So t>0. The ℓ_i constraints force each variable block to be either t(1,−1,0) or t(0,1,−1). Read the first as true and the second as false. Clause equations become 3t times (number of true literals minus one), giving precisely the required SAT conditions. Conversely any satisfying assignment gives these blocks with t=1, anchor t=1, and obeys every equation. Normalize the resulting nonzero vector by its Euclidean norm without changing the constraints or ray membership.

## 3. Realization as a nonnegative weighted graph

For this construction N=3M. Put H_0=1+max_{i,j}|Q_ij| and K=N H_0. (Here the subscripts of Q denote individual graph coordinates, rather than triangle blocks.) For each pair of distinct vertices i,j, include an arc in both directions with the same weight

    w_ij=H_0+Q_ij ≥ 1.

Add one to the weight of each of the three clockwise arcs of every triangle. This creates a complete bidirected graph (no parallel arcs are needed, just increased weights). Every integer weight is at most 2H_0, and the construction is polynomial in the explicit SAT input size. The Laplacian of the symmetric part is exactly

    L = K(I−11^T/N)−Q.

Indeed offdiagonal entries of L are −H_0−Q_ij=−w_ij, and both sides have zero row sums, so diagonals agree. Two opposing arcs of equal weight contribute w_ij ([x_i−x_j]_+²+[x_j−x_i]_+²)=w_ij(x_i−x_j)²; summing over unordered pairs yields x^T L x. The remaining unit triangle arcs contribute the disjoint local H's from Section 1. Therefore for every real vector x,

    D_A(x)=K||x||² − (K/N)(Σ_i x_i)² − ||Bx||² + Σ_(blocks i) H(x_i)
           ≤(K+2)||x||².

Equality for nonzero x holds iff every triangle block is in R and Bx=0 (the blocks in R already imply the total-coordinate sum is zero). Compactness of the unit sphere gives attainment. By Section 2, f(A)=K+2 iff the SAT instance is satisfiable; otherwise f(A)<K+2. This is a many-one polynomial reduction with positive integer weights and threshold bounded by explicit polynomials in m+r, hence strong NP-hardness. It does not rely on negative adjacency weights, loops, or multi-arcs. This already resolves the exact open complexity question of Shafipour et al.

## 4. General NP membership for rational thresholds

For completeness, a YES instance with rational input always has a nonzero rational vector v of polynomial bit length satisfying D_A(v)≥T||v||². Note that length and magnitude of T are part of the input. Homogeneity makes this a certificate verifiable with exact rational arithmetic. Here is a proof which also handles an optimum equal to T.

If T≤0, any unit standard basis vector suffices. Otherwise let x maximize D_A on the unit sphere and let λ=f(A)≥T. The function D_A is continuously differentiable, even at ties (the function [z]_+² has derivative zero at zero). Let E be exactly the arcs i→j with x_i>x_j. Define the rational symmetric Laplacian L_E=Σ_(i,j in E) A_ij(e_i−e_j)(e_i−e_j)^T. Stationarity on the sphere gives L_E x=λx, since the gradient of D_A at x is 2L_E x, and x^T L_E x=D_A(x)=λ. In particular λ is an eigenvalue of a rational matrix whose entry bit lengths are polynomial in the input.

When λ=T, consider the rational linear system

    (L_E−T I)v=0;
    v_i−v_j≥0 for (i,j)∈E;
    v_i−v_j≤0 for (i,j)∉E with A_ij>0.

Choose a coordinate where x is nonzero and constrain v_k=sign(x_k) by rescaling x by the positive scalar 1/|x_k|. This system is feasible, and by the elementary polynomial bit-size bound for rational linear feasibility (e.g. basic feasible solution using a positive/negative variable split and slack variables, Cramer's rule) has a rational feasible v of polynomial bit size. All arcs at ties contribute zero, so even weak sign constraints imply D_A(v)=v^T L_E v=T||v||². No algebraic eigenvector needs to be supplied.

When λ>T, there is a uniform inverse-exponential separation λ−T≥2^{-poly(input)}. For detail, take a positive common integer denominator D for the entries of L_E and for T, by multiplying all input denominators; its bit size is polynomial. The integer monic characteristic polynomial P(z) of D L_E has degree N and coefficients of polynomial bit size (determinant bound). All its real roots have magnitudes bounded by R=max(1, N max|(D L_E)_ij|), of polynomial bit size. Write a=DT, an integer, and divide P by the full factor (z−a)^k if a is a root, producing an integer monic polynomial P_0 with no root at a. Then 1≤|P_0(a)|=Π_{j among remaining roots}|a−μ_j|, and Dλ is among them. Every other factor is at most |a|+R+1. Thus D(λ−T)≥(|a|+R+1)^{-(N−1)}, proving the asserted separation with polynomial bit exponent, whether or not a is a root.

The continuous objective F(v)=D_A(v)−T||v||² has a Lipschitz bound on ||v||≤2 of polynomial bit size (for example 16Σ A_ij+4|T|, by triangle inequality for differences and the derivative bound for [z]_+²). At x, F(x)=λ−T. Approximate each coordinate of x by a rational number with a common power-of-two denominator of polynomial bit size, making ||v−x|| smaller than both 1/2 and half the ratio of the separation bound to the Lipschitz bound. Such v is nonzero and F(v)>0. This establishes existence of a polynomial certificate. The verifier checks the rational vector directly, not the active set or an algebraic number. The general decision problem is in NP, proving strong NP-completeness by Section 3.

## 5. An explicit inverse-polynomial gap and no FPTAS

For the constructed graph let ||x||=1 and δ=K+2−D_A(x)≥0. Its nonnegative terms are

    δ = (K/N)(Σ_i x_i)² + ||Bx||² + Σ_i (2||x_i||²−H(x_i)).

From the quantitative triangle inequality choose y blockwise on R with ||x−y||≤sqrt(2δ), including y_i=0 if appropriate. Put ε=sqrt(δ). Then ||y||≥1−sqrt(2)ε, and each row b of B satisfies

    |b y| ≤ |b x|+||b|| ||x−y|| ≤ (1+6sqrt(2)) ε <20ε.

We show δ≤1/(10⁶ M) implies the SAT instance is satisfiable. Hence assume ε≤1/(1000 sqrt(M)); in particular ε≤1/1000. For any block y_i=s_i times one of the three unit-coefficient ray generators, s_i≥0, its norm is sqrt(2)s_i, and |ℓ_i(y)| equals either s_i or 2s_i.

If the anchor is on a non-first ray, its third coordinate has absolute value s_0 (unless zero), and the anchor row value is 3y_03 since S_0(y)=0. Thus s_0≤(20/3)ε and |ℓ_0|≤(40/3)ε. The variable rows then imply s_i≤|ℓ_i|≤(40/3+20)ε<34ε for all i, including the anchor. Consequently ||y||≤34 sqrt(2M) ε≤34 sqrt(2)/1000<0.05, contradicting ||y||≥1−sqrt(2)ε>0.99. Therefore the anchor is on the first ray with positive amplitude t=ℓ_0. A zero anchor is already excluded by the same norm argument.

For every variable, |ℓ_i−t|<20ε, so s_i≤t+20ε. This bound also holds for the anchor. Hence

    t ≥ ||y||/sqrt(2M)−20ε
      ≥ (1−sqrt(2)/1000)/sqrt(2M)−20/(1000 sqrt(M))
      > 0.68/sqrt(M) ≥ 680ε.

In particular every variable has ℓ_i>0, so its chosen ray is either first or second, and |s_i−t|<20ε. Read the first ray as true. Since all S_i(y)=0, each clause row gives |3 Σ_(i in C) y_i1−3t|<20ε. If k_C is the number of chosen first rays in the clause, its left sum differs from 3k_C t by at most 3×3×20ε=180ε. Therefore

    3 |k_C−1| t <200ε.

Since t>680ε, every k_C=1. This proves the claimed gap. The case ε=0 directly follows from exact equality; alternatively the same inequalities with non-strict bounds give it immediately.

If the SAT instance is a NO instance, its maximizing unit vector exists, so the gap implies f(A)<K+2−1/(10⁶ M). If YES, f(A)=K+2. Both K+2 and M are polynomially bounded, and all reduction weights are positive integers. An FPTAS for maximum directed frequency, in the usual maximization sense of returning a feasible value v with (1−η)f(A)≤v≤f(A), would distinguish YES from NO by choosing η=1/[4×10⁶ M(K+2)] and comparing v with K+2−1/(2×10⁶ M). Then 1/η is polynomial in the SAT input size, contradicting NP-hardness unless P=NP. The same argument excludes a fully polynomial absolute-error approximation scheme, or a two-sided relative approximation scheme with the corresponding smaller tolerance. This is not an APX-hardness or constant-factor hardness claim; the source's separate best-constant approximation question remains open.

## 6. Scope and references

The primary exact convention was checked in the latest actual arXiv v2 PDF, equations (2)/(6): positive part squared over ordered edges of a nonnegative weighted directed graph; the exact question is explicitly in its Conclusions. The final IEEE publisher citation is Shafipour et al., IEEE TSP 67(4),946–960, February 2019; also author-hosted published PDF https://www.hajim.rochester.edu/ece/sites/gmateos/pubs/dgft/DGFT_TSP.pdf . The 2019 Bellairs workshop slides by the authors reiterate that complexity question. The maximum value on a directed cycle and the 1/2 approximation are directly credited; the local equality/robust triangle structure combined with a symmetric Laplacian encoding a homogeneous Boolean linear system yields the new hardness mechanism. Schaefer's Boolean CSP dichotomy supplies the positive exact-one-in-three SAT NP-completeness; elementary Cramer's rule and integer characteristic-polynomial separation supply membership. No claim of a new result on undirected Laplacian spectral radius, unweighted digraphs, minimizing directed variation, or the source's distinct full-basis spectral dispersion problem.

Priority scope: own repository exact source-ID search zero; raw WRS and AIRR indices checked for exact source ID, directed variation, maximum graph frequency, and first author, zero. Current ninety-day and historical exact targeted searches (including author and maximum directed variation NP-hard/NP-complete and Zenodo/Trure/Hexagon/AIProofWatch) returned the named source, author follow-up talks still asking the question, and unrelated directed optimization tasks, not an exact result. Independent cold and priority audit requested. No external outreach or upload.
