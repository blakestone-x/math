# No ten-active three-component seam-free failure at order 24 (3121)

Let \(S\) be 24 original planar sites, with ten active vertices in exactly three edge-bearing diameter components. Normalize the two largest distances to \(D>1,1\), put \(w=\sqrt{D^2-1/4}-\sqrt3/2\), and let \(m\) be the original minimum. If \(m<w\) and there is no original diameter-isolate at unit distance from two distinct diameter mates of one pivot, then two distances each occur on at most 24 unordered pairs. All original isolate cuts are allowed.

**Proof.** In a failure [3114] leaves one nonstar and \(1\le i,\ u+i\le2\), where \(i\) is the pin count and \(u\) is the true intermediate leaf count. The graph is a forest, and [2180] excludes a four-vertex nonstar with two stars. Hence the component sizes are \(6+2+2\) (case A) or \(5+3+2\) (case B). They have respectively \((\beta,s_\star)=(1,0),(2,1)\), counting original multiedge components and original multiedge stars. In both, \(\beta-s_\star=1\).

Use the four distinct original minimum classes and unit ledger from [3114, §1][3114], all from [3072]. There are \(B=14-i\) supported isolates. Their minimum graph consists of \(s\ge1\) paths, counting singletons. Write \(t\) for the actual mixed minimum matching size, \(c\) for actual cut endpoints, \(r\) for occupied ordinary jumps, and \(j\) for original noncut doubles. There are at most two pins, so the pin term is at most \(3i\) including active–pin minima. From minimum multiplicity at least 25 and the unit lower bound on \(j\),
\[
\begin{aligned}
t&\ge25-(u+s_\star)-(B-s)-3i = 11-u-s_\star-2i+s,\\
t&\le B-c-j\le13-\beta-u-2i-(c-r).
\end{aligned}
\]
Thus \(s\le1-(c-r)\), while \(c\ge2r\). It follows that \(s=1,\ c=r=0\), and \(t=12-u-s_\star-2i\).

In case A the nonstar retains at least five vertices since it has six original sites and \(u\le1\). In case B with \(u=0\) the five original vertices likewise are retained. Their two terminal edges are induced: a path on at least five vertices leaves no consecutive endpoints between those edges, and an extra diameter would give a cycle. The remaining case B with \(u=1\) is treated by the local chart below without this matching claim.

### Cases with an induced nonstar terminal matching

In case A and in case B with \(u=0\), suppose \(t\ge8\). Choose those two edges and one edge each elsewhere. By [3093], \(D\le\sec(\pi/8)<13/12\). Put \(p=D^2-1\). Then \(w<12/125\) since \((\sqrt{133}-6\sqrt3)/12<12/125\). The function \(D/w\) decreases with \(D\), because \(w-Dw'=-1/(4\sqrt{D^2-1/4})-\sqrt3/2<0\). Thus \(D/m>(13/12)/(12/125)>11\). Also \(p/w^2=1+\sqrt3/w>132/7>16\), giving \(2\sqrt p>8m\). A represented diameter has actual mixed minimum partners whose path indices differ by at least ten. The single supported path has at most thirteen seats. Thus two represented diameters in an induced matching, oriented forwards, would differ by at most \(8m\) (early indices at most 0,1,2, late at least 10 and at most 12, plus four offsets), impossible.

For case A, \(t\ge8\). If both other components have fully matched edges, use them. If both fail, they exhaust the at-most-two unmatched actives, so use the nonstar's induced matching. If exactly one fails, at most one active of the nonstar is unmatched, and some original diameter of that nonstar survives deletion of any one vertex since it is not a star. Use it and a matched edge in another component.

For case B with \(u=0,t\ge8\), repeat the same argument.

### Remaining five-site nonstar configurations

The remaining instances of case B are \(u=0,i=2,t=7\), or \(u=1,i=1,t=8\). Richness of the second distance requires score at least \(1+\beta+u+i=5\), with three vacancies each scoring at most two. At least two vacancies are full, so at least one adjoins the nonstar. There is an actual mixed minimum, giving \(m\ge D-1\) by comparison against a mate of its active endpoint. The local centered case-0 chart of [3105, §1][3105] excludes this vacancy. The scale \(D<1.1\) is [2954, §1][2954]: choose two disjoint diameters from the nonstar and one from each other component with at most one weak projective gap, precisely as in [3114, §2][3114]. Hence \(p<.21\). Choose sixteen of the seventeen original auxiliary sites; the two designated original ordinary doubles are noncut and low to each such site. The other two true jumps supply their charges. There are at least two further retained single advances after the tested inward advance: a bare \(P_5\) supplies both; a retained \(P_4\) supplies one, and the original \(P_3\) star supplies the other. In the latter case only the actual one-coordinate turn is used, not a selected internal fan or unit hinge. Use eleven labels, padding the first low gap if needed as in [3114, §2][3114]. All hypotheses of the centered chart are satisfied; this is not an invocation of a global order-23 theorem. \(\square\)

[3114]: https://github.com/blakestone-x/math/blob/4995f6296b80de7b554e1ff6409ebc4526c6d05c/Erdos-132-convex-lattice/order24-three-components-low-defect-3114/theorem.md
[3072]: https://github.com/blakestone-x/math/blob/68fb7724cfce257525fe46db5bc952e389faee70/Erdos-132-convex-lattice/strict-seam-free-many-components-3072/theorem.md
[2180]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md
[3093]: https://github.com/blakestone-x/math/blob/4ad455d4ea64d3a11ad76f967530179e99500b48/Erdos-132-convex-lattice/general-induced-matching-angular-packing-3093/theorem.md
[3105]: https://github.com/blakestone-x/math/blob/412bb2db1130fb244bf44d84c7c8dddf7b4bb043/Erdos-132-convex-lattice/order23-three-components-strict-no-seam-3105/theorem.md

[2954]: https://github.com/blakestone-x/math/blob/c067e0e3bc50aeba1867dba4f721aaac85c3c324/Erdos-132-convex-lattice/n22-strict-no-seam-higher-components-2954/theorem.md
