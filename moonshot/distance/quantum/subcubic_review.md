# Independent review of the shortest-relation lower bound

Reviewed the version of `comp/subcubic.tex` with batch threshold 252s, coarsening factor 256 and a requirement that every assigned bit lift with all three endpoints in a single triangle product. The argument establishes

    w ≥ m^(1+η) / (8·8192^η),   η = log(7·252/(6·260))/log(256)
                                   = 0.0221630664759887…

for the binary two-block code on a quotient of Z⁴ whose four marked shifts are the two nonconstant terms of each normalized check. I did not find a counterexample. A preliminary grouping with the threshold 253s and an 8s allowance would have permitted 514s boxes, larger than the allowed 512s. The revision removes this issue.

## Independent reconstruction

One can regard the proof as a bound on the minimum total size of a collection of patches required to represent a nonzero class. In a patch region the quotient syndrome is a space of rational functions. The essential phenomenon is that a patch with only two boundary contacts can be bypassed, even if the bypass uses more physical bits. Minimizing a geometric cost instead of bit count is indispensable for this argument.

For a triangular coordinate set with lower bounds a,b and upper bound c on the sum, linear reduction by the check 1+x+y moves all points to the bottom row j=b. The elimination of (i,j) adds only (i,j−1) and (i+1,j−1), both still inside the triangle. Distinct bottom-row images are independent after the substitution x=X,y=1+X. Thus the quotient has precisely the rational-function basis X^i(1+X)^b for a≤i≤c−b. The two-coordinate-pair product gives a tensor basis. It remains valid for negative bounds, because the denominator factors are powers of X, 1+X, Y and 1+Y only.

The delicate intersection claim can be independently proved one factor at a time without valuation language. Suppose two bounds are (a,b,c) and (a',b',c'). Divide both function spaces by X^min(a,a') (1+X)^min(b,b'). The spaces become polynomial spaces with specified factors and degree caps. Their intersection imposes the least common multiple of the factors, hence the larger of each lower bound, and the smaller of the upper caps. This gives exactly the image of the geometric intersection, or zero if the bounds are inconsistent. For products, choose bases of the two finite-dimensional sums extending bases of their intersections separately in X and Y. Tensor basis elements common to the two product subspaces then span the product of the intersections. Algebraic independence of X and Y ensures this multiplication model is injective, also seen by clearing denominators.

For the free-lattice local replacement, the Laurent ring is factorial and 1+x₁+x₂ and 1+x₃+x₄ are relatively prime. Every finite cycle is a boundary. This holds without any requirement that the boundary multiplier stay inside the patch, since only the replacement bits have to stay in their assigned boxes.

The geometric enclosure lemma follows by recording the three slacks at a common point. In a pair of intersecting triangles the smallest enclosing triangle has slacks equal to the coordinatewise maxima, hence total at most the sum of the two size parameters. In two independent coordinate pairs the same sum bounds both sizes. For a connected set of patches, grow an enclosure along any spanning tree. The product diameter in ℓ₁ is at most four times the sum of charged sizes. To align patches inside the free lattice, lift a specific incidence on each tree edge. The required translation lies in the relation lattice, preserving the projected cover and all previously assigned lifts in that patch. If that diameter is below m, the lifted union maps injectively into the quotient. This is why contacts along non-tree edges and multiple separate seam points cannot contradict a chosen lift.

At the minimum cover cost every patch owns some bit under any assignment. Pair endpoint contributions in the syndrome. Different graph components give cycles, and one must be nontrivial. This would allow deletion of the other components, so the graph is connected. When the total size is below m/4 its entire representative lifts to a finite cycle, contradicting the free-lattice calculation. Thus every such cover costs at least m/4, independent of scale.

A central patch with up to two neighbors has a star of total charged size at most 6s. For 24s<m all coincidences lift faithfully. Paired endpoints internal to the central patch cancel. The remaining syndrome is f₁+f₂ with f_i supported in its corresponding neighbor. The central syndrome evaluates to zero, so f₁,f₂ have equal rational-function images. The intersection identity provides a correction g in the common region realizing that image. Each f_i+g is independently fillable within its own neighbor by the kernel calculation. Their combined syndrome is the original central syndrome because the corrections cancel. Removing the central bits and inserting these two fillings changes the representative by a free-lattice boundary. Repeated bits cancel harmlessly after projection. This would lower cost, so the graph has minimum degree at least three. This argument includes the cases of no neighbor, a single neighbor and disjoint neighbors by taking the absent contributions or the common correction to be zero.

## Coarsening constants

Here are the quantitative checks, including cases of arbitrary vertex degree and unequal patch sizes.

1. A star in a minimum-degree-three graph starts with 3l+p−v positive, where l counts tree leaves, p counts closed leaves, and v counts vertices. Expanding a leaf with k≥2 outside neighbors increases l by k−1 and cannot reduce p. If each active leaf has one outside neighbor and two share the same one, expanding either closes the other and preserves 3l+p≥v. Otherwise a newly attached vertex has exactly one old tree neighbor. Its degree gives k≥2 fresh neighbors. Expanding it immediately increases v by k+1 and l by k−1, enough because 3(k−1)≥k+1. No closed leaf ever becomes active. At completion l=p≥v/4.
2. If there are l leaves, at most 3l vertices remain after pruning. Their total charged weight U is at most 6ls, and the discarded weight is at least ls. Hence U≤6W(s)/7. The remaining tree is connected, including the single-center star case.
3. A child leftovers batch closes at its first total of at least 252s. It then has total below 504s. Only one parent is needed as a bridge regardless of how many children are included. Oversubscribed parents can bridge several groups, but at most one extra bridge of cost 2s per group is counted. A group closed by inserting the parent as an ordinary member has cost below 254s. Each actual member is charged once. Unclosed child leftovers always include their child, ensuring connectivity through the selected bridge.
4. Reattaching leaves expands each triangle by at most 6s, independently of leaf count. A leaf touching the current enclosure can lower either coordinate bound by at most 2s and raise the sum bound by at most 2s. The same three simultaneous relaxations admit every attached leaf. Its parent lies in the original group, so no chain of additional expansions occurs.
5. Each regular group of cost u in [252s,504s) fits in a patch of size at most u+8s≤512s. Padding to 256s if smaller keeps cost at most (260/252)u. The root leftover, if nonempty, similarly costs at most 260s. No injectivity is needed when constructing this larger cover, since each previous lifted bit is still individually present in an enlarged free box.
6. The recurrence W(256s)≤λW(s)+260s, λ=6·260/(7·252)=130/147, therefore holds whenever 24s<m. Choose S=256^j≤m/32 largest for m≥32. Then W(S)≥m/4 and the accumulated additive term is at most 260(S−1)/255≤(260/(255·32))m <m/8. The j=0 case is included. Since S>m/8192, w≥m S^η/8 gives the claim. For m<32, w≥m/4 is stronger.

## Scope

This proof uses a minimum geometric cost over all nonzero logical representatives at each scale, so it does not require any nested minimizers or a monotonicity assumption on the number of physical bits. The conclusion applies to the minimum logical weight and hence to every logical. It requires the four normalized generator shifts and the corresponding quotient map, but no hypothesis about the deck group. It cannot be inferred from a presumed repetition of Sierpiński patterns in an arbitrary representative. The local replacement and batching arguments supply the missing justification.

## Further consequence for 2-group covers

Combining this geometric argument with the algebraic proof in `bounded.md` gives a stronger uniform exponent

    d_base = O(w^{3/(1+η)}).

The details below explain why the minimum physical representative need not be the one used for the marked group.

Choose S as in the proof above, or 1 if m<32. The scale recurrence and the lower bound on w give W(S)≤O(w m^(−η)). Indeed λ^j=S^(−η) and the additive O(m) term is absorbed using m^(1+η)≤w/c_*. With C=4W(S) we have C≥m.

Lift the connected minimizing box system along a spanning tree. Its entire lifted union is in one free box of diameter at most C. This enclosure need not embed in the finite group. Still it supplies a free choice of a lift of each bit and therefore of its three endpoint contributions. Pair canceling endpoints in the projected syndrome. Require every paired free difference to vanish, and also impose a shortest nonzero relation of the covering group. All these rows have norm at most C, and the distinguished shortest row has norm m. The resulting group H maps onto the cover and base, and the chosen representative is a cycle in H. There is no need to bound its physical weight by that of the original logical. Its projection is nontrivial by the definition of W(S).

For the determinant estimates use an independent row set extending the distinguished row. In rank one this improves the strip bound to 8m C². In rank two, |T|R²≤m C and the refined cycle costs at most 2(m C)^(3/2)≤2m C². The zero reduced check case in ranks at least two costs even less.

In rank zero the base group has order N≤m C³. Use ordinary complex characters as angle tuples in the four-torus. The distinguished row v from the cover is also a relation in the base, so every tuple θ satisfies v·θ=0 modulo 1. Partition the four-torus into k⁴ equal half-open cubes. The occupied cubes are all contained in dist(v·θ,Z)≤m/k. Their total volume is at most 2m/k since the nonzero integer vector v maps uniform measure on the torus to uniform circle measure. This last fact follows by fixing all but one coordinate with nonzero coefficient and using integer multiplication on the circle. There are at most 2m k³ occupied cubes.

If N≤2m the physical size bound suffices. Otherwise choose k=ceil((N/(2m))^(1/3))−1≥(N/(2m))^(1/3)/2. Two angle tuples share a cube. Their quotient gives a nontrivial cyclic projection with each shift of normalized displacement at most 1/k. The same strip argument gives d≤8N/k≤16(2m)^(1/3) N^(2/3)≤16·2^(1/3)m C².

In all cases d≤O(m C²)≤O(w² m^(1−2η)). Since 1−2η>0 and m≤O(w^(1/(1+η))), the claimed exponent follows. Both the character descent in the algebraic proof and the geometric small-angle argument are needed. The former uses characteristic two. The latter uses ordinary angles only to locate a thin separator.
