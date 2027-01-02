# Exact Ekeland–Hofer–Zehnder capacity of the symplectic P-suspension

January 2, 2027. A complete negative answer to Berezovik's Question 3.10, and an exact recurrence for all origin-symmetric convex bodies.

## 1. Source, statements and scope

Mark Berezovik, “Symplectically self-polar polytopes of minimal capacity,” Annales mathématiques du Québec 49 (2025), 335–353, DOI 10.1007/s40316-025-00251-0, https://link.springer.com/article/10.1007/s40316-025-00251-0 (actual published article), also arXiv:2310.14998. Theorem 3.9, equation (3.1), proves for a symplectically self-polar convex polytope K that

c_EHZ(P ⋉_ω K) ≤ 3 − 1/(c_EHZ(K) − 1).

Question 3.10 asks whether the inequality can ever be strict. We prove that equality always holds. In fact the self-polarity and polyhedral hypotheses can both be removed.

**Theorem A.** Let K be an origin-symmetric convex body in the standard symplectic space (R^{2n}, ω), n ≥ 1. Put c = c_EHZ(K). Then

    c_EHZ(P ⋉_ω K) = F(c),
    F(c) = c                          if 0 < c ≤ 2,
           3 − 1/(c−1)                if c ≥ 2.                 (1)

The two formulas agree at c=2. For a symplectically self-polar K the source's lower bound c≥2+1/n puts it in the second branch; thus (1) settles Question 3.10 negatively for every polytope and extends the equality to arbitrary self-polar convex bodies.

**Theorem B.** Define the EHZ Viterbo ratio
R_n(K)=c_EHZ(K)^n/(n! vol_{2n} K).
For every origin-symmetric convex K,

    R_{n+1}(P ⋉_ω K) < R_n(K).                                 (2)

Consequently the P-suspension carries every symmetric convex body satisfying the EHZ Viterbo inequality to a body strictly satisfying it, and every sequence of repeated P-suspensions, whatever its origin-symmetric seed, eventually satisfies that inequality. This is not a proof of the general symmetric Viterbo conjecture.

The proof uses the known Haim-Kislev capacity formula and Berezovik's existing polarity and volume computations. The only new input is an ordered-list compression of antipodal points, which yields the exact reverse inequality. No new Floer-theoretic results are needed.

## 2. Polarity and the signed ordered-list capacity formula

We use ω(x,y)=x_1 y_2−x_2 y_1 in the added symplectic plane, and the direct-sum symplectic form. In that plane set

    a=(0,1), b=(-1,0), e=(1,1),
    P=conv{±e,±a,±b}.

Then P is symplectically self-polar. Write L=P⋉_ω K for the body defined in source Definition 2.1:

    L={(v,z): v∈P, |ω(e,v)|+||z||_K≤1}.

For an origin-symmetric convex body A, its symplectic polar is A^ω={y: |ω(x,y)|≤1 for every x∈A}. The source's Theorem 2.7, equation (2.2), gives for every origin-symmetric K

    L^ω=conv{(±a,0),(±b,0),(±e,z): z∈K^ω}.                   (3)

The omitted (±e,0) are already included because 0∈K^ω. For completeness: taking a polar of the right-hand side imposes v∈P and, by selecting both signs independently, |ω(e,v)|+||z||_K≤1. Since double symplectic polarity of an origin-symmetric compact convex body gives the original body, (3) follows.

Assume temporarily K is an origin-symmetric polytope. Then (3) is a polytope whose vertex set is exactly

    {(±a,0),(±b,0)} ∪ {(±e,v): v∈V(K^ω)}.                 (4)

Indeed, a and b and their negatives are exposed vertices of P, distinct from ±e; their fibers in (3) are singletons. The fiber of (3) over e is exactly e×K^ω, and similarly over −e: exposing e as a vertex in the planar factor proves that the vertices of that fiber are vertices of (3). The finite generating set already includes all vertices of the convex hull, proving (4).

The Haim-Kislev formula in the source's Theorem 3.7 can be expressed as follows for an origin-symmetric convex polytope A. If V(A^ω) is its symplectic-polar vertex set, then

    1/c_EHZ(A) =
      max Σ_{i<j} t_i t_j ω(v_i,v_j),                       (5)

where the maximum is over ordered lists of distinct vertices v_i of A^ω containing at most one of each antipodal pair, and nonnegative weights t_i with Σ_i t_i=1. Zero weights may be dropped. To see the equivalence with the source's signed coefficients, choose one representative per pair of facet normals n_i of A, normalized by its positive support h_A(n_i). Multiplication by the standard orthogonal symplectic matrix J gives one representative per pair of vertices of A^ω, up to an immaterial overall sign. The vectors Jn_i/h_A(n_i) have symplectic products ω(n_i,n_j)/(h_A(n_i)h_A(n_j)); absorb the sign of each real β_i into its vector and put t_i=|β_i|h_A(n_i). The constraint becomes Σt_i=1, and the objective exactly matches (5) in the prescribed order. Conversely any such list is extended to one representative per antipodal pair with zero weights, and defines allowed signed coefficients/permutation. This is precisely Corollary 3.8 in the self-polar case. Formula (5) itself is valid without self-polarity because the normalization uses A^ω, not A.

## 3. Antipodal compression lemma

**Lemma.** Let A be an origin-symmetric polytope. For any finite ordered list w_1,...,w_m in V(A^ω), allowing repetition and both signs, with nonnegative weights λ_i of sum s, one has

    Σ_{i<j} λ_i λ_j ω(w_i,w_j) ≤ s²/c_EHZ(A).               (6)

If s=0 this is immediate. Otherwise, if the list contains two entries w_p=±w_q, fix the other weights and vary λ_p, λ_q along the nonnegative segment with their sum fixed. The product term between p and q vanishes since ω(w_p,w_q)=0. Every other affected term is linear in one of these weights, with its sign determined by the existing ordering. The entire objective is therefore affine on the weight segment. One endpoint gives an objective no smaller than the original one and sets at least one of these two weights equal to zero. Delete that entry without changing the relative order of any surviving entries. Iterating, at most finitely often, leaves a list having at most one entry from each antipodal pair, with unchanged total s and with objective no smaller than the starting objective. Normalize its weights by s in (5) to prove (6).

The lemma is needed because projecting vertices of L^ω to K^ω can yield both signs of a single antipodal pair even when the original ordered list contains no antipodal pair. It is not permissible to assume projection preserves that condition. The zero mutual symplectic product is the precise reason the needed relaxation is harmless.

## 4. Optimization for the suspension

Apply (5) to L. In any admissible ordered list of vertices (4), let α be the total weight on the pair ±(a,0), β the total weight on the pair ±(b,0), and s the total weight on lifted vertices (±e,v). Because the list is admissible, there is at most one entry in each of the first two pairs, and

    α,β,s≥0, α+β+s=1.

The contribution to the objective from a pair consisting of one of the first two vertices and one lifted vertex is at most its weight product: all the relevant absolute planar symplectic products equal 1. The cross contribution between the two planar pairs is at most αβ, also because |ω(a,b)|=1. Two lifted vertices have planar symplectic product zero because their planar components lie on the same line Re. Their entire symplectic product is the product of their two K^ω components in the original space. Those components form an ordered list with repetitions and signs allowed, to which (6) applies. Hence the objective of any admissible L^ω list is bounded above by

    s²/c + s(α+β)+αβ
      ≤ s²/c + s(1−s)+(1−s)²/4 =: G_c(s).                  (7)

The last inequality follows from αβ≤(α+β)²/4.

Every value G_c(s), for 0≤s≤1, is attained by an admissible list. Choose an optimal K^ω list in (5) with weights t_i≥0, ordered to attain 1/c. Such a maximum exists because there are finitely many possible lists and compact weight simplices. Lift its entries to (e,v_i), in the same order, with weights s t_i. Append (a,0) and (b,0), in that order, each of weight (1−s)/2. None of these added vertices is equal or opposite to any other entry; the lifted entries are distinct, and all have planar component e rather than −e. The planar identities

    ω(e,a)=ω(e,b)=ω(a,b)=1

show that all the cross terms realize the positive upper bound in (7). Lifted-lifted terms equal the original K^ω objective multiplied by s². At s=0 or s=1 one may omit zero-weight entries. Thus

    1/c_EHZ(L) = max_{0≤s≤1} G_c(s).                       (8)

Writing

    G_c(s)=1/4+s/2+(1/c−3/4)s²,

one sees that for c≤2 the maximum occurs at s=1. Indeed if the quadratic coefficient is nonnegative the derivative is positive, while if it is negative the derivative is decreasing and its value at 1 is 2/c−1≥0. The maximal value is 1/c.

For c>2 the quadratic is strictly concave; its unique critical point satisfies

    s*=c/(3c−4) ∈ (0,1).

The maximum is

    G_c(s*)=1/4+c/[4(3c−4)]=(c−1)/(3c−4).

Taking reciprocals in (8) gives (1) for polytopes. In particular the upper bound of source Theorem 3.9 is always attained as an equality, and there can be no strict example in Question 3.10.

## 5. All origin-symmetric convex bodies

Let K be an arbitrary origin-symmetric convex body. There are full-dimensional origin-symmetric polytopes K_j converging to K in Hausdorff distance. Because K contains a ball about the origin, we can arrange numbers ε_j→0 with 0≤ε_j<1 such that

    (1−ε_j)K ⊂ K_j ⊂ (1+ε_j)K.

Monotonicity and degree-two homogeneity of symplectic capacity give c_EHZ(K_j)→c_EHZ(K). The suspension definition is monotone with respect to K and scales its fibers under scalar dilation of K. More precisely, set L_j=P⋉K_j and L=P⋉K. Then

    (1−ε_j)L ⊂ L_j ⊂ (1+ε_j)L.

For the first inclusion, if (v,z)∈L, then (1−ε)v∈P and the K_j gauge of (1−ε)z is at most ||z||_K. Hence the sum of the absolute planar term and this gauge is at most (1−ε)|ω(e,v)|+||z||_K≤1. For the second inclusion, if (v,z)∈L_j, then v/(1+ε)∈P and ||z/(1+ε)||_K≤||z||_{K_j}; consequently (v,z)/(1+ε)∈L. Capacity monotonicity and homogeneity again prove c_EHZ(L_j)→c_EHZ(L). Since F(c) in (1) is continuous at every positive c, (1) follows by passage to the limit. No density assertion about symplectically self-polar polytopes in the self-polar class is required.

## 6. Viterbo ratio under iteration

The source's Theorem 2.10 proves the exact volume multiplier

    vol_{2n+2}(L) = (4n+3)/[(n+1)(2n+1)] vol_{2n}(K).

It also follows directly by integrating fibers: write t=y−x, r=x+y on P, where |t|≤1, |r|≤2−|t|, and dxdy=(1/2) drdt. The fiber at t has volume (1−|t|)^{2n} vol(K). Hence the multiplier is 2∫_0^1 (2−t)(1−t)^{2n}dt = (4n+3)/[(n+1)(2n+1)].

From (1) the ratio of the two Viterbo ratios is

    R_{n+1}(L)/R_n(K)= [F(c)^{n+1}/c^n] (2n+1)/(4n+3).    (9)

If c≤2, this equals c(2n+1)/(4n+3)<1. Suppose c=2+h with h>0. Then F(c)=(2+3h)/(1+h) and

    c/F(c)=1+h²/(2+3h).

The binomial inequality (1+x)^n ≥ 1+nx for x≥0 gives

    F(c)^{n+1}/c^n
       ≤ (2+3h)² / [(1+h)(2+3h+n h²)].

This last expression is strictly less than (4n+3)/(2n+1). Indeed, after multiplying positive denominators, the difference in the desired direction is

    (4n+3)(1+h)(2+3h+n h²) − (2n+1)(2+3h)²
      = 2 − (4n−3)h + n(4n−3)h² + n(4n+3)h³.

The first three terms form a strictly positive quadratic: the leading coefficient is positive for n≥1 and the discriminant is −(4n−3)(4n+3)<0. The cubic term is positive. This establishes (2).

For clarity, let K_m be the result of m successive suspensions of K, so its half-dimension is N=n+m, and write c_m=c_EHZ(K_m). If c≤2 then c_m=c for all m; otherwise, (1) gives the exact relation

    1/(c_m−2)=1/(c−2)+m.

To prove the claimed eventual Viterbo inequality, iterate the normalized volume factor:

    (n+m)! vol(K_m)/(n! vol(K))
       = ∏_{j=0}^{m−1} (4(n+j)+3)/(2(n+j)+1)
       = 2^m ∏_{j=0}^{m−1}[1+1/(4(n+j)+2)].                (10)

The final product diverges since the logarithm of each factor is bounded below by half its increment and the harmonic series diverges. When c≤2, c_m^{n+m}/2^m≤c^n. When c>2, c_m=2+1/(m+1/(c−2)), so c_m^{n+m}/2^m is uniformly bounded: divide by 2^m and use (1+x)^{n+m}≤exp((n+m)x) with x=1/[2(m+1/(c−2))]. Equations (9)–(10) show R_{n+m}(K_m)→0. In particular, even without the Viterbo inequality for the seed, it eventually holds strictly for its suspensions.

## References and exact attribution

* M. Berezovik, “Symplectically self-polar polytopes of minimal capacity,” Ann. Math. Québec 49 (2025), 335–353, DOI 10.1007/s40316-025-00251-0. Definition 2.1, Theorem 2.7 (2.2), Corollary 2.9, Theorem 2.10, Theorem 3.7, Corollary 3.8, Theorem 3.9 (3.1), Question 3.10. https://link.springer.com/article/10.1007/s40316-025-00251-0.
* P. Haim-Kislev, “On the symplectic size of convex polytopes,” Geom. Funct. Anal. 29 (2019), 440–463. Combinatorial EHZ capacity formula as reproduced in Berezovik Theorem 3.7.

The new claim is the exact opposite inequality to (3.1), the resulting all-origin-symmetric-body capacity recurrence, and its Viterbo-ratio consequence. The symmetry restriction is essential to the signed vertex formula used here. No claim about nonsymmetric bodies, the sharp minimum volume of arbitrary self-polar bodies (source Question 4.3), or the global symmetric Viterbo conjecture is made.

## Final verification and current-prior receipt

January 2, 2027, 03:44 UTC. The director and independent discovery and prior reviewers each reconstructed the complete 13,542-byte frozen mathematical proof, including the direct signed-list source normalization, antipodal compression, both scalar branches, Hausdorff limiting argument, exact volume multiplier and strict Viterbo-ratio comparison and iteration. All found the proof valid without additional hypotheses.

The exact source's published Theorem 3.9 and Question 3.10 and its imported Theorems 2.7, 2.10, and 3.7 were read directly. The most recent relevant same-author arXiv:2608.13280v1 was read; it discusses contractibility, not the suspension-capacity equality. A fresh current exact and broad prior check including WRS (14,045 records), AIRR (5,337 records) and direct recent literature found no exact result. The repository's broad Berezovik / symplectic-self-polar / P-suspension path gate at a54a7050 found no matching prior manuscript. These are scoped screens, not a guarantee of exhaustive priority. Haim-Kislev's capacity formula and Berezovik's construction, original bound, volume and polarity are explicitly credited. No Lean or external peer-review claim.
