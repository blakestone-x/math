# All-intensity finite-dimensional Gaussian limits for dynamic Boolean zigzag persistence

Blake Stone — mathematical research note, 31 December 2026

## Abstract

Lundbye, Davidsen and Hirsch prove a functional Gaussian limit for two-time zigzag persistent Betti numbers in the dynamic Boolean model under exponential subcritical space–time connectivity. We prove finite-dimensional Gaussian convergence for every intensity and every fixed finite collection of genuine persistence intervals, including non-monotone finite lifetimes and all homological degrees, without any connectivity or percolation assumption. The mechanism is deterministic weak stabilization of the add-one effect: replace the full-interval barcode multiplicity by the image of the canonical limit-to-colimit map, and bound its kernel and cokernel changes by derived Hom spaces of the finite local relative chain diagram. Hereditariness of a path-quiver representation category and exact inflation across arbitrarily refined event grids give eventual stabilization over all finite supersets of a finite witness. Penrose's lattice-resampling CLT then gives the desired Gaussian vector. We make no assertion of functional tightness outside the source's subcritical regime.

## 1. Model and exact statements

Fix \(d\ge1\) and \(R<\infty\). As in Lundbye–Davidsen–Hirsch [LDH, Section 3], let a marked Poisson point process \(\mathcal{P}\) on \(\mathbb{R}^d\) have intensity \(\lambda\,dx\), with \(0<\lambda<\infty\) arbitrary. Each particle \(X\) carries a location \(Z_X\), an arrival time \(A_X\in[0,\infty)\), a lifetime \(L_X\in[0,\infty]\), and a compact convex grain \(S_X\subseteq B(0,R)\) containing zero. We use the source's independent marks with arrival distribution of bounded Lebesgue density, lifetimes either identically infinite or of bounded Lebesgue density, and the bounded-grain law as in [LDH]. Our proof only uses the spatial bound and the absence of simultaneous events; hence the same conclusion holds for any iid joint mark law having these properties and independent of the locations. Grain sets are stationary during each particle's life. Write \(\widetilde S_X=Z_X+S_X\). At time \(u\), a particle is active precisely when \(A_X\le u<A_X+L_X\). For a finite marked configuration \(F\), let \(C_u(F)\) be the nerve of its active grains: a nonempty finite subset \(\sigma\subseteq F\) is a simplex if every member is active at \(u\) and \(\bigcap_{X\in\sigma}\widetilde S_X\ne\varnothing\). Use ordinary (unreduced) simplicial homology over a fixed field \(\mathbb{k}\), in particular the source's \(\mathbb{F}_2\).

Let the observation horizon \(T\in(0,\infty)\) be fixed. Almost surely, in every finite configuration under consideration, all distinct finite arrival and departure events have different times (apart from no departures for infinite lifetimes), by the source assumptions and countability. Complexes are right-continuous in time; an arrival gives an inclusion forward, a departure an inclusion backward. At a time of no events the complex remains constant. For \(0\le s\le t\le T\), write \(\beta_p^{\mathrm{zz}}(F;s,t)\) for the number of bars in the interval decomposition of the degree-\(p\) zigzag that contain the entire interval \([s,t]\), that is, the source's barcode count \(b\le s,\ t<d_{\rm bar}\). The restriction \(s\le t\) is explicit. In particular at \(s=t\) this is the ordinary Betti number. The same definition applies in the monotone case, where it coincides with the usual persistent Betti number.

Let \(W_n=[-n,n)^d\), use only points whose centers belong to \(W_n\), and denote their configuration by \(\mathcal{P}_n\). Half-open or closed windows agree a.s. at the integer sequence under consideration.

**Theorem 1 (all-intensity finite-dimensional CLT).** For any fixed finite horizon \(T\), positive intensity \(\lambda\), and finite collection of homological degrees and genuine persistence intervals
\[
 (p_j,s_j,t_j),\quad p_j\ge0,\qquad 0\le s_j\le t_j\le T,\qquad j=1,\ldots,m,
\]
there exists a positive semidefinite covariance matrix \(\Sigma\) such that
\[
 |W_n|^{-1/2}
 \left(\beta_{p_j}^{\mathrm{zz}}(\mathcal{P}_n;s_j,t_j)
       -E\beta_{p_j}^{\mathrm{zz}}(\mathcal{P}_n;s_j,t_j)\right)_{j=1}^m
 \Longrightarrow \mathcal{N}_m(0,\Sigma)
 \tag{1}
\]
as \(n\to\infty\), and each covariance divided by \(|W_n|\) converges to the corresponding entry of \(\Sigma\). The Gaussian law is permitted to be singular (e.g. trivial persistence intervals without any arrivals). No subcritical, supercritical uniqueness, or decay-of-percolation-connectivity hypothesis is imposed. The result holds for both the monotone and finite-lifetime regimes.

In the source [LDH], Proposition 5.1 gives such finite-dimensional convergence under the hypotheses of its Theorem 3.2, and Theorems 3.1–3.2 include functional tightness under subcritical assumptions. Section 7.2 explicitly asks about approximate Normal behavior beyond subcritical intensity. Theorem 1 answers the fixed-interval finite-dimensional part of that question for the present source model. It does not prove convergence in the two-parameter Skorokhod space beyond subcriticality. Nor does it assert a CLT for the source's optional square extension to parameters \(s>t\), which counts all bars intersecting, rather than containing, the reversed interval.

The central deterministic theorem is stronger than a probabilistic convergence statement.

**Theorem 2 (algebraic weak stabilization).** Fix \(p\ge0\) and \(0\le s\le t\le T\). Let \(P\) be an arbitrary locally finite marked configuration of the above bounded spatial grains, with no simultaneous events in the observation interval. Fix one additional particle \(x\notin P\) with the same properties and with event times distinct from those of \(P\). Define
\[
 D_x(F)=\beta_p^{\mathrm{zz}}(F\cup\{x\};s,t)
         -\beta_p^{\mathrm{zz}}(F;s,t),\qquad F\subset P,\ F\text{ finite}.
\]
There exists a finite subset \(F_*\subset P\) such that \(D_x(F)\) has the same value for every finite \(F\) with \(F_*\subseteq F\subseteq P\). Moreover for every finite \(F\subset P\),
\[
 |D_x(F)|\le 4\,2^{K_x(F)},\qquad
 K_x(F)=\#\{y\in F:\ |Z_y-Z_x|\le2R\}.
 \tag{2}
\]
The bound is not intended to be sharp; its uniformity in the event-grid length and the exterior configuration is important. The finite witness \(F_*\) may depend on the entire configuration, and no rate for its spatial diameter is asserted. This is weak stabilization over subsets of a fixed locally finite configuration, not strong stabilization under arbitrary new exterior particles.

## 2. Full-interval rank as a functor

Let \(Q\) be a finite type-\(A\) quiver, a path on \(N\ge1\) vertices with every edge given one arbitrary orientation. Write \(\mathcal{R}_Q\) for the category of finite-dimensional \(\mathbb{k}\)-linear representations of this quiver. It is abelian, with pointwise kernels, cokernels, and exactness. Let \(I=I_Q\) be the full interval representation: dimension one at every vertex and identity along every arrow. Define for any representation \(V\)
\[
 \mathcal{W}_Q(V)=\operatorname{im}
       \bigl(\varprojlim_Q V \longrightarrow \varinjlim_Q V\bigr).
 \tag{3}
\]
The natural arrow from limit to colimit is well-defined: for any vertex, compose the corresponding projection from the limit and inclusion into the colimit; the composites at adjacent vertices coincide by the diagram's defining compatibilities, and the path is connected. Images of commuting squares give natural maps \(\mathcal{W}_Q(V)\to\mathcal{W}_Q(V')\) for morphisms \(V\to V'\), so (3) is a genuine covariant functor to finite-dimensional vector spaces. This is the usual generalized rank invariant of Kim–Mémoli [KM], employed here with its functorial image, not claimed as a new definition.

By the type-\(A\) interval decomposition (e.g. [CdS, Theorem 2.5]), the multiplicity of the full interval \(I\) in \(V\) is exactly \(\dim\mathcal{W}_Q(V)\). Indeed finite direct sums commute with the limit, colimit and image in vector spaces. On a full interval all maps are identities, and the image dimension is one. On any proper interval there is a vertex where the representation is zero; the canonical map can be computed at that vertex and is zero. Hence the formula holds for every finite direct sum of intervals, with all orientations.

We will use two natural surjections:
\[
 \operatorname{Hom}_Q(I,V)\twoheadrightarrow\mathcal{W}_Q(V),\qquad
 \operatorname{Hom}_Q(V,I)\twoheadrightarrow\mathcal{W}_Q(V)^* .
 \tag{4}
\]
For the first, \(\operatorname{Hom}(I,V)\) is naturally the limit of \(V\), by viewing the images of 1 at the vertices as the compatible tuple. Its map onto the image in (3) is surjective. For the second, \(\operatorname{Hom}(V,I)\) is the dual of the colimit, by the compatible covector description. Restrict a colimit covector to the image subspace; every functional on a subspace of a finite-dimensional vector space extends, proving surjectivity. Both identifications and restrictions are natural, the second contravariantly.

Fix a morphism \(f:V\to V'\). From the first surjection in (4) and naturality we get a surjection
\[
 \operatorname{coker}\bigl(\operatorname{Hom}(I,V)\to\operatorname{Hom}(I,V')\bigr)
        \twoheadrightarrow \operatorname{coker}\mathcal{W}_Q(f).
 \tag{5}
\]
Similarly the contravariant surjection gives
\[
 \operatorname{coker}\bigl(\operatorname{Hom}(V',I)\to\operatorname{Hom}(V,I)\bigr)
        \twoheadrightarrow (\ker\mathcal{W}_Q(f))^*.
 \tag{6}
\]
Here the dual of a kernel is the cokernel of the dual map; all spaces are finite-dimensional. These surjections are important because they are natural in commuting squares of morphisms, not merely dimension inequalities. The dimension difference
\[
 \dim\mathcal{W}_Q(V')-\dim\mathcal{W}_Q(V)
   =\dim\operatorname{coker}\mathcal{W}_Q(f)-\dim\ker\mathcal{W}_Q(f)
 \tag{7}
\]
will be the add-one effect.

## 3. Derived Hom bounds for local chain-level differences

We give the algebraic ingredient, including invariance under refinement. Write \(D^b(\mathcal{R}_Q)\) for the bounded derived category of complexes of representations; we use homological indexing and \(I[p]\) for the complex with \(I\) concentrated in degree \(p\). The facts about hereditary type-\(A\) categories used here are classical; see [HIY] for derived categories in the zigzag-persistence setting.

First \(\mathcal{R}_Q\) is hereditary, meaning that \(\operatorname{Ext}^a=0\) for \(a\ge2\). One direct justification is the standard length-one projective resolution of a finite quiver representation \(V\):
\[
 0\longrightarrow \bigoplus_{\alpha:i\to j} P_j\otimes V_i
 \longrightarrow \bigoplus_i P_i\otimes V_i
 \longrightarrow V\longrightarrow0 ,
 \tag{8}
\]
where \(P_i\) is the projective representation with a basis of oriented paths from \(i\) at each target vertex, including the length-zero path. The last map sends a path tensor to the image of its vector along that path. The first map is the signed difference between composing paths with the initial arrow and applying the structure map of \(V\) on the vector, which are the defining relations. At each vertex, the positive-length path summands in the middle have a unique initial arrow, giving the exact path-reduction presentation by deleting the initial arrow and applying its structure map, and leaving the length-zero summand for the quotient. The map from relations is injective by considering a nonzero term of maximal path length, or directly by the unique-first-arrow decomposition. This proves (8) and the global dimension bound.

Applying Hom to (8) also gives the Euler identity
\[
 \dim\operatorname{Hom}(V,W)-\dim\operatorname{Ext}^1(V,W)
   =\sum_i\dim V_i\dim W_i-\sum_{\alpha:i\to j}\dim V_i\dim W_j .
 \tag{9}
\]
If \(J\) is any nonzero interval representation (not necessarily full), then
\[
 \dim\operatorname{Hom}(I,J),\ \dim\operatorname{Hom}(J,I)\le1,\qquad
 \dim\operatorname{Ext}^1(I,J),\ \dim\operatorname{Ext}^1(J,I)\le2.
 \tag{10}
\]
Indeed any homomorphism is determined by its constant scalar along the contiguous nonzero support of \(J\), with boundary constraints possibly forcing zero. In (9) with \(V=I,W=J\), the internal arrows within the support of \(J\) number one fewer than its support vertices; there are at most two additional arrows entering the support from outside. Thus the Euler pairing is \(1-e_{\mathrm{in}}\ge-1\). For \(V=J,W=I\) it similarly equals \(1-e_{\mathrm{out}}\ge-1\). Together with the Hom bounds this proves (10). It follows that a derived Hom between \(I\) and any shift of one interval \(J\), in either direction, has dimension at most two: only degrees zero and one of Ext can contribute.

Every bounded complex \(C\) in a hereditary abelian category splits in its derived category as a finite direct sum of its homology objects in their respective degrees. To recall the reason, the successive canonical truncation triangles have connecting maps between one homology piece and earlier pieces in shifts corresponding to Ext groups of degree at least two; by heredity these connecting maps vanish, and induction splits the triangles. Equivalently this is the standard splitting property of the bounded derived category of hereditary representations [HIY]. The splitting need not and generally cannot be made natural. We only use the **natural maps given by taking homology**, for which any such splitting proves surjectivity:
\[
 \begin{aligned}
 \operatorname{Hom}_{D^b}(I[p],C)&\twoheadrightarrow
                           \operatorname{Hom}_Q(I,H_p(C)),\\
 \operatorname{Hom}_{D^b}(C,I[p])&\twoheadrightarrow
                           \operatorname{Hom}_Q(H_p(C),I).
 \end{aligned}
 \tag{11}
\]
For the first, lift a morphism to the appropriate homology summand and include it via a splitting isomorphism inducing the chosen homology identification; the second is obtained by a projection and the reverse splitting. The maps themselves are functorial because they are induced by \(H_p\) on the derived category. In particular (11) produces natural surjections on cokernels for the corresponding commutative morphism squares. No choice of splitting is used for naturality.

Consider a degreewise short exact sequence of bounded chain complexes of representations
\[
 0\longrightarrow C\xrightarrow{i} C^+
       \longrightarrow \mathcal{Q}\longrightarrow0 .
 \tag{12}
\]
It induces a distinguished triangle \(C\to C^+\to\mathcal{Q}\to C[1]\) in \(D^b(\mathcal{R}_Q)\). Denote by \(f=H_p(i)\) its induced homology morphism. By the exact Hom sequence of the triangle, the vector space
\[
 E^+ =\operatorname{coker}\bigl(
             \operatorname{Hom}_{D^b}(I[p],C)
              \to\operatorname{Hom}_{D^b}(I[p],C^+)\bigr)
\]
embeds naturally as an image subspace of \(\operatorname{Hom}_{D^b}(I[p],\mathcal{Q})\). By the contravariant Hom sequence of the rotated triangle, the space
\[
 E^- =\operatorname{coker}\bigl(
             \operatorname{Hom}_{D^b}(C^+,I[p])
             \to\operatorname{Hom}_{D^b}(C,I[p])\bigr)
\]
embeds naturally as an image subspace of \(\operatorname{Hom}_{D^b}(\mathcal{Q}[-1],I[p])\). A morphism of the short exact sequences gives the corresponding commuting diagrams by the canonical mapping-cone triangle, hence the embeddings are natural (covariantly for \(E^+\) and contravariantly for \(E^-\)). Composing (11) with (5)–(6) gives natural surjections
\[
  E^+\twoheadrightarrow \operatorname{coker}\mathcal{W}_Q(f),
  \qquad
  E^-\twoheadrightarrow (\ker\mathcal{W}_Q(f))^* .
 \tag{13}
\]
This shows why the finite local relative *chain* complex rather than its potentially global homology image is sufficient.

Suppose every chain-degree representation of \(\mathcal{Q}\) is a finite direct sum of interval representations, and let \(M(\mathcal{Q})\) be the total number of these summands over all degrees, counted with multiplicity, in the particular decomposition furnished by the relative simplices. Then
\[
 \dim\operatorname{Hom}_{D^b}(I[p],\mathcal{Q})\le2M(\mathcal{Q}),
 \qquad
 \dim\operatorname{Hom}_{D^b}(\mathcal{Q}[-1],I[p])\le2M(\mathcal{Q}).
 \tag{14}
\]
To see this without making assumptions on the differentials, filter \(\mathcal{Q}\) by its ordinary brutal chain-degree truncations (subcomplexes consisting of degrees at most a cutoff in homological convention), with successive quotients a single chain-degree term in its shift. The exact Hom sequence of each triangle bounds the dimension of the relevant middle Hom space by the sum of the dimensions for the truncation and its one-degree quotient. Apply (10) in each shifted interval summand and induct over the finite chain-degree range. This proves (14), also for the shifted contravariant space. In particular the bound depends on the number of relative simplex intervals, not on the number of visits of a simplex to grid vertices.

## 4. Refining arbitrary event grids

A finite event grid on \([s,t]\) has the ordered vertices for the successive configurations, including the configuration at \(s\) and that at \(t\). When the interval has length zero take a single vertex. If a refined grid adds events that are irrelevant to a given configuration, the old representation is inflated by duplicating the node for the unchanged configuration at those inserted vertices, with identity maps for the inserted arrows, oriented as required by the common refined grid. The arrows at the original events keep their orientation. This description applies to each chain degree and to homology. One can obtain the refinement by successive insertions of a duplicate of the source or target vertex adjacent to the original edge, or by appending duplicates of an unchanged endpoint. The inflation is exact and fully faithful on representations, and the full interval \(I\) inflates to the full interval of the refined grid.

We need the analogous fully faithful property on bounded derived categories, including canonical preservation of the Hom spaces in (14). Here is a verification. For one inserted identity edge, the full subcategory of refined representations on which that arrow is an isomorphism is equivalent to the representation category of the old quiver: contract the edge and identify the two vector spaces along that isomorphism, composing the neighboring map as necessary. The inflation is the inverse equivalence onto this full subcategory (up to natural isomorphism). An extension in the refined category of two inflated representations again has an isomorphism on that inserted arrow: the commutative diagram of short exact sequences at its two ends has isomorphisms on the subobject and quotient, so also on the middle by the short five lemma. It follows that the Yoneda \(\operatorname{Ext}^1\) spaces of inflated objects agree with the old ones, naturally; every extension is in this full subcategory, and its equivalences restrict there. The Hom spaces agree by full faithfulness. Both path-quiver categories are hereditary, so all higher Ext groups vanish. Exactness and the splitting property of bounded complexes then show that the induced derived functor is fully faithful: for shifted single objects this is precisely the Hom/Ext statement, and for general bounded complexes split into finite direct sums of shifted homology objects. The functor's Hom isomorphisms are canonical and natural, even though the argument proving they are isomorphisms used splittings. Iterating proves the assertion for any finite refinement. The constructions commute with composition of refinements, since they are precisely duplication of the same unchanged configurations and insertion of identity maps.

The limit, colimit and functor \(\mathcal{W}_Q\) are also naturally unchanged by inflation: a compatible tuple repeats the same vector on the duplicate node, and a colimit identifies the two components along the identity. These verifications cover both possible orientations of each inserted arrow. Thus all morphisms and all spaces in (12)–(14), (5)–(7) may be compared using a common refinement, with no dependence on artificial subdivisions or on new events unrelated to the smaller configuration.

For two finite marked configurations \(F\subseteq G\), take the actual chronological grid of \(G\cup\{x\}\) on \([s,t]\), with each arrival/departure arrow given its direction. It refines the grid of \(F\cup\{x\}\). Inflating all smaller chain diagrams to it as just described gives a natural commutative square of inclusions:
\[
 \begin{matrix} C(F)&\longrightarrow&C(F\cup\{x\})\\
 \downarrow&&\downarrow\\
 C(G)&\longrightarrow&C(G\cup\{x\}) .\end{matrix}
 \tag{15}
\]
Here \(C(F)\) denotes the whole chain-complex representation of the nerves over the grid, not just one chain group. At each vertex every simplex of \(F\) belongs to the corresponding complex of \(G\); these inclusions commute with all forward and backward arrows because the arrows are induced by inclusions of the underlying simplicial complexes, and where an event belongs only to the larger configuration the smaller arrow is identity. The same is true of the plus column. Every horizontal map is a degreewise injection, and (15) induces the morphism of their relative exact sequences (12). This realizes the directed comparison of Section 5 in the actual dynamic process. One can use a common refinement of any three or more grids, and the comparisons are compatible by the preceding inflation argument.

## 5. Deterministic add-one stabilization

For an arbitrary finite \(F\subset P\), the quotient \(\mathcal{Q}_F=C(F\cup\{x\})/C(F)\) in (12) has a particularly simple set of simplex bases. In degree \(q\), at any vertex of the event grid, its basis consists exactly of the \(q\)-simplices containing the new point \(x\). Since the simplex exists spatially exactly when its fixed grains have a nonempty common intersection, its temporal availability is the intersection of the active intervals of its members, hence is a single half-open interval or empty. Its basis vector along an arrow is carried to the same basis vector if the simplex is available at both adjacent vertices, and otherwise the corresponding map to or from the zero-dimensional component is zero. The relative chain-degree representation is therefore a direct sum of ordinary interval representations, one for each such simplex appearing at any time on the grid. (The differentials can be nonzero and need not respect this decomposition between degrees; (14) already allows that.)

Every such simplex can contain only old particles whose grains intersect the new grain, so their centers lie within distance \(2R\) of \(Z_x\). Thus over all chain degrees
\[
 M(\mathcal{Q}_F)\le 2^{K_x(F)} .
 \tag{16}
\]
Here the possible old vertex subsets of the new simplex (including the empty subset for the vertex \(x\)) give this bound. Oriented simplex signs, if using a field other than \(\mathbb{F}_2\), are fixed by a common ordering of particle labels; all inclusion maps use the same orientation convention. The quotient basis statement is unchanged. Since a bar containing \([s,t]\) is precisely a full interval after restriction to its event grid, (3)–(7) applied to the homology inclusion give the add-one cost as the difference in (7). Equations (13)–(14) and (16) show that its absolute value is at most \(4\,2^{K_x(F)}\). This proves the bound (2).

We now prove **eventual exact constancy**, not just boundedness of that difference. Let \(F_0=P\cap\{y:|Z_y-Z_x|\le2R\}\), a finite set by local finiteness. For all \(F\supseteq F_0\) the relative chain complex diagram \(\mathcal{Q}_F\) is the same after inflation to a common refinement. Indeed all its possible simplices involve only \(x\) and vertices of \(F_0\); their lifetimes and spatial intersections are fixed. Its quotient boundary maps (discarding faces without \(x\)) are likewise fixed, so the complete relative chain complex, not merely its chain-degree dimensions, is unchanged. Any events of exterior particles merely give inserted identities on this relative diagram. Therefore, by Section 4, for all such \(F\) we may canonically identify
\[
 L^+_F=\operatorname{Hom}_{D^b}(I[p],\mathcal{Q}_F)=L^+,\qquad
 L^-_F=\operatorname{Hom}_{D^b}(\mathcal{Q}_F[-1],I[p])=L^-,
 \tag{17}
\]
as two fixed finite-dimensional spaces, with all comparison maps the identity under these identifications. To be explicit the representatives on the grid of \(F_0\cup\{x\}\) may be used as the fixed spaces; further refinements give canonical isomorphisms and any larger common refinement gives the same identification by their compatibility.

For each finite \(F\supseteq F_0\), form the spaces \(E^+_F,E^-_F\) and their embedded images in \(L^+,L^-\) from Section 3. If \(F\subseteq G\), naturality of the short-exact-sequence triangle under (15) yields commuting maps on the embeddings, with ambient identity maps from (17). Consequently
\[
 E^+_F\subseteq E^+_G \ \text{in }L^+,\qquad
 E^-_G\subseteq E^-_F \ \text{in }L^- .
 \tag{18}
\]
These are statements about the actual image subspaces, because the maps are injective into the fixed ambient spaces. They imply eventual constancy of each subspace over the directed poset of all finite supersets of \(F_0\). For \(E^+\), choose a finite superseding set attaining the maximal possible dimension (a nonempty set of integers bounded by \(\dim L^+\)); every larger set has the same subspace by inclusion. For \(E^-\), choose a set attaining the minimum possible dimension and argue by reverse inclusion. Taking the union of these two finite sets gives \(F_1\supseteq F_0\) such that for every \(F_1\subseteq F\subseteq G\) both comparison maps on \(E^\pm\) are isomorphisms (with the indicated opposite direction in the second case).

Let \(K_F=\ker\mathcal{W}(H_p(i_F))\) and \(D_F=\operatorname{coker}\mathcal{W}(H_p(i_F))\), where \(i_F\) is the chain inclusion. The natural surjections (13) become the commuting squares
\[
 \begin{matrix}E^+_F&\twoheadrightarrow&D_F\\
       \downarrow\cong&&\downarrow\\
       E^+_G&\twoheadrightarrow&D_G\end{matrix},
 \qquad
 \begin{matrix}E^-_G&\twoheadrightarrow&K_G^*\\
       \downarrow\cong&&\downarrow\\
       E^-_F&\twoheadrightarrow&K_F^*.\end{matrix}
 \tag{19}
\]
Both right-hand vertical arrows are surjective: in a commuting square with surjective horizontal arrows and an isomorphic left arrow, each bottom target is the vertical image of some top target. Hence \(\dim D_F\ge\dim D_G\) and \(\dim K_F\le\dim K_G\) for every pair \(F_1\subseteq F\subseteq G\). Both sequences of dimensions are uniformly bounded nonnegative integers by (14), since the relative diagram is already fixed. Choose a finite \(F_2\supseteq F_1\) attaining the minimum possible \(\dim D_F\) on this tail and a finite \(F_3\supseteq F_1\) attaining the maximum possible \(\dim K_F\). Beyond their union both dimensions are constant by monotonicity. Formula (7) then gives the same add-one cost for all finite supersets of \(F_*:=F_2\cup F_3\) within \(P\), proving Theorem 2.

The witness selection may use the infinite exterior configuration through the extremal dimensions, but existence uses only finite-dimensional subspace monotonicity. In particular no assumption that a spatial connected component is finite entered the proof. Both directions of coker/dual-kernel comparison are necessary: the dimension of the image itself is not an exact functor, and mere boundedness of add-one kernel/cokernel dimensions would not by itself imply stabilization.

## 6. Poisson resampling and the Gaussian theorem

We apply the independent spatial-lattice CLT used in the source [LDH, Section 5.2], directly in its general form from Penrose [P05, Theorem 2.1]. For precision it is formulated for independent identically distributed random variables indexed by \(\mathbb{Z}^d\), with arbitrary mark space. It yields a Gaussian vector and covariance asymptotic for random set functions on a fixed Riemann measurable base window \(B_0\), provided their single-site resampling increments satisfy its two convergence conditions (2.4),(2.5) and a uniformly bounded moment of order greater than two (2.6). The limiting covariance is the expectation of the product of conditional resampling increments as in its Eq. (2.8). The source already applies this result to its marked particle configurations, but establishes stabilization through finite subcritical space–time neighborhoods. We verify the same hypotheses with Theorem 2 instead.

Let \(Q_0=[0,1)^d\) and \(\mathcal{P}^{(Q_0)}\) be obtained from \(\mathcal{P}\) by replacing all points centered in \(Q_0\) with an independent copy of that Poisson restriction, including their marks. The configuration in each unit lattice cube \(z+Q_0\), translated back to \(Q_0\), is an iid random variable \(X_z\). For the finitely many chosen degrees and intervals, write \(H_j(F)=\beta_{p_j}^{\mathrm{zz}}(F;s_j,t_j)\) and for a bounded observation region \(B\)
\[
 \Delta H_j(B)=H_j(\mathcal{P}|_B)-H_j(\mathcal{P}^{(Q_0)}|_B),
\]
where the bars denote center restriction. The functionals \(H_j\) are measurable: on every finite configuration the grid is determined by the finitely many measurable marked events, the finite intersection tests for compact translated convex grains are measurable (as in [LDH, Section 5.2]), and simplicial boundary ranks and finite zigzag matrix ranks determine the barcode count. They are translation-invariant in the spatial locations, not depending on absolute center coordinates.

For the moment condition, replace the points in \(Q_0\cap B\) one at a time. The difference is a telescoping sum of deletion and addition effects. For deletion use the negative of the add-one effect relative to the configuration with that point deleted; for insertion use Theorem 2 directly. All affected centers lie in \(Q_0\), so every possible neighbor in their corresponding bound (2) lies within the fixed region \(Q_0^{+2R}=\{y:\operatorname{dist}(y,Q_0)\le2R\}\). Let \(K\) be the number of original particles and resampling-copy particles in this region, including all the old and new particles in \(Q_0\). It is bounded by the sum of two independent Poisson counts in a finite-volume region, and has every positive exponential moment. The total number of deletions and insertions is at most \(K\), and at every step the number of neighbors is at most \(K\). Consequently uniformly over every bounded observation region \(B\),
\[
 |\Delta H_j(B)|\le4K\,2^K.
 \tag{20}
\]
This gives the required moment bound, including fourth moments and all finite polynomial moments, and remains true for any fixed finite linear combination. It makes no demand on the size or diameter of any component.

To verify the first stabilization condition, almost surely there are finitely many old and new particles in \(Q_0\) and the two sets of event times are all distinct from one another and all exterior times. Fix for this realization an arbitrary ordering of their deletion/insertion operations. For each of the finitely many operations, consider its background configuration on the entire space with the appropriate previous operations already performed, excluding the particle to be inserted or deleted. That background is locally finite and has the required event distinctness. By Theorem 2 there exists a finite witness in that background such that the effect of this operation is constant for every finite superset of the witness inside the same background. Take the union of the centers of these finitely many witnesses and all old and new particles in \(Q_0\), for every chosen \(j\). If a sequence \(B_\ell\) of observation regions eventually contains every fixed spatial point, equivalently \(\liminf_\ell B_\ell=\mathbb{R}^d\), then it eventually contains this finite union of centers (for each realization). Each operation performed in the restrictions to \(B_\ell\) now has its limiting value, hence \(\Delta H_j(B_\ell)\) is eventually constant, almost surely, with common limit independent of the exhausting sequence. This limit can be taken measurably by first using a fixed deterministic cube exhaustion. Bound (20) applies to it too. For Penrose's second condition, with \(B_0=[-1,1]^d\), if \(\liminf_\ell(y_\ell+u_\ell(B_0\setminus A))=\mathbb{R}^d\), the finitely many old/new centers in \(Q_0\) are eventually outside \(y_\ell+u_\ell A\) (the sets on each scale are disjoint), so the resampled and original restricted configurations agree and their increment is exactly zero. Thus both conditions (2.4),(2.5) hold for all Riemann measurable \(A\subseteq B_0\) and deterministic sequences of scales/translations, indeed with the required stronger almost sure convergence.

Apply [P05, Theorem 2.1] to the random set functions \(H_j(\mathcal{P}|_{uA})\), using the iid cube variables. Their dependence is confined to the cells intersecting \(uB_0\), as in [LDH, Section 5.2]. Translation invariance makes their lattice increments precisely the \(\Delta H_j(y+uA)\) verified above. The moment hypothesis is (20) and the stabilization hypotheses follow from the two preceding paragraphs. For all \(A_j=B_0\), the limit covariance per volume is
\[
 \Sigma_{ij}=
 E\big[E(\Delta H_{i,\infty}\mid\mathcal{F}_0)
       E(\Delta H_{j,\infty}\mid\mathcal{F}_0)\big],
 \tag{21}
\]
where \(\mathcal{F}_0\) is generated by the original iid cube configurations at lexicographic lattice sites at most zero, exactly as in [P05, Eq. (2.8)], and \(\Delta H_{j,\infty}\) is the common resampling limit. The independent replacement cube remains external to this sigma-field. This is a positive semidefinite finite matrix by (20). Equations (2.9)–(2.10) of that theorem give the covariance convergence and vector Gaussian convergence, with \(u^{-d/2}\) scaling and \(|B_0|\) in the covariance. Rewriting with \(|W_n|^{-1/2}=(|B_0|n^d)^{-1/2}\) and the half-open window convention gives (1) and (21). This completes Theorem 1.

The all-intensity conclusion is for fixed intervals and finite collections of them, including \(s=t\). The proof supplies no exponential spatial tail of the witness \(F_*\) and no uniform modulus in time; neither functional tightness nor a nondegeneracy claim beyond the covariance formula follows automatically. The source's functional theorems in the subcritical regime remain separate antecedents.

## 7. Direct antecedents and priority scope

[LDH] Nikolaj N. Lundbye, Rasmus S. Davidsen, Christian Hirsch, *Functional CLT for zigzag persistent Betti numbers in dynamic Boolean models*, arXiv:2612.48979v1, 30 December 2026, https://arxiv.org/abs/2612.48979v1. Primary source §2 Eqs. (2.1)–(2.3), §3 marked model and Theorems 3.1–3.2, Proposition 5.1 and §5.2 lattice-resampling reduction, and §7.2 question (ii) motivate the exact scope. We credit their marked Poisson and zigzag definition, source functional subcritical result, and existing CLT mechanism. The new proof substitutes a derived-algebraic weak-stabilization argument for the finite-cluster localization and covers fixed genuine intervals without the percolation restriction.

[T] Shunsuke Tada, *Central Limit Theorems for Persistent Betti Numbers*, arXiv:2609.06510, https://arxiv.org/abs/2609.06510. Actual §§4–5 (Propositions 4.5, 4.8 and Theorem 5.3) develop an algebraic admissibility and kernel/cokernel method for ordinary \(\mathbb{R}\)-indexed chain-complex filtrations leading to weak stabilization and CLTs. It is a close direct methodological antecedent. Our new argument addresses arbitrary zigzag orientations, full interval multiplicity via (3), the derived Hom comparison and contravariant quotient in (13), and simultaneous changing-grid inflation. We make no claim of first general algebraic stabilization or first ordinary persistent CLT.

[KM] Woojin Kim and Facundo Mémoli, *Generalized Persistence Diagrams for Persistence Modules over Posets*, J. Applied and Computational Topology 5 (2021), 533–581, https://arxiv.org/abs/1810.11517. The generalized rank as image of limit-to-colimit, including its full-interval interpretation, is credited and used in (3); the functorial kernel/cokernel stabilization passage is the new application.

[HIY] Yasuaki Hiraoka, Yuichi Ike, Michio Yoshiwaki, *Algebraic stability theorem for derived categories of zigzag persistence modules*, https://arxiv.org/abs/2006.06924. The derived category of arbitrary-orientation type-\(A\) persistence modules, including the classical hereditary setting, is a related algebraic antecedent. Its algebraic stability concerns metrics/interleavings, not spatial add-one stabilization or a Poisson CLT. The needed elementary resolution, interval bound and exact refinement comparison are given in this note.

[CdS] Gunnar Carlsson, Vin de Silva, *Zigzag Persistence*, Foundations of Computational Mathematics 10 (2010), 367–405, interval decomposition Theorem 2.5. Classical zigzag barcode existence and rank interpretation.

[P05] Mathew D. Penrose, *Multivariate spatial central limit theorems with applications to percolation and spatial graphs*, Ann. Probab. 33 (2005), 1945–1991, DOI10.1214/009117905000000206, https://arxiv.org/abs/math/0410021. Actual Theorem 2.1 and conditions (2.4)–(2.6), covariance Eq. (2.8), are the classical lattice CLT used above.

Earlier static persistent and ordinary Betti CLTs at arbitrary finite parameters and intensities include Hiraoka–Shirai–Trinh, *Limit theorems for persistence diagrams*, arXiv:1612.08371; Krebs–Polonik, *On the asymptotic normality of persistent Betti numbers*, arXiv:1903.03280, and Dominik Pabst, *Betti numbers in the random connection model for higher-dimensional simplicial complexes and the Boolean model*, SPA 201 (2026), 105071, https://arxiv.org/abs/2506.13429. These results are credited; no generic novelty claim is made for static or ordinary Betti Gaussian limits beyond percolation. The precise target here is the genuinely non-monotone dynamic zigzag and its arbitrary finite collection of forward persistence intervals (along with the same proof's monotone special case), under no connectivity assumption.

Current and historical targeted searches found the explicit source, the very close Tada ordinary-filtration admissibility framework and earlier generalized-rank/derived-zigzag and static-CLT works, not an exact all-intensity dynamic-zigzag Gaussian convergence theorem proved by this add-one stabilization. The novelty scope is therefore the stated algebraic stabilization theorem and its dynamic-zigzag finite-dimensional consequence, rather than the standard rank definition or the probabilistic CLT theorem.

