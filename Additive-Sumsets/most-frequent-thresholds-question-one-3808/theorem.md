# Smaller thresholds for the most frequent iterated-sumset sizes

Independently cold audited. Run [the exact three-point checker](check.cjs) with Node.js to replay the threshold transition for h=2 through 15; the proof covers every h. No external review or priority claim.

This improves the bound in [Awan, Miller, Nguyen, Senger and Wong, Corollary 4.1 and §5.2 Question 1](https://arxiv.org/html/2611.07303v2). Adopt their notation \(M_{h,k}=\binom{h+k-1}{k-1}\), \(P_\ell=M_{h,k}-M_{\ell-1,k}\) with \(M_{-1,k}=0\), and their \(q_0(h,k)\) for the threshold beyond which the \(h\) most frequent distinct sizes are exactly \(P_0,\dots,P_{h-1}\). For fixed \(k\) and \(h\ge2\):
\[
 q_0(h,3)=h+2,\qquad
 q_0(h,4)=O(h^4),\qquad
 q_0(h,k)=O_k(h^{2k-2})\quad(k\ge5).
\]
The source gives \(O_k(h^{2k-1})\). No assertion that the new upper-bound exponents are sharp.

## Basic single-relation counting and the exact three-point threshold

A nonzero relation is a balanced vector \(u\in\mathbb Z^k\) with \(u\cdot A=0\); active means primitive up to sign and degree \(d(u)=\sum_i u_i^+\le h\). If there is exactly one active primitive line of degree \(s\), translation by its primitive vector along each fiber connects all degree-\(h\) representations on that line. Indeed the allowed lattice points along that line form an interval, by nonnegativity. Its unit edges, across all fibers, are exactly the \(M_{h-s,k}\) common paddings. Hence \(|hA|=M_{h,k}-M_{h-s,k}=P_{h-s+1}\); if no line is active the cardinality is \(P_0\). All outsider cardinalities require at least two active lines. This is also the source's Lemma 3.6.

For \(k=3\), normalize \(A=\{0,a,b\}\) with \(\gcd(a,b)=1\). There is only one primitive relation line; its degree is \(b\) from \(b a=a b\), or directly from coefficients \((b-a,-b,a)\). Thus all possibly attained cardinalities are precisely the \(h\) proposed ones. For \(q\ge h+2\), taking \(\{1,2,s+1\}\) for \(2\le s\le h+1\) realizes all of them. For \(q=h+1\) normalized diameter is at most \(h\) and \(P_0\) is absent. This proves exactness.

## Many primitive relation planes of each degree

For \(k\ge4\), and large \(s\ge2\), choose positive integers \(p,r\) in a fixed small interval around \(s/2\), and take
\[
 p x_1+(s-p)x_4=r x_2+(s-r)x_3
\]
with all additional coefficients zero. Each has degree \(s\) and is primitive exactly when \(\gcd(p,r,s)=1\). The planes are different for different such ordered pairs because their positive/negative pattern is fixed and their degree is the same. Write \(T\asymp s\) for the number of integers in the interval. The number of pairs failing primitivity is at most \(\sum_{\ell\mid s,\ \ell\ {\rm prime}}(T/\ell+1)^2\). Since \(\sum_{n\ge2}1/n^2<1\) and the correction is \(O(T\log s+\log s)\), at least \(c s^2\) pairs are primitive for all sufficiently large \(s\), uniformly in its prime factors.

For parameters \(p/s,r/s\) in a sufficiently small fixed neighborhood of \(1/2\), every plane has section volume bounded below uniformly on the open increasing simplex \(P=\{0<x_1<\cdots<x_k<1\}\). At \(p=r=s/2\), take a strictly increasing interior point with first four coordinates equally spaced and the rest above the fourth. Solve the linear equation for the first coordinate in a small fixed box in the remaining coordinates; strict order and interior margins persist by continuity in the coefficients, giving a uniform projected \((k-1)\)-volume. The normalized volume \(\operatorname{vol}_{k-1}(P\cap u^\perp)/\|u\|_2\) is therefore \(\gg_k 1/s\). For finitely many smaller \(s\), the primitive relation vector \((s-1,-s,1,0,\ldots)\) has positive section volume. The total normalized sectional volume of selected planes of every degree \(2\le s\le h\) is thus at least a fixed positive constant depending only on \(k\).

Use the uniform plane counting estimate in [the companion growing-order density theorem](../growing-order-collision-density-3809/theorem.md): each primitive plane count equals its normalized section volume times \(q^{k-1}\) up to \(O_k(q^{k-2})\) for \(q\ge h\). Equivalently project away a largest coefficient of magnitude \(D\le h\); projection uses one surjective congruence modulo \(D\), the union of \(D^{k-2}\) grid classes of spacing \(D\), each with boundary error \(O_k((1+q/D)^{k-2})\). There are \(O_k(h^{k-1})\) active candidate planes. The total incidence count on all sets with at least two active lines is \(O_k(h^{2k-2}q^{k-2})\): each line pair has \(O(q^{k-2})\) integer points by solving for two coordinates, and a set on \(j\ge2\) lines has \(j\le2\binom j2\). Thus each degree \(s\) supplies at least \(\gg_k q^{k-1}\) sets with exactly that active line, whenever \(q>C_k h^{2k-2}\) for a sufficient constant. All outsider sets have total \(o\) or a smaller constant times \(q^{k-1}\) by the same estimate. Finally no-active-line sets are \(\gg q^k\) by the union bound \(O_k(h^{k-1}q^{k-1})\) on sets on any active line (fix \(k-1\) coordinates); hence \(P_0\) also beats every outsider for a sufficiently large threshold constant. This proves \(q_0(h,k)=O_k(h^{2k-2})\).

## Improved two-line incidence in four points

Normalize \(A=\{0,a,b,D\}\) with \(0<a<b<D\) and gcd one. A relation in four coordinates is determined by the three coordinates \(v=(u_1,u_2,u_3)\) (indices after the zero); its three-coordinate norm is \(O(h)\), and it lies in the lattice \(L=\mathbb Z^3\cap(a,b,D)^\perp\), of covolume \(\|(a,b,D)\|\ge D\). If there are two independent active vectors \(v,w\), their cross product is a nonzero integral multiple of the primitive normal \((a,b,D)\), so \(D=O(h^2)\).

For any such \(A\), the *number* of all active lines is \(O(h^2/D)\). Indeed use the lattice \(L_0\) generated by these independent \(v,w\), whose fundamental parallelogram has diameter \(O(h)\) and area \([L:L_0]\operatorname{covol}(L)\). In each coset of \(L_0\) in \(L\), points in the \(O(h)\)-radius disk each anchor disjoint cells in an \(O(h)\)-radius enlarged disk. The number is \(O(h^2/\operatorname{covol}(L_0))\) per coset. Multiply by the index to get the desired bound. For a fixed \(D\) there are at most \(D^2\) normalized possibilities. Each has at most \(q^2/D\) copies among subsets of \([q]\): dilation by an integer \(g\) from 1 to \((q-1)/D\), then at most \(q\) translations. The full line incidence on sets with at least two independent active lines is consequently
\[
 \sum_{D\ll h^2} O(D^2)\,(q^2/D)\,O(h^2/D)
 = O(q^2 h^4).
\]
Use this instead of the generic incidence bound above, while retaining the uniform degree sectional lower bound and \(O(h^3q^2)\) plane-count errors. Each target degree has \(\gg q^3\) one-line witnesses and every outsider is less frequent when \(q>C h^4\), proving the improved four-point bound.

The geometry behind the cross-product diameter step is related to [Shin's rank-and-diameter work](https://arxiv.org/abs/2609.01690) and [Exact diameter compression](https://arxiv.org/abs/2610.02216); the argument here supplies a frequency bound via total active incidence, not a compression or an exact cutoff for \(k\ge4\). The \(k=3\) threshold uses Nathanson's rank-one cardinality classification also present in the source. No priority claim.


## Corollary: density regimes at the natural sparse scales in dimensions three and four

Using the constant \(C_k\) from [the growing-order density companion](../growing-order-collision-density-3809/theorem.md), the equivalent \(N_{h,k}(q)/\binom qk\sim C_kh^{k-2}/q\) holds for \(k=3\) when \(h\to\infty,\ h=o(q)\), and for \(k=4\) when \(h\to\infty,\ h^2=o(q)\). Indeed the sum of all primitive plane counts differs from the count of their union by at most total incidences on sets with at least two active lines. For \(k=3\) there are no such intersections in the strict simplex, and the single-plane errors total \(O(h^2q)\), versus main order \(h q^2\). For \(k=4\) the incidence error just proved is \(O(h^4q^2)\) and dominates individual-plane error \(O(h^3q^2)\); the main order is \(h^2q^3\). The corresponding error ratios tend to zero in the stated regimes. This concerns aggregate non-\(B_h\) probability and does not itself improve the most-frequent-size threshold above.
