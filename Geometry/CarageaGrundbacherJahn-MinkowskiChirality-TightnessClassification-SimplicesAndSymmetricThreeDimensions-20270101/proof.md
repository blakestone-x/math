# Tightness classification of the Minkowski chirality bounds: simplex reflection flags and the symmetric three-dimensional question

## 1. The exact questions and results

Caragea, von Dichter, Gottwald, Grundbacher, Jahn and Runge, *Minkowski chirality: a measure of reflectional asymmetry of convex bodies*, arXiv:2504.13013v1 (2025), J. Math. Anal. Appl. 557 (2026), 130287, DOI 10.1016/j.jmaa.2025.130287, introduce the chirality \(\alpha_j\) of a convex body. Their actual Section 7, first two open directions, asks for which dimensions and nontrivial reflection dimensions the universal upper bound \(n\) is tight on simplices (equivalently all bodies, by their Section 4), and whether the upper bound \(\sqrt3\) on point-symmetric bodies in dimension three is attained. See https://arxiv.org/html/2504.13013v1#S7 and the published PDF https://edoc.ku.de/id/eprint/36192/1/1-s2.0-S0022247X25010686-main.pdf .

We answer both tightness questions:

**Theorem A.** For \(n\ge2\) and \(1\le j<n\), the supremum \(s(n,j)\) of \(\alpha_j\) over \(n\)-simplices equals \(n\) if and only if \((n,j)=(3,2)\). In every other case it is uniformly strictly smaller than \(n\). In particular, for \(n\ge4\) one has the explicit bound
\[
     s(n,j)\le n-\frac1{200(n+1)n^2}.
\tag{1}
\]
For all convex bodies the same classification of tightness of the bound \(n\) follows using the source's Theorem 4.3 and its explicit refinement following that theorem. The known planar value \(s(2,1)=\sqrt2\) is the source's Theorem 1.2, not new here.

**Theorem B.** For every \(n\) and \(1\le k<n\), \(s(n,n-k)\le2k+1\). For \(n=2^r-1\), \(r\ge2\), one has the exact values
\[
                  s(n,n-k)=2k+1,\qquad 1\le k<r .
\tag{2}
\]
More generally, the rapidly separated Walsh-coordinate simplex flag has, in the limit, an explicit finite Fourier minimum (equation (13) below), giving lower bounds on all \(s(n,j)\) in those dimensions.

**Theorem C.** There is an absolute \(\gamma<\sqrt3\) such that every point-symmetric convex body \(K\subset\mathbb R^3\) satisfies
\[
                       \alpha_1(K)=\alpha_2(K)\le\gamma.
\tag{3}
\]
Thus neither of the source's symmetric three-dimensional bounds is tight, even as a supremum. We do not determine the optimal \(\gamma\).

Here tightness means equality of the supremum with the stated bound, not attainment by any nondegenerate body. Formula (2) at \(n=3\) supplies precisely the exception in Theorem A.

## 2. Containment radius on a simplex

Use the source's convention
\[
    R(K,L)=\inf\{\lambda>0: K\subset t+\lambda L
                                \text{ for some }t\},
   \qquad
    \alpha_j(K)=\min_{\dim U=j}R(K,\Phi_U K),
\]
where \(\Phi_U\) is Euclidean orthogonal reflection fixing \(U\) and negating \(U^\perp\). Inclusion allows translation, so the location of the reflection plane is immaterial. The minimum exists by compactness of the Grassmannian and continuity of containment, as in the source Proposition 3.4.

Put \(N=n+1\), \(E=\mathbf1^\perp\subset\mathbb R^N\), and use the regular simplex
\[
       T=\operatorname{conv}(v_1,\ldots,v_N),\qquad
       v_i=e_i-\frac1N\mathbf1.
\]
The vectors have sum zero, squared norm \((N-1)/N\), and \(\sum_i v_i v_i^\top=I_E\). If \(A:E\to E\) is linear, the barycentric coordinates of \(A v_l\) are
\[
       M_{il}=\frac1N+\langle v_i,A v_l\rangle.
\tag{4}
\]
Both row and column sums of \(M\) are one. In barycentric space \(\sum x_i=1\), a translate of \(\lambda T\) is exactly \(\{x_i\ge b_i\ \forall i\}\) where \(\sum b_i=1-\lambda\); conversely every such \(b\) describes one translate since the difference \(b-(1-\lambda)\mathbf1/N\) lies in \(E\). The optimum containment of \(AT\) occurs by taking \(b_i=\min_l M_{il}\). Thus
\[
                 \Lambda(A):=R(AT,T)=1-\sum_i\min_l M_{il}.
\tag{5}
\]
This holds also for an affine map with fixed translation by absorbing it into the allowed translate. The expression is continuous and convex in the linear map \(A\), as the negative of a sum of minima of affine functions. If \(A^2=I\), applying \(A\) to the translated inclusion shows \(R(T,AT)=R(AT,T)\). More generally the containment radius is invariant under simultaneously applying any invertible affine transformation to both bodies (with translations handled in the definition).

For any simplex \(K\), after translation write \(K=LT\), with \(L:E\to\mathbb R^n\) invertible. Using singular value decomposition, a reflection fixing any \(j\) left singular axes of \(L\) conjugates under \(L\) to the orthogonal sign involution \(R_S\) fixing the corresponding \(j\) right singular axes. Let \(u_1,\ldots,u_n\) be that orthonormal basis of \(E\), and let \(S\subset[n]\) have \(|S|=j\). Then
\[
       R_S=2\sum_{a\in S}u_a u_a^\top-I_E,\qquad
       \alpha_j(K)\le\min_{|S|=j}\Lambda(R_S).
\tag{6}
\]
This bound does not require the singular values to be distinct. Varying \(L\) varies its right basis over the compact orthogonal group.

## 3. The elementary abelian obstruction and explicit strictness

For orthogonal \(R\), Cauchy–Schwarz in (4) gives
\[
      M_{il}\ge-\frac{N-2}{N},\qquad
      \Lambda(R)\le N-1=n.
\]
Equality holds if and only if each row has an entry attaining this extreme lower bound. Equality of the vector inner product means \(R v_l=-v_i\). Since all vertices are distinct and \(R\) is invertible, this holds for all rows exactly when \(R\) maps the vertex set onto its negative, i.e.
\[
                    R=-\Pi|_E
\tag{7}
\]
where \(\Pi\) is a permutation matrix on the \(N\) vertices. If \(R^2=I\), the permutation is involutive: the standard action of \(S_N\) on \(E\) is faithful, as is seen by permuting the distinct \(v_i\).

Suppose every \(R_S\) in (6), for a fixed basis and a fixed \(1\le j<n\), had equality in (7). Given two different indices \(a,b\), choose a subset \(C\) of size \(j-1\) from the other \(n-2\) indices, possible exactly because \(1\le j<n\). The product \(R_{C\cup\{a\}}R_{C\cup\{b\}}\) is the diagonal sign flip on precisely the two axes \(u_a,u_b\) and, by (7), is a permutation restricted to \(E\). Choosing \(b=n\) and \(a=1,\ldots,n-1\) yields \(n-1\) independent commuting involutions: any nonempty product flips each of its selected \(a\)-axes, hence is not the identity. Consequently the permutations would generate a faithful elementary abelian subgroup of \(S_N\) of rank \(n-1\).

An elementary abelian 2-group \(G\) of rank \(r\) acting faithfully on \(N\) points has
\[
                              r\le\lfloor N/2\rfloor .
\tag{8}
\]
Indeed each orbit is a quotient \(G/H_i\) by a stabilizer, and because \(G\) is abelian its action on that orbit is regular. Write the orbit size \(2^{a_i}\); the corresponding quotient has rank \(a_i\). Faithfulness gives an injection \(G\to\prod_i G/H_i\), so \(r\le\sum_i a_i\); and \(a_i\le2^{a_i}/2\) for \(a_i\ge1\), also for \(a_i=0\) trivially. This proves (8).

For \(n\ge4\), \(n-1>\lfloor(n+1)/2\rfloor\), a contradiction. For every basis some \(R_S\) therefore has \(\Lambda(R_S)<n\). The minimum over finitely many \(S\) is continuous on the compact orthogonal group; its maximum is strictly below \(n\), and (6) proves a uniform gap over all simplices, including degenerating affine classes.

Here is the explicit quantitative version (1). Let
\[
     \delta=\frac1{200N n^2},\qquad
     \eta=\sqrt{2N\delta}=\frac1{10n}.
\]
Suppose all \(\Lambda(R_S)> n-\delta\). For each row \(i\), the excess of its minimum above \(-(N-2)/N\) is nonnegative, and the sum of these excesses is \(n-\Lambda(R_S)<\delta\). Hence there is an index \(l_i\) with
\[
                      \|R_Sv_{l_i}+v_i\|^2<2\delta.
\tag{9}
\]
Two distinct rows cannot have the same \(l_i\), because then the distance \(\|v_i-v_{i'}\|=\sqrt2\) would be less than \(2\sqrt{2\delta}<\sqrt2\). Thus \(i\mapsto l_i\) is a permutation, and by relabeling columns (9) gives a permutation \(\Pi_S\) with \(\|(R_S+\Pi_S)v_l\|<\sqrt{2\delta}\) for every column \(l\). Since the vertices are a tight frame, \(\|R_S+\Pi_S\|_{\rm op}\le\|R_S+\Pi_S\|_{\rm HS}<\eta\). Here and below permutations act restricted to \(E\).

For each \(a<n\), choose the two indicated sets \(C\cup\{a\}\) and \(C\cup\{n\}\). Their corresponding permutation product \(P_a\) is at operator distance less than \(2\eta\) from the pair sign flip \(D_a\). All these maps are orthogonal, so telescoping products gives \(\|P_a^2-I\|<4\eta\) and
\[
                   \|P_aP_b-P_bP_a\|<8\eta .
\]
Any nonidentity permutation restricted to \(E\) has distance at least \(\sqrt2\) from \(I\), since it moves some \(v_i\) by \(\sqrt2\), with \(\|v_i\|<1\). Likewise any two distinct permutations have distance at least \(\sqrt2\). As \(8\eta=0.8/n<\sqrt2\), the \(P_a\) are exactly commuting involutions. For a nonempty subset \(F\) of those indices,
\[
      \left\|\prod_{a\in F} P_a-\prod_{a\in F}D_a\right\|
          <2|F|\eta\le2(n-1)\eta<1 .
\]
The latter pair-sign product is a nontrivial sign involution at distance 2 from \(I\). Hence no nonempty product of \(P_a\) is identity. They generate a rank \(n-1\) elementary abelian subgroup, again contradicting (8). Thus some \(\Lambda(R_S)\le n-\delta\), establishing (1).

For \(n=3,j=1\), the equality case (7) entails that \(\Pi\) is a single transposition: the \(+1\)-eigenspace of \(-\Pi|_E\) has dimension equal to the number of transpositions in the involutive permutation. The fixed line of that reflection is consequently generated by a vector \(v_i-v_l=e_i-e_l\). Three such lines cannot be mutually orthogonal among four vertices: distinct differences are orthogonal only when their unordered endpoint pairs are disjoint, and there are at most two disjoint pairs. Thus not all three basis reflections can attain \(n\); the compactness argument following (8) proves \(s(3,1)<3\). The case \(n=2,j=1\) is already the source's sharp theorem \(s(2,1)=\sqrt2\). The outstanding case \(n=3,j=2\) is settled next.

## 4. A maximal face bound, and Walsh simplex flags

### Maximal face upper bound

Let \(K=\operatorname{conv}(x_0,\ldots,x_n)\) be any simplex. Among its \(k\)-dimensional simplex faces choose \(F=\operatorname{conv}(x_0,\ldots,x_k)\) of maximal \(k\)-volume. Write \(V\) for its tangent subspace and \(g\) for its centroid. For every other vertex \(x_l\), let its orthogonal projection to \(\operatorname{aff}F\) have barycentric coefficients \(\beta_i\) for \(0\le i\le k\). Each \(|\beta_i|\le1\): replacing \(x_i\) by this projected point gives oriented \(k\)-volume \(\beta_i\) times that of \(F\); this projected volume is at most the volume of the actual face formed by replacing \(x_i\) by \(x_l\), which is at most the chosen maximal volume. The same bound holds for face vertices themselves.

Reflect across \(g+V^\perp\), so the map is \(x\mapsto x-2(P_V(x-g))\). For \(x_l\notin F\), it changes its barycentric coefficients by \(2/(k+1)-2\beta_i\) on face indices \(0\le i\le k\) and by zero on the other indices. On a face vertex \(x_l\), the new coefficients on face indices are \(2/(k+1)-\mathbf1_{i=l}\), and all others zero. Therefore the row minima on face indices are at least \(-2k/(k+1)\) and those on other indices are nonnegative. Formula (5), which is valid in barycentric coordinates for any simplex and translated involution, gives
\[
                         \alpha_{n-k}(K)\le1+2k.
\tag{10}
\]

### Walsh flags

Suppose \(N=2^r\), \(r\ge2\). Index the \(N\) vertices by \(x\in G=(\mathbb Z/2\mathbb Z)^r\), and an orthonormal basis of \(E\) by the \(N-1\) nontrivial real characters \(w_\chi(x)=\chi(x)/\sqrt N\). The full orthogonal character basis includes the constant character, which is excluded from \(E\). Let \(D_t\) be the positive diagonal operator in any ordering of the nontrivial character basis with entries \(t^1,t^2,\ldots,t^n\) for \(t>1\), and \(K_t=D_t T\).

We compute its limiting chirality exactly. Any reflection in physical coordinates is \(B_t=I-2P_t\), with \(P_t\) an orthogonal projection of rank \(k=n-j\). Under \(D_t\), the conjugated involution is \(A_t=D_t^{-1}B_tD_t\). Hence the cost for that reflection is \(\Lambda(A_t)\), by affine simultaneous invariance and involutivity. Because each diagonal reflection commutes with \(D_t\), the minimum cost is at most the minimum cost of the finitely many sign-diagonal maps of that rank. Conversely, take any sequence \(t\to\infty\) and optimal reflections for \(K_t\); their \(\Lambda(A_t)\le n\) by (6). Formula (5) bounds every entry of the barycentric matrix \(M(A_t)\): every row minimum is at most \(1/N\) by the row sum, so the sum \(\sum m_i=1-\Lambda(A_t)\ge1-n\) implies each minimum is at least \(1-n-(N-1)/N\). The row sums then bound the maxima too. By the vertex tight frame (4), this bounds \(A_t\) in operator norm. In the diagonal character basis
\[
        (A_t)_{ab}=\mathbf1_{a=b}-2t^{\,b-a}(P_t)_{ab}.
\tag{11}
\]
For \(b>a\), boundedness forces \((P_t)_{ab}\to0\); symmetry of \(P_t\) gives the same for \(b<a\). Passing to a subsequence, \(P_t\) converges to an orthogonal projection \(P_*\) (the identities \(P_t^2=P_t\), \(P_t^\top=P_t\), \(\operatorname{tr}P_t=k\) pass to limits), necessarily diagonal with \(k\) entries one. The diagonal of \(A_t\) therefore converges to \(A_*=I-2P_*\).

For \(g\in G\), translation \(x\mapsto x+g\) permutes the vertices and acts on \(E\) by a diagonal sign map \(\chi(g)\). Write this map \(U_g\). The cost \(\Lambda\) is invariant under \(U_g A U_g^{-1}\), by permutation invariance of the reference simplex and simultaneous affine invariance. Averaging over \(G\) removes every off-diagonal entry, since distinct characters have zero average product. By convexity (5),
\[
                      \Lambda(A_t)\ge
          \Lambda\left(\frac1N\sum_g U_g A_t U_g^{-1}\right)
          =\Lambda(\operatorname{diag}A_t).
\tag{12}
\]
Continuity now shows the liminf cost is at least the cost of some sign-diagonal involution with \(k\) negative signs. Since the preceding subsequence argument applies to any sequence realizing a liminf, and all diagonal reflection costs are realized for every \(t\), the limit is exactly the minimum of those diagonal costs.

For a subset \(S\) of \(k\) nontrivial characters, the corresponding diagonal involution has barycentric entries
\[
 M_{xy}=\frac1N\sum_{\chi\in\widehat G}\chi(x-y)
              -\frac2N\sum_{\chi\in S}\chi(x-y)
        =\mathbf1_{x=y}-\frac2N\sum_{\chi\in S}\chi(x-y).
\]
All row minima are equal; hence
\[
 \lim_{t\to\infty}\alpha_{n-k}(K_t)
   =1+\min_{\substack{S\subset\widehat G\setminus\{1\}\\ |S|=k}}
                 \max\left\{2k-N,\ 
                       2\max_{g\in G\setminus\{0\}}
                                  \sum_{\chi\in S}\chi(g)\right\}.
\tag{13}
\]
For \(1\le k<r\), every set of \(k\) characters has a common nonzero kernel vector: each character is a linear functional over \(\mathbb F_2\) composed with \(a\mapsto(-1)^a\), so their common kernel has dimension at least \(r-k>0\). At that vector the character sum in (13) is \(k\), its maximum possible value. Since \(2k-N<2k\), formula (13) is exactly \(2k+1\). Together with (10), it proves (2) in every \(N=2^r\) and every \(1\le k<r\), and in particular supplies \(s(3,2)=3\). This completes the simplex classification in Theorem A.

## 5. Transfer to all convex bodies

This step is precisely the mechanism already supplied by the source, not a new Banach–Mazur stability theorem. Their Theorem 4.3 states that if \(\alpha_0(K)>n-\varepsilon\) for \(0\le\varepsilon<1/n\), then
\[
   \alpha_j(K)<s(n,j)
        \left(1+\frac{(n+1)\varepsilon}{1-n\varepsilon}\right).
\]
The discussion immediately following it combines the other case \(\alpha_0(K)\le n-\varepsilon\) with their general bound \(\alpha_j(K)\le\sqrt{n\alpha_0(K)}\). So if \(s(n,j)\le n-\delta\), choose any small positive \(\varepsilon<1/n\) with
\[
       (n-\delta)\left(1+\frac{(n+1)\varepsilon}{1-n\varepsilon}\right)<n.
\]
The two cases give a uniform bound strictly below \(n\) for every convex body. For instance \(\varepsilon=\delta/[4n(n+1)]\) works when \(0<\delta\le1\): \(1-n\varepsilon\ge3/4\), so the multiplicative excess is at most \(\delta/(3n)\) and the displayed product is less than \(n\). This applies (1) to every \(n\ge4\) and the compact gap to \(n=3,j=1\), and uses the source's known \(s(2,1)<2\). For \(n=3,j=2\), our simplices \(K_t\) prove the all-body supremum is at least 3, and the source's universal Theorem 1.1 gives the reverse bound. Hence the complete classification of tightness carries over exactly.

We exclude the trivial reflection dimensions \(j=0,n\) from Theorem A: point reflection has supremum \(n\) on simplices, and identity reflection has chirality identically one, both classical or immediate.

## 6. Point-symmetric three-dimensional bodies

By the source's Theorem 3.8, for an origin-symmetric body \(\alpha_1=\alpha_2\), and both are unchanged by polarity. Also allowing translation in the inclusion of one symmetric body into a dilated symmetric body cannot improve its scale: if \(K\subset t+\lambda L\), central symmetry also gives \(K\subset -t+\lambda L\), and midpoint averaging gives \(K\subset\lambda L\). Thus for the standard crosspolytope \(C=B_1^3\) and an involutive linear map \(R\), \(R(RC,C)=\|R\|_{1\to1}\), the maximum column sum of absolute values.

Let \(K=LC\) be any affine crosspolytope centered at zero. Again a physical reflection in principal axes conjugates by \(L\) to an orthogonal coordinate sign reflection in a right singular basis \(u_1,u_2,u_3\) of \(\mathbb R^3\). It suffices to test the three hyperplane reflections \(R_a=I-2u_a u_a^\top\). Every column of \(R_a\) is a Euclidean unit vector, so its \(\ell^1\) norm is at most \(\sqrt3\), with equality only if all three coordinate magnitudes are \(1/\sqrt3\).

We show it is impossible that all three \(R_a\) achieve \(\sqrt3\). Consider a unit vector \(u\) for which \(I-2uu^\top\) has a column with all three coordinate magnitudes \(1/\sqrt3\). If the column index is \(i\), the diagonal entry has \(|1-2u_i^2|=1/\sqrt3\), while the two off-diagonal magnitudes \(2|u_i u_l|\) are equal. Set
\[
       c=1/\sqrt3,\qquad a=(1+c)/2,\qquad b=(1-c)/2.
\]
The squared coordinate entries of \(u\), with designated coordinate \(i\), are therefore one of the two types
\[
         A:\ (a,b/2,b/2),\qquad B:\ (b,a/2,a/2)
\tag{14}
\]
up to permutation. Indeed the designated diagonal gives the possible square \(a\) or \(b\), the other squares are equal, and the squared coordinates sum to one (the off-diagonal magnitude condition is also consistent since \(ab=1/6\)). These types have a unique designated coordinate: in each case the other two squares are equal and distinct from it.

Suppose every column \(u_a\) of an orthogonal \(3\times3\) matrix had one of the types (14). Let \(p\) be the number of type A columns. For row \(i\), let \(m_i\) be the number of type A columns whose designated coordinate is \(i\), and \(l_i\) the number of type B columns whose designated coordinate is \(i\). Its squared row sum is
\[
 1=p\,b/2+(3-p)a/2
                 +m_i(a-b/2)+l_i(b-a/2)
   =\frac{3+m_i+l_i+c(3-2p+3m_i-3l_i)}4 .
\]
Since \(c\) is irrational, integer/rational coefficients yield separately
\[
          m_i+l_i=1,\qquad 3-2p+3(m_i-l_i)=0 .
\tag{15}
\]
Thus each row has exactly one designated coordinate. If any row has type A designated, the second equation forces \(p=3\); if any row has type B designated, it forces \(p=0\). Hence all columns have the same type and their designated coordinates are different.

For two of them, the three absolute products entering their dot product have values \(x,x,y\), where \(x=\sqrt{ab/2}=1/\sqrt{12}\), and \(y=b/2\) for type A or \(y=a/2\) for type B. We have \(0<y<1/2<2x=1/\sqrt3\). No choice of signs gives a zero sum: the first two signed terms sum to \(0\) or \(\pm 2x\), which cannot cancel \(\pm y\). This contradicts orthogonality. Therefore at least one principal reflection always has norm strictly below \(\sqrt3\).

Since the minimum of the three matrix operator norms is continuous in the orthonormal basis and the orthogonal group is compact, there is a uniform \(\gamma_C<\sqrt3\) for \(\alpha_1=\alpha_2\) over all affine crosspolytopes. Polarity gives the identical upper bound for all parallelotopes: the polar of a centered affine crosspolytope is a centered affine parallelotope and vice versa.

It remains to justify the uniform statement (3) for arbitrary symmetric bodies rather than merely the two classes. The classical extremal Banach–Mazur theorem used in the source's Section 7 is Grundbacher–Kobos, *On certain extremal Banach–Mazur distances in small dimensions*, arXiv:2407.08829v1, Theorem 1.2 (revised v2, *On Certain Extremal Banach–Mazur Distances and Ader’s Characterization of Distance Ellipsoids*, Theorem 2.4, https://arxiv.org/html/2407.08829v2#S2.Thmtheorem4; both actual versions checked): in three dimensions the extremal centrally symmetric bodies with distance \(\sqrt3\) to the Euclidean ball are exactly affine crosspolytopes and parallelotopes. The source's Theorem 4.2 gives \(\alpha_j(K)\le d_{BM}(K,B_2^3)\). Suppose there existed symmetric \(K_m\) with \(\alpha_1(K_m)\to\sqrt3\). Translate to center zero and select invertible \(L_m\) so that \(K'_m=L_m K_m\) has John ellipsoid the unit ball. John's theorem gives \(B_2^3\subset K'_m\subset\sqrt3 B_2^3\). By Blaschke compactness a subsequence converges in Hausdorff distance to an origin-symmetric full-dimensional body \(K_*\) in the same bounds.

Because all bodies contain the unit ball, uniform support convergence implies \((1-\epsilon_m)K_*\subset K'_m\subset(1+\epsilon_m)K_*\) with \(\epsilon_m\to0\). Since \(d_{BM}\) is affine invariant and multiplicatively continuous under these inclusions, and \(d_{BM}(K_m,B_2^3)\to\sqrt3\) by the squeeze above, \(d_{BM}(K_*,B_2^3)=\sqrt3\). Thus \(K_*\) is one of the two extremal classes by Grundbacher–Kobos.

Undoing \(L_m\) yields
\[
     (1-\epsilon_m)L_m^{-1}K_*
        \subset K_m\subset(1+\epsilon_m)L_m^{-1}K_*.
\]
The comparison of chiralities (source Theorem 3.5), or simply applying any optimal reflection of the middle comparison shape to these two sandwich inclusions, implies
\[
  \alpha_1(K_m)
       \le\frac{1+\epsilon_m}{1-\epsilon_m}
               \alpha_1(L_m^{-1}K_*)
       \le\frac{1+\epsilon_m}{1-\epsilon_m}\gamma_C.
\]
The last bound tends to \(\gamma_C<\sqrt3\), a contradiction. This proves (3), including a uniform supremum gap despite possibly unbounded condition numbers \(L_m\). Notice we did not assume that chirality is affine invariant; the sandwich and the uniform crosspolytope/parallelotope gap are essential.

## 7. Scope

The paper's explicit Section 7 asks two different tightness questions: the universal upper \(n\) on simplices and the possible tightness of \(\sqrt3\) in symmetric dimension three. We answer these as classifications of equality of suprema, not as formulas for every still-unknown optimum. The new ingredients are the row-minimum formula with exact equality, coordinate-reflection selection, elementary abelian subgroup obstruction, Walsh diagonal averaging, and three-dimensional orthogonality obstruction. The transmission to general convex bodies, the symmetry and polarity identities, the known planar sharp bound, and the extremizers of three-dimensional Banach–Mazur distance are all explicitly imported prior results. 

## Final verification receipt (Jan 1, 2027)
Root and all three independent research peers reconstructed the full proof, including the final common-character-kernel corollary, and reported cold HARD. The source's literal Section 7 and imported Theorems 3.5, 3.8, 4.2, 4.3 and following discussion were directly checked, as were the Grundbacher–Kobos v1 Theorem 1.2 and v2 Theorem 2.4. Fresh current searches found no exact matching result; live WRS 14,045 / AIRR 5,298 exact chirality aliases returned zero. Root fresh canonical own tree 1390e1357fbf21833d3f692bb8c21c24495ad36a broad chirality aliases returned zero. This is mathematical internal verification, not external peer review.

