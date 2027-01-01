# All face and flag counts of discrete sign zonotopes, with contrasting rare cone facets

Blake Stone — January 1, 2027

## Abstract

The exact Donoho–Tanner formulas for projected hypercubes and orthants use a general-position assumption. We give a uniform relative version of the entire face and flag spectrum for the uncensored Rademacher zonotope. Conditional on exactly \(m\) different unoriented column lines, its expected number of any prescribed dimension chain of faces is within a factor \(1-O_A(d^{-A})\) of the corresponding general-position zonotope with \(m\) generators, simultaneously for every \(m\le 2^{d-1}\), every chain ending below ambient dimension \(d\), and every fixed \(A>0\). Thus the only leading correction at arbitrary sampling intensity is projective occupancy. We use Xie's recent span-isolation theorem as a black-box input, not an independently established theorem. The flag result requires an additional deterministic comparison for arbitrary zonotopes. The analogous cone assertion is not valid at high sampling intensity: we derive its exact conditional flat formula and prove a different rare-event asymptotic for codimension-one cone faces, \(2d(d-1)(3/4)^N(1+o(1))\) when \(N/d^2\to\infty\). This last asymptotic is elementary and does not require Xie's theorem.

## 1. Model, exact scope, and results

Let \(X_1,\dots,X_N\) be independent uniform vertices of \(\{-1,1\}^d\), and set
\[
 Z_{d,N}=\sum_{i=1}^N[-X_i,X_i],\qquad K_{d,N}=\operatorname{pos}(X_1,\dots,X_N).
\]
Here \(d\ge 2\), and \(\operatorname{pos}\) is the set of all nonnegative linear combinations; the sum for \(N=0\) is \(\{0\}\). For a polytope or polyhedral cone \(P\), \(f_k(P)\) counts its nonempty faces of dimension \(k\), including \(P\) itself if \(\dim P=k\). In a cone that is not pointed, \(\{0\}\) need not be a face. Every face is exposed, and dimension is measured in its actual span. For a strictly increasing nonempty chain of integers \(\mathbf j=(j_1,\ldots,j_\ell)\), with \(0\le j_1<\cdots<j_\ell=k<d\), let
\[
 f_{\mathbf j}(P)
 =\#\{F_1\subsetneq\cdots\subsetneq F_\ell:\dim F_i=j_i,\ F_i\text{ faces of }P\}.
\]
Our flag result is for zonotopes, not arbitrary cones.

Write \(M=2^{d-1}\) for the number of projective sign classes, one for each pair \(\{x,-x\}\), and \(D_N\) for the number of different such classes occupied by the sample. Conditional on \(D_N=m\), their set is uniform among the \(m\)-subsets of the \(M\) classes. Their positive multiplicities are independent of this set after a uniform exchangeable indexing. Multiplicity and orientation do not change the normal fan or face lattice of \(Z_{d,N}\): replacing a collection of parallel segments by a single segment with their summed positive length preserves every exposed-face zero set and every strict sign set of a normal functional.

Define the central general-position region count
\[
 C_r(s)=2\sum_{a=0}^{r-1}\binom{s-1}{a}\quad(r\ge1,\ s\ge1),
 \qquad C_r(0)=1,
 \tag{1}
\]
with binomial coefficients outside their range equal to zero. A central arrangement of \(s\) nonzero hyperplanes in \(\mathbb R^r\) has at most this many chambers, with equality when its normals are in linear general position. The maximum remains valid when the arrangement has lineality or coincident hyperplanes. The quantity is nondecreasing in \(s\).

For \(m\ge k\) let
\[
 Q_{d,\mathbf j}(m)=
 \binom{m}{k}C_{d-k}(m-k)\,
 2^{k-j_1}\prod_{a=1}^{\ell-1}\binom{j_{a+1}}{j_a}.
 \tag{2}
\]
An empty product is one; for \(m<k\) set \(Q_{d,\mathbf j}(m)=0\). These are exactly the corresponding flag counts of a general-position \(m\)-generator zonotope in dimension \(d\), where its actual dimension is \(\min(d,m)\). In particular the case \(\mathbf j=(k)\) gives \(\binom mk C_{d-k}(m-k)\). The \(m=k\) case is a \(k\)-cube and includes flags ending in the whole polytope.

**Theorem 1 (uniform relative flag spectrum).** For every fixed \(A>0\) there is a constant \(c_A<\infty\), independent of \(d,N,m,\mathbf j\), such that for all sufficiently large \(d\), every allowed \(m\) (with \(\Pr(D_N=m)>0\)), and every flag type \(\mathbf j\) above,
\[
 (1-c_A d^{-A}) Q_{d,\mathbf j}(m)
 \le E[f_{\mathbf j}(Z_{d,N})\mid D_N=m]
 \le Q_{d,\mathbf j}(m).
 \tag{3}
\]
In particular
\[
 E f_{\mathbf j}(Z_{d,N})
   =(1-O_A(d^{-A}))\,E Q_{d,\mathbf j}(D_N)
 \tag{4}
\]
uniformly over all \(N\ge0\) and all the indicated flags; when the right side is zero the count is identically zero. The same deterministic upper and relative lower hold for a uniform sample without replacement of projective sign classes. The \(A\)-dependent error in (3) is nonnegative as a deficit.

The exact occupancy law is
\[
 \Pr(D_N=m)=\frac{(M)_m\,{N\brace m}}{M^N},
 \tag{5}
\]
where \((M)_m\) is the falling factorial and \({N\brace m}\) counts partitions of \([N]\) into \(m\) nonempty sets; use the usual convention at \(N=0\). Thus (4) is explicit, including exponential or superexponential \(N\). For ordinary face counts, on the collision-free scale where \(dN/M=o(1)\), one can compare the occupancy benchmark directly to the ordinary general-position benchmark with \(N\) columns, as discussed in Section 5 below.

**Theorem 2 (exact cone formula and nonuniversal rare facets).** Condition on an indexed set \(U\) of occupied projective sign classes and their multiplicities \(r_u\ge1\), \(\sum r_u=N\). Let a flat \(F\) of \(U\) mean a subset equal to all classes of \(U\) whose vectors lie in the linear span of \(F\); its rank is the dimension of that span. Let \(R_U(F)\) denote the number of chambers in the central arrangement in \((\operatorname{span}F)^\perp\) with normals the projections of the other classes of \(U\). The arrangement with no normals has one chamber. For every \(0\le k<d\),
\[
 E[f_k(K_{d,N})\mid U,(r_u)]
   =\sum_{\substack{F\text{ flat of }U\\ \operatorname{rank}F=k}}
      R_U(F)\,2^{-\sum_{u\notin F}r_u}.
 \tag{6}
\]
Define the hypothetical generic benchmark using only independent size-\(k\) flats,
\[
 Q^{\rm cone}_{d,k}(U,r)
  =C_{d-k}(m-k)\sum_{\substack{I\subset U\\ |I|=k}}
                      2^{-\sum_{u\notin I}r_u},\quad m=|U|\ge k,
 \tag{7}
\]
and zero for \(m<k\). Conditional on \(m\) and an exchangeably indexed positive multiplicity vector, the expected actual count is at least \(1-O_A(d^{-A})\) times the benchmark (7); no matching general upper is asserted. In fact it is false for arbitrary \(N\). If \(d\ge4\) and \(N\to\infty\) with \(N/d^2\to\infty\) (allowing fixed \(d\)), then
\[
 \boxed{\displaystyle E f_{d-1}(K_{d,N})
     =2d(d-1)(3/4)^N(1+o(1)).}
 \tag{8}
\]
In this regime the generic occupancy benchmark has exponentially smaller expectation; specifically
\[
 E Q^{\rm cone}_{d,d-1}(U,r)
 \le 2\binom M{d-1}
         \left(\frac{1+(d-1)/M}{2}\right)^N.
 \tag{9}
\]
For example, fixed \(d\ge4\) gives a strict exponential-rate discrepancy. Along \(d\to\infty\) and \(N/d^2\to\infty\), the ratio of the right side of (9) to (8) tends to zero. The distinction arises because a rank-\((d-1)\) flat can contain exponentially many projective sign classes, and all their orientation signs are unrestricted when exposing the corresponding face.


For an explicit benchmark using only \(O(d^2)\) scalar terms instead of summing over the exponentially many possible occupancy counts, the binomial parity identity gives
\[
 C_r(s)=2\sum_{\substack{0\le a\le r-1\\a\equiv r-1\pmod2}}\binom sa
 \quad(s\ge1).
\]
It follows by Pascal's identity applied to (1). At \(s=0\) its right side is either zero or two; the convention \(C_r(0)=1\) requires the correction \((-1)^r\). Consequently
\[
 E\!\left[\binom{D_N}{k}C_{d-k}(D_N-k)\,1_{\{D_N\ge k\}}\right]
 =2\sum_{\substack{0\le a\le d-k-1\\a\equiv d-k-1\pmod2}}
       \binom{k+a}{k}\, E\binom{D_N}{k+a}
     +(-1)^{d-k}\Pr(D_N=k).
 \tag{5a}
\]
Here for \(D_N<k\) we interpret the entire left summand as zero, not as a chamber count with a negative number of normals. The identity uses \(\binom mk\binom{m-k}{a}=\binom{k+a}{k}\binom m{k+a}\). For \(0\le s\le M\), elementary inclusion-exclusion on occupancy gives
\[
 E\binom{D_N}{s}=\binom Ms\sum_{h=0}^s(-1)^h\binom sh(1-h/M)^N,
 \qquad
 \Pr(D_N=k)=\binom Mk\sum_{h=0}^k(-1)^h\binom kh((k-h)/M)^N.
 \tag{5b}
\]
In the first formula count \(s\)-subsets of classes whose every member is hit; in the second, a fixed \(k\)-set must contain every draw and every one of its classes must be hit. Use \(0^0=1\) for the empty sample. These identities hold exactly including \(m=k\), \(N=0\), and \(k=0\). Multiplying (5a) by the cube flag factor in (2) gives the whole benchmark. The stated term count concerns the number of arithmetic terms, not a uniform bit-complexity bound for exact rational powers with huge \(N\).

The general-position continuous formulas are prior: Donoho–Tanner [DT08] study faces of randomly projected hypercubes and orthants. Their arXiv version 0807.3590, actual Theorem 1.10 and 1.11 on PDF page 7, gives the exact generic-nullspace formulas under orthant symmetry; Definition 1.4 and Remark 1.3 explain the general-position and censored Bernoulli distinction. The deterministic generic arrangement count is classical Winder/Zaslavsky/Whitney theory. This paper concerns the **uncensored discrete** model, including multiplicity, all flags and arbitrary sampling sizes. We do not claim to have established generic position of the full sign sample, or a continuous-model result as new. The preceding Wendel relative-occupancy manuscript from this research program proves the \(k=0\) zonotope/chamber version; we explicitly build on its same span-isolation mechanism.

## 2. Input: uniform isolation of a random subset of projective signs

We use one deep, recent input as stated in the cited preprint.

[Xie26] Xinyuan Xie, *Boolean threshold functions, neuron capacity, and memory retrieval*, arXiv:2609.29756v2, actual Theorem 3 and Remark 4: let \(v_1,\dots,v_{d-1}\) be independent uniform vectors in \(\{-1,1\}^d\). With probability \(1-O_A(d^{-A})\), for any fixed \(A>0\), they are linearly independent and
\[
  \operatorname{span}(v_1,\dots,v_{d-1})\cap\{-1,1\}^d
       =\{\pm v_1,\ldots,\pm v_{d-1}\}.
 \tag{10}
\]
We rely on this reported theorem and its arbitrary fixed polynomial error statement, not an independent proof of the underlying deep random-matrix result. The rest of the zonotope and cone relative lower statements are deductions.

A set of unoriented sign classes is called globally isolated if it is independent and the only projective sign classes in its span are itself. Uniformly for any \(0\le t\le d-1\), a uniform \(t\)-subset of the \(M\) projective classes is globally isolated with probability at least \(1-c_A d^{-A}\). For \(t=0\) this is exact. For \(t>0\) first sample without conditioning \(t\) iid sign vectors, then adjoin \(d-1-t\) independently. The event (10) implies isolation of the first \(t\), because any additional class in their smaller span would be either outside the full listed classes, contradicting (10), or one of the appended classes, contradicting full independence. Hence the unconditional failure bound is uniform. Conditioning on the first \(t\) projective classes being distinct costs at most \(1/(1-\binom d2/M)\le 2\) for sufficiently large \(d\), by the union bound. The resulting set is exactly uniform without replacement. This yields
\[
 \Pr(S\text{ is not globally isolated})\le c_A d^{-A}
       \qquad (|S|\le d-1).
 \tag{11}
\]
If \(S\) consists of a fixed set of indices in an exchangeably indexed uniform sample of \(m\) distinct classes, it has the same law. We do not union bound over all sample subsets. That would be inappropriate when \(m\) is large; linearity of expectation will instead preserve a relative error.

## 3. Deterministic face and flag inequalities

Let \(U=\{u_1,\ldots,u_m\}\) be nonzero generators with distinct unoriented lines (positive rescaling allowed). A normal functional \(w\) exposes a face of \(Z_U=\sum[-u_i,u_i]\):
\[
 F(w)=\sum_{i:w\cdot u_i=0}[-u_i,u_i]
      +\sum_{i:w\cdot u_i\ne0}\operatorname{sgn}(w\cdot u_i)u_i .
 \tag{12}
\]
The zero set is a flat, and the exposed face has dimension equal to the rank of this flat. The relative interior of its normal cone consists precisely of vectors with that exact zero set and the same strict signs outside it. This follows directly from the normal-cone definition or from (12): a given face includes every independent variation of its zero generators, so every exposing functional of that face is orthogonal to them; outside them, equality of the exposed face fixes the maximizing endpoint signs. For fixed zero flat \(F\), the chambers of the arrangement in \((\operatorname{span}F)^\perp\), with the nonzero projected outside normals, are in bijection with the corresponding faces. One way to verify injectivity without assuming general position is to take a normal in each chamber. If the faces coincide, all normals exposing that face lie in a common relatively open convex cone; crossing a sign or zero-hyperplane would create a strictly larger face, by the independent segment maximization in (12). Thus different strict sign sets cannot expose the same face. All such faces are translates of the zonotope \(Z_F\).

Consequently
\[
 f_k(Z_U)=\sum_{\operatorname{rank}F=k} R_U(F),
 \tag{13}
\]
and the corresponding flag count with top dimension \(k\) is the same sum in which each chamber is weighted by the number of the lower-dimension flags inside \(Z_F\). This holds even if \(\operatorname{rank}U<d\), where the arrangement is nonessential. It includes the full-dimensional face of \(Z_U\) when \(k=\operatorname{rank}U<d\): then \(F=U\) and the outside arrangement is empty.

For a rank-\(r\) list of vectors \(V\), write \(b(V)\) for its number of independent \(r\)-subsets (bases). For a flat \(F\) of this list, contraction \(V/F\) denotes the outside vectors projected into the quotient by \(\operatorname{span}F\). Proportional projected vectors retain distinct labels in the combinatorial count, even though they define a single hyperplane. We use two facts:
\[
 R(V)\le 2^r b(V),
 \qquad
 \sum_{\operatorname{rank}F=j} b(F)b(V/F)=\binom rj b(V).
 \tag{14}
\]
The first follows from the Whitney broken-circuit chamber formula: the number of chambers is the number of no-broken-circuit (NBC) subsets of a loopless arrangement, each of which is independent. Every independent set extends to some basis; summing the \(2^r\) subsets of every basis, possibly with overcount, bounds the number of independent sets. This works equally well with parallel labeled normals; reduce duplicates or use the parallel-element Whitney formula. For a rank-zero empty list the arrangement has one chamber and one empty basis. The second identity counts a basis with \(j\) distinguished elements. Their span determines \(F\), their \(j\)-set is a basis of \(F\), and the other \(r-j\) elements project to a basis of \(V/F\). Conversely these two labeled bases combine independently to a basis of \(V\), and specify the distinguished elements. No simplicity hypothesis is used.

Let
\[
 B_{r;\mathbf a}=2^{r-a_1}\binom r{a_s}
               \prod_{i=1}^{s-1}\binom{a_{i+1}}{a_i}
 \tag{15}
\]
be the number of flags in an \(r\)-cube with prescribed strictly increasing proper dimensions \(\mathbf a=(a_1,\ldots,a_s)\), \(a_s<r\). For an empty flag define \(B=1\). This is the elementary cube-face count: choose the largest set of free coordinates, choose signs of the others, then repeat in that face. It also gives the same count if the full dimension \(r\) is appended to the flag, with the factor \(\binom rr=1\).

**Lemma 3.** For any rank-\(r\) zonotope on a loopless labeled vector list \(V\), its number of flags of dimensions \(\mathbf a\) is at most \(b(V) B_{r;\mathbf a}\).

*Proof.* Work in the actual \(r\)-dimensional span. An empty flag or the unique full-dimensional face is trivial; remove the latter from a prescribed flag if present. Otherwise write \(j=a_s<r\). By (12)–(13), the largest \(j\)-faces are counted by their rank-\(j\) flat \(F\) and a contraction chamber. Every such face is a translate of \(Z_F\). By induction in \(r\) the number of prescribed smaller flags inside it is at most \(b(F) B_{j;(a_1,\ldots,a_{s-1})}\). By (14) the number of chambers of \(V/F\) is at most \(2^{r-j} b(V/F)\). Multiply and sum over all rank-\(j\) flats, using the second identity of (14). This gives
\[
 2^{r-j}\binom rj b(V) B_{j;(a_1,\ldots,a_{s-1})}
       = b(V) B_{r;\mathbf a}.
\]
The proof includes rank zero and the zero-dimensional face case. \(\square\)

Return to ambient dimension \(d\) and a list \(U\) of \(m\) different projective classes. For top dimension \(k<d\), the contraction arrangement of a rank-\(k\) flat has at most \(m-|F|\le m-k\) nonzero projected normals in dimension \(d-k\), so
\[
 R_U(F)\le C_{d-k}(m-k).
\]
Apply Lemma 3 to the flags inside \(Z_F\), and sum. Because every independent \(k\)-subset of \(U\) spans a unique rank-\(k\) flat,
\[
 \sum_{\operatorname{rank}F=k}b(F)=\#\{\text{independent }k\text{-subsets of }U\}
                            \le\binom mk .
\]
This proves the deterministic full upper bound
\[
 f_{\mathbf j}(Z_U)\le Q_{d,\mathbf j}(m).
 \tag{16}
\]
For \(m<k\), rank considerations give zero. For \(m=k\), the right side is the cube's number of flags, and if rank is \(k\) equality holds. Nothing in the upper bound assumes general position. In particular, simply discarding exceptional nonsimple faces would not have been a legitimate upper-bound argument for flags; Lemma 3 provides the missing comparison.

If the generators are in general linear position, when \(m>k\) each \(k\)-subset is an independent flat, and its contraction has general-position normals in dimension \(d-k\). If \(m=k\) the zonotope is a parallelotope. Thus (16) is equality for general-position lists. This proves the interpretation of (2).

## 4. Relative lower bound for all flags by contraction isolation

Index a uniform sample of \(m\) distinct projective sign classes by \(1,\dots,m\) in a uniform order. Fix \(k\le m\) and \(k<d\). If \(m=k\) the full list is independent with probability at least \(1-c_A d^{-A}\) by (11), and then the zonotope is a parallelotope. This proves the claimed lower bound for this case (also \(m=k=0\) exactly).

Suppose \(m>k\). For each \(k\)-subset \(I\) of indices, order its complement by the given index order, and denote the smallest index there by \(e\). Consider every subset \(J\) of the complement other than \(e\) with
\[
 0\le |J|\le \min(d-k-1,m-k-1).
 \tag{17}
\]
Call a pair \((I,J)\) successful if the classes indexed by \(I\cup J\) are globally isolated. There are exactly
\[
 \binom mk\sum_{a=0}^{d-k-1}\binom{m-k-1}{a}
 =\tfrac12\binom mk C_{d-k}(m-k)
\]
such pairs. Their union subset has size \(k+|J|\le d-1\) and is uniformly distributed among that many distinct projective classes. By (11) every pair is successful with probability at least \(1-c_A d^{-A}\), uniformly in all indices and both \(k,m\).

On success, \(I\) is a rank-\(k\) flat containing exactly \(k\) generators. Indeed every sign class in its span belongs to the larger indexed union and independence excludes an element of \(J\) there. In the contraction by \(I\), \(J\) is independent and its span contains no other projected indexed elements: membership in this projected span would put the original class into \(\operatorname{span}(I\cup J)\). In particular \(e\) is not in that span. Use the induced order on the contraction. A broken circuit is a minimally dependent set with its smallest element removed. The closed independent set \(J\) contains no broken circuit. Also \(J\cup\{e\}\) is independent and NBC: if a broken circuit contained \(e\), its deleted minimum would be smaller than \(e\), which is impossible; otherwise it would already lie inside \(J\). This reasoning remains valid if some other projected normals are parallel; the contraction has no zero vectors since \(I\) is a flat.

The Whitney–Zaslavsky formula therefore supplies two distinct chambers in the count for \(I\) per successful \(J\), in the sense of a lower bound on the total number of chambers by the number of distinct NBC sets. We do not need a canonical bijection between individual chamber and NBC set. Distinct \(J\) give disjoint pairs of NBC sets because the presence of \(e\) distinguishes them. Distinct \(I\) give different zero flats, since they are independent flats containing exactly \(k\) generators, so no face is double-counted.

Every face from such an \(I\) is a translate of the \(k\)-parallelotope \(Z_I\). Its number of prescribed smaller flags is exactly
\[
 B=2^{k-j_1}\prod_{a=1}^{\ell-1}\binom{j_{a+1}}{j_a}.
\]
Consequently, pointwise,
\[
 f_{\mathbf j}(Z_U)\ge
       2B\,\#\{(I,J)\text{ successful}\}.
 \tag{18}
\]
Take expectations and apply (11). Comparing with (16) proves (3), and conditional occupancy averaging proves (4) and (5). No independence among the successful pairs is needed. The same proof works for any sample multiplicities since the zonotope's fan depends only on \(U\).

The classical chamber theorem used here states, for a central real hyperplane arrangement, that the chamber count is the sum of all NBC numbers of its normal matroid. It is the combination of Whitney's broken-circuit expansion of the characteristic polynomial and Zaslavsky's evaluation of the characteristic polynomial at \(-1\); see Stanley, *An Introduction to Hyperplane Arrangements*, Theorems 2.5 and 4.12. The parallel-normal convention is harmless: parallel elements simply generate broken circuits of size one for the disallowed copies. We used no unstated general-position hypothesis in this step.

## 5. Probabilistic and benchmark consequences

Conditional on \(D_N=m\), the upper \(Q=Q_{d,\mathbf j}(m)>0\) is deterministic. The nonnegative relative deficit \(1-f_{\mathbf j}/Q\) has conditional mean at most \(c_A d^{-A}\). Markov's inequality therefore gives, uniformly for any fixed \(A,B>0\),
\[
 \Pr\left(f_{\mathbf j}(Z_{d,N})<(1-d^{-B})Q
             \mid D_N=m\right)=O_{A,B}(d^{-A}).
 \tag{19}
\]
Here apply (3) with exponent \(A+B\). More strongly, simultaneous relative recovery of all flag types does not require union bounding over exponentially many chains. For each largest dimension \(k\), the number
\[
 L_k=2\,\#\{(I,J)\text{ successful with }|I|=k\}
\]
is the common lower bound on the number of parallelotope \(k\)-faces in the proof, with expected deficit relative to \(\binom mk C_{d-k}(m-k)\) at most \(c_A d^{-A}\). For \(m=k\) use the indicator of global independence instead; for \(m<k\) the count is zero. Define \(L_k=1\) for \(m=k=0\). The bound (18) for every chain ending in \(k\) is simply \(B L_k\). Thus one union bound over the at most \(d\) largest dimensions gives, with conditional probability \(1-O_{A,B}(d^{-A})\), the factor \(1-d^{-B}\) lower bound **simultaneously for every flag type** with nonzero benchmark. Use exponent \(A+B+1\) in (3)'s underlying estimate; no hidden dependence on the chain length. Averaging over \(m\) preserves this probability bound.

For comparison with the ordinary \(N\)-generator benchmark, restrict to \(N\ge1\) and \(0\le k\le \min(d-1,N)\). We show
\[
 E Q_{d,\mathbf j}(D_N)
  =Q_{d,\mathbf j}(N)(1-O(dN/M))
 \quad\hbox{whenever }dN/M=o(1).
 \tag{20}
\]
The notation \(Q(N)\) here is the formal general-position benchmark even if \(N>M\); the displayed regime eventually has \(N<M\). Conditional on \(D_N=m\), \(Q(m)\le Q(N)\) by monotonicity of the two factors in (2). If \(N\le 2d\), the probability of any projective collision is at most \(\binom N2/M\le dN/M\), which proves (20).

If \(N>2d\), write \(L=N-D_N\ge0\). The expected value of \(L\) is at most \(\binom N2/M\), since a bin of occupancy \(s\ge1\) contributes \(s-1\le\binom{s}{2}\). On \(L\le N/4\), compare the binomial and chamber factors term by term. For \(k\le d-1<N/2\),
\[
 \frac{\binom{N-L}{k}}{\binom Nk}
 =\prod_{a=0}^{k-1}\left(1-\frac L{N-a}\right)
 \ge 1-\frac{2dL}{N}.
\]
For the chamber sum \(C_{d-k}(N-k)\), use the termwise ratio
\[
 \frac{\binom{N-L-k-1}{a}}{\binom{N-k-1}{a}}
 =\prod_{b=0}^{a-1}\left(1-\frac L{N-k-1-b}\right)
 \ge1-\frac{2dL}{N}
\]
for \(0\le a\le d-k-1\); the smallest possible denominator is \(N-d+1>N/2\). The products are nonnegative on this event. The product of the two comparison ratios has deficit at most \(4dL/N\), since each factor lies in \([0,1]\). For \(L>N/4\) the deficit is at most one, also bounded by \(4dL/N\). Taking expectation gives (20). Combining (4) and (20) gives the ordinary relative general-position flag formula on this range, even when the probability of some collision does not tend to zero. Near and beyond occupancy saturation one uses (4) instead.

## 6. Exact cone flat formula and relative lower bound

Because each projective sign class has a representative \(u\), its \(r_u\) occurrences have independent uniform orientation signs, conditionally on the complete unoriented sequence. A functional exposes a cone face exactly when it vanishes on the generators of the face and is strictly positive on all other generators (change the sign convention if desired). If the zero flat is \(F\), all occurrences of its classes are included, regardless of orientation, and their span has rank \(k\). Outside \(F\), every class must have all its occurrences oriented in the one direction required by the chamber of the contracting arrangement containing the functional. Each distinct chamber corresponds to a distinct orientation assignment on the outside classes; parallel projections impose additional relations but do not collapse two different chamber sign vectors. The events for these chamber assignments are disjoint, of equal probability
\[
 2^{-\sum_{u\notin F}r_u}.
\]
This proves that the chance a particular flat of rank \(k\) gives a face is \(R_U(F)\) times this factor. A face determines its flat uniquely, and each successful flat determines one face, namely the positive hull of all sampled generators in it. This proves (6). The full cone is counted if its rank is \(k<d\), by \(F=U\), and the zero cone is handled by the empty case. No assumption of pointedness is needed; if the cone has lineality then all exposed faces automatically contain that lineality.

The successful-pair lower argument of Section 4 applies with each \(I\) weighted by \(2^{-\sum_{u\notin I}r_u}\). Conditional on any exchangeably indexed multiplicity vector and \(m\), each index subset of classes is still uniform without replacement, independently of the vector. On a successful pair, \(I\) is a rank-\(k\) flat with exactly those \(k\) classes. Therefore (6), (17) and linearity of expectation give
\[
 E[f_k(K_{d,N})\mid m,(r_i)_{i=1}^m]
 \ge(1-c_A d^{-A}) C_{d-k}(m-k)
       \sum_{|I|=k}2^{-\sum_{i\notin I}r_i}
 \tag{21}
\]
for \(m>k\), with \(m=k\) handled by global independence and \(m<k\) trivial. The benchmark is measurable with respect to the multiplicity multiset. We emphasize that a general matching upper bound by this benchmark is false. The reason is not an error in counting chambers: in (6), the entire flat, potentially containing many more than \(k\) classes, has unrestricted orientations.

## 7. A different high-intensity asymptotic for cone facets

We prove (8) directly using one-dimensional centered Littlewood–Offord concentration and simple counting. All generators are now sampled independently from the \(2^d=2M\) signed vertices, without conditioning.

Let \(H\) be any rank-\((d-1)\) flat span of the full projective cube, i.e. a hyperplane spanned by cube vectors. At most \(M^{d-1}\) such hyperplanes exist, because each has a basis of \(d-1\) projective vertices. Every \((d-1)\)-face of the sampled cone has such a span. For a nonzero normal \(a\) of \(H\), set
\[
 \pi_H=\Pr(a\cdot X=0).
\]
Symmetry gives
\[
 \Pr(a\cdot X\ge0)=\Pr(a\cdot X\le0)=\tfrac12(1+\pi_H).
 \tag{22}
\]
A face with span \(H\) occurs only if all sample points lie on one of these closed halfspaces and the points in \(H\) span \(H\); conversely these two conditions suffice, since the same normal exposes exactly their positive hull, with dimension \(d-1\). If both conditions hold for both signs, all sampled points are in \(H\) and the cone is itself a \((d-1)\)-dimensional face. It must be counted once.

If \(a\) has only one nonzero coordinate, then \(\pi_H=0\). If it has two, \(\pi_H=1/2\) exactly when their magnitudes are equal, otherwise zero. For at least three nonzero coefficients, the usual Sperner proof of Littlewood–Offord for a single point gives \(\pi_H\le 3/8\): change coefficient signs to make them all positive, discard zero coefficients, and the collection of subsets with a given subset sum is an antichain. For \(s\ge3\) nonzero coefficients its maximum size is \(\binom s{\lfloor s/2\rfloor}\); dividing by \(2^s\) gives at most \(3/8\). These elementary inequalities show that the only hyperplanes of largest zero probability \(1/2\) are
\[
 H_{i,j,\eta}=\{x:x_i=\eta x_j\},\quad
 1\le i<j\le d,\quad \eta\in\{-1,1\}.
 \tag{23}
\]
There are \(d(d-1)\) of them. Each is spanned by cube vectors: choose their coordinates other than \(j\) freely and uniquely determine coordinate \(j\); this identifies the \(2^{d-1}\) signed vertices of \(H\) with a full \((d-1)\)-cube and preserves linear spanning.

For every nonmaximal hyperplane, the probability of a face with that span is at most \(2(11/16)^N\) by (22) and the union bound over its two sides. Thus its total contribution to \(E f_{d-1}\) is at most
\[
 2M^{d-1}(11/16)^N .
 \tag{24}
\]
For a maximal hyperplane \(H\), each closed side is accepted with probability \((3/4)^N\). We estimate failure that the sample points inside \(H\) do not span it, conditional on all points in one accepted side. Any such failure implies the in-\(H\) points are contained in some rank-at-most-\((d-2)\) flat of the in-\(H\) cube. Extend a basis of their span to a basis of size \(d-2\) using vertices from the in-\(H\) cube; hence it suffices to consider at most \(M^{d-2}\) possible spans. (For \(d=2\) there is one empty span.) A proper subspace of \(H\) contains at most half of its cube vertices: under the linear identification with \(\mathbb R^{d-1}\) in (23), take a nonzero linear functional vanishing on that subspace and condition on all signs except any one with nonzero coefficient. At most one of its two values can make the functional zero.

Conditional on acceptance of one side, one sample point belongs to \(H\) with probability \((1/2)/(3/4)=2/3\), uniformly in its vertices. Thus for a fixed proper subspace of \(H\) at least \(1/3\) of the conditional sampling mass consists of points in \(H\) outside that subspace, and the probability no sample point there is at most \((2/3)^N\). The conditional law remains iid. The failure probability is at most \(M^{d-2}(2/3)^N\). The two accepted-side events overlap only if all points are in \(H\), of unconditioned probability \((1/2)^N\). Consequently each maximal hyperplane contributes a face probability in the interval
\[
 2(3/4)^N\bigl[1-M^{d-2}(2/3)^N\bigr]-(1/2)^N
 \ \le\ \Pr(H\text{ is a face span})\ \le\ 2(3/4)^N.
 \tag{25}
\]
The lower bound is meaningful for high intensity; the upper holds always. Counting all the maximal hyperplanes, adding (24), and dividing by \(2d(d-1)(3/4)^N\) shows the relative error is bounded by
\[
 M^{d-2}(2/3)^N +\tfrac12(2/3)^N
     +\frac{M^{d-1}}{d(d-1)}(11/12)^N.
 \tag{26}
\]
As \(\log M=(d-1)\log2\), this tends to zero whenever \(N/d^2\to\infty\), including fixed dimension and growing \(N\). This proves (8) with explicit error and no dependence on Xie.

Finally \(C_1(m-k)=2\) for positive complement and one for empty complement. To upper bound the averaged benchmark (7) take all \(\binom M{d-1}\) subsets \(I\) of the full projective cube regardless of occupancy, use the bound 2 on the chamber factor, and retain the multiplicity weight \(2^{-N_{\rm out}(I)}\). For each fixed \(I\), each independent draw contributes factor 1 if its class belongs to \(I\) and \(1/2\) otherwise. Thus
\[
 E\,2^{-N_{\rm out}(I)}
   =\left(\frac{1+(d-1)/M}{2}\right)^N .
\]
This proves (9). For fixed \(d\ge4\), \((d-1)/M<1/2\), so this base is strictly below \(3/4\). Uniformly for \(d\ge4\), \((d-1)/M\le3/8\), giving base at most \(11/16\). Its ratio to the right side of (8) is exponentially small in every stated joint regime. This is an explicit counterexample to any unrestricted relative extension of the generic cone occupancy benchmark, despite the full positive zonotope result. The source's continuous general-position formula remains correct; our model is precisely the excluded nongeneric Bernoulli ensemble.

## Exact finite diagnostic

The companion JavaScript program `DonohoTannerFlagOccupancyDiagnostic.js` uses BigInt integer elimination for ranks and the exact characteristic-polynomial subset formula for contraction regions. It enumerates all 276 projective sign lists in dimensions 2–4, checks 3964 complete flag inequalities, 1183 marked-basis identities, and independently checks 795 occupancy parity identities for dimensions 2–7. Local replay gave `PASS {"lists":276,"flags":3964,"bases":1183,"occupancy":795}`. The finite diagnostics are not needed for the asymptotic proofs.

## References and scope

- D. L. Donoho and J. Tanner, *Counting the faces of randomly-projected hypercubes and orthants, with applications*, arXiv:0807.3590, https://arxiv.org/pdf/0807.3590 ; Discrete & Computational Geometry 43 (2010), 522–541. Actual Definition 1.4 and Bernoulli censoring discussion on PDF p.4, Theorems 1.10–1.11 p.7 give the general-position orthant-symmetry formulas. The generic deterministic zonotope face formula follows from the classical central arrangement count.
- Xinyuan Xie, *Boolean threshold functions, neuron capacity, and memory retrieval*, arXiv:2609.29756v2 (November 20, 2026), https://arxiv.org/pdf/2609.29756v2 , Theorem 3 and Remark 4. Its reported span-isolation estimate is an explicit black-box hypothesis of the relative high-dimensional results. We do not reproduce or independently verify the deep theorem itself; we verify the deduction. Section 7 is independent of this preprint.
- R. P. Stanley, *An Introduction to Hyperplane Arrangements*, https://math.mit.edu/~rstan/arrangements/arr.html , Theorems 2.5 (Zaslavsky) and 4.12 (Whitney broken circuit). Classical Winder central arrangement bound also explicitly credited.
- Blake Stone, preceding *Wendel–Cover relative discrete sign convex-hull probabilities*, January 1, 2027, [immutable manuscript](https://github.com/blakestone-x/math/blob/73c66c51180450037956ea9e3612ad7b7e853c89/Geometry/WendelCover-TikhomirovXie-DiscreteSignConvexHulls-RelativeAllSampleSizeOccupancy-RareAbsorptionCorrection-20270101/paper.md). The earlier result uses the same isolation input and reduced NBC pairing for chamber counts and arbitrary projective occupancy; Section 4 here extends it by contraction to all face counts, and Lemma 3 extends to all flag counts, with additional simultaneous concentration. The cone high-intensity result is distinct and turns on exact zero-flat arithmetic rather than genericity.
- Classical Littlewood–Offord/Sperner antichain inequality: used only in the elementary centered concentration estimate of Section 7.

Own-repository broad searches for Donoho–Tanner zonotope, random sign zonotope face, Wendel face vector, and random cone discrete face found the Kelvin December 29 delocalized cube-*section* theorem (a deterministic lower bound from normal-space spread) and related general convex-polytope work; the actual Kelvin manuscript was inspected and has different hypotheses and conclusion. Current targeted searches for discrete Rademacher zonotope face spectra, Bernoulli cone rare faces, and Donoho–Tanner uncensored formulas yielded the original general-position theorem and continuous/random-cone threshold literature, not the full relative flag spectrum or discrete \((3/4)^N\) rare facet law. No claim is made of a first classical face-region identity, first Wendel theorem, generic position with high probability for an exponentially large sample, or a matching relative cone upper bound in all regimes.
