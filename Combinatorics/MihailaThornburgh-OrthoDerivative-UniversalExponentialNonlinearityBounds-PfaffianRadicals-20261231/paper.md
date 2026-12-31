# Universal exponential nonlinearity bounds for quadratic APN ortho-derivatives

## Abstract

For every binary quadratic APN function in dimension n≥4, we prove explicit exponential lower bounds on the nonlinearity of its ortho-derivative: 3·2^{n/2−1}−2 for even n, and 2^{(n+1)/2} for odd n. For even n we also obtain a new universal upper bound on the exclude multiplicities of every point outside its graph. The proof in even dimension represents the bent-component indicator by the Pfaffian of a linear pencil of alternating matrices; restricting to affine hyperplanes and applying the Reed–Muller minimum-weight bound gives quantitative constraints on the radical fibers of the ortho-derivative. In odd dimension the inverse ortho-derivative is itself a polynomial vector of principal Pfaffians of degree at most (n−1)/2. A spread-sum obstruction explains why it cannot have affine components once n≥5, and Walsh symmetry transfers the resulting exponential bound to the original ortho-derivative. The upper component-weight inequality in Theorem 1 is already Proposition 4.23 of Mihaila–Thornburgh and is recovered here for completeness. The qualitative positive-nonlinearity conclusion for n≥4 is already implied by the recent Carlet–Thornburgh full degree theorem; we expressly credit that result. We claim the stronger quantitative estimates, not the first qualitative answer or an optimal general nonlinearity value.

## 1. Source and precise results

Let V=F₂^n with its fixed standard nondegenerate dot product. A vectorial function F:V→V is almost perfect nonlinear (APN) if for every nonzero a, its derivative D_aF(x)=F(x+a)+F(x) is exactly two-to-one onto its image. Assume F is quadratic, meaning algebraic degree at most two (equivalently all derivatives are affine). Let

$$B(a,x)=F(a+x)+F(a)+F(x)+F(0)$$

be its symmetric alternating bilinear polarization. For a≠0, B(a,·) is linear with kernel exactly the one-dimensional span of a, since it differs from D_aF only by a constant and is two-to-one. Its image is a hyperplane, and the unique nonzero normal to that hyperplane is denoted π_F(a). Set π_F(0)=0. This is exactly the source's ortho-derivative.

For a Boolean function h:V→F₂ let wt(h)=|{x:h(x)=1}| and NL(h)=min_{u∈V,c∈F₂} wt(h+u·x+c). For a vectorial function NL(G)=min_{b≠0} NL(b·G), written NL(G) below. With these conventions our quantitative result is:

**Theorem 1.** For every quadratic APN F in even dimension n≥4, for every b≠0,

$$3\cdot 2^{n/2-1}\le\operatorname{wt}(b\cdot\pi_F)
\le 2^n-3\cdot 2^{n/2-1}+2,                               \tag{1}$$

and the distance of b·π_F from every nonconstant affine Boolean function is at least 2^{n−2}. In particular,

$$\boxed{\operatorname{NL}(\pi_F)\ge3\cdot 2^{n/2-1}-2.}   \tag{2}$$

Moreover every point (a,y) outside the graph of F has exclude multiplicity bounded above by

$$\boxed{\operatorname{mult}_{\mathcal G_F}(a,y)
\le {2^n-1\over3}-2^{n/2-1}.}                              \tag{3}$$

**Theorem 2.** For every quadratic APN F in odd dimension n≥5, π_F is a permutation and

$$\boxed{\operatorname{NL}(\pi_F)\ge 2^{(n+1)/2}.}           \tag{4}$$

Its inverse has algebraic degree at most (n−1)/2. For n=3 the same inverse-degree assertion holds, so π_F is a linear permutation and its nonlinearity is zero. For n=2 every quadratic APN ortho-derivative is constant at one nonzero vector on V\{0}, and hence also has a zero component. The nontrivial n≥4 regime is therefore exactly positive in nonlinearity, but (2),(4) are new quantitative goals rather than claims of optimal values.

The motivating source is Maria Mihaila and Darrion Thornburgh, *On lower bounds for the distances between APN functions*, Cryptography and Communications 18 (2026), 2089–2121, DOI 10.1007/s12095-026-00908-9, published June 6, 2026, https://link.springer.com/article/10.1007/s12095-026-00908-9 (arXiv:2509.02280). The directly inspected published Definition 4.20 is the ortho-derivative above, Proposition 4.21 and Eq. (10) give the exclude-multiplicity formula, Remark 4.22 credits the odd-dimensional permutation fact to Couvreur–Canteaut–Perrin, and Corollary 7.3 already rules out zero components (as functions) for even n≥4. Published Open Problem 8.3 specifically asks if the ortho-derivative can have zero nonlinearity. Nonlinearity zero is broader than a zero component, because an arbitrary affine component causes it.

**Mandatory later prior.** Claude Carlet and Darrion Thornburgh, *Resolving a conjecture on quadratic APN functions and a new quadratic (n,n)-function associated to crooked functions*, arXiv:2608.23888v2 (September 7, 2026), actual Introduction/Conjecture 1.1 and its established main result, https://arxiv.org/html/2608.23888v2, proves that every nonzero component of π_F has algebraic degree exactly n−2 for quadratic APN functions when n≥4. In particular, the impossibility of a zero-nonlinearity ortho-derivative in n≥4 follows already from that theorem. Our direct elementary no-affine argument in odd dimension and low-dimensional observations are included for a self-contained derivation, not claimed as the first qualitative resolution of the June source question. The distinct quantitative lower bounds (2),(4) are exponentially larger than the basic Reed–Muller minimum distance 4 furnished solely by an n−2 degree bound; (3) is also a specific upper exclude estimate rather than just excluding its trivial theoretical maximum. The Carlet–Thornburgh full text was directly checked for Pfaffians, nonlinearity bounds and Reed–Muller minimum distance; it develops degree and exclude-parity structure, not the bounds stated here. Its separate conjecture resolution and semi-bent-component count are not claimed anew.

## 2. Radical fibers and a parity obstruction

For v∈V, let A_v denote the n×n matrix over F₂ representing the scalar alternating bilinear form (a,x)↦v·B(a,x) in the standard basis. Its entries are linear functions of v, it is symmetric with zero diagonal, and its radical is

$$R_v=\{a:v\cdot B(a,x)=0\text{ for all }x\}.$$

For every v≠0 and every a≠0, the uniqueness of π_F(a) gives

$$R_v\setminus\{0\}=\{a\ne0:\pi_F(a)=v\}.                \tag{5}$$

Consequently the nonempty nonzero radical fibers for v≠0 partition V\{0}. Each A_v has even rank because it is alternating, so dim R_v≡n mod2. In particular for even n every nonempty fiber in (5) has cardinality at least 3, and for odd n every v≠0 has a radical of dimension at least one. When n is odd, there are 2^n−1 nonzero v's and exactly 2^n−1 nonzero a's to partition, so every radical has dimension exactly one and π_F is bijective. This proves the cited odd permutation fact directly.

We may replace F by F+F(0), without changing B or π_F; henceforth use F(0)=0 for simplicity. Fix b≠0. Call a≠0 good if b·π_F(a)=0. By the image characterization, good means that B(a,x)=b is solvable. Since the kernel is {0,a}, its two solutions are x and x+a. They are nonzero and neither equals a, because b≠0 and B(a,0)=B(a,a)=0. Moreover symmetry and bilinearity imply

$$B(x,a)=b,\qquad B(a+x,a)=b.$$

Thus all three members of the triple {a,x,a+x} are good, and solving the same equation at any of them gives exactly this triple. The good inputs partition uniquely into the nonzero parts of two-dimensional linear subspaces with B(a,x)=b. Each associated triple has

$$F(a)+F(x)+F(a+x)=b.                                      \tag{6}$$

In particular, if for some even-dimensional linear subspace U all its nonzero vectors are good and no member of a good triple lies outside U when another lies in U, then its nonzero vectors are partitioned by such triples. For dim U=k even, their number is (2^k−1)/3, an odd integer (2^k≡4 modulo 6). Sum (6) over the partition to obtain Σ_{a∈U} F(a)=b. But any quadratic coordinate of F restricted to a linear space of dimension k>2 has sum zero over that space: in the algebraic normal form in k coordinates, every monomial has degree ≤2 and hence occurs with even multiplicity in its sum over all binary inputs. Thus no such U of even dimension at least four can occur.

For n even≥4, apply this observation with U=V: if b·π_F were identically zero, all the nonzero vectors would be good, giving a contradiction. This recovers source Corollary 7.3 by a direct polarization argument and is also the fact necessary for the even-dimensional Pfaffian estimate below.

For odd n≥5, suppose that b·π_F is an affine Boolean function. Its value at 0 is zero, so it must be a linear function u·a. Since π_F is a permutation, the component is balanced and u cannot be zero. Its good inputs are exactly U\{0} for U=ker u. For any good a, all three members of its associated triple are good, and thus remain in U. Here dim U=n−1 is even and at least four. The same contradiction shows that no such affine component exists.

This direct no-affine proof for odd n uses only the partition and degree bound, but the qualitative conclusion for all n≥4 already follows from the later Carlet–Thornburgh degree theorem, as credited above.

## 3. Two elementary algebraic facts

### 3.1. Pfaffians of alternating matrices in characteristic two

If A is an even-sized alternating matrix of size 2m over F₂ (symmetric with zero diagonal), define its Pfaffian as the sum, over all perfect matchings of the 2m indices, of the product of the m corresponding matrix entries. This is the ordinary Pfaffian formula with all signs equal to one in characteristic two. It satisfies det A=Pf(A)^2: directly expand the determinant. A permutation involving any cycle of length at least three can be paired with the permutation obtained by reversing the first such cycle (choose the one containing the least index among those cycles). The two permutations are distinct and give equal monomials by symmetry, so cancel in F₂. Fixed points yield zero by the zero diagonal. The remaining permutations are the products of disjoint transpositions, corresponding to perfect matchings; their determinant contribution is exactly the square of the matching product. In characteristic two the sum of these squares is the square of their sum. This proves the identity without using division.

For odd n=2m+1, define

$$P_i(A)=\operatorname{Pf}(A_{\widehat i}),\quad 1\le i\le n$$

where A_{hat i} is the even-sized principal submatrix obtained by deleting row and column i. Then AP(A)=0. Indeed the i-th component is Σ_{j≠i} A_{ij}Pf(A_{hat j}). In every matching of the indices other than j, index i is paired to some k≠i,j. The term A_{ij}A_{ik} times the remaining matching product appears a second time in the sum from index k, using a matching where i is paired to j and every other pair stays unchanged. This fixed-point-free involution cancels all terms in F₂.

If A has rank n−1, then P(A)≠0. An n×n matrix of rank n−1 has nonzero adjugate because some (n−1)-minor is nonzero. Its adjugate's columns lie in the one-dimensional kernel of A. For symmetric A the adjugate is symmetric; over F₂ a nonzero symmetric rank-one matrix with column space span(r) has form rr^T for the unique nonzero generator r. (Write the matrix as r s^T, use symmetry and a coordinate r_i=1 to infer s is a nonzero scalar multiple of r, hence s=r.) Consequently some diagonal cofactor of A equals one. That cofactor is det(A_{hat i})=Pf(A_{hat i})², so P_i(A)=1. Since P lies in the kernel it is exactly the unique nonzero kernel generator.

When matrix entries are linear functions of variables v, every perfect matching product has degree at most m. Boolean reduction modulo v_i²=v_i can only reduce degree. Thus the Pfaffian is a Boolean polynomial of degree at most m in those variables, and the vector of odd-size principal Pfaffians has that same bound. These facts are classical; their elementary proofs also cover exactly the characteristic-two convention used here.

### 3.2. Reed–Muller minimum-weight inequality

If a nonzero Boolean polynomial on m variables has degree at most d≤m, its weight is at least 2^{m−d}. For completeness, induct on m, with constant nonzero polynomials and d=m immediate. Write f(x',x_m)=f_0(x')+x_m g(x') with deg f_0≤d and deg g≤d−1. If g=0, f_0 is nonzero and the weight doubles. Otherwise wt(f)=wt(f_0)+wt(f_0+g)≥wt(g), because at every input where g is one the two values differ. Induction in dimension m−1 gives wt(g)≥2^{(m−1)−(d−1)}. Restriction to an affine hyperplane is a polynomial in m−1 free coordinates of no greater degree, by composing with an affine parametrization. This standard minimum-distance property is the only coding-theoretic bound needed.

## 4. Even dimensions: a quantitative Pfaffian count

Let n≥4 be even, n=2m. For every v, the scalar quadratic form v·F is bent precisely when its polar form A_v is nondegenerate; this is the classical quadratic bent criterion, or follows by completing the Walsh square via the rank of the form. By §3.1, the indicator of a singular polar form is therefore the Boolean polynomial

$$g(v)=1+\operatorname{Pf}(A_v).$$

The entries of A_v are linear in v and the Pfaffian has degree at most m. Thus g has degree at most m. We need solely the rank-singularity interpretation, whether or not described as bentness. For v≠0, g(v)=1 exactly if R_v is nonzero, equivalently if its nonzero radical fiber in (5) is nonempty. And g(0)=1.

Fix b≠0 and the two affine hyperplanes H_1={v:b·v=1}, H_0={v:b·v=0}. The restriction of g to H_1 is not the zero function: otherwise all v with b·v=1 have empty fibers, so b·π_F would be identically zero by (5), which §2 rules out. The restriction to H_0 is also not the zero function, since it contains zero and g(0)=1. Each is a nonzero polynomial of degree ≤m in n−1 variables. By §3.2 each has at least

$$2^{n-1-m}=2^{m-1}$$

ones. In H_1 none of these v are zero, and each contributes a nonempty fiber with cardinality 2^{dim R_v}−1≥3, since dim R_v is even. Hence

$$
\operatorname{wt}(b\cdot\pi_F)
=\sum_{v\in H_1}(2^{\dim R_v}-1)
\ge3\cdot2^{m-1}.
$$

In H_0, one of the g-ones is zero, which we do not include among fibers because π_F(a)=0 iff a=0. Every other g-one contributes at least three vectors mapping into H_0. Adding a=0 itself, we obtain

$$
2^n-\operatorname{wt}(b\cdot\pi_F)
=1+\sum_{v\in H_0\setminus\{0\}}(2^{\dim R_v}-1)
\ge1+3(2^{m-1}-1)=3\cdot2^{m-1}-2.
$$

This proves both inequalities in (1). The upper weight inequality is already Proposition 4.23 of Mihaila–Thornburgh (it also follows from the original source's exclude lower bound); the same proof here recovers it without any APN-specific Walsh estimates. The lower weight inequality is the distinct new strengthening over the qualitative nonzero-component statement.

## 5. Even dimensions: distances from arbitrary affine functions

It remains to compare b·π_F with affine functions other than constants. Let u≠0 and c∈F₂. Partition V\{0} into the radical fibers R_v\{0} from (5). Our Boolean function b·π_F is constant on each such fiber. If the restriction of u·a to R_v is zero, its fiber contributes a nonnegative Hamming distance, which needs no estimate. If it is nonzero and dim R_v=d even≥2, then on the full R_v the two linear values 0 and 1 each occur 2^{d−1} times. Removing zero leaves counts 2^{d−1} and 2^{d−1}−1 for either affine function u·a+c, in some order. The distance of that affine function on the fiber from any constant is therefore at least 2^{d−1}−1≥2^{d−2}.

Exactly 2^{n−1} of the whole-space inputs have u·a=1. They all lie in those fibers on which u has nonzero restriction, each of which contributes exactly 2^{d−1} such inputs. Thus summing 2^{d−2}, half the number of them in each crossing fiber, gives at least 2^{n−2} disagreements. The input a=0 can only add to this count. This proves the claimed nonconstant affine distance bound, for both values c.

For the two constants use (1); the least lower bound of all cases is

$$\min\{3\cdot2^{m-1},\ 3\cdot2^{m-1}-2,\ 2^{2m-2}\}
=3\cdot2^{m-1}-2,$$

because m≥2 (equality with the third bound for m=2, strict for m≥3). Taking the minimum over all nonzero b gives (2).

## 6. Even dimensions: exclude-multiplicity consequence

Write mult_{G_F}(a,y) for the number of unordered triples of distinct graph points summing to (a,y), when this point is not itself in the graph. Normalize F(0)=0 as before. Translate their input coordinates by a, so the three translated nonzero distinct vectors have sum zero and form a unique two-dimensional subspace minus its zero. For any such triple {r,s,r+s}, the original output sum is

$$F(a+r)+F(a+s)+F(a+r+s)=F(a)+B(r,s).$$

Indeed expand each quadratic translate as F(a+t)=F(a)+F(t)+B(a,t), and note that the three B(a,t) terms sum to zero. Thus the relevant polarization value is b=y+F(a)≠0. By §2 the number of such triples is

$$\operatorname{mult}_{\mathcal G_F}(a,y)
={2^n-1-\operatorname{wt}(b\cdot\pi_F)\over3}.              \tag{7}$$

This is the standard source Eq. (10) and shift property for quadratic APN functions; we included its direct proof to make the application independent of indexing conventions. Substitute the first inequality of (1) to obtain (3).

In particular the maximum possible exclude multiplicity is separated from the trivial theoretical ceiling (2^n−1)/3 by an exponentially growing additive term. We are bounding the **maximum** (and every individual value from above), not asserting a new lower bound on the minimum exclude multiplicity in source Problem 8.2. Its minimum lower bound remains a separate issue. No implication about distances between arbitrary APN functions beyond the literal consequences of (7) is claimed.

## 7. Odd dimensions: polynomial inverse and exponential nonlinearity

Let n=2m+1≥3. By (5) all nonzero scalar polar forms A_v with v≠0 have rank n−1 and their one-dimensional radicals contain the unique nonzero input a with π_F(a)=v. Section 3.1 gives exactly that input as the vector of principal Pfaffians, so

$$
\pi_F^{-1}(v)=\bigl(\operatorname{Pf}(A_{v,\widehat1}),\ldots,
\operatorname{Pf}(A_{v,\widehat n})\bigr).
$$

This identity holds also at v=0: A_0 is the zero matrix and its principal Pfaffians vanish since their even size n−1≥2; π_F(0)=0. Therefore π_F^{-1} has algebraic degree at most m=(n−1)/2. We use the degree of the inverse rather than the known degree n−2 of π_F itself.

When n≥5, §2 rules out affine nonzero components of π_F. The same is true for its inverse: vectorial nonlinearity is invariant under taking a permutation's inverse. Explicitly define the Walsh coefficient

$$W_G(u,v)=\sum_{x\in V}(-1)^{u\cdot x+v\cdot G(x)}.$$

If G is bijective, the substitution y=G(x) gives W_G(u,v)=W_{G^{-1}}(v,u). Since all nonzero components of a permutation are balanced, coefficients with u=0,v≠0 vanish, and those with v=0,u≠0 also vanish. Consequently the maxima of the absolute coefficients for v≠0 are invariant under transposing the arguments. The usual weight identity NL(G)=2^{n−1}−(1/2)max_{v≠0,u}|W_G(u,v)| follows from counting agreements and disagreements with each affine function. Hence NL(G)=NL(G^{-1}).

Now every nonzero component of π_F^{-1} differs from every affine function by a nonzero Boolean polynomial of degree ≤m: equality would contradict the established no-affine conclusion and Walsh invariance. Apply §3.2 in n variables to get distance at least 2^{n−m}=2^{(n+1)/2}. Taking the minimum and using inverse invariance proves (4).

For n=3 the principal Pfaffians are of size two, so π_F^{-1} is linear and bijective, and therefore π_F is linear and has nonlinearity zero. For n=2 the radical dimensions of the scalar alternating forms are either zero or two. The partition (5) of the three nonzero inputs thus consists of exactly one two-dimensional radical, and π_F maps all three to its one nonzero normal v. A nonzero b orthogonal to v gives an identically zero component, so its nonlinearity is zero as asserted. These low-dimensional facts can also be seen directly on Gold examples and are not proposed as new classifications independent of the known degree facts. If one admits degree-at-most-two APN maps on n=1 (no genuinely quadratic map exists there), the unique ortho-derivative is the identity on F₂ and again linear.

## 8. Prior and scope

The primary published Mihaila–Thornburgh source's Q8.3, Corollary 7.3, Eq. (10) and Remark 4.22 were directly examined. The subsequent Carlet–Thornburgh arXiv:2608.23888v2 full main result proves degree n−2 for every nonzero component in n≥4 and therefore already answers the qualitative question. We make no novelty claim for that answer or for the standard odd permutation, Pfaffian matrix identity, bent determinant criterion or Reed–Muller minimum weight.

Current, historical and exact-source searches for the quantitative nonlinearity of quadratic APN ortho-derivatives find prior Gold-family estimates in *On vectorial functions mapping strict affine spaces* (ePrint 2023/928, Theorem 4 onward) and the August/September 2026 Carlet–Thornburgh degree theorem, but not a matching universal exponential lower bound. Their degree theorem itself does not imply our bounds via ordinary minimum weight: it only directly gives 4. Couvreur, Canteaut and Perrin's WCC 2024 cofactor method proves degree upper bounds for the ortho-derivative and is credited; the inversion viewpoint is used here specifically to obtain the improved nonlinearity bound in odd dimensions. Raw WRS (14,045 entries) and AIRR (5,021 entries) source/keyword searches hit one adjacent WRS-P002268 *A non-Gold crooked function with a fourth-order sum-free ortho-derivative*, a different source problem on Carlet–Thornburgh §5, and the recent separate aiXiv/Lean Dobbertin power exclude-multiplicity solution addresses Q8.1, not these quantitative upper estimates. Own exact source arXiv:2509.02280 returned no earlier packet. The present quantitative result is independent of those separate power-function lower bounds. 

## References

1. M. Mihaila, D. Thornburgh, *On lower bounds for the distances between APN functions*, Cryptography and Communications 18 (2026), 2089–2121, DOI 10.1007/s12095-026-00908-9, Definition 4.20, Proposition 4.21, Eq. (10), Remark 4.22, Proposition 4.23, Corollary 7.3 and Open Problem 8.3.
2. C. Carlet, D. Thornburgh, *Resolving a conjecture on quadratic APN functions and a new quadratic (n,n)-function associated to crooked functions*, arXiv:2608.23888v2, September 7, 2026, Conjecture 1.1 and its resolution.
3. A. Couvreur, A. Canteaut, L. Perrin, *On the properties of the ortho-derivatives of quadratic functions*, WCC 2024, classical cofactor relation and odd-dimensional permutation facts.
4. C. Carlet, *Boolean Functions for Cryptography and Coding Theory*, Cambridge University Press, 2021, classical Boolean degree, Walsh and quadratic-form facts.
