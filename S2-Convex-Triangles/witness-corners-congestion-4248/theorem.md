# Opposite-witness corners and sharp cross-matching congestion for convex \(S_2\)

References: Füredi–Mubayi–O'Neill–Verstraëte, [Extremal problems for pairs of triangles, §9](https://arxiv.org/html/2010.11100), especially Lemmas 9.1–9.2 and the nested-pair shadow injection. A targeted literature search and the current repository index found no later resolution of the full \(S_2\) conjecture, and no matching statement of the corner restriction or the exact cross-matching congestion. The assertions below are structural results, not a proof of \(\operatorname{ex}_\circ(n,S_2)=\lfloor n^2/4\rfloor-1\).

## Setup

Vertices of a convex polygon are read cyclically. At a vertex \(v\), order the other vertices linearly starting immediately after \(v\). The link of \(v\) is nonnesting: it contains no pairs \(\{a,d\},\{b,c\}\) with \(a<b<c<d\) in that order. Indeed the two triangles with common vertex \(v\) give precisely \(S_2\) when the opposite pairs are nested in this linear order (as distinguished from crossing or separated opposite pairs). Thus a link restricted to edges between two disjoint successive blocks is a chain in the coordinatewise order on these two blocks. An edge \(uv\) is red when it occurs in triangles with third vertices on both open arcs \(u\to v\) and \(v\to u\), agreeing with §9.

## 1. Opposite-witness corner restriction

For a red pair \(uv\), list its third vertices in cyclic order as \(y_1,\dots,y_s\) on \(u\to v\) and \(z_1,\dots,z_t\) on \(v\to u\). Then of all \(st\) pairs \(\{y_i,z_j\}\), the only possible triangles on those pairs are
\[
 \{u,y_s,z_1\},\qquad \{v,y_1,z_t\}.
\]
To prove this, first suppose a third vertex \(a\) is neither \(u\) nor \(v\). If \(a\) lies on \(u\to v\), in the link at \(z_j\) the chord \(y_i a\) is strictly nested inside \(uv\); if \(a\) lies on \(v\to u\), the same argument at \(y_i\) uses \(z_j a\). So only \(u,v\) can occur. In the link at \(u\), the proposed chord \(y_i z_j\) strictly contains \(y_{i+1}v\) if \(i<s\), and strictly contains \(v z_{j-1}\) if \(j>1\). This forces \(i=s,j=1\). Reanchor the same argument at \(v\) to get \(i=1,j=t\). This proves the restriction.

In particular a complementary pair has codegree at most two; codegree two occurs only when \(s=t=1\), in which case the two third vertices uniquely determine the red pair \(uv\). If a complementary pair has codegree one, its unique third vertex must be an endpoint of every certifying red pair.

For any fixed \(\{y,z\}\), its possible certifying red pairs use one endpoint in each open arc \(y\to z\), \(z\to y\), and all these pairs belong to the chain in the link at \(y\). If those arcs contain \(a,b\) vertices, a chain in \([a]\times[b]\) has at most \(a+b-1=n-3\) elements by strict increase of the sum of its coordinates at every step. Therefore, if \(N_0\) denotes the number of missing shadow pairs,
\[
 \sum_{uv\text{ red}} (s_{uv} t_{uv}-2)_+ \le (n-3)N_0.
\]
This counts genuinely different complementary pairs for each red root before bounding multiplicity. The local multiplicity \(n-3\) is sharp: cyclic order \(y,u,z,b_1,\dots,b_{n-3}\) and triangles \(yu b_i, zu b_i\) give the missing pair \(yz\) with all \(n-3\) red roots \(u b_i\). Adding \(yuz\) changes the codegree of \(yz\) to one and still attains the same multiplicity. These families are nonnesting in every link: y and z have stars, the links at each b_i have two edges sharing u, and at u the order is \(z,b_1,\dots,b_{n-3},y\), with each link chord incident to one of the two extreme endpoints, facing inward as a prefix \(zb_i\) or a suffix \(b_i y\); those choices only cross, share an endpoint or are separated, and the additional chord \(zy\) shares an endpoint with every other edge.

A corollary: if the shadow is complete and every pair has codegree at least two, each red pair has exactly one witness on each side and the four vertices of these two triangles induce all four triples. In this situation the red graph is triangle-free. Indeed a red graph triangle \(abc\) is in \(H\) by source Lemma 9.2; for its edge \(ab\), cyclic order \(a,b,c\), the other witness \(d\) is in the open arc \(a\to b\). The induced \(K_4^{(3)}\) gives \(acd\); then pair \(ac\) has both \(b,d\) on the same side, contrary to the structure just proved for red pairs.

## 2. Sharp simultaneous congestion for the §9 nested-pair certificates

Use all residue matchings \(M_i=\{\{j,k\}:j+k\equiv i\pmod n\}\) in the cyclic indexing. Fix \(n\ge6\) and a missing pair \(\{y,z\}\). A certificate of the §9 type consists of nested red pairs with witnesses in the cyclic order \(u<w<z<x<v<y<u\), so \(yuv,zwx\) are triangles and the red pairs \(\{u,v\},\{w,x\}\) lie in the same residue matching. Such pairs indeed force \(yz\) missing: a proposed third point inside the open arc \(u\to v\) would make the opposite chord from \(z\) strictly nested in \(uv\) at apex \(y\); a third point outside the closed arc \(w\to x\) would make the chord from \(y\) strictly nested in \(wx\) at apex \(z\). These two forbidden regions cover the polygon, including \(u,v\) through the second and \(w,x\) through the first. Ancillary witness choices are not counted as separate certificates: each certificate is a pair of red roots and the two fixed witnesses.

Rotate so \(y=0,z=h\), and use the arcs \(A=[1,h-1]\), \(B=[h+1,n-1]\). Every certificate consists of two pairs in \(A\times B\), one in the link at \(y\), other in that at \(z\), with the same actual sum because the total range of sums has length strictly less than \(n\). Each of these two links is a coordinatewise chain on \(A\times B\), using the order of both arcs (which are swapped as blocks at \(z\), but their internal directions are unchanged). Hence there is at most one possible pair of roots per sum. At the minimum sum \(h+2\) and maximum \(h+n-2\) there is only one grid edge, so no distinct pair of roots is possible. The possible sums \(h+3,\dots,h+n-3\) number exactly \(n-5\).

The bound \(n-5\) is attained for every \(n\ge6\). Let \(y=0,u=1,w=2,z=3\) and for each \(b\in[4,n-1]\) put in the three triangles \(yub,uwb,zwb\) and no others. These are \(S_2\)-free by checking the links. At \(y,z\) there are stars; at \(b\ge4\) the three link edges form consecutive path \(y-u-w-z\); at \(u\) the link contains prefix/suffix types \(wb,by\) in the order \(w,z,[4,n-1],y\), which do not nest, and at \(w\) one has the corresponding \(zb,bu\) in order \(z,[4,n-1],y,u\), again nonnesting. The pair \(yz\) is absent. For each \(c\in[4,n-2]\), take outer red pair \(\{u,c+1\}\) and inner red pair \(\{w,c\}\), with respective witnesses \(y,z\). They are red because the middle triangles furnish the opposite witnesses \(w,u\). Their common sum is \(c+2\). The sums give exactly \(n-5\) different residue matchings. In this example every red pair has codegree exactly two.

As a consequence, writing \(r_i=|M_i\cap\{\text{red pairs}\}|\), and \(R=\sum_i r_i\), the usual injection can be applied simultaneously with the exact inequality
\[
 (n-5) N_0 \ \ge\ \sum_i \binom{r_i}{2}
 \ \ge\ \frac{R(R-n)}{2n}.
\]
For the first inequality: in any \(M_i\) the chords are parallel or equivalently form a noncrossing matching with their endpoints nested when the cyclic order is cut at its reflection axis; for any two such red chords, choose the outer third vertex outside the outer chord and the inner third vertex inside the inner chord (red guarantees both choices). This is exactly the source's certificate. Choose one such witness pair per nested root pair, then apply the exact congestion bound proved above. The second inequality is Cauchy–Schwarz. Together with §9 Lemma 9.1 this gives the finite shadow estimate
\[
 2|H|\le \binom n2 + R - \max\!\left(0,\frac{R(R-n)}{2n(n-5)}\right).
\]
In particular a constant-factor asymptotic improvement over the primary shadow-injection coefficient cannot follow just by a uniformly smaller bound on individual cross-matching congestion: a single missing pair may receive certificates in \(n-5\) matchings. The sparsity of the sharp construction does not rule out average improvements in dense systems.

## Verification and scope

An exact checker enumerates all S2-free systems at n=3,4,5,6 (2,16,243,5184 families, respectively), verifies the corner rules and both weighted inequalities where defined, and verifies the sharp cross-matching example for n=6..100. The theorem itself is analytic. No external priority claim.

An independent internal reconstruction checked the local nesting orders, both sharp constructions and the injection accounting from the primary paper. [Run the exact checker](check.mjs) for the stated finite cases. This is not external peer review.
