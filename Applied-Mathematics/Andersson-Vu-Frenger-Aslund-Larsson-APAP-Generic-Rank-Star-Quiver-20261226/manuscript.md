# Exact generic rank of the coupled AP–AP regression matrix: star-quiver reduction and closed-form symmetric and ordered-load regimes

**Post-audit status (December 26, 2026):** The mathematical proof passed two independent cold checks, [geometry-audit.md](geometry-audit.md) and [probability-audit.md](probability-audit.md). Frozen pre-status proof SHA-256 140f681cfe990e1cb6f3b29a0fa26c45cbd63ce9fd1b27ddb8432746f3424e5a. Historical candidate wording describes prior status; internal mathematical checks are now complete. No external peer review or first-priority claim. See [priority review](priority-screen.md).

Candidate manuscript, 26 December 2026. Direct target: Martin Andersson, Tung T. Vu, Pal Frenger, Jan Åslund and Erik G. Larsson, *Leveraging Slowly Time-Varying AP-AP Channels for Interference Mitigation in Dynamic TDD*, arXiv:2609.11669v1, https://arxiv.org/pdf/2609.11669, IEEE Transactions on Signal Processing, DOI 10.1109/TSP.2026.3733596. In §IV.A, p5, following Theorem 1 the authors leave the exact generic rank in general dimensions open. In §IV.B their Conjecture 1, Eq(19), asserts that in the symmetric case M=N and K=J full column rank occurs almost surely precisely when T≥M²/[(M−K)K]. Theorem 2 already proves the special case M=N=2K=2J. Below we give a full symbolic formula/terminating integer recursion for all dimensions, and a simple closed form (including the entire symmetric case and all smaller effective downlink load fractions). The key connection is classical generic Hom and Ext in a star quiver, using Schofield's 1992 theorem explicitly as prior. The incidence argument is elementary. No claim of new general quiver theorem or hardware/physical validation. Conventional exact-title and indexed specialist searches and direct GitHub LeftToSolve issue and PR searches for 2609.11669 returned no equivalent answer; specialist catalog completeness and first priority remain provisional. Source and targeted exact repo gates zero at selection and freeze.

## 1. Exact problem and statements

Let M,N,K,J,T,τ be positive integers, with K<M and J<N as in source §II. For t=1,…,T, matrices G_t∈C^{M×K}, V_t∈C^{N×J}, S_t∈C^{J×τ} have all entries mutually independent continuous densities on C, as in source Assumption 3. It is enough more generally that the joint distribution of all entries be absolutely continuous. In source Eq(4), the unknowns H∈C^{M×N} and X_t∈C^{K×τ} enter the linear map

 A:(X_1,…,X_T,H) ↦ (G_t X_t+H V_t S_t)_{t=1}^T.

Its vectorized matrix is exactly source Eq(9), size TMτ by TKτ+MN. Our rank is the complex rank of that actual matrix, not of a different regression or a conditional fixed graph; all asserted generic equalities hold with probability one.

Put d=min(J,τ). Under these rank assumptions, generic V_t S_t has rank d. In the intended source regime τ≥J, d=J. Source Eq(14) uses J as rank, which requires this regime; Assumption 2, taken alone as a tall/square condition TMτ≥TKτ+MN, need not force τ≥J for large T. We treat both regimes, so no extra restriction on τ, including nontall matrices.

For a star quiver Q with vertices 0,1,…,T and one arrow t→0 for each t, define integer vectors

 α=(N,d,…,d), β=(M,K,…,K),

and the Euler pairing

 <a,b>=a_0 b_0+Σ_{t=1}^T a_t b_t−Σ_{t=1}^T a_t b_0.

Define an integer F(a,b) recursively for all nonnegative dimension vectors a,b:

 F(0,b)=0;
 F(a,b)=max({0,−<a,b>} ∪ {−<c,b>: 0≤c≤a, c≠0,a, F(c,a−c)=0}).     (1)

All vector comparisons are componentwise. The finite recursion terminates because the first argument of every recursive call has strictly smaller coordinate sum. No symbolic determinant test or real precision issue is necessary. Classical Schofield generic-extension theory is the prior underlying theorem for this recursion.

**Theorem 1 (exact all-parameter rank).** With probability one,

 dim ker A = <α,β>+F(α,β)=MN−Td(M−K)+F(α,β),              (2)
 rank A = TKτ+Td(M−K)−F(α,β).                               (3)

In particular the full-column-rank criterion for all dimensions, including asymmetric antenna/user counts, is exactly

 F(α,β)=Td(M−K)−MN.

When the ordering of effective load fractions satisfies

 d/N ≤ K/M,                                                 (4)

the recursion simplifies to a closed form:

 **Theorem 2.** Under (4),

 rank A = TKτ+min{Td(M−K),MN},                              (5)
 dim ker A = max{MN−Td(M−K),0}.

Consequently, in the symmetric case M=N=n, K=J=k the formula is

 rank A = Tkτ+min{T min(k,τ)(n−k),n²}.                     (6)

For τ≥k, full column rank iff T≥n²/[k(n−k)], proving Conjecture 1 exactly. More generally if the source's Assumption 2 (tall/square) holds and τ<k, it forces T≥n²/[τ(n−k)]>n²/[k(n−k)], and (6) gives full rank too. Thus even if τ≥J was only implicit in Eq(14), the original symmetric iff statement under the source's tall condition remains correct. Outside that condition the exact formula (6) is the right statement, not the source threshold alone.

Condition (4) includes all ordered-load asymmetric settings and the full equal-antenna/equal-user source problem. The opposite ordering is not claimed to have a simple count-only answer. Equation (1) determines it exactly. In §5 below a 2-step instance shows the raw count bound can indeed fail to be sufficient there.

## 2. Linear kernel as a star-quiver Hom space

Let B_t=im(V_t S_t)⊂C^N and U_t=im G_t⊂C^M. Almost surely dim B_t=d, dim U_t=K. Since G_t is injective, for a given H there exists X_t satisfying G_t X_t+H V_t S_t=0 if and only if H B_t⊂U_t. In that event X_t is uniquely determined, column by column, by −H V_t S_t under the inverse of G_t on its image. Thus projection of ker A onto H gives exactly the linear isomorphism

 ker A ≅ {H:C^N→C^M : H B_t⊂U_t, t=1,…,T}.               (7)

Choose any injective bases L_t:C^d→C^N for B_t and G_t:C^K→C^M for U_t. The corresponding star-quiver representations have the vectors α and β above. A quiver morphism between them consists of H at center and maps Z_t:C^d→C^K on leaves such that H L_t=G_t Z_t. Injectivity of G_t means each Z_t is uniquely determined exactly when the containment in (7) holds. Hence

 dim ker A = dim Hom_Q(L,G).

This is a genuine generic Hom dimension in representation space. For completeness, matrices G_t directly range over all full rank frames for U_t. If τ≥J=d, each S_t is generically surjective onto C^J and L_t=V_t is an independent generic injection. If τ<J, then d=τ and the polynomial product L_t=V_t S_t is generically a full rank N×d injection. The product map onto N×d matrices is surjective: take V=[L,0], S=[I_d;0] for any L (padding J columns and rows). If desired one can choose V injective whenever L injective by completing the columns. Therefore any nonempty Zariski-open property of (L_t,G_t) pulls back to a nonempty Zariski-open property of original variables: the polynomial map is surjective, and open property is defined by exclusion of proper algebraic subsets. The complement is a real Lebesgue null set in the original matrix entries. This argument does not assert that the distribution of the product has independent entries; genericity is established by polynomial pullback. For τ≥J the same follows directly from independence and the generic S_t rank.

We invoke A. Schofield, *General representations of quivers*, Proceedings of the London Mathematical Society (3) 65 (1992), 46–64, DOI 10.1112/plms/s3-65.1.46, Theorem 5.4 and the criterion for generic subdimension vectors. For an acyclic finite quiver, write hom(a,b), ext(a,b) for minimum/generic complex dimensions of Hom and Ext^1 between representations having vectors a,b. Then

 hom(a,b)−ext(a,b)=<a,b>,
 ext(a,b)=max_{c↪a}(−<c,b>),
 c↪a iff ext(c,a−c)=0.                                     (8)

Here c↪a means a general representation of vector a has a subrepresentation with vector c. The exact same theorem and recursive criterion are stated by Belmans, Franzen and Petrella, *The QuiverTools package for SageMath and Julia*, Journal of Software for Algebra and Geometry 16 (2026), Theorem 3.5 and Corollary 3.6, https://msp.org/jsag/2026/16-1/jsag-v16-n1-p03-s.pdf#page=5. Their package computes general ext and hom; no novelty of the computation of general quiver extensions or those source results is claimed. Our star-quiver orientation is precisely the one in (7); the minus arrow term in the Euler pairing is source coordinate a_t times target center b_0.

Since 0 and a always are generic subdimension vectors, separating those two choices in (8) gives the exact terminating recursion (1), by induction on |a|=Σ_i a_i. Also, since Euler is bilinear,

 hom(a,b)=max_{c↪a}<a−c,b>.                                  (9)

Equations (2)–(3) follow from (7)–(8), rank-nullity of the actual map A, and <α,β>=MN−Td(M−K). In particular this is a pure finite integer formula for the entire broad source rank question. It may be expensive in T and dimensions; there is no uniform efficiency or closed-form claim for general vectors outside (4).

## 3. A necessary Grassmannian incidence inequality for every generic subrepresentation

Let c=(r,x_1,…,x_T)↪α. Necessarily 0≤r≤N, 0≤x_t≤d, and for a general configuration B_t∈Gr(d,N) there exists W∈Gr(r,N) with dim(B_t∩W)≥x_t for every t. This condition is equivalent to the existence of leaf subspaces of dimensions x_t inside inverse images of W under the injections; no sufficiency of dimension counting below is assumed. Put D=Σx_t.

For fixed W, the Schubert locus in Gr(d,N) of d-planes meeting W in dimension at least x has codimension x(N−r−d+x) when x≥max(0,d+r−N) and x≤min(d,r); when x is at or below the forced minimum, the locus is all of Gr(d,N), with codimension 0. If x is impossible the incidence is empty. To see the formula in the nontrivial range: choose an x-plane in W of dimension x(r−x) in parameters, then a (d−x)-plane in the quotient by it, giving dimension x(r−x)+(d−x)(N−d). A generic such B meets W exactly in the chosen x-plane, so this is sharp. Subtract from d(N−d) to obtain the displayed codimension. In all feasible cases actual codimension is at least x(N−r−d+x) (the latter may be negative for x below forced minimum; no use of fictitious positive codimension).

The incidence variety allowing W to vary in Gr(r,N) therefore has dimension at most

 T d(N−d)+r(N−r)−Σ_t x_t(N−r−d+x_t).

If its projection contains a generic configuration, its dimension must be at least Td(N−d). Hence every generic subrepresentation satisfies

 Σ_t x_t(N−r−d+x_t) ≤ r(N−r).                                (10)

By Jensen/Cauchy-Schwarz, Σ x_t²≥D²/T, so

 D(N−r−d+D/T) ≤ r(N−r).                                      (11)

This is a necessary bound only, not a claim that every nonnegative expected dimension Schubert intersection is nonempty. It suffices for both exact-rank sides below.

## 4. Closed form for d/N≤K/M

Let h=M−K>0. Assume d/N≤K/M, equivalently (N−d)/N≥h/M. Define B=MN/(Td h) or, equivalently, the sample threshold T_*:=MN/(d h)>0.

### 4.1 Below the threshold: no generic cokernel in reduced equations

Suppose T≤T_*. We claim <c,β>≥0 for every c↪α, i.e.

 Mr−hD≥0.                                                     (12)

For r=0, injections force D=0. For r=N, D≤Td≤MN/h. For 0<r<N, suppose on the contrary D>Mr/h. Since T≤MN/(dh), this implies D/T>dr/N. Consequently

 N−r−d+D/T > N−r−d+dr/N
             =(N−d)(N−r)/N >0.

Using D>Mr/h and ordering (4), the left side of (11) exceeds

 (Mr/h) (N−d)(N−r)/N ≥ r(N−r),

a contradiction. This proves (12), and therefore (8) gives ext(α,β)=0 (0 is an allowed subvector). The actual nullity is MN−Td h and rank is TKτ+Td h.

### 4.2 At or above the threshold: no generic kernel

Suppose T≥T_*. Ordering (4) yields T_*≥N²/[d(N−d)]. We claim every c↪α satisfies

 D≤Tdr/N.                                                     (13)

This holds directly at r=0 and r=N by injections and D≤Td. If 0<r<N and D>Tdr/N, then D/T>dr/N and the left side of (11) is strictly greater than

 (Tdr/N) (N−d)(N−r)/N
 = [T d(N−d)/N²] r(N−r) ≥ r(N−r),

again impossible. Thus every generic quotient α−c obeys

 <α−c,β> = M(N−r)−h(Td−D)
        ≤ (N−r)(M−h Td/N) ≤0.

By (9), hom(α,β)=0 because the quotient zero is always allowed. Hence (7) gives zero kernel. Both arguments include equality, and are consistent when the two thresholds coincide. Rank formula (5) is proved; (6) follows by substituting equal antenna/user dimensions, with d≤k automatically. In particular the source's prior Theorem 2 at half load is included, not independently claimed new.

An elementary strict-threshold alternative to the hom formula in symmetric τ≥k case is also informative: when T>n²/[k(n−k)], (11) excludes every proper W with D≥Tkr/n, so a generic family satisfies the strict subspace-slope condition. For a nonzero H preserving all paired subspaces B_t,U_t, a proper nontrivial kernel K_0 would give Σdim(H B_t) > Tk rank(H)/n, whereas proper image stability gives Σdim(U_t∩im H)<Tk rank(H)/n, impossible. Thus H is invertible. Generic independent tuples are not simultaneously isomorphic because the orbit dimension of PGL(n) is at most n²−1 while the tuple-variety dimension Tk(n−k)>n². This alternative credits the familiar Grassmannian stability criterion, e.g. Y. Hu, *Stable configurations of linear subspaces and quotient coherent sheaves*, arXiv:math/0401260, Theorem 2.2; the actual proof above uses Schofield, applies at equality and across asymmetric dimensions in (4), and gives rank even below threshold.

## 5. The count bound can fail in the opposite load ordering

For T=2, eliminate X_t as above. The reduced row functionals of H lie in A_t⊗B_t⊂(C^M)^*⊗C^N, with A_t=U_t^⊥ the algebraic annihilator, dim A_t=h, dim B_t=d. The reduced rank equals dim(A_1⊗B_1 + A_2⊗B_2). For any four subspaces in the two factors,

 (A_1⊗B_1)∩(A_2⊗B_2)=(A_1∩A_2)⊗(B_1∩B_2).

One proof: choose a basis beginning with a basis of A_1∩A_2, extend separately to bases of A_1,A_2 and complete to the ambient; similarly for B_1,B_2. Tensor-product coordinate subspaces then intersect on exactly common coordinate basis pairs. General pairs have intersections of dimensions (2h−M)_+ and (2d−N)_+. Thus for every T=2 instance,

 rank A = 2Kτ + 2hd − (2h−M)_+(2d−N)_+.

For example M=N=4,K=1,J=3,τ≥3, T=2 satisfies the source's tall Assumption 2 and necessary inequality (17), since 2hd=18≥MN=16. But both tensor block intersections have dimension 2, giving reduced rank 18−4=14 and nullity 2. Here d/N=3/4>K/M=1/4. This is not a counterexample to the symmetric source conjecture and the authors never claimed (17) sufficient in general; it demonstrates why the fully asymmetric formula requires more than the naive number of scalar equations. The T=1 case gives reduced rank hd (source Theorem 3 for d=J).

## 6. Explicit recursive pseudocode and scope

For fixed T, use:

 function ext(a,b):
     if sum(a)==0: return 0
     v=max(0,-euler(a,b))
     for c in CartesianProduct(range(a_i+1) for i=0..T):
         if c==0 or c==a: continue
         if ext(c,a-c)==0:
             v=max(v,-euler(c,b))
     return v
 function rank(M,N,K,J,T,tau):
     d=min(J,tau)
     if d*M <= K*N:
         return T*K*tau + min(T*d*(M-K),M*N)
     a=(N,d,...,d); b=(M,K,...,K)
     return T*K*tau + T*d*(M-K) - ext(a,b)

Memoize ext. This is an exact combinatorial-integer recurrence for any source dimensions; pseudocode correctness is (1)–(3). In general the number of vectors grows exponentially with T, and no polynomial-time computational bound is claimed.

The result addresses the actual source's generic structural identifiability for known G_t,V_t,S_t and one common H. It does not address condition number, noisy estimation, changing H between coherence intervals, correlated/degenerate channel distributions, or practical performance. The source independently proves its rank reduction and half-load result; these are credited. Classical quiver generic Hom/Ext and Grassmannian incidence are also credited. The new candidate is the exact cross-field translation of the source regression to a star quiver, its fully general integer rank answer, and the elementary ordered-load simplification. An exact existing duplicate or first priority remains not established. No publication approval, independent mathematical audits pending.
