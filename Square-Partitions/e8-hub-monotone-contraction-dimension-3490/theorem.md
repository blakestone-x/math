# The E8 hub framework needs dimension at least fourteen to contract

December 17, 2026. Let \(E\) consist of the 240 roots of \(E_8\), normalized to norm one, and include the origin as a labeled hub. A monotone contraction preserves **every** old unit distance, makes no distance larger, and does not send any distance below one. It is nontrivial if one distance decreases.

**Theorem.** Every nontrivial monotone contraction of \(E\cup\{0\}\) has affine dimension at least fourteen. More precisely, in any dimension it must strictly contract at least six of the seven opposite diagonals in some cross facet of the \(E_8\) root polytope. The proof below is analytic after the exact 27-label monotone Gosset pattern exclusion in [G]. It is not a Gaussian profile comparison or an assertion of sharpness at fourteen.

## 1. Roots, shell pairs, and a changed cross

Write the roots in integral coordinates divided by \(2\sqrt2\): the ordinary roots have two nonzero entries \(\pm2\), and the half roots have eight entries \(\pm1\) of even sign parity. All dot products between distinct roots are \(1/2,0,-1/2,-1\). Upon translating the new hub to zero, write \(v_r\) for the new unit vector at \(r\). Thus new dots are at least the old ones and at most \(1/2\) for distinct roots. In the rest of the proof a **changed opposite pair** means an orthogonal old pair whose new dot is strictly positive.

Let \(\mathcal S=\{r+s:r,s\in E,\ r\cdot s=0\}\). Its elements, of norm \(\sqrt2\), have in integral coordinates the following forms:
(i) one entry \(\pm4\); (ii) four entries \(\pm2\); (iii) one entry \(\pm3\) and seven entries \(\pm1\) with odd sign parity. All rows of these forms occur: for (ii) split the support into two ordinary pairs; for (iii) use a \(+2\) in the direction of the high entry and one other signed \(2\), and flip the latter sign in the half summand. The two summands are orthogonal.

Coordinate permutations, even sign reversals, and reflections in half roots preserve \(E\). Indeed a reflection with nonzero intermediate root product \(\pm1/2\) subtracts or adds the half root, and direct sign counting changes an ordinary root into an even-parity half root or changes a half root into an ordinary root. Products \(0,\pm1\) give fixed roots or antipodes. These maps act transitively on \(\mathcal S\): for a row (iii) take the half root having its high sign and the opposite remaining signs, and reflect to the corresponding axial row (i). For a row (ii) reflect in an even-parity half root agreeing on three of its four positions to obtain (iii). At \(m=\sqrt2 e_1\) the constituent roots are exactly the fourteen vectors \(A_i^\pm=(e_1\pm e_{i+1})/\sqrt2\), \(1\le i\le7\), and each opposite pair \(A_i^\pm\) sums to \(m\). Thus every \(m\in\mathcal S\) gives precisely seven decompositions, forming a seven-dimensional cross; all nonopposite pair distances in it are one. These are supporting facets at the axial model and by transitivity at every \(m\).

There are 126 roots orthogonal to a given root, and hence \(|\mathcal S|=240\cdot126/(2\cdot7)=2160\). To see the count, root transitivity follows from the same operations (reflect an all-positive half root in a half root differing in two signs to obtain an ordinary root). For \(r=(e_1+e_2)/\sqrt2\), its orthogonal roots are the two signed difference roots in its first block, 60 ordinary roots in coordinates \(3,\ldots,8\), and 64 half roots with opposite first two signs.

In any given cross write the realized opposite pairs \(M_i\pm D_i\), with changes \(\delta_i\in[0,1/2]\). The vectors \(D_i\) are mutually orthogonal, nonzero, and perpendicular to all \(M_j\); their squared norms are \((1-\delta_i)/2\). The midpoint Gram is \(J/2+\operatorname{diag}(\delta_i)/2\). If there are \(k\) strictly positive entries and any zero entries, the midpoint rank is \(k+1\); if all seven are positive the rank is seven. Consequently an ambient affine rank at most thirteen allows no more than five positive entries in any cross.

We next show that a nontrivial contraction must have a cross with at least four changed pairs. If all old orthogonalities are preserved, use the signed orthonormal basis roots \((e_{2j-1}\pm e_{2j})/\sqrt2\), \(1\le j\le4\). Half-sums of the four signed basis vectors from any two blocks are ordinary roots. Their four unit contacts with those mutually orthogonal signed basis images determine them by norm saturation. A one-sign flip is another such root one unit away, forcing the two signs of that basis root to have antipodal images; every other root is a half-sum of four signed basis roots and is then pinned. Thus a nontrivial contraction changes some old orthogonal pair.

Every old orthogonal root pair occurs among the common \(+1/2\) neighbors of two ordinary roots \(r,w\) with \(r\cdot w=1/2\). For equal ordinary supports choose their common signed coordinate and pair it with two unused coordinates; for disjoint supports pair a signed coordinate of the first with each signed coordinate of the second. For an ordinary and a half root take their agreeing signed coordinate and two unused coordinates signed as in the half root. For two orthogonal half roots choose three of the four agreeing positions and use two pairs with a common position. After permutations/even sign flips the anchors are \((e_1+e_2)/\sqrt2,(e_1+e_3)/\sqrt2\). Their 27 common neighbors are \((e_2+e_3)/\sqrt2\), the ten \((e_1\pm e_j)/\sqrt2\) with \(j\ge4\), and the sixteen half roots beginning \(+++\). Subtracting \(c=(r+w)/3\) gives \(G_6=2_{21}\) at squared radius \(2/3\), exactly in the coordinates of [G]. The same projection works on the realized vectors from the fixed contacts with their anchors, and their pair distances give a monotone \(G_6\) contraction.

In the monotone \(G_6\) proof of [G], the verified Boolean clauses rule out any nontrivial pattern in which *every* opposite-pair star has at most three changed pairs; that proof's metric sign and line clauses hold here as well. Therefore some star in this nontrivial common link has at least four changes. Its five opposite pair sums, before projection to the link, all equal \(r+w-v\) where \(v\) is the center vertex of that star: after projection their sums are \(-(v-c)\) by the Gosset coordinates. They are among the seven decompositions of a single \(m\in\mathcal S\), proving the claim.

## 2. The half-root capacity bound

Argue by contradiction that the maximum number \(k\) of changed opposite pairs over all \(m\in\mathcal S\) is at most five. We have just shown \(k\in\{4,5\}\). Normalize a maximizing cross to \(m=\sqrt2 e_1\). Write \(C\) for its \(k\) changed indices and \(U\) for the unchanged indices. All unchanged midpoints equal one vector \(M\) of squared norm \(1/2\). The changed midpoints are \(M+q_i\) with mutually orthogonal \(q_i\perp M\), \(\|q_i\|^2=\delta_i/2\). This follows directly from the midpoint Gram above.

The 64 positive-first half roots are indexed by even sign words \(\sigma\in\{\pm1\}^7\). For one such root \(p\), its image \(y=v_p\) has product \(1/2\) with each matching \(v_{A_i^{\sigma_i}}\), and has nonnegative product \(t_i\) with the opposite \(v_{A_i^{-\sigma_i}}\). The values \(t_i\) for \(i\in U\) have a common value \(t\), since the midpoints there equal \(M\). Therefore
\[
 y\cdot M=\frac14+\frac t2,\qquad
 y\cdot q_i=\frac{t_i-t}{2}\ (i\in C),\qquad
 y\cdot D_i=\frac{\sigma_i(1/2-t_i)}2 .
\]
Using the mutually orthogonal displayed directions in the unit norm of \(y\), and completing the square on each changed axis, gives
\[
\begin{split}
1 &\ge 2(1/4+t/2)^2+
     \frac12\sum_{i\in C}\frac{(t_i-t)^2}{\delta_i}
      +\frac12\sum_{i=1}^7\frac{(1/2-t_i)^2}{1-\delta_i}\\
  &=1-3t+4t^2+
     \frac12\sum_{i\in C}
      \frac{\big[t_i-t-\delta_i(1/2-t)\big]^2}{\delta_i(1-\delta_i)} .
                                                               \tag{1}
\end{split}
\]
This is Bessel's inequality, so it remains valid even if these directions do not fill the ambient space. If \(t=0\), equality in (1) forces \(t_i=\delta_i/2\) at each \(i\in C\), and \(y\) has no other component. Call the half root **good**; its image is
\[
       v_p=\tfrac12\Big(M+\sum_{i\in C}q_i+\sum_{i=1}^7 \sigma_iD_i\Big).
                                                               \tag{2}
\]
If \(t>0\), any zero \(t_i\) with \(i\in C\) contributes to the last sum in (1), before its factor \(1/2\), at least \(2t\), since
\[
 \frac{[t(1-\delta_i)+\delta_i/2]^2}{\delta_i(1-\delta_i)}
 =\frac{t^2(1-\delta_i)}{\delta_i}+t+\frac{\delta_i}{4(1-\delta_i)}
 \ \ge 2t.
\]
Three such zero entries would contradict the upper bound \(6t-8t^2\). Thus a nongood half root has at least five positive entries among its seven \(t_i\)'s; a good one has exactly \(k\).

## 3. The nearest-cross graph and saturation

Join two members of \(\mathcal S\) if their old scalar product is \(3/2\) (so they are one unit apart). At the axial \(m\), the 64 neighbors \(n\) have integral coordinates \((3,\tau)\) where \(\tau\) has odd sign parity on the remaining seven entries. The seven decompositions of \(n\) use the ordinary root \(A_i^{\tau_i}\) and the positive-first half root with tail word \(\tau\) flipped at position \(i\). This follows by matching the high coordinate 3, which must be supplied by one ordinary and one half root, and then matching the second coordinate of the ordinary root. Their roots used in common with \(m\) are exactly the seven \(A_i^{\tau_i}\), one from each pair on either side. Thus the 448 possible entries \((p,i)\) in the preceding half-root lists occur exactly once as the pairs of these 64 neighboring crosses. The maximum \(k\) implies that at most \(64k\) of them are changed.

If \(k=4\), every half root must be good, since a nongood root contributes at least five. Choose two words differing in exactly two signs, at least one from \(C\). They are an old unit pair, but by (2) their realized squared distance is \(1-(\delta_i+\delta_j)/2<1\), a contradiction. Hence \(k=5\). In this case every half root contributes **exactly five** changed entries and every nearest cross \(n\) also has exactly five changed pairs. The nearest-cross graph is connected. For type (iii) a row is joined to the signed axial row at its high coordinate. For type (ii) pick any of its four signed positions, make this the high signed position of a type (iii) row, match the other three active signs, and choose the remaining signs for odd parity. This gives an edge and a path to the axial row at that position. Any two signed axial positions on distinct axes can therefore be joined via a type (ii) row, and the two signs on the same axis via a different axis. Thus every cross is saturated at five, by repeating the preceding exact counting at each cross.

## 4. Comparing counts of good nearest crosses

At an arbitrary saturated cross, normalized to \(m=\sqrt2 e_1\), put a mark on the four constituent roots belonging to its two unchanged opposite pairs. If a nearest cross \(n\) has its two unchanged pairs at positions \(i,j\), their realized pair sums are equal, because their midpoints have squared norm and mutual dot \(1/2\). Dotting these sums with the reference \(M\) shows that the two respective half roots have the same \(t\): the ordinary summands each have product \(1/2\) with \(M\), and a half-root product is \(1/4+t/2\). If this common \(t=0\), the indices \(i,j\) are the two old unchanged roles \(U\), and both shared ordinary roots are marked in both crosses. Otherwise the two roles belong to \(C\) and neither shared ordinary root is marked in both. Call the nearest edge good in the former case; the property is symmetric as it counts roots marked at both ends. Every good half root contributes exactly two occurrences of unchanged pairs in good nearest crosses. Each good nearest cross has exactly two such occurrences. Hence the number of good nearest edges at \(m\) is the number of good half roots there.

That number is at most ten. Indeed, if \(p\) is good and \(p'\) is another half root whose signs differ on the two positions \(J_0\), taking products with (2) gives
\[
    v_p\cdot v_{p'}=\frac12+\frac14
                        \left[-6t'+2\sum_{j\in J_0}t'_j\right],
                                                               \tag{3}
\]
where the primed quantities are those of \(p'\). To verify (3), insert the three displayed projection formulas for \(p'\) into (2); the signs differ at two positions and agree at five, and the unchanged entries all equal \(t'\). As both signs flipped at the two positions of \(U\) make a preserved unit contact, (3) forces \(t'=0\) for that flip. Thus for each of the five-position \(C\)-patterns that contains a good half root, both allowed \(U\)-patterns are good. Two different good \(C\)-patterns cannot differ in only one position: choosing \(U\)-patterns of the opposite parity gives an old unit contact that flips a changed axis, which (2) shortens. They cannot differ in two positions, by taking the same \(U\)-pattern and again using (2). Thus the good \(C\)-patterns are a binary code of length five and minimum Hamming distance three. The radius-one Hamming balls are disjoint, giving at most \(\lfloor32/6\rfloor=5\) patterns, or ten good half roots.

We obtain a contradictory global count. For each root \(r\), the induced nearest-cross graph of those crosses containing \(r\) is the graph on 126 roots \(s\perp r\) in which adjacency means \(s\cdot s'=1/2\): write their centers \(r+s,r+s'\). This graph is 32-regular. For \(r=(e_1+e_2)/\sqrt2\), its two difference roots have 32 neighboring half roots; a root supported on two of the last six coordinates has 16 neighboring ordinary roots and 16 neighboring half roots; a half root orthogonal to \(r\) has 16 neighboring ordinary roots and 16 neighboring half roots (the latter consist of 15 same first-sign pair choices with two outside sign flips and one opposite first-sign pair choice). This accounts for every vertex type.

The least adjacency eigenvalue is at least \(-4\). With adjacency \(A\), antipodal permutation \(P\), and true root Gram \(K\), on the odd subspace \(K=2I+A\) and on the even subspace \(K^{\circ2}=2I+A/2\). Both Grams are positive semidefinite (the second is the Gram of the tensor squares), proving the bound.

Write \(N_r\) for the number of crosses in which \(r\) is marked, and \(e_r\) for the number of nearest edges between two of these crosses. Separating the indicator of this marked set into its constant and orthogonal components in the 32-regular graph gives
\[
            2e_r\ge \frac{36}{126}N_r^2-4N_r,
       \qquad e_r\ge N_r^2/7-2N_r .
\]
All crosses mark four roots, so the mean of the \(N_r\) over the 240 roots is \(4\cdot2160/240=36\). Each good nearest edge is counted by exactly two of the \(e_r\)'s, and all other nearest edges by none. Consequently the average number of good nearest neighbors per cross is at least
\[
      \frac{\sum_r e_r}{2160}
        \ \ge\ \frac{240}{2160}\left(\frac{36^2}{7}-72\right)
        \ =\frac{88}{7}>10 .
\]
This contradicts the local bound. Thus the maximum \(k\) is at least six, and any such cross alone has rank fourteen by its midpoint and half-difference decomposition, as claimed.

[G] [The sharp contraction dimension of a mixed-radius Gosset configuration, 3480](https://github.com/blakestone-x/math/blob/67fbc41313c1aa6bdf9339479c3b2940c407eb8d/Square-Partitions/sharp-mixed-gosset-contraction-dimension-3480/theorem.md), §4 and its exact Boolean checker, theorem SHA-256 `5b8f5a332dc5aa0b510e69d8819a4c122acad8016f6f781e2c3dbd33ed6dfdf4`. Its separate rank-ten construction is not used. No standalone novelty or publication claim is made in this private freeze.
