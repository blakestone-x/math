# Arbitrary edge addition defeats positive p-energy from a bipartite base for every p>0, including the square case

Candidate companion, 27 December 2026. Independent review required, no public edits. Dependency paper.md exact14123 B SHA256 9706cee47c954a2c405c1502f0c6b6d50e02e4d3e887a5fac76d4e54d072ac30. That manuscript proves all-p>0 exact bipartite-preserving monotonicity phase (strict monotonicity iff positive even integer), and provides non-preserving counterexamples at even p≥4 starting at a bipartite base. The only remaining exponent for the larger base-bipartite class is p=2. We settle it with an explicit small-rank graph and quadratic spectral-projection inequality.

Original Guo positive square energy monotonicity conjecture (Tang–Liu–Wang arXiv2410.09830 Conj1.2) was already disproved by Abiad et al Example2.6 in 2023. Tang–Liu–Wang Theorem3.7 and Afrasyab arXiv2609.13476 Theorem1/Cor1 already establish unrestricted all-p≥1 negative result. No first unrestricted result claim; here the starting graph is explicitly connected bipartite. The parent credits exact matrix fractional-power prior; this companion uses elementary projection on the positive-semidefinite cone. Targeted prior search square energy with bipartite base and same-side added edge returned general counterexamples and unrelated bounds, not this exact restricted family; priority provisional.

## Theorem

For every real p>0, there exist infinitely many connected simple bipartite graphs G and nonedges e such that E_p^+(G+e)<E_p^+(G), if e is allowed to join vertices in the same part. For p=2, take the following explicit family G_N for any integer N≥23.

Left part consists of u1,u2,u3. Right part consists of two disjoint groups of N vertices each. Every first-group vertex is adjacent to u1,u2, every second-group vertex to u2,u3, and there are no other edges. Graph G_N is connected and bipartite (indeed may be drawn as two theta bundles sharing u2), and e=u1u3 is a nonedge. Restoring this edge creates an odd cycle of length five, hence is deliberately outside the bipartite-preserving subclass.

Proof: let A=[[0,B],[Bᵀ,0]] be G_N adjacency, where B is the 3×2N biadjacency. Direct counting gives

BBᵀ=N T,   T=[[1,1,0],[1,2,1],[0,1,1]].

Orthonormal eigenvectors of T are (1,−1,1)/√3 at eigenvalue0, (1,0,−1)/√2 at eigenvalue1, and (1,2,1)/√6 at eigenvalue3. Thus

(T^(1/2))_13 = −1/2+√3/6<0.

Let A_+ denote the positive spectral part, A_+=(A+|A|)/2, |A|=(A²)^(1/2), also valid for a singular matrix. The left-left block of A_+ is exactly (BBᵀ)^(1/2)/2 since A²=diag(BBᵀ,BᵀB) and same-side adjacency entries zero. With E=e_{u1}e_{u3}ᵀ+e_{u3}e_{u1}ᵀ, the adjacency after adding e is A+E.

For every symmetric real matrix X, let F(X)=Tr(X_+²)=||X_+||_F². Its following global upper perturbation inequality avoids any differentiation at zero eigenvalues:

F(X+E)−F(X) ≤ 2 Tr(X_+ E)+||E||_F².                  (1)

Indeed F(X)=max_{Y PSD} {2Tr(XY)−||Y||_F²}, attained at P=X_+, the Euclidean projection of X to the PSD cone. This is also seen directly by diagonalizing X, since offdiagonal entries increase the penalty and each diagonal y≥0 maximizes 2λ y−y² at y=λ_+. For any PSD Y=P+D,

2Tr((X+E)Y)−||Y||²−F(X)
=2Tr(EP)+2Tr((X−P)D)+2Tr(ED)−||D||².

Now X−P=−X_- negative semidefinite and orthogonal to P, so its pairing with D=Y−P is ≤0. The remaining last two terms equal ||E||²−||D−E||²≤||E||². Maximize over PSD Y to obtain (1).

For the single-edge matrix E, ||E||_F²=2 and Tr(X_+ E)=2(X_+)_{u1,u3}, accounting for both symmetric offdiagonal entries. Thus

E_2^+(G_N+e)−E_2^+(G_N)
≤ 4(A_+)_{u1,u3}+2
= 2√N(−1/2+√3/6)+2
= 2−(1−1/√3)√N.

The last expression is strictly negative for N>(3+√3)²=12+6√3≈22.392, hence every integer N≥23. This establishes strict decrease starting from a connected bipartite graph with only 2N+3 vertices (49 for N=23). No claim this size threshold is optimal.

Combining this with the parent p∈(0,2) and p>2 cases proves the stated all-p>0 failure in the base-bipartite class if the new edge can destroy bipartiteness. In contrast, if the new graph must also be bipartite, the parent exact criterion remains positive even integers and strict increase at every allowed addition. The new square case does NOT decrease total energy, which equals Tr A² and always increases by two on any simple graph adding a single edge; only the positive square component decreases because the augmented graph no longer has symmetric spectrum. This is a same-program structural strengthening, not a new solution of Guo's already-refuted general conjecture.