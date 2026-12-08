# Full proper-subfield affine spans in the split F64 all-root branch

Let a hypothetical 17-point eight-color configuration have a split unramified dyadic completion of residue \(E=\mathbb F_{64}\), and suppose **every pair is root**. Split normalization gives sites \((x_i,y_i)\in E^2\) with both digit projections injective, and active nonzero hues
\[
 \mathcal R=\{(x_i+x_j)(y_i+y_j):i<j\}.
\]
Then \(\mathcal R\) has full affine span over each of the proper subfields \(\mathbb F_4\) and \(\mathbb F_8\). In particular at least four distinct root residues are necessary. No assertion is made about the number of actual colors within a residue, a deeper layer, or the full sextic problem.

The [earlier relative-trace obstruction](erdos132-f64-split-subfield-obstructions.md) excludes a proper affine subspace missing zero over either subfield. For the all-root case its Gram argument is particularly direct: a relative trace scaled to take value one on the palette would give the nondegenerate rank-16 distance Gram form on the coefficient hyperplane of sum zero, whereas the split-coordinate ambient dimensions over \(\mathbb F_4,\mathbb F_8\) are 6 and 4.

It remains to consider a proper affine span containing zero, which is a proper linear space. For the \(\mathbb F_8\) case, such a nonzero space is a scalar \(\mathbb F_8\)-line in \(E\); exactly that scalar-line all-root branch is excluded by the [exact mono-product mod-four lifting theorem](erdos132-f64-norm-mod4-scalar-root-closure.md).

For the \(\mathbb F_4\) case let \(k=\mathbb F_4\), and suppose the palette belongs to a proper \(k\)-linear hyperplane. Write that hyperplane as the kernel of \(r\mapsto\operatorname{Tr}_{E/k}(\ell r)\) for some \(\ell\ne0\). Translate one site to zero and set
\[
 Q(x,y)=\operatorname{Tr}_{E/k}(\ell xy).
\]
For every site and every pair difference the value of \(Q\) is zero. Thus \(Q\) vanishes on the \(k\)-linear span \(W\) of the sites: its polar form is zero on all generator pairs, and each generator is singular. The polar form on \(E^2\) is nondegenerate by the trace pairing, so \(\dim_k W\le3\).

Both projections must have dimension at least three, since each contains 17 distinct digits and a \(k\)-space of dimension two has only 16 elements. Thus \(W\) has dimension three and is the graph of an invertible \(k\)-linear map \(L:E\to E\). But
\[
 B(x,y)=\operatorname{Tr}_{E/k}(\ell xL(y))
\]
is alternating, since \(B(x,x)=Q(x,L(x))=0\) for every \(x\). In dimension three over \(k\) an alternating form has even rank and is therefore singular. This contradicts nondegeneracy of the trace pairing and invertibility of \(L\). This last linear-algebra argument only needs split residue \(\mathbb F_{64}\) and all-root injectivity; unlike the scalar-line mod-four step, it does not require unramifiedness of the completion.
