# Affirmative resolution of Blekherman–Raymond–Razborov–Wei Problem 6

**Scope.** For every finite simple graph G and integers i>j≥1, let C_2=K_2 (as in the source), and C_m be the simple m-cycle for m≥3. Then

 t(C_{2j},G)^2 t(C_{2i+1},G)^{2i−1−2j} ≥ t(C_{2i−1},G)^{2i+1−2j}.

This is exactly Problem 6 of Blekherman, Raymond, Razborov and Wei, *On Domination Exponents for Pairs of Graphs*, [arXiv:2506.12151v2, §6.3](https://arxiv.org/html/2506.12151v2#S6.SS3). In fact the argument proves the more general interpolation for any even e≥2 and odd ℓ>k>e:

 S_k^{ℓ−e} ≤ S_e^{ℓ−k} S_ℓ^{k−e}, where S_m=hom(C_m,G).

## Proof

Let A be the symmetric adjacency matrix, and S_m=tr(A^m); the m=2 identity is S_2=2|E(G)|=hom(K_2,G). For any nonnegative vector v, and odd positive r<s, the established Erdős–Simonovits walk inequality implies

 vᵀA^r v ≤ (vᵀv)^{1−r/s}(vᵀA^s v)^{r/s}. (1)

For completeness let v be strictly positive, M=vᵀv, and define a finite probability space with masses p_x=v_x²/M and the nonnegative symmetric weighted kernel U(x,y)=M A_xy/(v_x v_y). Expanding the r-edge path density cancels the internal v-factors, giving t(P_r,U)=vᵀA^r v/M. The same applies to s. The walk inequality of Blekherman and Raymond ([arXiv:2009.10845](https://arxiv.org/abs/2009.10845)) says t(P_r,U)^{1/r}≤t(P_s,U)^{1/s} for odd r<s: to see its applicability here, globally scale U to [0,1], approximate by finite simple graphs in the finitely many densities, and use homogeneity to remove the scale. This proves (1). General v≥0 follows by replacing v by v+ε1 and taking the limit (v=0 is immediate). All quantities are nonnegative.

For even e, put v_x=A^{e/2}e_x, with e_x the standard unit vector. All v_x are nonnegative. Set r=k−e and s=ℓ−e; both positive odd. Since Σ_x v_xv_xᵀ=A^e, sum (1) over x and use Hölder with conjugate exponents s/(s−r) and s/r:

 S_k=Σ_x v_xᵀA^r v_x ≤ Σ_x (v_xᵀv_x)^{1−r/s}(v_xᵀA^s v_x)^{r/s} ≤ S_e^{1−r/s} S_ℓ^{r/s}.

Raising to s gives the stated count inequality, including vanishing counts. Dividing by the appropriate powers of |V(G)| for nonempty G gives the density inequality because e(ℓ−k)+ℓ(k−e)=k(ℓ−e). Choose e=2j, k=2i−1, ℓ=2i+1. Thus Problem 6 is affirmative for all i>j≥1. Empty graphs have zero counts and the count version is trivial.

The edge convention here is important: A² trace counts the two oriented ends of each edge of a simple graph. The proof for e=2 uses this finite simple interpretation, then passes to ordinary graphon densities by approximation; it does not identify t(K_2,U) with tr(T_U²) for an arbitrary fractional graphon.

## Consequences and prior art

The source's Lemma 6.2 identifies Problem 6 with the complete mixed cycle number tropical cone excluding the singleton. The independently derived [supporting-line characterization](../ordinary-mixed-cycle-tropical-profiles-4486/theorem.md) proves this profile directly, and it extends to the edge coordinate by the same K_2 block construction and A² identity. This settles precisely the vertex-balanced inequalities from Remark 6.3, not the non-vertex-balanced density inequalities or all odd-odd domination exponents in Problem 4. The source itself notes an improved adjacent odd-cycle upper bound as a consequence. The separate ordinary even-cycle density cone is already Theorem 4.3 of that paper and is credited accordingly.

The weighted odd-walk inequality is prior art; the new contribution is its localization using A^{e/2} columns and Hölder to prove the general mixed interpolation and the named question. A targeted search on December 22, 2026 found the same question in the latest v2 and no matching later full solution. Priority is provisional. Independent internal audits of the underlying theorem passed; external review and formal verification are pending.
