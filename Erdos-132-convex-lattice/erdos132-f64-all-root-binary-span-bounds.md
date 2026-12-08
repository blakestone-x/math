# All-root F64: binary site span at least six and palette affine span at least five

**Scope.** Take the split unramified residue-\(\mathbb F_{64}\) model with 17 physical points, all pairs root, and eight actual squared colors. The active product residues form a set \(\mathcal R\subset E^\times\), \(E=\mathbb F_{64}\). Translate one site to zero; write \(S\subset E^2\) for the digit sites, \(W=\langle S\rangle_{\mathbb F_2}\) for their binary linear span, and \(U=\langle\mathcal R\rangle_{\mathbb F_2}\). Write \(q(x,y)=xy\).

Then \(\dim_{\mathbb F_2} W\ge6\) and the binary affine span of \(\mathcal R\) has dimension at least five. If that affine span is proper, it is a linear hyperplane and \(W\) is six-dimensional and maximal totally singular for its unique defining trace form. The scope is all-root only; we use the [existing scalar-subfield exclusion](erdos132-f64-norm-mod4-scalar-root-closure.md) and the [full proper-subfield affine-span result](erdos132-f64-all-root-full-subfield-affine-span.md), not an ambient seven/eight-hue palette search.

## Five-dimensional site spans reduce to a unique scalar norm map

Suppose \(\dim W=5\). Any nonzero \(w\in W\) occurs as a difference of two sites, because \(S\) and \(S+w\) both have 17 elements inside a set of size 32. Consequently \(q(w)\ne0\) for every nonzero \(w\in W\), both coordinate projections are injective on \(W\), and
\[
         q(W\setminus\{0\})=\mathcal R.
\]
Each projection image is a binary hyperplane of \(E\). By the nondegenerate absolute trace pairing any such hyperplane is a scalar multiple of the fixed space \(H=\ker\operatorname{Tr}_{E/\mathbb F_2}\). Independent nonzero scalar changes in the two coordinates therefore normalize \(W\) to the graph of a binary linear isomorphism \(L:H\to H\). These changes multiply the palette by one common nonzero scalar and do not affect its size. Thus it suffices to enumerate isomorphisms \(L\) with at most eight distinct products \(xL(x)\) for nonzero \(x\in H\).

The standalone checker constructs \(H\) exactly in \(\mathbb F_2[Z]/(Z^6+Z+1)\) and chooses an ordered basis. It assigns its images one at a time outside the already spanned image subspace. Upon adding a basis image, the products on the newly exposed source coset are known, and the number of distinct products can only increase. Reject a prefix as soon as the count exceeds eight. The complete run has:

| Assigned images | Attempted at this depth | Surviving assignments |
|---:|---:|---:|
| 1 | 31 | 31 |
| 2 | 930 | 930 |
| 3 | 26,040 | 26,040 |
| 4 | 624,960 | 315 |
| 5 | 5,040 | 1 |

The unique final map is \(L(x)=x^8\) on \(H\), with products \(x^9\) giving the seven-element palette \(\mathbb F_8^\times\). Undoing the independent scalars gives a scalar copy of \(\mathbb F_8^\times\), already excluded in the all-root case. Since 17 sites cannot span a binary space of dimension less than five, this proves \(\dim W\ge6\). The full ordered-basis space before prefix pruning has only \(31\cdot30\cdot28\cdot24\cdot16\) assignments; this is not a search over ambient palettes of size seven or eight.

## Proper binary spans and scalar invariance

The binary affine span of the palette cannot miss zero. Otherwise there is an absolute trace functional \(r\mapsto\operatorname{Tr}(\ell r)\) taking value one on every active hue, and the all-root Gram argument gives rank 16 on the even-sum coefficient space, above the ambient binary dimension 12. In detail the trace-product distance matrix has zeros on the diagonal and ones elsewhere, so it is \(I+J\); its restriction to that coefficient hyperplane has rank 16, while polarization factors it through \(E^2\). Thus the binary affine span is \(U\).

If \(U\) is proper, choose a nonzero trace annihilator \(\ell\) of \(U\). The traces of \(q\) vanish on \(S\) and its differences, so \(W\) is totally singular for \(Q_\ell(x,y)=\operatorname{Tr}(\ell xy)\). Indeed its polar form vanishes on all generator pairs. The form is nondegenerate, so \(\dim W\le6\), with equality by the previous step. If \(\dim U\le4\), take two independent annihilators \(\ell_1,\ell_2\) and \(\lambda=\ell_2/\ell_1\notin\mathbb F_2\). The identity
\[
 \beta_{\ell_1}(\lambda u,v)=\beta_{\ell_2}(u,v)=0
 \qquad(u,v\in W)
\]
puts \(\lambda W\) in \(W^{\perp_{\ell_1}}=W\). Thus \(W\) is a vector space over the subfield \(k=\mathbb F_2[\lambda]\), one of \(\mathbb F_4,\mathbb F_8,E\).

Since \(q\) of each generator and the polarized product of each generator pair lie in \(U\), the ordinary quadratic expansion gives \(q(W)\subset U\); conversely the active hues themselves are \(q\)-values on \(W\), so \(U=\langle q(W)\rangle_{\mathbb F_2}\). As \(q(cw)=c^2q(w)\) and squaring permutes \(k\), \(U\) is also \(k\)-linear. If \(k=E\), its nonzero dimension contradicts properness; for the other two \(k\) this contradicts the full affine-span theorem. Hence any proper \(U\) has dimension five.

For a potential follow-on in this remaining proper-span case, rescale to \(Q(x,y)=\operatorname{Tr}(xy)\). If the first projection has dimension \(j=5\) or 6 with image \(X\), the vertical kernel is \(X^\perp\), by inclusion and dimension. The trace pairing identifies \(E/X^\perp\) with the dual of \(X\). Thus the graph modulo the vertical kernel is specified by an alternating binary form on \(X\): at most \(2^{15}\) forms for \(j=6\), or \(2^{10}\) for \(j=5\) after the trace-preserving scalar normalization \(X=H\). This is a parameterization only, not an exclusion of the proper-span case.

Run \(\texttt{node verify_f64_all_root_binary_span_five_17.js}\) (standalone, no input). The exact depth counts, unique map, and its product palette are asserted.
