# Batch 3095: induced diameter matchings force large minimum-path systems

Let a finite planar set have two greatest distances \(D>1\) and one, minimum \(m\), and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). Assume \(m<w\). Let \(P_1,\dots,P_s\) be disjoint paths of actual minimum edges, allowing singletons, with \(a_i\) vertices and \(B=\sum_i a_i\). Suppose \(K\ge1\) original diameter edges form an induced matching and each of their endpoints has a specified partner within distance \(m\) on one of the paths. Assume the original set has an induced diameter matching of size \(H\ge\max(2,K)\), possibly another matching. Write \(k_{ij}\) for the number of the \(K\) matched diameters assigned the unordered pair of paths \(\{P_i,P_j\}\), allowing equality. Set \(\theta=\pi/(2H)\) and \(C_H=(8\sqrt3/\pi^2)H\cos\theta\).

**Theorem.** A diagonal bucket \(k_{ii}>0\) forces
\[
 a_i>\sqrt3\cos\theta/\sin^2\theta-1.
\]
For \(i<j,\ k_{ij}\ge2\), necessarily
\[
 a_i+a_j+2>2\sqrt3\cos\theta\,\frac{\sin((k_{ij}-1)\theta)}{\sin^2\theta}
 \ \ge C_H(k_{ij}-1).
\]
If there are no occupied diagonal buckets, write \(e\) for the number of occupied unordered pairs and \(d_i\) for their degrees on the paths. Then
\[
 (s-1)(B+s)\ge\sum_i d_i(a_i+1)>C_H(K-e).
\]
For nonnegative weights on occupied pairs, not all zero, with each weighted degree at most one, one also has
\[
 B+s>C_H\sum_{i<j}\lambda_{ij}(k_{ij}-1).
\]
Consequently, along configurations with \(H\to\infty,\ B\le C H,\ K\ge\eta H\) for fixed \(C,\eta>0\), the number of paths satisfies \(s\ge\sqrt{2\eta H}-O_C(1)\).

**Proof.** Let \(\psi=\arccos(1/D)\). The \(H\)-edge induced matching gives \(\psi\le\theta\) by [3093]. Since \(p=D^2-1=D^2\sin^2\psi=w^2+\sqrt3 w\), we have \(m<p/\sqrt3\). For a diagonal bucket the path supplies a walk of length at most \((a_i-1)m\) between the two partners, whose distance is at least \(D-2m\); hence \(a_i+1\ge D/m>\sqrt3\cos\psi/\sin^2\psi\ge\sqrt3\cos\theta/\sin^2\theta\).

For \(i<j, k=k_{ij}\ge2\), orient those actual diameters towards \(P_j\). The perturbation bound of [3093] gives \((a_i+a_j+2)m\ge2D\sin((k-1)\psi)\): each true path's diameter is at most its seat count minus one times \(m\), and the four endpoint offsets total at most \(4m\). Divide by \(m<p/\sqrt3\). On \(0<u\le\theta\), the function \(G(u)=\cos u\,\sin((k-1)u)/\sin^2u\) decreases strictly. Indeed \((k-1)u<\pi/2\) and \(z\cot z\) decreases there, so \((k-1)\cot((k-1)u)\le\cot u\). Thus \((\log G)'(u)\le-\tan u-\cot u<0\). Evaluate at \(\theta\), and use \(\sin(v)\ge2v/\pi\) on \([0,\pi/2]\) and \(\sin\theta\le\theta\) for the bound \(C_H(k-1)\).

For \(k=1\) the weaker strict inequality \(a_i+a_j+2>C_H(k-1)\) holds directly. Add these over the occupied pairs, or add with weights and use the degree bound. In the asymptotic statement the diagonal estimate is quadratic in \(H\), so diagonal buckets cannot occur for large \(H\). Also \(s\le B\), \(e\le\binom{s}{2}\), and \(C_H\ge cH\) for an absolute positive \(c\). Thus \(\eta H\le K<\tfrac12s^2+O_C(s)\), yielding the claimed lower bound.

## Obtaining literal matched diameters from original minimum richness

Suppose the original diameter graph is a forest with \(h\ge3\) edge-bearing components, and the supported isolates' original minimum graph is exactly the union of the paths above. Assume the minimum occurs on more than \(n\) original unordered pairs. Let \(a\) count original actives, \(u\) the original suppressed true leaves (suppressed only to describe the visible word), \(s_\star\) the original multiedge stars, and \(i\) the original pins (diameter-isolates with no unit partner). Write \(\ell=|E(G)|-\operatorname{vc}(G)\) for the minimum graph \(G\) on pins.

One original diameter per component is an induced matching, so \(D\le\sec(\pi/(2h))\le 2/\sqrt3<1.16\). The bounds in [2221] apply in the original strict band. Original active-only minimum pairs contribute at most \(u+s_\star\): by [2787] they are consecutive sibling leaves, and the original word retains at most one true leaf at a pivot of a nonstar, or two in a multiedge star (see this count in [3072]). This part does not use the absence of selected seams. Supported-only minimum pairs contribute \(B-s\) by the hypothesis on the original minimum graph. All pin-touching minima, including active–pin pairs, contribute at most \(3i+\ell\) by [2221, part 2]. Thus the actual mixed pairs joining actives and supported isolates form a matching of size
\[
 t\ge a-u-s_\star+s-2i-\ell+1
\]
using \(n=a+B+i\). Every original diameter component without a fully matched diameter edge has at least one of the \(a-t\) unmatched actives. Choose an actual fully matched diameter edge from each remaining component. These give an induced matching of size
\[
 K\ge h-(a-t)\ge h-u-s_\star+s-2i-\ell+1.
\]
If \(K\ge1\), the theorem applies with \(H=h\), and the partners in its application are the actual supported minimum partners. No rare-distance count is transferred from a subset. The result constrains a specified path system; it does not claim its automatic existence or unconditional original minimum rarity.

[3093]: https://github.com/blakestone-x/math/blob/4ad455d4ea64d3a11ad76f967530179e99500b48/Erdos-132-convex-lattice/general-induced-matching-angular-packing-3093/theorem.md
[2221]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[3072]: https://github.com/blakestone-x/math/blob/68fb7724cfce257525fe46db5bc952e389faee70/Erdos-132-convex-lattice/strict-seam-free-many-components-3072/theorem.md
