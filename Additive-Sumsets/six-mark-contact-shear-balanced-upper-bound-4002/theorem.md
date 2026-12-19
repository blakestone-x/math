# Continuous contact-preserving shears improve the six-mark index-79 witness

**Theorem.** In the notation of batches 3975 and 4000, the balanced body has gauge \(N(x)=H(x_1,x_2)+H(x_3,x_4)\), \(H(a,b)=\max(|a|,|b|,|a+b|)\). Write \(\Lambda=\{x\in\mathbb Z^4:x_1+24x_2+4x_3+17x_4\equiv0\bmod79\}\). Its determinant is 79, and \(\Lambda/5\) is the witness in 4000. This witness is **not a local minimizer even at the fixed balanced shape**. A further balanced-shape admissible lattice gives
\[
 C_6 \ \le\ \frac{3787506930449277847}{31640625000000000000}
 =0.11970392274012533\ldots.
\]
This improves \(79/625=0.1264\) by about 5.30%. This is not an optimality claim. An optional primitive family realizes the leading bound asymptotically at every sufficiently large sum length.

## Why the direction exists and how to verify it

Write \(N(x)=\max_f f x\) over all 36 row forms obtained by adding a signed planar hexagonal form acting on the first block to one on the second. A contact \(x\in\Lambda\) has \(N(x)=5\). If one chooses any active form \(f_x\) for each of its finitely many pairs and engineers a strain \(E\) with \(f_xEx=0\) for every chosen pair, then every contact remains admissible under \(I+\epsilon E\). An integer nongeneric contact often has several active forms, so one must not assume smoothness, or require that every active form be preserved. All remaining lattice vectors have integral gauge at least six, so small operator norm of the strain also preserves admissibility there. In particular, if the selected rows \(E\mapsto f_x E x\) do not span the trace functional, one can choose a null direction with negative trace, proving nonoptimality of the witness. This is only a sufficient test for nonoptimality. More generally local minimality requires nonnegative trace on the cone of strains with \(f_x E x\ge0\) for every chosen pair, for every choice.

For the 4000 lattice there are 15 unordered contact pairs. Choose the following forms in lexicographic order of the representative \(x\) with first nonzero coordinate positive:
\[
\begin{array}{c|r}
x&f_x\\\hline
(0,1,1,3)&(0,1,1,1)\\
(0,4,0,-1)&(1,1,-1,-1)\\
(1,-3,-2,0)&(0,-1,-1,-1)\\
(1,-2,-1,3)&(0,-1,0,1)\\
(1,-1,3,-4)&(1,0,0,-1)\\
(1,0,4,-1)&(1,1,1,0)\\
(1,1,-2,-1)&(1,1,-1,-1)\\
(1,2,-1,2)&(1,1,0,1)\\
(2,-3,2,-1)&(0,-1,1,0)\\
(2,-1,-3,2)&(1,0,-1,0)\\
(2,1,2,-2)&(1,1,1,0)\\
(3,-2,0,-2)&(1,0,0,-1)\\
(3,-1,1,1)&(1,0,1,1)\\
(4,-4,-1,1)&(0,-1,0,1)\\
(4,0,-1,0)&(1,0,-1,0)
\end{array}
\]
Direct multiplication verifies \(f_x x=5\) and \(f_x E_1x=0\) for
\[
 E_1=\begin{pmatrix}-23&1&-92&-75\\-1&-24&75&-17\\0&-79&0&0\\79&79&0&0\end{pmatrix}.
\]
Its trace is \(-47\), so \(\det(I+\epsilon E_1)<1\) for all sufficiently small positive \(\epsilon\). All off-contact vectors remain safe there by \(N((I+\epsilon E_1)x)\ge (1-|\epsilon|\|E_1\|_N)N(x)\). Thus the index-79 witness is not even locally optimal.

## Exact stronger certificate

The same selected contacts admit a three-dimensional strain kernel. Taking a rational combination of kernel directions gives \(T=B/30000\), where
\[
 B=\begin{pmatrix}
28993&3087&-4423&-4242\\
-3087&25906&4242&-181\\
-79&-4345&29289&-3318\\
4345&4266&3318&32607
\end{pmatrix}.
\]
Verification does not rely on the exploratory computation that selected this combination. Directly, each listed \(x\) has \(f_xBx=150000\) (and \(N(Bx)=150000\)). Independently, an integer loop over \([-6,6]^4\) gives **330** nonzero vectors up to sign with \(N<5\) before imposing the congruence and zero after it; **15** congruence vectors up to sign have \(N=5\), precisely the displayed list; and **none** has \(N=6\). The box is exhaustive for these conditions since every coordinate magnitude is bounded by \(N(x)\). The unit norm body is the convex hull of the twelve embedded hexagon vertices; directly evaluating \(B-30000I\) on them gives maximum norm **8439**. Convexity then proves the induced norm bound globally. Thus every off-contact vector, having \(N(x)\ge7\), satisfies
\[
 N(Bx)\ge (30000-8439)N(x)\ge150927>150000.
\]
Hence \(T\Lambda/5\) is admissible. Exact integer determinant gives \(\det B=767090011230233488\). Its covolume is \((79/625)\det B/30000^4\), the rational above. [Batch 3975](../six-mark-volume-gap-and-diameter-bounds-3975/theorem.md) establishes that this balanced-shape critical determinant is a valid upper bound for the limiting diameter via shape continuity and the critical-determinant limit. This geometric proof already suffices for the leading constant; the lift below is separate.

## Optional primitive all-large-order family

Let \(C=BA\), with \(A\) from [batch 4000](../six-mark-explicit-index-79-upper-bound-4000/theorem.md). The vector \(y=(-1,-2,2,1)\) gives
\[
w=yC=(267867,-133963,-90296,135504),\qquad
J=\det\begin{pmatrix}y\\yC\\yC^2\\yC^3\end{pmatrix}=33503923107224952815335985434608.
\]
Take positive multiples \(m\) of \(J\), set \(Q=mC+I\), \(b=\det Q\), \(u=(0,0,1,1)\), and \(p=b(u-wQ^{-1})\). The four interior rows of the relation matrix are \(Q\); append the upper endpoint row \(-uQ+w\) and the row making column sums zero. Saturation follows as in 4000: at a prime dividing \(m\), \(Q=I\); at any other prime \(J\) is invertible, and a hypothetical rank-drop vector would be an eigenvector of \(C\) annihilated by \(w\), hence by all four cyclic rows. Projection/index comparison then gives primitivity. The weights are ordered for all sufficiently large \(m\), since \(p/b=u-y/m+O(m^{-2})\).

The relation order for a nonzero coefficient vector \(z\) is at least \(mN(Cz)-O(\|z\|_\infty)\ge (m-O(1))N(Cz)\), and \(N(Cz)\ge150000\) by the lattice witness. Choosing the next multiple of \(J\) past the required threshold for \(h\) gives \(m=h/150000+O(1)\). Thus \(D_6(h)\le(\det C/150000^4)h^4+O(h^3)\) with the same rational leading coefficient. The progression is large; there is no practical onset or exact first-collision claim for this family.

The [checker](check.cjs) reproduces the contacts, prohibited shell, exact determinants and cyclic rows. A separate cold audit reconstructed the inequalities and the primitive lift. Taken together, 4000 and this shear lower the repository upper bound by about 14.9% from \(9/64\); lower and upper still do not match.
