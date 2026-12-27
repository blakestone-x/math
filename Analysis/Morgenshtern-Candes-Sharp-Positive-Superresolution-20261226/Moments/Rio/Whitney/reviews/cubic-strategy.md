# Third-order Whitney extension, finite supports and limits of random compression

The three TeX sections cubic-width.tex, cubic-infinite.tex and cubic-entropy.tex can be inserted in that order immediately after lower.tex of the Whitney manuscript. They compile together in the scratch directory width-check. The first two use a signed Gaussian kernel with compact support in a prescribed seminorm ball. The third gives sufficient conditions directly on a compact set. All statements below concern the operator norm on multilinear tensors.

## A limitation on compression and averaging

There is a precise obstruction to the following strategy for extending the sharp \(\sqrt{\log N}\) result to unrestricted Hessians. Split the collection of jets into a mean of pullbacks by random linear maps, extend the compressed data sample by sample in spaces of lower Gaussian width or with Hessians of small effective rank, then average. A common linear map for each sample is allowed to have arbitrary noncommutative correlations with the compressed operators. The obstruction even allows large random operator norms if the proposed bound is obtained by averaging the usual directional estimates in a common metric. It concerns the proof strategy. The hostile data themselves have bounded-cost extensions.

**Proposition.** For each \(d=2^m\) there are \(n+1=d(d+1)/2+1\) sites \(a_0,\ldots,a_n\in\mathbb R^d\) with diameter at most two and pairwise distances bounded below absolutely, and quadratic jets satisfying the normalized order-three Whitney inequalities, with the following property. Write \(A_i=D^2(P_{a_i}-P_{a_0})\). Suppose on a probability space
\[
                  A_i=\mathbb E\, T^* B_i T,\qquad 1\le i\le n
\]
for a common random linear map \(T\) into a Hilbert space of arbitrary dimension and random self-adjoint \(B_i\) there. Then
\[
  \mathbb E\left[\frac{\|T\|_{HS}^2}{d}\max_i\|B_i\|_{HS}\right]
                       \ \ge\ c\sqrt d.
\]
Only compressions to the range of \(T\) need be counted. In particular if \(\mathbb E\|Tv\|^2\le C|v|^2\) for every \(v\), representations with \(\|B_i\|_{\rm op}\le C\) and uniformly bounded rank \(k\) require \(k\ge c_C d\).

**Proof.** Take all \(m\)-fold tensor products of
\[
 I,\quad
 \begin{pmatrix}1&0\\0&-1\end{pmatrix},\quad
 \begin{pmatrix}0&1\\1&0\end{pmatrix},\quad
 \begin{pmatrix}0&1\\-1&0\end{pmatrix}.
\]
They are pairwise Hilbert–Schmidt orthogonal, real orthogonal matrices, and the symmetric products are those with an even number of skew factors. Their count is \((4^m+2^m)/2=n\). Denote them by \(U_i\). Thus \(U_i/\sqrt d\) are an orthonormal basis of the real symmetric matrices.

Take \(a_0=0\) and the \(n\) unit vectors consisting of \(e_j\) and \((e_j+e_k)/\sqrt2\) for \(j<k\). Mutual distances are at least \(s=\sqrt{2-\sqrt2}\). Set \(P_{a_0}=0\) and \(P_{a_i}(x)=c_0\langle U_i(x-a_i),x-a_i\rangle/2\), where \(c_0=s/4\). At sites a distance \(l\ge s\) apart the value, gradient and Hessian discrepancies are bounded by \(c_0l^2/2,c_0l,2c_0\). They are at most \(l^3/6,l^2/2,l\), respectively.

For any realization and any two vectors \(u,v\),
\[
       \sum_i|\langle U_i u,v\rangle|^2
           \le d\,\|u\otimes v\|_{HS}^2=d|u|^2|v|^2
\]
by Bessel. In an orthonormal basis of \(\operatorname{range} T\), apply this with \(u=T^*e_j,\ v=T^*e_k\) and sum to obtain
\[
               \sum_i\|T U_i T^*\|_{HS}^2\le d\|T\|_{HS}^4.
\]
Now
\[
 c_0nd=\sum_i\operatorname{tr}(U_i A_i)
   =\mathbb E\sum_i\operatorname{tr}(T U_i T^* B_i)
   \le\sqrt{nd}\,\mathbb E\left[\|T\|_{HS}^2\max_i\|B_i\|_{HS}\right].
\]
This proves the bound. The prescribed jets themselves extend with an absolute constant by multiplying each by a fixed smooth bump supported in the ball of radius \(s/3\) about its site. These supports are disjoint.

**Consequence for the width method.** If each \(B_i\) is bounded as a bilinear form by \(M(u)M(v)\) with \(M\le|\cdot|\) of width \(w\) in the sampled Hilbert space, then on the range of \(T\)
\[
 \|B_i\|_{HS}^2\le\|B_i\|_{\rm op}\|B_i\|_{\rm tr}
      \le\mathbb E\, M(G)M(\operatorname{sign}(B_i)G)
      \le\mathbb E M(G)^2\le w^2+1 .
\]
Use the orthogonal sign with arbitrary \(\pm1\) on the zero eigenspace, the spectral trace identity and the Gaussian Poincaré inequality, or its elementary Hermite proof. Hence the averaged Gaussian-width cost \(\mathbb E[(1+w)\|T\|_{HS}^2/d]\) cannot be \(O(\sqrt{\log N})\). The same obstruction applies directly to randomized low-rank approximation of Hessians with \(T=I\). Even approximate reproduction of the Hessians in operator norm with error at most \(c_0/2\) gives the same bound up to halving the constant. For this use \(\|U_i\|_{\rm tr}=d\) in the trace computation.

## Further positive evidence without rank control

If \(E\) is finite, the arbitrary-tensor portion of cubic-entropy.tex at \(p=3\), using degree-two jets and \(\delta(t)\equiv1\), gives a dimension-free \(C^{2,1}\) extension constant at most \(C\log^{3/2}(2N)\). Indeed the derivative bound of order three is uniform and the lower derivatives match with Taylor remainders \(O(L^j\rho^{3-j})\), \(L=\sqrt{\log(2N)}\). Integrating on a segment gives the Hessian bound. This uses only the Gaussian average of the nearest polynomial. It leaves one power of the logarithm between lower and upper.

A possible intermediate case is a purely normal Hessian field. Write \(H=F\oplus F^\perp\) with all sites in \(F\). Suppose the polynomial at \(a\) is \(\langle A_a z,z\rangle/2\), where \(z\) is the normal variable and \(\|A_a-A_b\|\le|a-b|\). For simplicity let \(F=\operatorname{span} E\), of finite dimension. For \(z\ne0\), a naive smoothing would average \(A_b\) at a nearest site \(b\) to \(y+|z|G_F\), where \(y\in F\). This has the right error and all \(y\)-derivatives but derivatives in the Gaussian width parameter \(|z|\) can cost \(\sqrt{\dim F}\). A valid repair is to use dyadic scales \(t\) with \(|z|\asymp t\) and a smooth scalar partition there. Yet consecutive nearest-site averages can differ far from \(E\) by amounts larger than \(t\). A second repair is to first extend \(A\) to a globally Lipschitz field. General Banach target Lipschitz extension incurs a factor of order \(\sqrt{\log N}\) and subsequent smooth convolution can then lose dimension in the zeroth and radial estimates. I do not treat this as a completed sharp result.

The rank obstruction above suggests that any successful sharp proof must exploit locality, or avoid the cost of simultaneously factoring the second derivatives by the same random seminorm. At scale \(t\), data differing by large nuclear norm but supported on points separated at that scale can be patched by disjoint radial bumps at small scales for free. What remains is to show how to localize these high-rank directions near the portions where the jets truly interact.

## Verification notes

The width kernel uses the nonnegative Ornstein–Uhlenbeck operator, whose wave equation has Euclidean unit speed in the Gaussian metric-weighted energy calculation. Multiplying the sinc multiplier by the Fourier transform of a smooth compactly supported probability gives arbitrary-order bounds when passage to an infinite-dimensional extension is needed. In the proof of Theorem w:hilbert the finite-dimensional restrictions must keep the same norm \(M\) on the separable part for the lower bound on the limiting distance. The orthogonal complement is handled separately. In the countable sharpness example the single-coordinate laws match degree three, as distinct from the order-two matching which suffices for the \(C^{2,1}\) lower bound. This makes the contradiction independent of the cubic Taylor term of any putative extension at zero.

I found no direct statement of the proposed cardinality enhancement in the arXiv, OpenAlex and Crossref results checked under Whitney extension in high dimensions, finite data, random methods, jet extension and cardinality. These searches were limited and do not establish priority. The manuscript's existing comparison with Chang, Carruth–Frei-Pearson–Israel and Johanis remains essential. Johanis already gives a general negative \(C^3\) theorem. The additional obstruction here is a quantitative entropy threshold even for one-point accumulation.
