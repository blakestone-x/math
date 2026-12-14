# Two-label extraction on an original connected tree without actual unit cuts

Let S be n≥21 distinct planar sites. Normalize the two largest lengths to D>1 and 1, write V for the Q-span of their full squared-distance palette, and put ℓ=dim_Q V and v=dim_Q span_Q(S−S). Suppose the actual diameter graph, apart from isolates, is a single tree of graph diameter at least five. In its extreme-mate description retain P_0,…,P_(r−1); write u for the number of original suppressed strictly intermediate true leaf mates. No site is removed in the following equations. Assume there is no actual unit pair of two diameter-isolates, and at least one original isolate with no unit neighbor (a pin). Let i count pins, b count selected internal seams on the retained path, and ν be the maximum matching size of the actual diameter tree.

Use U to denote the subspace spanned by original squared lengths strictly smaller than 1. Let A_D be the diameter adjacency restricted to the active sites, and B the active-by-isolate matrix of original unit adjacencies. Write R_I for a rational matrix representing the rational linear map from coefficients on the isolates to their augmented position sums Σ_y w_y(1,y). Such a matrix is obtained by choosing any Q-basis of the rational span of the augmented isolate coordinates. Let a_J be the rational rank of the augmented pin positions.

Then:

1. If 1∉U, then v+1 ≥ 2 rank_Q B + a_J ≥ 2b+a_J, even if D² depends on the other labels.
2. If the cosets of D² and 1 in V/U are rationally independent, then
       v+1 ≥ rank_Q [A_D; Bᵀ] + rank_Q [B; R_I]
           ≥ 2ν + rank_Q B + a_J,
   where the matrices in square brackets are vertical stacks. In particular v≥2ν+b.
3. If furthermore the original unit label occurs on at least n+1 unordered pairs, then b≥u+i. Thus simultaneous independence forces 2ν+u+i≤2ℓ. For retained P8 or P9, ν≥4 automatically, so the independent branch is excluded at ℓ≤5 when u+i≥3, and at ℓ≤6 when u+i≥5. If the actual decorations give ν≥5 these thresholds improve to u+i≥1 and u+i≥3 respectively.

No assertion is made that the two largest labels have independent cosets in every configuration, or that all cut-free connected trees in the given orders are eliminated.

## Exact original unit columns

Apply [2265, §§1–2][unit] before it uses the minimum-gap premise. Its geometry of the original connected tree shows the disks at all suppressed mates are strict throughout the retained unit-disk intersection, and there is no triple tight active unit support anywhere in that intersection. Thus an actual selected internal seam at pivot P_j occupies the genuine inward unit junction for its two extreme retained mates P_(j−1),P_(j+1); its isolate column of B has exactly these two ones, even when there are original decorations. Two selected sites cannot represent the same internal pivot, since each inward junction is unique.

For the selected internal columns, the support pairs form a subgraph of the two paths on the even and odd retained indices. Each nonempty subtree has an endpoint incident with just one chosen support-pair edge. In a dependence among the corresponding signless incidence columns, that endpoint coordinate forces the edge's coefficient to be zero; repeating proves all coefficients zero. Hence rank B≥b. A pin column is identically zero and its augmented coordinates are retained in R_I.

For the ledger, write e for the number of original active unit pairs and J for the number of original isolates with two active unit neighbors. The original arc census [2265, §§1–2][unit] gives e≤r−1 and J≤b+2 (the extra two are ordinary inward junctions). No cut gives μ(1)=e+(n−r−u−i)+J. Therefore μ(1)≥n+1 yields 2+u+i≤J≤b+2, proving b≥u+i.

## Rational extraction and active/isolated ranks

Let W be the rational affine dependency space of the original sites. For a Q-linear functional F:V→Q, the matrix M_F with zero diagonal and off-diagonal entry F(|x−y|²) satisfies M_F w constant in the site index for each w∈W. This follows by expanding Σ_x w_x |x−y|² and using both affine equations, as in [3016][signal]. Whenever F is supported only on the two largest labels, the row at any pin is zero, so that constant is zero.

For (1), choose F vanishing on U and with F(1)=1. The no-cut block decomposition of its matrix is [K B; Bᵀ 0]. If k=rank B, choose k active rows and k isolate columns giving an invertible k-by-k block B'. The associated 2k-by-2k principal matrix [K' B'; (B')ᵀ 0] is invertible: the lower block equation forces the active vector zero and then the upper block forces the isolate vector zero. Hence rank M_F≥2 rank B. Every pin column is zero. The active/nonpin projection of W has dimension at most the corresponding column count minus rank M_F; its kernel consists of rational affine dependences on the pins and has dimension i−a_J. Thus dim W≤n−rank M_F−a_J, proving v+1≥2 rank B+a_J.

For (2), the independent cosets permit separate dual functionals with responses (1,0) and (0,1) on (D²,1), both vanishing on U. For w∈W write its active and isolate parts as x and y. Then A_D x=0 and Bᵀx=0 from the diameter and the isolate rows of the unit extraction. Therefore the active projection of W has dimension at most (#active)−rank [A_D;Bᵀ]. The kernel of this projection has x=0 and satisfies B y=0 and R_I y=0; its dimension is at most (#isolates)−rank [B;R_I]. Since v+1=n−dim W this gives the first inequality in (2).

The rank of the actual tree adjacency is 2ν by [3016][signal], or leaf/mate elimination. The image of y↦(By,R_Iy) projects onto the image of B and its projection kernel contains the image of the pin-only columns, of dimension a_J. This gives rank [B;R_I]≥rank B+a_J. At least one pin gives a_J≥1. The bound v≤2ℓ follows by the two-dot-projection argument of [3016][signal]. These give (3).

## Decorated matching masks

The exact actual tree matching number has an elementary formula. Mark each internal retained pivot with at least one original suppressed leaf. Let L be this marked set and let l_j be lengths of the remaining unmarked runs along the retained path. Then
    ν = |L| + Σ_j floor(l_j/2).
To see this, one can choose a maximum matching that matches every marked pivot to one of its own suppressed leaves. Visit the marked pivots in sequence. If the pivot is already matched to its private leaf, nothing changes. Otherwise swap its matching edge for that private leaf edge, or add the edge if unmatched, the latter being impossible in a maximum matching. No previously fixed marked pivot can be affected. After fixing these edges, the remaining nontrivial graph consists of the indicated runs. Multiple leaves on the same pivot do not add extra matching edges.

[unit]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[signal]: https://github.com/blakestone-x/math/blob/d6be8a1bb616f03950335bb872e82c75b44b98d6/Erdos-132-convex-lattice/diameter-spectrum-squared-palette-3016/theorem.md

Run `python3 verify.py` and compare with `replay.txt` for a finite regression on all internal pivot masks at retained orders 8–10. It checks selected-column ranks and tests the matching formula against exhaustive matching. The proof above does not depend on the computation.
