# From many probe settings to complex matrix cones

**A strengthening for systems without classical sectors.** Use the two-copy model and notation of four.md, Sections 1–3. Call $K$ indecomposable if it is not the direct sum of two nonzero cones on complementary linear subspaces. No initial regularity of the boundary is required.

**Theorem.** If $K$ is indecomposable and the family of reversible probe responses separates states as in (1) of four.md, then $(K,u)$ is a complex positive matrix cone with trace budget. The separating family can be replaced by a single separating generator. This removes the single-generator hypothesis of Theorem B for indecomposable systems. The result does not assume transitivity on pure states, a binary information capacity, or reversible exchange of the two sites.

The proof uses the classification of compact simple Lie algebras and their invariant cubic tensors. All local controls and the preparation, positivity and composition assumptions of four.md still apply.

## 1. Mixed summands form a matching

We show that the adjoint identity (3) of four.md still follows. Recall the invariant splitting
$$
\mathfrak g=\mathfrak h_L\oplus\mathfrak h_R\oplus\mathfrak m,
\qquad
M:\mathfrak m\to U^*\otimes\mathfrak h_R,\qquad
N:\mathfrak m\to\mathfrak h_L\otimes U^*
$$
under the two independent copies of $H$. Both maps are injective. In fact if $N_X=0$ the pure marginal argument of Section 3 there makes every pure local state an eigenvector of $(I\otimes b)X(\,\cdot\,\otimes y)$, for each fixed $b,y$. As the pure states span, the map is diagonalizable over the reals. More than one eigenvalue decomposes $K$ as the direct sum of its intersections with the distinct eigenspaces, since every positive state is a finite conic combination of pure states. Thus the map is scalar. Its eigenvalue vanishes by evaluation with $u$ at $e$ and $M_X(e)=0$. The argument for the other map is identical.

By Section 3 of four.md, $\mathfrak h$ is compact semisimple and $U$ contains copies of each simple adjoint module, and possibly trivial modules. Under the first group $\mathfrak m$ has only nontrivial adjoint types by injection into $N$'s target. Thus the projection of $M$ onto the dual of any trivial summand of $U$ vanishes. Separation excludes such a summand altogether. Consequently
$$
\mathfrak m=\bigoplus_{i,j}\mathfrak m_{ij},
\qquad
\mathfrak m_{ij}\simeq\mathfrak a_i\otimes\mathfrak b_j\otimes E_{ij},
$$
where $\mathfrak a_i,\mathfrak b_j$ are simple ideals on the left and right respectively, carrying their adjoint representations. Each $E_{ij}$ is a real multiplicity space with trivial action. These tensor types are absolutely irreducible before multiplication by $E_{ij}$, since every compact simple adjoint has simple complexification.

Two nonzero summands $\mathfrak m_{ij},\mathfrak m_{ik}$ with $j\ne k$ commute. Their bracket would have to transform nontrivially under both right ideals, a type absent from $\mathfrak g$. Also $[\mathfrak m_{ij},\mathfrak m_{ij}]$ lies in $\mathfrak a_i\oplus\mathfrak b_j\oplus\mathfrak m_{ij}$, and its projection to $\mathfrak a_i$ is nonzero. Indeed $G$ is compact since it preserves a compact spanning normalized set and so do its inverses, and an invariant positive inner product pairs the bracket with $\mathfrak a_i$ by the nonzero action of that ideal on $\mathfrak m_{ij}$. Distinct types here are orthogonal. By Jacobi the bracket must commute with $\mathfrak m_{ik}$, which is impossible since only the projected $\mathfrak a_i$ acts there, faithfully. The same proof excludes two left neighbors of one right ideal.

Each left ideal occurs by separation and faithfulness. There are equally many right ideals, so this is a perfect matching. The algebra splits into commuting ideals of the form
$$
\mathfrak l=\mathfrak a\oplus\mathfrak b\oplus
(\mathfrak a\otimes\mathfrak b\otimes E),\qquad m=\dim E\ge1. \tag{1}
$$
Each is simple. In an orthogonal splitting into ideals, the multiplicity-one type $\mathfrak a$ must be wholly in one of them by equivariance of the projections. Bracketing it with the mixed summand generates that entire summand. Bracketing the latter with itself then supplies $\mathfrak b$ by the same invariant pairing argument and simplicity of $\mathfrak b$.

## 2. A restriction on the two factors

On a compact simple algebra $\mathfrak a$ every equivariant bilinear map from $\mathfrak a^2$ to $\mathfrak a$ is a sum of a multiple of the bracket and a map from a symmetric invariant cubic. Indeed the skew-input assertion follows from the exterior-square Casimir calculation in Section 5 of four.md and absolute irreducibility. For a symmetric-input map pair its output with a third variable to give $T(x,y,z)$. The difference $T(x,y,z)-T(x,z,y)$ corresponds to a skew-input map and hence is fully alternating. Its cyclic sum vanishes by symmetry of the first two arguments of $T$. This makes the difference zero.

Choose invariant inner products on $\mathfrak a,\mathfrak b$ and the inner product on $E$ making their tensor product the restriction of an invariant metric on $\mathfrak l$. This is possible by absolute irreducibility. Write mixed vectors as $(x,p,s)$ for $x\otimes p\otimes s$. The projection of the bracket of $(x,p,s),(y,q,t)$ to $\mathfrak b$ is
$$
c\,\langle x,y\rangle\langle s,t\rangle [p,q]
$$
with $c\ne0$ by invariance, pairing against arbitrary elements of $\mathfrak b$. The corresponding left projection has the factors interchanged. The mixed projection is a sum of products of equivariant bilinear maps on the two simple factors with bilinear maps on $E$, by equivariance under the independent groups.

Suppose $\mathfrak a$ lacks an invariant cubic. Every mixed projection then contains $[x,y]$. Fix unit $x,s$ and choose $p,q$ with $[p,q]\ne0$. The bracket of $(x,p,s),(x,q,s)$ is purely in $\mathfrak b$ and nonzero. If the rank of $\mathfrak a$ were at least two, choose $x$ in a Cartan subalgebra with an orthogonal unit $y$ in the same Cartan. Both original vectors commute with $(y,r,s)$ for any $r$. Choosing $[[p,q],r]\ne0$ contradicts Jacobi. Likewise if $m\ge2$ take $t\perp s$ nonzero and use $(x,r,t)$ for the same contradiction. Thus a factor with no cubic has rank one and $m=1$. The same conclusion holds for $\mathfrak b$. In all cases both algebras have type A by the cubic table [1]. To complete the proof it suffices to treat two factors with nonzero cubics.

## 3. Multiplicity from the joint Cartan centralizer

Let $x_0,y_0\ge2$ be the ranks of $\mathfrak a,\mathfrak b$ in this remaining case and let $P,Q$ be their Cartan subalgebras. Their joint centralizer in $\mathfrak l$ is
$$
P\oplus Q\oplus(P\otimes Q\otimes E).
$$
The first two terms are central there. Identify $P,Q$ with real zero-sum diagonal coordinates as in Section 6 of four.md. Write $x*y$ for their coordinatewise product minus the mean of the product times the all-ones vector. The only equivariant bilinear maps on the simple factors surviving restriction to Cartans are multiples of this symmetric product, since the bracket vanishes there. Therefore the centralizer bracket of mixed tensors must be
$$
[(x,p,s),(y,q,t)]=(x*y,p*q,D(s,t))
$$
for an alternating bilinear $D:E\times E\to E$. The local projections vanish by commutativity of the Cartans.

In Jacobi use the triple $(x,p,s),(y,p,t),(z,p,s)$. It gives the zero tensor
$$
\big((x*y)*z-(z*y)*x\big)\otimes((p*p)*p)\otimes D(D(s,t),s).
$$
Choose $y=x\ne0$ and nonzero $z$ orthogonal to $x$. The first factor equals minus the mean square of $x$ times $z$. Choose $p$ with $p*p\ne0$, possible in rank at least two. Pairing $(p*p)*p$ with $p$ yields $\|p*p\|^2>0$ for the coordinate inner product. Thus $D(D(s,t),s)=0$ for all $s,t$. In particular the double bracket $[[A,B],A]$ vanishes for any two simple tensors in this centralizer. Pair with $B$ in the compact invariant inner product to conclude $[A,B]=0$. By bilinearity the entire centralizer is abelian, hence a maximal torus algebra. Its dimension is
$$
r=x_0+y_0+m x_0 y_0.
$$

A compact simple Lie algebra of rank $r$ has dimension at least $r(r+2)$ by the classification [2]. The classical dimensions are $r(r+2),r(2r+1),r(2r+1),r(2r-1)$ in types A through D, with the usual low-rank identifications. The exceptional dimensions are $14,52,78,133,248$ at ranks $2,4,6,7,8$. Substituting the type A dimensions on the right of (1) gives
$$
r(r+2)-\dim\mathfrak l=(m-1)x_0y_0(m x_0y_0-2).
$$
This is positive for $m>1$, impossible. Thus every edge of the matching has multiplicity one.

## 4. Conclusion and scope

For each simple left ideal the projection $M$ of its unique mixed copy has the form of one fixed embedding of that adjoint into $U^*$ tensored with the identity on the matched right adjoint. This follows from equivariance on the right and Schur's lemma. The response functionals from that edge consequently span at most one copy of the left ideal. Since separation requires spanning $U^*$, and faithfulness requires every simple ideal, $U$ contains exactly one copy of each. We obtain the adjoint identity (3) of four.md.

Sections 5 and 6 of four.md now apply verbatim, using (1) of that note for the cone lifts. Together with the ball argument they give the complex matrix cone and $\mathfrak h=\mathfrak{su}(n)$. Hence there is just one edge and $M$ on $\mathfrak m$ maps onto $U^*\otimes\mathfrak h_R$ by dimension and injectivity. Selecting the tensor of an isomorphism gives a single separating generator.

Decomposable systems need extra care. Classical sector labels may control rotations without any response in the opposite direction. The matching argument starts with injectivity on both sides, which is where indecomposability enters. This strengthening is a candidate proof subject to independent review. It concerns the state cone and available infinitesimal responses. It neither defines the arrow of time nor equates all physical events with device states.

[1] A. J. Macfarlane and H. Pfeiffer, [On characteristic equations, trace identities and Casimir operators of simple Lie algebras](https://arxiv.org/pdf/math-ph/9907024), Table 1.

[2] [Simple Lie algebras, dimension and rank table](https://webhome.weizmann.ac.il/home/fnkirson/Alg13/Lie_table.pdf), Weizmann Institute. The other ingredients and relevant quantum-reconstruction precedents are given in four.md.

## 4. A physical alternative to assuming separation

Here is a sufficient operational condition for the preceding theorem. It is related to Giannelli and Chiribella [6 in four.md], who use a state-generator correspondence in a theory with a universal stationary collision model. Keep the two-copy hypotheses of four.md. For a chosen family of generators $X$, assume each has **zero first-order response between identical preparations**, $M_X(x)x=0$. Also assume the probe rotations generated by all $\exp(t M_X(x))$ have a **unique common invariant normalized state**. This requires an ensemble of settings and a common fixed state. It says nothing about relaxation times.

Polarization of the first identity gives $M_X(x)v=-M_X(v)x$ on the whole vector space, since the original homogeneous quadratic identity holds on the positive cone with nonempty interior. If $v\in\ker u$ is invisible to every probe, then $M_X(v)=0$ for all chosen $X$ and $v$ is fixed by every response rotation. Averaging an interior state over the compact closure of these rotations gives an invariant interior state $e$. A nonzero $v$ would make $e\pm\delta v$ distinct normalized invariant states for small $\delta>0$. Thus the family separates.

A decomposition of the cone into nonzero direct summands is also impossible. The normalized extreme points lie in the disjoint compact bases of the summands. A continuous path of rotations starting at the identity cannot move a pure point from one summand to another. Each summand is generated by these pure points and is invariant, so averaging separately in two summands would give distinct invariant states. Thus the cone is indecomposable and the theorem gives a complex positive matrix cone.

**Two contributions suffice to fix dimension.** If, in addition, even one interior change is a sum of two extreme changes, the matrix size is at most two, since extreme positive matrices have rank one and interior matrices have full rank. Size one is excluded by the dimension premise. Thus the cone has dimension four. Alternatively the exchange theorem in relativity.md forces strict convexity of a normalized section, again excluding matrix size above two. These deductions require neither an amplitude postulate nor a comparison against a target scheduling cost. They rely on representing changes by the very cone being probed. They do not identify the geometry of space from the existence of an unrelated quantum device.
