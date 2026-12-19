# A numerical gap over the six-mark Minkowski diameter lower bound

Let $D_6(h)$ be the least diameter of an integer set of size six whose unordered $h$-term sums (allowing repetitions) are distinct. Write $C_6=\lim_{h\to\infty}D_6(h)/h^4$ for its leading constant. Then
\[
 C_6\ \ge\ \frac3{32}+\frac{9}{160\cdot31^4}.
\]
This is a uniform explicit gap, not a sharp value. It uses only facet centers, parity modulo twice a lattice, and the previously checked six-mark volume stability inequality. It needs no critical-lattice classification or shape sweep.

## Gap in the balanced polytope

Use raw balanced weights \(u_*=(0,0,1,1)\), with \(N_*=H(x_1,x_2)+H(x_3,x_4)\), \(H(a,b)=\max(|a|,|b|,|a+b|)\). Let \(K_*=\{N_*\le1\}\). Write its gauge as the maximum of the 36 pairwise sums \(q\) of the six signed edge normals of the two planar hexagon gauges, one from each plane. The midpoint of any fixed hexagon edge has its own normal value 1 and each other normal value at most \(1/2\) (check \((1,-1/2)\) and use hexagon symmetry). For each \(q\), take \(f_q\) consisting of half the appropriate edge midpoint in each plane. Then \(q(f_q)=1\), whereas \(q'(f_q)\le3/4\) for \(q'\ne q\). In particular all 36 normals are distinct actual facet normals.

Let \(\Lambda\) be \(K_*\)-admissible, so \(N_*(\lambda)\ge1\) for nonzero \(\lambda\in\Lambda\), and \(K_*/2+\Lambda\) is a packing. Choose one \(q\) from each of the 18 opposite facet pairs. Put \(\epsilon=1/30\), \(r=1/31\), and \(x_q=(1/2+\epsilon)f_q\). If the closed \(N_*\)-ball \(x_q+rK_*\) meets a packed translate \(\lambda_q+K_*/2\), then \(N_*(x_q-\lambda_q)\le1/2+r\), and \(\lambda_q\ne0\) because \(N_*(x_q)=1/2+\epsilon\). Consequently
\[
 q(\lambda_q)\le1+\epsilon+r,\qquad
 q'(\lambda_q)\le7/8+3\epsilon/4+r\quad(q'\ne q).
\]
The latter quantity is below one, so \(q\) is the unique facet normal with value at least one at \(\lambda_q\). Also \(\lambda_q\) is not zero modulo \(2\Lambda\): if \(\lambda_q/2\) were a nonzero lattice vector its norm would be at most \((1+\epsilon+r)/2<1\).

For two distinct chosen facet representatives \(q,q'\), the vectors \(\lambda_q\) and \(-\lambda_{q'}\) have distinct unique normals with value at least one, since \(q\ne-q'\). They cannot be equal. For every normal \(f\), at least one of \(f(\lambda_q)\), \(f(-\lambda_{q'})\) is bounded by \(7/8+3\epsilon/4+r\), while the other is bounded by \(1+\epsilon+r\). As \(7\epsilon/4+2r=457/3720<1/8\), the nonzero vector \((\lambda_q-\lambda_{q'})/2\) has norm strictly below one. Therefore \(\lambda_q,\lambda_{q'}\) cannot be congruent modulo \(2\Lambda\).

At most 15 of the 18 test balls can meet the packing, by the rank-four count \(2^4-1=15\) of nonzero classes modulo \(2\Lambda\). Thus at least three are completely uncovered. Their images in the torus are mutually disjoint as well as individually injective. To check this, the distances in the hexagon gauge between distinct edge midpoints are \(1,3/2,2\), with \(2\) only for opposite edges, by its six explicit midpoints. Distinct nonopposite chosen four-dimensional facet centers therefore satisfy \(1/2\le N_*(f_q-f_{q'})\le7/4\); the factor \(1/2+\epsilon=8/15\) gives test center distances in \([4/15,14/15]\). A lattice translation identifying points of two test balls would have norm at most \(14/15+2/31=464/465<1\), hence it would be zero, but their centers are farther apart than \(2r\), also excluding this. The image of \(K_*/2\) has volume \(\operatorname{vol}(K_*)/16=3/32\), since quotienting only identifies boundary points of the packing. Hence
\[
 \det\Lambda\ge 3/32+\delta,\qquad
 \delta=3\operatorname{vol}(rK_*)=\frac{9}{2\cdot31^4}.
\]

## Uniform transfer to other shapes

For the previously established critical-determinant reduction and volume stability, see the six-mark volume stability proof (batch 3975 in the research archive). For any compressed weights \(u=(0,s,t,1)\), write \(w=s+1-t\). The norm difference satisfies
\[
 |N_u(x)-N_*(x)|\le s|x_2|+(1-t)|x_3|\le w N_*(x).
\]
Thus multiplying any \(K_u\)-admissible lattice by \(1+w\) makes it \(K_*\)-admissible, and
\[
 \Delta(u)\ge \frac{3/32+\delta}{(1+w)^4}
 \ge 3/32+\delta-4(3/32+\delta)w .
\]
Here the last inequality is the tangent-line lower bound for \(x\mapsto(1+x)^{-4}\). If \(w\le2\delta\), as \(4(3/32+\delta)<2/5\) this gives \(\Delta(u)\ge3/32+\delta/5\). If \(w\ge2\delta\), the six-mark stability \(\operatorname{vol}(K_u)\ge3/2+w/10\) and Minkowski yield \(\Delta(u)\ge3/32+w/160\ge3/32+\delta/80\). These two cases prove the uniform bound, and endpoint compression transfers it to \(C_6\).


## Verification and scope

A separate cold audit reconstructed the parity and shape-transfer argument using one uncovered ball. The three-hole refinement was checked separately by enumerating the six doubled edge midpoints $(1,1),(-1,2),(-2,1),(-1,-1),(1,-2),(2,-1)$ with the exact integer hexagon norm and verifying the corresponding four-dimensional distance bounds. No simulation, classification of critical lattices, or claim of a sharp constant is used.
