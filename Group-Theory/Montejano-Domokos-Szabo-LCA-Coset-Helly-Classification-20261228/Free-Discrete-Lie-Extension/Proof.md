# Exact coset Helly numbers with a free discrete Lie component

Two independent internal mathematical/source audits passed; provisional external priority and peer review. For finite families of closed cosets of G=R^a×T^b×Z^c,
 kappa(G)=2a+b+c+1,
for all a,b,c≥0. More generally if D is finitely generated abelian with torsion subgroup F and free rank c, with t=max_p dim_Fp F/pF, then
 max(2a+b+c+1, a+b+c+t+1) ≤ kappa(R^a×T^b×D) ≤ 2a+b+c+t+1.
The second lower bound is immediate from closed subgroup Z^a×T^b×D whose Helly number is b+a+c+t+1 as established below. In particular equality when a=0 or F=0. No exact mixed finite-torsion assertion when a>0 and t>0.

Prior and dependencies: Montejano OWR2024 Problem2 general topological coset Helly. Domokos–Szabó arXiv0911.0404v2 https://arxiv.org/pdf/0911.0404v2 Prop7.5 printed p17 explicitly κ(Z)=2 and κ(R)=3, using Z,√2Z,1+(√2−1)Z. Their finite abelian formula Cor2.3, compact Lie finiteness Thm7.3 and extension product lemma2.4 are prior. Exact connected numerical companion [connected Lie companion](../Exact-Connected-Abelian-Lie-Formula/Proof.md) (10206B SHA4bf0b5ab46f53fbeacbaa0384e57fe62925ed74e97a693cffffd333be0b8ef95) supplies prime-pivot lemma, reproduced below in required strengthened form. Full LCA classification [parent LCA proof](../Proof.md) 18337B SHAb4f7133c7198cc579faa0624169093df5d442eb97b8cff8ebedceb9fca6de5ec supplies pure compact and discrete formulas. Prior direct source and broad search from dependencies; fresh live repo search "coset Helly connected abelian Lie" main4751b6c6 only SO3/SU2 and highlights, no matching new extension. Search provisional. Not a new named problem count.

## 1 Finite scalar reduction

Dual G^ = R^a×Z^b×D^, D^ a compact abelian Lie group. Each annihilator H^ is a closed subgroup. It is compactly generated: in R^a×Z^b×D^ projection onto R^a×Z^b is closed because D^ compact, and is a closed subgroup of R^a×Z^b; kernel compact. The projection has finitely many dense topological generators (kernel in R^a = vector plus lattice, plus lifts for image in Z^b); however lifting a dense generating set need not generate dense subgroup unless compact kernel also generated. Include finite dense generators of compact kernel, which is compact abelian Lie and hence finitely topologically generated. Then closure of generated lifts contains kernel and projects onto the whole projection because quotient projection is proper (compact fiber inherited from product) and image of closure closed; thus generates densely in H^. Every coset is determined by these finitely many character equations by continuity of evaluation and Pontryagin duality. Consequently flatten finite inconsistent families, retain parent labels, and take a minimal inconsistent scalar subsystem.

With m rows, real variables x∈R^a, y∈T^b and z∈D, write
 Lx+Ky+J(z)≡t mod Z^m,
where L real, K integral and J:D→T^m homomorphism. Set W=real span columns L,K, d=dim W, Λ0=W∩Z^m rank s; s≥rank K and 2d−s≤2a+b. Put B=R^m/(W+Z^m) abstract additive quotient, and D'=image of D under natural map J into B. Feasibility is [t]=0 in B/D'. Minimal inconsistency gives nonzero class t'=[t] and for each row i real β_i with [β_i e_i]=t' in B/D'. All β_i nonintegral. Let Γ=⊕(Z+β_iZ)e_i, P=Γ/Z^m, Λ=W∩Γ. Define Q=ker(P→B/D'), Q0=ker(P→B), so Q0≅Λ/Λ0 and Q/Q0 embeds D'. Every group under consideration here is f.g. (P and D f.g.), except ambient quotients which are never used as f.g.

For any f.g. abelian A let d_p(A)=dim A/pA. For subgroup of D' we have d_p≤d_p(D)≤c+t, by structure theorem and quotient right exactness. Indeed subgroups of a f.g. free part have rank at most c' and their p-torsion dimensions at most those of ambient, with d_p=rank+dim p-torsion. Analogous rank bound ≤c holds. Thus
 rank Q≤rank Q0+c, d_p(Q)≤d_p(Q0)+c+t
by exact sequence (right exact modulo p).

## 2 Prime-pivot bound and conclusion

If t' infinite order, all β_i irrational, P≅Z^m and Q kernel of surjection onto infinite cyclic, so rank Q=m−1. Any d coordinate restrictions forming basis W* inject Λ into d two-generated additive subgroups, rankΛ≤2d. Hence m−1≤2d−s+c≤2a+b+c.

If t' order N≥2, choose prime p|N. Every summand of P is infinite cyclic or finite cyclic of order multiple of N, hence d_p(P)=m. By right exact sequence to Z/N, d_p(Q)≥m−1. The following bound applies to Q0 independently of t' or D':
 d_p(Q0)≤2d−s.
Indeed primitive Λ0 has rank s and reduction mod p injects Λ0/pΛ0 in (Z/p)^m. Select s coordinates I0 with full-rank mod p row minor. They are independent real restrictions on W and extend to d coordinate basis I. If k of the coordinates in I have rational β_i, rankΛ≤2d−k by injective projection to their Γ_i. A p-torsion class w+Λ0 of Λ/Λ0 has pw∈Λ0 and hence rational coordinates. Map it to residues on I0 mod Z. This injects: zero residues force pw to be zero on I0 mod p, hence in pΛ0, and w∈Λ0. Irrational β_i coordinates of rational w are necessarily integral; therefore dim Q0[p]≤k. Combining rank and torsion gives d_p(Q0)=rankΛ−s+dim Q0[p]≤2d−s. Consequently
 m−1≤d_p(Q)≤2d−s+c+t≤2a+b+c+t.
Original parent labels establish upper Helly bound.

## 3 Lower bounds and exact cases

Torsion-free D=Z^c. Assume a+b>0 and a≥1 for explicit target α=1/(√2−1) mod1. For each x_i impose x_i∈Z and x_i∈√2Z; each y_j=0; each z_k=0; final
 Σ_i x_i/(√2−1)+Σ_j y_j+α Σ_k z_k=α mod1.
All but last force zero; deleting last allows zero; deleting one real constraint permits x_i respectively √2 or1, with same final residue; deleting torus constraint choose y_j=α; deleting a discrete constraint choose z_k=1. Thus minimal family size2a+b+c+1. If a=0 and b+c>0 use α=1/2 with same torus/discrete conditions and final character. If trivial group kappa=1 convention. This establishes exact free-component formula and via closed subgroup monotonicity the first lower for arbitrary D.

For a=0 choose a prime p maximizing t and embed F[p]≅(Z/p)^t as closed subgroup. In T^b×Z^c×(Z/p)^t impose each coordinate separately zero, then last Σ y_j+(Σ z_k+Σ f_l)/p=1/p mod1. Every single deletion feasible by choosing corresponding y_j=1/p, z_k=1 or f_l=1. Last removal allows zero. This gives b+c+t+1, exactly upper. In arbitrary a≥0 embed Z^a as closed subgroup of R^a and apply a=0 result, giving a+b+c+t+1. Degenerate t=0 covered above.

The free discrete formula is exact all dimensions, including all combinations of real noncompact, circle, and integer components. Mixed nonzero finite torsion plus real Euclidean may require sharper argument; upper and two lower bounds only. No result claimed for infinite-component infinitely generated discrete groups beyond earlier LCA finiteness theorem.