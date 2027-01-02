# Exact Tutte evaluation on split graphs at every fixed complex point in the symbolic field model

Blake Stone — January 2, 2027.

## Abstract

The preceding rational-point split-graph dichotomy is extended to every fixed complex point, first in the exact fixed-number-field bit model for algebraic pairs and then in the fixed symbolic field model for arbitrary complex pairs. Apart from the usual Jaeger–Vertigan–Welsh easy locus, the entire chromatic line is tractable on split graphs and every other algebraic point is #P-hard under deterministic polynomial-time Turing reductions. The hard query graphs are simple connected split graphs with independent-side degree bounded by a constant depending only on the evaluation point. The mechanism is a constant-size anchor projector for either equal or distinct colors, followed by a one- or two-variable interpolation with non-root-of-unity ear factors. At positive integer Potts parameter two, where removing an anchor color would trivialize the remaining spin model, a new asymmetric two-spin reduction uses two separate unary counts and an interaction cross ratio to recover the number of independent sets of an arbitrary graph. The rational-point companion has the stronger uniform independent-degree bound five; this theorem does not assert that bound for all algebraic points. No numerical or approximation complexity is claimed.

## 1. Statement and exact field convention

The graph Tutte polynomial and split graphs have the meanings in the companion [R]. Fix \(x,y\in\mathbb C\) algebraic. Calculations take place in the fixed number field \(K=\mathbb Q(x,y)\), with a chosen basis over \(\mathbb Q\) and fixed algebraic structure constants, and exact outputs are the rational coordinate vectors in this basis with binary numerators and denominators. The evaluation point is fixed, not an input and not described through numerical approximations or an oracle for real numbers.

**Theorem.** Exact evaluation of \(T_G(x,y)\) on ordinary finite simple split graphs is polynomial-time computable at fixed algebraic points in
\[
 \begin{split}
 \mathcal E_{\mathbb C}
   ={}&\{y=0\}\cup\{(x-1)(y-1)=1\}\\
    &\quad{}\cup\{(1,1),(-1,-1),(0,-1),(i,-i),(-i,i),
                   (\omega,\omega^2),(\omega^2,\omega)\},
 \end{split}                                                       \tag{1}
\]
where \(\omega=e^{2\pi i/3}\). It is #P-hard under deterministic polynomial-time Turing reductions at every other fixed algebraic point. The queries can be connected split graphs, with an explicitly supplied split partition and a bound on independent-side degrees that depends only on \(x,y\).

The known general complex easy points \((-1,0)\) and \((0,0)\) are included in \(y=0\). The entire easy locus excluding the extra chromatic line is imported from the standard graph Tutte dichotomy of Jaeger, Vertigan and Welsh [JVW]. For the chromatic line, the exact split chromatic polynomial formula and division by its \(z^{k(G)}\) factor are given in [R, §1, equation (2)], and apply verbatim over \(K\).

The hard-point direction is a refinement of the general JVW hardness, using only split input graphs. The companion [R] already establishes the complete rational version with a uniform independent-degree bound five, by explicit rational exceptional-ratio gadgets. We retain its stronger uniform bound; the present extension supplies a single general algebraic mechanism outside the rational case. We do not claim a new general Tutte classification.

## 2. Transfer tools from the rational companion

We restate the needed tools so the exact algebraic arguments are clear. In the hard region with \(y\ne1\), put \(v=y-1\ne0\) and \(q=(x-1)v\ne1\). Given a nonempty core clique \(C\), add independent ears with prescribed nonempty subsets of core neighbors. In [R, §2], the exact partition sum for the oracle is
\[
 \mathcal Z_G=\sum_{\pi\text{ partition of }C}
        c_{|\pi|}\, y^{m_0(\pi)}
        \prod_{\text{ears }S} W_S(q,\pi),\qquad
 W_S(q,\pi)=q+\sum_{B\in\pi,\ B\cap S\ne\emptyset}
                                     (y^{|B\cap S|}-1),             \tag{2}
\]
where \(m_0(\pi)=\sum_B\binom{|B|}{2}\) and
\[
          c_k=(q)_k\quad(q\ne0),\qquad
          c_k=(-1)^{k-1}(k-1)!\quad(q=0).
\]
Here \(\mathcal Z_G\) is \(Z_G(q,v)\) for \(q\ne0\), or \(\lim_{z\to0}Z_G(z,v)/z\) for \(q=0\), and is obtained from \(T_G(x,y)\) by the nonzero known scalar in [R, eq. (3)] for each connected query graph. Formula (2) is a polynomial identity in the ordinary Potts parameter followed, if \(q=0\), by exact division and specialization; it is valid over \(K\), not just a positive integer color model. Its proof from expanding spin factors at positive integer \(z\) and then extending polynomially is given in [R].

A degree-two ear joining \(u,v\in C\) has factor
\[
       A_2=q+2v+v^2\quad\text{if }u,v\text{ share a block},
       \qquad B_2=q+2v\quad\text{otherwise}.                         \tag{3}
\]
These differ by \(v^2\ne0\), regardless of whether either is zero.

Two elementary transfer operations will be used throughout.

**Constant-size anchor projection.** To force two named core vertices equal in color block, formally insert the factor \((W_{\{u,v\}}-B_2)/(A_2-B_2)\) in the partition weight (2). To force them distinct, use \((A_2-W_{\{u,v\}})/(A_2-B_2)\). These are exactly indicator functions of the required relations, by (3). To implement either, take the indicated linear combination of two actual oracle evaluations, with one or zero copies of that ear, after obtaining \(\mathcal Z_G\) with the known size-dependent normalization. To impose any fixed finite set of such pair relations simultaneously, expand the product of the projectors, using at most \(2^b\) queries if b is the number of relations. In our applications b depends only on the fixed evaluation point, never on n. No denominator here is zero, and factors previously equal to zero cause no difficulty. Thus the procedure imposes exact equalities/distinctness in the algebraic partition sum without adding any non-split edges or assuming \(q\) positive.

**Pair tuning.** As in [R, eqs. (8)–(9)], after fixed auxiliary projections and division by known nonzero scalars, suppose logical vertex partitions have falling-factorial coefficient \(d_k=(q')_k\), or \(d_k=(-1)^{k-1}(k-1)!\) in the normalized unshifted zero-parameter case, and a base factor \(Y^{m_0(\pi)}\) with \(Y\ne0\). Suppose an independent ear on a logical pair (and fixed auxiliary vertices if necessary) gives factor A if equal and B otherwise, with A,B nonzero and \(r=A/B\) not a root of unity in K. For input graph H on n logical vertices, add p such ears for every logical pair and s extra ears for every edge of H. Divide by \(B^{p\binom n2+s|E(H)|}\). The resulting value is
\[
       F_H(r^p,r^s),\qquad
       F_H(a,b)=\sum_\pi d_{|\pi|}(Ya)^{m_0(\pi)}
                                  b^{m_H(\pi)},                   \tag{4}
\]
where \(m_H(\pi)=\sum_B|E(H[B])|\). The polynomial degrees in a,b are at most \(\binom n2,|E(H)|\). Exact rectangular interpolation and evaluation at \(a=Y^{-1},b=2\) recover \(Z_H(q',1)\) when \(q'\ne0\), or its normalized \(q'=0\) coefficient when indicated. For \(q'\ne0,1\), this is #P-hard by the general JVW theorem at \((1+q',2)\). For \(q'=0\) it yields the #P-hard count \(T_H(1,2)\) on connected graphs (general queries reduce to connected components). All these statements hold for arbitrary algebraic parameters in the fixed field model. We will ensure \(q'\ne1\).

When fixed anchor restrictions create h distinct anchor colors, all different from every logical color, the coefficient in (2) factors as
\[
                       (z)_{h+k}=(z)_h(z-h)_k .
\]
Divide by the nonzero \((q)_h\) for \(q\ne0\), or by \(\lim_{z\to0}(z)_h/z=(-1)^{h-1}(h-1)!\) for \(q=0,h\ge1\). This yields \(d_k=(q-h)_k\). We will verify the nonvanishing of the divisors in each branch. For clone anchors with only one distinct color use \(h=1\) in this formula, regardless of the number of named anchor copies.

When \(A_2,B_2\ne0\) and \(A_2/B_2\) is not a root of unity, apply the pair tuning directly with \(Y=y,d_k=c_k,q'=q\), without any anchors. This is already the generic two-neighbor ear branch.

The following simple arithmetic observation controls all remaining exceptions. A fixed number field K contains only finitely many roots of unity: a primitive root of order d has degree \(\varphi(d)\) over \(\mathbb Q\), which is bounded by \([K:\mathbb Q]\), and \(\varphi(d)\to\infty\). Thus for any nonconstant rational function \(f(t)\) over K and any infinite sequence of distinct \(t\in K\), only finitely many terms are poles, zeros, or have root-of-unity values. For each fixed forbidden value \(a\), \(f(t)=a\) is a nonzero polynomial equation after clearing the denominator, with finitely many roots. This also permits simultaneously satisfying finitely many such rational-function tests. The choice of auxiliary parameter is fixed once \(x,y\) are fixed; alternatively it can be found effectively by exact field calculations and finite-order testing.

## 3. Potts parameter not a positive integer

Assume \(q\) is not a positive integer, including \(q=0\). This branch admits a uniform construction for arbitrary \(y\ne0,1\), whether or not the generic factor in (3) works.

Choose a fixed positive integer h (to be specified below), append h distinct named anchor vertices to the complete logical core, and by constant-size projections force all anchor colors pairwise distinct. There are \(\binom h2\) pair restrictions, a constant. A partition surviving these projectors has exactly h distinct anchor blocks, though at this stage logical vertices may still share those colors.

For each logical vertex u, an ear adjacent to all h anchors and u has factor
\[
 B=q+(h+1)v=v(x+h)\quad\text{if }u\text{ shares no anchor color},
 \qquad A=B+v^2
\]
if u shares one of the h distinct anchor colors. This follows directly from (2): the first case has \(h+1\) distinct neighbor colors, the other has one double color and \(h-1\) single colors. Similarly an ear adjacent to all h anchors and the two logical endpoints has, provided neither endpoint shares an anchor color, factors
\[
 B'=q+(h+2)v=v(x+h+1),\qquad A'=B'+v^2
\]
according to unlike or equal endpoints. The two ratios are
\[
           r_1(h)=1+\frac{v}{x+h},\qquad
           r_2(h)=1+\frac{v}{x+h+1}.                              \tag{5}
\]
Both are nonconstant rational functions in the variable h because \(v\ne0\). By the arithmetic observation of §2 choose a fixed positive integer h so all four factors are nonzero and both ratios have infinite multiplicative order. No restriction on the number of anchors relative to q is necessary in this branch: q is not a positive integer.

For each logical vertex u attach t copies of its all-anchor-plus-u ear, uniformly. Divide the partition sum by \(B^{tn}\). If J is the number of logical vertices sharing some anchor color, this family contributes \((r_1(h)^t)^J\). The resultant polynomial in \(r_1(h)^t\) has degree at most n. Interpolate \(t=0,\ldots,n\) and take its constant term. This keeps exactly the partitions with no logical–anchor coincidence. The auxiliary anchor-distinctness projector is applied on each interpolation query, via its fixed finite linear combination. All other families of tuning ears may already be present; their contributions multiply independently and do not affect the interpretation of this projection.

Thus all h anchors form singleton blocks and every logical partition is allowed. The normalization \((q)_h\) is nonzero if \(q\ne0\), since its factors are \(q-j\) for nonnegative integers \(j<h\), and a nonzero q not a positive integer cannot equal such a j. At \(q=0\) use the nonzero normalized factor in §2. In both cases the residual Potts parameter is \(q'=q-h\), which cannot be zero or one because \(q\) was not a positive integer and \(h\ge1\). Base factors among anchors or between anchors and logical vertices are one, so \(Y=y\) in (4). The all-anchor-plus-pair ears give ratio \(r_2(h)\) of infinite order. Pair tuning now gives the desired hard \(Z_H(q-h,1)\). These query graphs have independent-side degree at most \(h+2\), a constant for the chosen algebraic point.

This branch also handles \(q=0\) in \(y\ne1\): normalization precedes the anchor projection, and \(\lim_{z\to0}(z)_h/z\ne0\) is the only additional factor needed. The final residual parameter \(-h\ne0\) is an ordinary graph Tutte evaluation. No division by a vanishing \(q\) is made.

## 4. Positive integer Potts parameter and roots of unity for y

Assume \(q\) is a positive integer. The case \(q=1\) is the easy hyperbola, hence we have \(q\ge2\). First suppose y is a root of unity (recall \(y\ne0,1\)). We show the generic two-neighbor ratio of (3) already works outside the JVW easy points.

Write \(y=e^{i\theta}\), \(c=\cos\theta\) (the algebraic point is a fixed complex number in its given embedding). The factors (3) are
\[
                   A_2=q-1+y^2,\qquad B_2=q-2+2y.
\]
If \(B_2=0\), then \(y=(2-q)/2\) is real and must be \(\pm1\); \(y=1\) is excluded, and \(y=-1\) gives \(q=4\), hence \((x,y)=(-1,-1)\), an easy point. If \(A_2=0\), then \(y^2=1-q\) has modulus one; thus \(q=2,y=\pm i\), giving \((x,y)=(-i,i)\) or \((i,-i)\), again easy points. Outside these, both factors are nonzero.

If their ratio is a root of unity, its modulus is one. Direct expansion yields
\[
             |A_2|^2-|B_2|^2=4(c-1)((q-1)c+1).                   \tag{6}
\]
Since \(y\ne1\), we have \(c\ne1\), so equality would require \(c=-1/(q-1)\). Now \(2c=y+y^{-1}\) is a rational algebraic integer (both summands roots of unity), hence an integer. For \(q\ge2\) this is possible only when \(q-1\) divides two: either \(q=2,c=-1,y=-1\), giving \((0,-1)\), or \(q=3,c=-1/2,y=\omega\) or \(\omega^2\), giving \((x,y)=(\omega^2,\omega)\) or \((\omega,\omega^2)\), by \(x=1+q/(y-1)\). All are easy points in (1). Thus at every hard point with q positive integer and y a root of unity, (3) has nonzero factors of infinite-order ratio. Apply direct pair tuning in §2. There is no need to invoke classification of roots of unity in a larger field or unproved transcendence facts.

## 5. Positive integer q≥3 and y of infinite multiplicative order

Take \(q\ge3\) an integer, and suppose \(y\) is not a root of unity. The point \(y=1-q\) is rational, with \(x=1+q/(y-1)=0\), so its hardness (when outside (1)) is already covered by the stronger rational companion [R]. We exclude this one rational relation here. All other values of y in this branch permit the following construction.

Append h named anchor **copies** to the logical core, all forced to one common color by h−1 constant-size pair projections, one between a designated copy and each of the others. The number h is fixed below. Their common color need not initially differ from the logical colors. Put \(t_0=y^h\). An ear on all h copies and one logical vertex has unlike/like anchor-color factors
\[
           B_1=q+t_0+y-2,\qquad A_1=q+y t_0-1,
            \qquad r_1(t_0)=\frac{q-1+y t_0}{q+y-2+t_0}.          \tag{7}
\]
If the logical vertex avoids this anchor color, then an ear on all h copies and two logical vertices has unlike/equal logical factors
\[
           B_2'=q+t_0+2y-3,\qquad A_2'=q+t_0+y^2-2,
            \qquad r_2(t_0)=1+\frac{(y-1)^2}{q+t_0+2y-3}.        \tag{8}
\]
These are exactly (2), with the anchor block appearing \(h\) times in the ear's neighbor set.

The map in (7) is a nonconstant Möbius function of \(t_0\) because its determinant is
\[
                 y(q+y-2)-(q-1)=(y-1)(q+y-1)\ne0;
\]
we excluded \(y=1\) and \(y=1-q\). The function in (8) is also nonconstant since \(y\ne1\). As h ranges over positive integers, \(t_0=y^h\) takes infinitely many distinct values in K. Choose one h so both ratios have infinite order and their factors are nonzero, by §2.

As in §3, with \(r_1(t_0)\) and its unlike factor \(B_1\), repeat the unary ear uniformly, divide by \(B_1^{tn}\), interpolate in \(r_1(t_0)^t\), and take the constant term to force every logical color distinct from the single common anchor color. The anchor projections are constant-finite linear combinations, applied to each query. After the filter the h named anchors represent one block, so divide by the common nonzero factor \(q\,y^{\binom h2}\). The factor \(y^{\binom h2}\) is the base clique contribution internal to the anchor block, and all anchor–logical base edges have factor one. The residual logical coefficient is \((q-1)_k\). Thus \(Y=y\), the effective pair ratio (8) has infinite order, and pair tuning recovers \(Z_H(q-1,1)\). Since \(q\ge3\), the residual parameter is at least two and the general problem is hard. The largest independent-side degree in these queries is \(h+2\), fixed for the evaluation point.

## 6. Positive integer q=2 and y of infinite order: a two-spin reduction

We cannot force all logical colors distinct from the one anchor color when \(q=2\), since the residual problem would then have one color and be tractable. Instead we exploit that the two remaining possible colors can encode an arbitrary subset of vertices. This is the genuinely different exceptional branch.

As before append h named anchor copies and enforce their common color by a fixed set of pair projections. We work at the actual integer Potts parameter \(q=2\), so the spin sum has exactly two colors. Once the anchor copies are forced equal, call their common color 1 and the other color 0. For each \(S\subseteq V(H)\), logical vertices in S take color 1, and all others take color 0. There are exactly two assignments of the actual color names for each S, coming from the choice of the common anchor color. Thus every S is represented with a common factor two. There is no constraint on logical colors beyond this partition model.

Put \(t_0=y^h\). An ear adjacent to all anchor copies and one logical vertex u has factors
\[
                    A_1=1+y t_0 \quad(u\in S),
        \qquad       B_1=t_0+y\quad(u\notin S),
        \qquad       \sigma(t_0)=\frac{1+y t_0}{t_0+y}.           \tag{9}
\]
An ear adjacent to the h anchor copies and two logical vertices u,v has factors
\[
 \begin{array}{c|c}
       \text{membership pattern} & \text{ear factor}\\ \hline
       u,v\in S & A=1+y^2 t_0\\
       u\in S,\ v\notin S\text{ or vice versa} & B=y(t_0+1)\\
       u,v\notin S & C=t_0+y^2 .
 \end{array}                                                       \tag{10}
\]
These follow by the two choices of the ear's color in the Potts sum: each match to a neighbor multiplies by y. For example, if both endpoints lie outside S, the ear can choose the anchor color (h matches), or the other color (two matches), giving \(t_0+y^2\).

Define the interaction cross ratio
\[
 \rho(t_0)=\frac{AC}{B^2}
       =1+\frac{t_0(y^2-1)^2}{y^2(t_0+1)^2}.                      \tag{11}
\]
The identity follows by subtracting \(y^2(t_0+1)^2\) from
\((1+y^2t_0)(t_0+y^2)\), which leaves \(t_0(y^2-1)^2\).
Because \(y\) is not a root of unity, \(y\ne0,\pm1\). Hence the rational functions \(\sigma(t_0)\) and \(\rho(t_0)\) are both nonconstant: the determinant of the Möbius map in (9) is \(y^2-1\), and the added term in (11) varies with \(t_0\). Also none of the individual factors in (9),(10) vanish identically. The values \(y^h\) are all distinct. By the arithmetic observation in §2, choose one fixed h so \(A_1,B_1,A,B,C\ne0\) and both \(\sigma=\sigma(t_0)\) and \(\rho=\rho(t_0)\) have infinite order in K. This is a constant choice depending only on the fixed point.

Let H have n vertices and m edges. For each edge \(uv\in E(H)\), add p copies of the pair ear (10). To tune unary weights, for each logical vertex \(u\) add \(\alpha+\beta d_H(u)\) copies of its unary ear (9), where \(\alpha,\beta\) are nonnegative integers and \(d_H(u)\) is its degree in the arbitrary input graph H, not its degree in the split query graph. This just determines how many copies of a fixed independent ear are added; each such ear still has degree \(h+1\).

Write \(j=|S|\), \(d(S)=\sum_{u\in S}d_H(u)\) and \(e(S)=|E(H[S])|\). The equal-color edge count of the entire base clique (including the h anchor copies) is
\[
                        M_j=\binom{h+j}{2}+\binom{n-j}{2},
\]
because all anchor copies have color 1. Its contribution is \(y^{M_j}\). The pair factor for the edge \(uv\) can be written as
\[
        C\,(B/C)^{1_S(u)+1_S(v)}\rho^{1_S(u)1_S(v)}
\]
by the definition (11). Therefore the total pair family contributes
\(C^{pm}(B/C)^{p d(S)}\rho^{p e(S)}\).
The unary family contributes
\(B_1^{\alpha n+2\beta m}\sigma^{\alpha j+\beta d(S)}\),
since \(\sum_u d_H(u)=2m\). Combining these facts with the exact color count two, divide the anchored oracle value by
\[
                        2C^{pm}B_1^{\alpha n+2\beta m};
\]
all these quantities are nonzero. We obtain the values
\[
    U_{H,p}(\sigma^\alpha,\sigma^\beta),\qquad
    U_{H,p}(a,b)=\sum_{S\subseteq V(H)}
           y^{M_{|S|}}(B/C)^{p d(S)}\rho^{p e(S)}
                          a^{|S|} b^{d(S)} .                      \tag{12}
\]

For fixed p this polynomial has degrees at most n and \(2m\). Taking \(\alpha=0,\ldots,n\) and \(\beta=0,\ldots,2m\) gives a rectangular grid at distinct field elements, so recover its coefficients exactly. In the coefficient at \(a^j b^d\) all terms have the same factors \(y^{M_j}(B/C)^{pd}\), both nonzero. Divide that coefficient by these factors, and sum over all \(j,d\). The result is
\[
                     V_H(\rho^p),\qquad
                V_H(z)=\sum_{S\subseteq V(H)} z^{e(S)}.             \tag{13}
\]
Its degree is at most m. For \(p=0,\ldots,m\) the evaluation arguments \(\rho^p\) are all distinct; interpolate and evaluate \(V_H(0)\). This is exactly the number of independent vertex sets of H, a classical #P-complete counting problem (e.g. Valiant's counting results and standard #independent-set hardness). Alternatively the general counting vertex-cover theorem of Provan–Ball gives an equivalent statement, since complements biject independent sets with vertex covers.

All coefficient extraction, normalization and projections here are exact. The arbitrary input graph H serves only to index which complete-core pairs receive a family of ears and to set the unary multiplicities. The query base is always the complete graph on its logical vertices and h anchor copies. Every ear is independent from all other ears and has at most \(h+2\) core neighbors. Thus (13) is an exact polynomial-time Turing reduction into the specified class of split graphs. It does not assume that the general q=2 spin model itself is binary independent sets without the projection and compensating unary interpolation. It is the promised replacement for the degenerate one-color anchor-removal approach.

## 7. Forest line, bit complexity, and conclusion

The remaining hard points have \(y=1,x\ne1\). The proof of [R, §6] is valid unchanged over any fixed number field. In particular, with \(w=1/(x-1)\ne0\) the exact forest-line oracle gives a weighted forest sum. If \(1+2w\ne0\), the two-neighbor ear's effective edge weight is \(w^2/(1+2w)\); ordinary affine pair activity interpolation recovers the unweighted forest count on an arbitrary graph. The only singular case \(1+2w=0\) is exactly \(x=-1\), a rational point already handled by [R] with forced clone-path contraction and degree-three ears. No root-of-unity exception occurs for affine additive interpolation. This completes the hard-point classification.

All h choices and the associated constant-size projection families are fixed once the evaluation point is fixed. The number of independent ears in the pair tuning grids is \(O(n^4)\), with fixed constants; the additional target-separation filter uses at most \(O(n^2)\). In the two-spin branch, \(\alpha\le n,\beta\le2m,p\le m\); the number of unary ears is \(\alpha n+2\beta m=O(n^2+m^2)\), and pair ears \(pm=O(m^2)\). All queries are unweighted simple connected graphs of polynomial size, with degree at most the corresponding fixed \(h+2\) outside the complete core. The number of queries, including all rectangular and successive univariate interpolation stages and the constant pair-projector expansions, is polynomial in n and m.

We spell out why exact number-field arithmetic costs polynomial bit time. Use the fixed degree \(d=[K:\mathbb Q]\), fixed basis and rational multiplication constants from §1. The multiplication matrix of each fixed field element has fixed rational entries, and its powers to polynomial exponents have polynomial-bit rational entries: a fixed common denominator raised to that exponent suffices, and the numerator magnitude is at most exponential in the exponent by a fixed matrix norm bound. Fixed recurrences and sums over exponentially many terms of the Tutte expansion likewise yield field coordinates of polynomial bit length because the number of summands is at most \(2^{|E(G)|}\). Every normalization here uses a fixed nonzero element of K raised to at most polynomial exponents (and fixed nonzero factorials); field inversion for a nonzero element is a fixed-dimensional linear system over \(\mathbb Q\). Consequently all grid values and interpolation matrix entries have polynomial bit length, including the normalized rational-coordinate oracle outputs. Solve interpolation either over K or expand the matrix to a rational linear system via its regular field representation. The dimension increases by the fixed factor d; after clearing denominators the matrix has polynomial-bit integer entries, so exact fraction-free linear algebra and determinant bounds give polynomial bit-time elimination and polynomial-sized answers. There are a fixed number of successive interpolation coordinates, so the resulting polynomial bounds persist. The constant-upfront choice of h uses finite exact field tests, but it is independent of the graph input. No reliance on unit-cost exact real or complex arithmetic, approximate roots, or a black-box number-field oracle is made.

This completes all cases: \(q=1\) and the general special points are easy by [JVW], \(y=0\) is easy by split coloring, \(y=1\) is reduced by the forest line, and for \(y\ne0,1\) the remaining cases divide into \(q\) not a positive integer (§3), positive integer q≥2 with root-of-unity y (§4), positive integer q≥3 with infinite-order y (§5), and q=2 with infinite-order y (§6). The rational exception in §5 was already proved in [R]; no unhandled point remains. The fixed-field theorem only concerns algebraic complex points. The rational companion retains its stronger uniform independent-degree bound five and is not subsumed by any uniform degree claim here.

## 8. All fixed complex points in the exact symbolic field model

The same point dichotomy extends to every fixed complex pair, including transcendental points, in a precisely specified exact symbolic field model. This is a formal algebraic and binary-complexity statement, not a claim about recovering a presentation from numerical approximations, arbitrary real-oracle encodings, or exact numerical evaluation of a noncomputable constant.

Fix \(x,y\in\mathbb C\), and let \(K=\mathbb Q(x,y)\) be the field generated by the fixed pair, with its given embedding identifying the parameters. Choose a fixed transcendence basis \({\bf t}=(t_1,\ldots,t_d)\), \(0\le d\le2\), and a fixed primitive generator \(z\) of the finite separable extension \(K/\mathbb Q({\bf t})\). Write \(f(Z)\in\mathbb Q({\bf t})[Z]\) for its monic irreducible polynomial of fixed degree e, and fix the rational-function coordinates of x,y in the basis \(1,z,\ldots,z^{e-1}\). All of this presentation data is part of the constants of the fixed point. An exact output is the list of e rational functions in \({\bf t}\), each represented by a quotient of dense polynomials with binary rational or integer coefficients and nonzero denominator. Degree boxes are explicit, not encoded by succinct arithmetic circuits. Equality is exact cross multiplication in the rational functions and equality of the e coordinates. The case \(d=0\) is the fixed-number-field convention already used.

**Symbolic-field extension.** In this model the complete complexity dichotomy (1), including the same promise of connected simple split query graphs and independent-side degree bounded by a constant depending on the fixed point, holds for all fixed \(x,y\in\mathbb C\).

The only finiteness input from number fields in §§2–6 was the finiteness of the set of roots of unity in K. This property also holds for the finitely generated field just specified. Indeed if \(\zeta\in K\) has order r, its cyclotomic degree over \(\mathbb Q\) is \(\varphi(r)\). The transcendence variables \({\bf t}\) remain algebraically independent over \(\mathbb Q(\zeta)\), by multiplying any nonzero alleged relation by its Galois conjugates to produce a nonzero relation over \(\mathbb Q\). Thus
\[
   [\mathbb Q(\zeta)({\bf t}):\mathbb Q({\bf t})]=\varphi(r)\le e
\]
by the tower law. Since \(\varphi(r)\to\infty\), only finitely many r can occur. This is precisely the finite-roots lemma already proved in our exact symbolic vertex-/twin-cover phase [X, §2]. Every choice of fixed anchor count by avoiding finitely many zeros, poles and root-of-unity values in §§3,5,6 therefore works unchanged. The Möbius and cross-ratio identities are field identities, and the root-of-unity y test in §4 with integer q uses only the complex embedding; it is unchanged as well. The forest-line proof in [R, §6] uses only field arithmetic and nonzero constants. Thus all hard-branch projections and exceptional-case handling in the core proof go through over K.

For completeness, we specify the hard target problems when a residual Potts parameter \(q'\) in the pair tuning of Section 2 (equation (4)) is transcendental or merely not a positive integer. The graph \(H\) on the right of that reduction is arbitrary, and \(Z_H(q',1)\) computes \(T_H(1+q',2)\) up to a known nonzero factor when \(q'\ne0\); the zero normalized case gives \(T_H(1,2)\). Our earlier immutable [X, §4] gives a deterministic polynomial-query extraction of the exact integer \(\#\mathrm{SAT}\) from such a Tutte evaluation oracle whenever \(q'\) is not a positive integer (and the second coordinate 2 is not 1). The construction is unconditional as a counting Turing reduction: its ETH assumption is used only for the finer claimed time lower bound. Specifically [X] builds distinct color anchors, enforces domain and truth conditions by valuation-separated product interpolation, and divides a nonzero falling-factorial constant to recover \(\#\mathrm{SAT}\) exactly. The \(q'=0\) version uses the same normalized global partition sum. That result imports the fixed field machinery and gives unconditional #P-hardness here, rather than treating an arithmetic-operation-only general complex JVW theorem as a binary-time assertion without proof.

All constants \(q',2\) belong to K, and the [X] identities can be computed in the same fixed ambient presentation even if \(\mathbb Q(q')\) is a proper subfield. Its degree-one valuation existence lemma holds for any finitely generated characteristic-zero field with the finitely many required nonzero elements; thus its construction can directly use the ambient K. Alternatively its field identities embed into K. No numerical evaluation or conversion of a transcendental element to a floating-point representation is involved, and the resulting exact integer is recovered from its field coordinates. If \(q'\) is instead a positive integer other than one, the target evaluation is an ordinary rational JVW-hard point. The two-spin target of §6 is the standard integer #independent-set count. Hence all target hardness used in the extended proof is justified in the precise bit model, not by an unsupported complex computational convention.

We recall the binary-complexity proof [X, §5]. The coordinates of all fixed field elements, and of the structure constants for multiplication in the basis \(1,z,\ldots,z^{e-1}\), have fixed dense-polynomial numerators and denominators. Take a fixed common polynomial denominator and rational-integer coefficient denominator for them. Products of polynomially many such factors, and their powers with polynomial exponents, have denominators dividing a power of that common denominator of polynomial exponent, and numerator degrees and logarithmic coefficient heights polynomial in the input length. This follows inductively from ordinary dense-polynomial multiplication in the fixed number d of variables, with a polynomial bound on the number of summands per coefficient and fixed multiplication structure constants. Sums of polynomially many rational functions of polynomial size can use a common denominator given by their product, of polynomial degree and height. Since d is fixed, the number of coefficients in a degree box of polynomial side lengths is polynomial.

For a field-linear interpolation system of polynomial dimension, expand over the fixed basis to a \(\mathbb Q({\bf t})\)-linear system of dimension at most e times as large, with polynomial-degree and polynomial-height rational entries. Clear all these denominators row by row to obtain a system over integer polynomials of polynomial degree in each t variable and polynomial coefficient bit length. Determinants and Cramer numerators have polynomial degree and bit length: for an \(L\times L\) matrix whose entries have degree at most D in each variable and coefficients of bit length B, a determinant has degree at most LD in each variable, and coefficient bit length \(O(L(B+d\log(D+1)+\log L))\) by the signed product expansion. It is computable in polynomial bit time by evaluation on the integer grid \(\{0,\ldots,LD\}^d\), which is polynomial in size for fixed d, exact integer determinant computation at each grid node, and sequential univariate Vandermonde interpolation of the determinant. The polynomial entries are evaluated only **after clearing denominators**, so no rational-function pole can obstruct this grid. Exact integer/rational linear algebra on the grid has polynomial intermediate lengths by minors bounds. Cramer's rule or equivalent fraction-free elimination therefore gives polynomial-sized rational-function solutions in polynomial bit time.

The present split-graph reduction uses only a fixed number of layers of such linear systems and polynomially many powers, sums and divisions in the fixed field. Its graph sizes and number of queries were already proved polynomial. All exact oracle values have polynomial-sized dense symbolic representations in principle, because the Tutte definition is a polynomial of polynomial degree in the fixed x,y with integer coefficients of polynomial bit length; evaluation in a fixed field gives the preceding bounds. If an oracle algorithm returns a different dense representation of polynomial actual bit length, the arithmetic cost is still polynomial in that length; equality and interpolation remain exact. Thus the reduction is a valid polynomial-time Turing reduction in the specified symbolic model, even at transcendental evaluation points.

For the easy cases (1), the chromatic formula (2) of [R] is a polynomial in a single variable and easy to compute and evaluate symbolically. When \((x-1)(y-1)=1\), use the exact random-cluster identity \(Z_G(1,v)=(1+v)^{|E(G)|}\) and the usual nonzero factor \(v^{|V(G)|-k(G)}\) in its relation to the Tutte value; \(v\ne0\) on this hyperbola. The remaining exceptional easy points are algebraic and use the classical fixed-algebraic algorithms. Thus both directions of the exact complexity dichotomy extend to all fixed complex parameters in the stated model.

[X] is Blake Stone, *All fixed complex Tutte evaluation points in the exact symbolic field model*, January 2, 2027, immutable proof
https://github.com/blakestone-x/math/blob/8d18d019088c03b0a38d379640e8642ca10423d7/Graph-Theory/MannensNederlof-TuttePolynomial-AllFixedComplexPoints-ExactSymbolicFieldVertexTwinCoverPhase-20270102/proof.md .
In particular §2 gives finite roots of unity in finitely generated K; §3 gives the degree-one valuation lemma; §4 gives exact \(\#\mathrm{SAT}\) interpolation transfer; §5 supplies binary symbolic field arithmetic. Its width-dependent exact evaluation phase is distinct from the present split-class point dichotomy; we credit it for the earlier symbolic model, arithmetic, and target-hardness construction. The algebraic and rational vertex-cover companion papers at pins 434035abaabe2cc76296c68d09f09d356f347363 and 9e683caa0990b4835fac37897dd9ada8702df226 are likewise adjacent antecedents. We claim no new width hardness in this manuscript.

## 9. Exact sources and scope

[R] Blake Stone, *The complete rational-point complexity dichotomy for the Tutte polynomial of split graphs*, January 2, 2027, immediate companion. It proves the full rational result with uniform independent-degree bound five and the precise random-cluster normalized partition framework, two-variable interpolation, and forest-line singular contraction that are imported above. Immutable proof https://github.com/blakestone-x/math/blob/d3d61b1560a27086e69144311aeae820f5e675a7/Graph-Theory/MannensNederlofJaegerVertiganWelsh-SplitGraphTuttePolynomial-CompleteRationalPointDichotomy-BoundedIndependentDegree-20270102/proof.md . We make no first claim to those rational branches.

[JVW] François Jaeger, Dirk L. Vertigan and Dominic J. A. Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Math. Proc. Cambridge Phil. Soc. 108 (1990), 35–53, DOI 10.1017/S0305004100068936, actual publisher https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/on-the-computational-complexity-of-the-jones-and-tutte-polynomials/0EA052341269A2816C36B15380B8AA02 and full text https://gwern.net/doc/math/1990-jaeger.pdf . The general algebraic-point classification is the antecedent for both hard target evaluations and easy cases; no first graph Tutte dichotomy is claimed.

J. Scott Provan and Michael O. Ball, *The Complexity of Counting Cuts and of Computing the Probability that a Graph is Connected*, SIAM J. Comput. 12 (1983), 777–788, DOI 10.1137/0212053, actual primary publisher https://epubs.siam.org/doi/abs/10.1137/0212053 and author/report PDF https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Provan.pdf . Their #P-completeness of counting vertex covers in bipartite graphs implies the hard independent-set source for §6 by complementation. No novelty claimed for that source.

Thomas Mannens and Jesper Nederlof, *A Fine-Grained Classification of the Complexity of Evaluating the Tutte Polynomial on Integer Points Parameterized by Treewidth and Cutwidth*, ESA 2023, actual https://drops.dagstuhl.de/storage/00lipics/lipics-vol274-esa2023/LIPIcs.ESA.2023.82/LIPIcs.ESA.2023.82.pdf . General width-preserving Tutte interpolation antecedent. The earlier own repository algebraic vertex-/twin-cover and cutwidth evaluation phase papers concern supplied width restrictions, not hardness on the split class; the fixed-symbolic-field reference [X] is pinned above, and the earlier fixed-algebraic plane classification is https://github.com/blakestone-x/math/blob/434035abaabe2cc76296c68d09f09d356f347363/Graph-Theory/MannensNederlof-TuttePolynomial-AlgebraicComplexPlane-FullVertexTwinCoverExponentialPhase-20270102/proof.md .

The methods of ordinary Potts partition expansion, exact interpolation and field arithmetic are classical. The new scope is the algebraic and symbolic-complex split-class classification and exact finite anchor/pair projectors and asymmetric two-spin interpolation. No claim on approximability or on arbitrary transcendental complex inputs without the specified exact representation is made. The rational hard class from [R] has the uniform independent-degree bound five; the present algebraic construction uses a degree depending on the fixed point.

Current scoped prior gate: direct general JVW antecedents and Mannens–Nederlof width results are explicitly credited. Fresh WRS 14,045 / AIRR 5,337 full raw records had no matching full split-class Tutte point dichotomy, including complex aliases; director own canonical tree at a54a7050 returned no related split Tutte packet. The rational companion [R] is now immutable and explicitly credited. Independent prior and discovery cold audits reconstructed the exact algebraic core (29,591 bytes) and full symbolic mathematical version (39,721 bytes), both HARD. Director independently cold-audited the exact 40,766-byte integrated version, HARD on the anchor filters, root-of-unity classification, compensated two-spin interpolation, fixed-field representation, and bit complexity; only the equation reference was corrected after that review. Scope is exact fixed symbolic field, not numerical oracle complexity.
