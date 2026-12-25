# Marginal-uniform zero-error random exclusion codes: exact classical two-query dimension, qutrit separation, and sharp common classical–quantum asymptotic communication rate

**Internally reviewed mathematical result, 25 December 2026.** Exact v1 (25,259 bytes; SHA-256 `eec7bdecd9a245acd94d765e24d1cba942e89bd8727048b09ba1722eb9d6abbe`) passed two independent internal mathematical audits (director and Recovery4). V2 is status-only; mathematical text and prior scope unchanged. No external expert acceptance, peer review or Lean formalization is claimed. A precise distinction between two operational requirements in the random exclusion code model of Bae et al. The previously published dimension theorem about the full joint tensor-product table is accepted as prior, not contradicted. This manuscript addresses exact conditional *marginal* uniformity when Bob learns one query and only returns the answer to that query, as in the base random exclusion experiment. No free shared randomness or entanglement is allowed. All results are finite-dimensional mathematical statements, not physical-device claims.

## 1. Two different uniformity requirements

Fix \(n\ge2\) and integers \(m_1,\ldots,m_n\ge2\). Alice receives a word \(a=(a_1,\ldots,a_n)\) drawn from \(\prod_i [m_i]\). She sends one classical or quantum message, then Bob learns a query \(i\in[n]\) and outputs \(b\in[m_i]\). The required conditional probabilities are
\[
 \Pr(b\mid a,i) = \begin{cases}
 0,&b=a_i,\\
 1/(m_i-1),&b\ne a_i .
 \end{cases}
 \tag{1}
\]
All inputs and queries are required exactly, not merely on average. Define \(d_{\mathrm{cl}}\) as the least number of possible classical messages, allowing a stochastic preparation distribution and stochastic decoding conditioned on the received message and query. Define \(d_{\mathrm q}\) as the least complex Hilbert dimension of density-matrix preparations and one POVM for each query. Private randomness is allowed in these definitions; preshared randomness is not. Both minima exist because Alice may transmit the entire word classically. Classical protocols embed diagonally into quantum protocols, so \(d_{\mathrm q}\le d_{\mathrm{cl}}\).

The stronger joint-output problem asks for a *single* measurement of a vector \(b=(b_1,\ldots,b_n)\) such that, conditional on \(a\), it has exactly the full product law
\[
 C_{\mathrm{joint}}(b\mid a)=\prod_i\frac{\mathbf1_{\{b_i\ne a_i\}}}{m_i-1}.
 \tag{2}
\]
Taking its coordinate marginals proves (1). But (1) neither requires the queries' measurements to be jointly implementable nor specifies joint correlations of answers. Thus the implication cannot simply be reversed. In particular, even a classical protocol with all response words fixed can generate marginal uniformity while inducing correlated rather than independent joint answers.

The primary source, J. Bae et al., *Random Exclusion Codes: Quantum Advantages of Single-Shot Communication*, Phys. Rev. Research 8, 013171 (2026), DOI [10.1103/196j-lmzl](https://doi.org/10.1103/196j-lmzl), [arXiv:2506.07701v3](https://arxiv.org/html/2506.07701v3), defines the single-query protocol in §§II–III, then discusses zero-error uniformity in §V.2. Its explicit matrix in Eq.(16) is the joint product table \(A_3\otimes A_3\), with \(A_3=(J_3-I_3)/2\). Their exact dimensions 9 (classical) and 4 (quantum) pertain to this table. We preserve those exact conclusions. Here we compare them to the distinct requirement (1), which only prescribes the uniform conditional probabilities for the queried letter (the interpretation justified by the source's operational single-query description). We make no claim that their joint matrix rank calculation is erroneous.

## 2. Statements

Let
\[
 Q=\prod_{i=1}^n m_i,\qquad
 R=\prod_{i=1}^n\frac{m_i}{m_i-1},\qquad
 h=1+\sum_{i=1}^n(m_i-1).
\]

**Theorem 1 (finite lower bounds and exact classical pair formula).** In the marginal model (1),
\[
 d_{\mathrm{cl}}\ge h+1,\qquad
 d_{\mathrm q}\ge \lceil\sqrt h\rceil .
 \tag{3}
\]
For \(n=2,m_1=m_2=m\ge2\),
\[
 d_{\mathrm{cl}}(2,m)=2m .
 \tag{4}
\]
For the quantum pair model and \(m\ge3\), \(d_{\mathrm q}(2,m)\le m\). In particular
\[
 \boxed{d_{\mathrm q}(2,3)=3,\qquad d_{\mathrm{cl}}(2,3)=6.}
 \tag{5}
\]
The corresponding *joint* output table dimensions 4 and 9 are different, as in the credited source.

**Theorem 2 (sharp common information rate; finite heterogeneous bound).** Every protocol satisfying even zero error alone (not necessarily uniformity) has
\[
 d_{\mathrm q}\ge R,\qquad d_{\mathrm{cl}}\ge R.
 \tag{6}
\]
For (1), put \(r=\sum_i(m_i-2)\). If \(r>0\), set
\[
 K=\max(3,\max_i(m_i-1)),\quad
 \varepsilon=\frac1{4K},\quad
 k=\left\lceil \frac{64r}{\varepsilon^2}
                +\frac{8(\log Q+1)}{\varepsilon}+1\right\rceil .
\]
Then
\[
 d_{\mathrm q}\le d_{\mathrm{cl}}\le\min(Q,\lceil 2 k R\rceil).
 \tag{7}
\]
If \(r=0\), all alphabets are binary and the exact dimensions are \(Q=2^n=R\). Consequently, for any fixed common alphabet \(m\ge2\),
\[
 \boxed{\lim_{n\to\infty}d_{\mathrm q}(n,m)^{1/n}
  =\lim_{n\to\infty}d_{\mathrm{cl}}(n,m)^{1/n}
  =\frac m{m-1}.}
 \tag{8}
\]
Equivalently both optimal message lengths in bits (respectively log-dimension in qubits) are \(n\log_2(m/(m-1))+O_m(\log n)\), and neither can fall below \(n\log_2(m/(m-1))\). The upper bound realizes every conditional marginal exactly, not just asymptotically approximated.

For the joint table (2), by contrast, its ordinary rank is \(Q\), so classical dimension is exactly \(Q\) and quantum dimension is at least \(\sqrt Q\). For common \(m\ge3\), \(m/(m-1)<\sqrt m\); thus both joint requirements already have a strictly larger asymptotic exponent than either marginal requirement. This is a mathematical comparison established without assuming that the joint tensor-product ranks are always multiplicative.

## 3. The exact two-query classical dimension and the general simplex obstruction

Let \(\Delta^{(i)}\) be the standard probability simplex in \(\mathbb R^{m_i}\). The deterministic query outputs of a *given classical message* need not be deterministic labels: its conditional response distributions form a point \(z_j\) of the product
\[
 P=\prod_i\Delta^{(i)}.
\]
The preparations may mix these points with word-dependent weights; thus the classical model is equivalent to containment of all target points
\[
 x_a=\left(u^{(1)}_{a_1},\ldots,u^{(n)}_{a_n}\right)
 \in\operatorname{conv}\{z_1,\ldots,z_d\}\subset P,
 \qquad
 u^{(i)}_b=\frac{\mathbf1-e_b}{m_i-1}.
 \tag{9}
\]
Here \(e_b\) is the standard unit vector in the corresponding block. The per-block vectors \(u^{(i)}_b\) form a full-affine-dimensional simplex in \(\Delta^{(i)}\): they are the image of its vertices under the invertible affine contraction \(x\mapsto(\mathbf1-x)/(m_i-1)\). Hence the product target points affinely span \(P\), whose affine dimension is \(h-1\). At least \(h\) classical response points are necessary. Similarly any quantum protocol maps its trace-one Hermitian affine space of dimension \(d^2-1\) by the joint list of all measurement probabilities (not a joint outcome measurement) onto an affine space containing all \(x_a\), so \(d^2\ge h\).

Suppose a classical protocol used exactly \(h\) messages. Its response points would have to form a full-dimensional simplex inside \(P\). Its unique affine barycentric coordinate \(\lambda_j\) for each message \(j\) satisfies \(\lambda_j(x_a)\ge0\) by containment, and gives the compulsory preparation weight on that word. Select any two distinct query coordinates \(i\ne l\). Since every message has normalized response distributions, choose labels \(a_i^0,a_l^0\) such that its response probabilities at those two queries are strictly positive. Then, by the zero constraints of (1),
\[
 \lambda_j(x_a)=0\quad\text{whenever }a_i=a_i^0\text{ or }a_l=a_l^0.
 \tag{10}
\]
Indeed this follows by nonnegativity of all message probabilities and all response probabilities in the mixture (9). Fix the other input components. Affinity of the barycentric coordinate on the product implies for this two-coordinate grid the additive identity
\[
 \lambda_j(x_{a_i,a_l})
 =
 \lambda_j(x_{a_i,a_l^0})+
 \lambda_j(x_{a_i^0,a_l})-
 \lambda_j(x_{a_i^0,a_l^0})=0 .
\]
This holds for every fixed choice of the other inputs. Thus \(\lambda_j\) vanishes on the entire target set, which affinely spans \(P\). It must vanish everywhere in that affine hull, contradicting \(\lambda_j(z_j)=1\). Consequently \(d_{\mathrm{cl}}\ge h+1\), proving (3). This also explains why the classical marginal problem is not merely a nonnegative-rank factorization of the concatenated matrix: the response normalization for **every** query separately is essential.

For two equal alphabets, \(h+1=2m\). For sufficiency take a cycle of length \(2m\) in the complete bipartite graph with the left part and right part each identified with \([m]\), alternating left and right, so all vertices occur. For example its edges are pairs \((a,a)\) and \((a,a+1\bmod m)\) with residues \(0,\ldots,m-1\); they are distinct even when \(m=2\). Each of its \(2m\) edges is a message, yielding its left label at query 1 and right label at query 2.

Given input \((a,b)\), delete the left vertex \(a\) and the right vertex \(b\) of the cycle, and every incident edge. Any arcs between those deleted vertices have odd edge length because the deleted vertices lie in opposite parts. Therefore the remaining vertices form at most two paths each of **even** order, including the case of an empty path when deleted vertices are adjacent. Pair consecutive vertices along each path to obtain a perfect matching on all \(2(m-1)\) remaining vertices. Sample a matched edge uniformly among its \(m-1\) edges and send its index. Every allowed left and every allowed right label is output exactly once among the equally likely matching choices, and the deleted ones never occur. This gives (1) with \(2m\) messages. It proves (4) and for \(m=3\) the lower half of the classical dimension comparison.

## 4. Quantum pair construction, exact qutrit dimension

For each \(m\ge3\), in \(\mathbb C^m\) choose an orthonormal coordinate basis \((e_a)\) and a Fourier basis \((f_b)\), with \(|\langle e_a,f_b\rangle|^2=1/m\) for all pairs. Use their rank-one projective measurements for queries 1 and 2. For input \((a,b)\), let \(\Pi_{ab}\) be the orthogonal projector onto \(\operatorname{span}(e_a,f_b)^\perp\), and prepare the density operator
\[
 \rho_{ab}=\Pi_{ab}/(m-2).
\]
The span has dimension 2 since \(1/m<1\), so the normalization is valid and its trace equals one. For \(j\ne a\), project \(f_b\) orthogonally off \(e_a\) to get a residual vector of norm squared \(1-1/m\), whose squared overlap with \(e_j\) is \(1/m\). Thus
\[
 \langle e_j,\Pi_{ab}e_j\rangle
 =1-\frac{1/m}{1-1/m}=\frac{m-2}{m-1}.
\]
Its value at \(j=a\) is zero. By interchanging the orthonormal bases the same formula holds for every allowed \(f_j\), with zero at \(j=b\). Dividing by \(m-2\) verifies (1). For \(m=3\), the projector has rank one, hence the preparation is pure, and the general quantum rank lower bound (3) gives \(d_{\mathrm q}\ge\lceil\sqrt5\rceil=3\). This proves (5). For \(m=2\) zero error is simply perfect recovery of both input bits by complementing the unique allowed label, and (6) will give exact dimension 4.

The two query measurements in the qutrit example are not jointly measurable as sharp measurements unless they commute, which these mutually unbiased bases do not. We do not rely on this standard incompatibility assertion to prove the dimension separation: the credited lower rank bound for their joint table already rules out joint realization on a qutrit.

## 5. Quantum lower bound for all alphabets: zero error alone

We give the elementary information argument; the general random-access entropy mechanism is prior (A. Nayak, *Optimal lower bounds for quantum automata and random access codes*, FOCS 1999, DOI [10.1109/SFFCS.1999.814608](https://doi.org/10.1109/SFFCS.1999.814608), [arXiv:quant-ph/9904093](https://arxiv.org/abs/quant-ph/9904093), §§4–5), based on Holevo's theorem and the entropy chain rule. All logarithms in the proof are natural.

Take independent uniform inputs \(A_i\). For a candidate quantum protocol of Hilbert dimension \(d\), let \(B\) denote its cq output register, so \(I(A_1\cdots A_n:B)\le S(B)\le\log d\) by the standard Holevo information formula \(I(A:B)=S(\overline\rho)-\sum_a p_a S(\rho_a)\). Independence of the input coordinates and data processing (or strong subadditivity) give
\[
 I(A_1\cdots A_n:B)
 =\sum_i I(A_i:B\mid A_1\cdots A_{i-1})
 =\sum_i I(A_i:B A_1\cdots A_{i-1})
 \ge\sum_i I(A_i:B).
\]
Here \(I(A_i:A_1\cdots A_{i-1})=0\). Let \(Y_i\) be the classical output of query \(i\) when its POVM is applied to the same cq message (each is a separately considered channel; no need to measure all queries on one state). Data processing gives \(I(A_i:B)\ge I(A_i:Y_i)\). Zero error gives \(\Pr(A_i=Y_i)=0\); consequently for every output of positive probability the conditional support of \(A_i\) is contained in the \(m_i-1\) other labels. Thus
\[
 I(A_i:Y_i)\ge\log m_i-\log(m_i-1).
\]
Under (1) equality holds here, but is not needed. Combine to obtain \(\log d\ge\log R\). Classical protocols are a subset of diagonal quantum protocols, giving (6). The entropy argument is a standard adaptation of the cited prior, not a new information inequality.

## 6. Random response words and exact marginal uniformity

For a word \(a\), call a response word \(b\) compatible if \(b_i\ne a_i\) for all \(i\). Put
\[
 \mathcal V_a=\left\{(e^{(1)}_{b_1},\ldots,e^{(n)}_{b_n}): b\text{ compatible with }a\right\}.
\]
These are the vertices of the product of the \(m_i-2\) dimensional allowable faces of each query simplex, whose affine dimension is \(r=\sum_i(m_i-2)\). Their uniform average is exactly \(x_a\) from (9). If a fixed collection of deterministic response words has the property that \(x_a\) belongs to the convex hull of its compatible members for **every** \(a\), then it realizes the model (1). Indeed each response word is a deterministic classical message and the required convex coefficients give the word-dependent preparation probabilities. We now prove that a random collection suffices with the size in (7).

### 6.1 A uniform positive halfspace depth

Fix \(a\) and translate \(\mathcal V_a\) by its mean \(x_a\) to regard it as a set in its \(r\)-dimensional linear span; assume \(r>0\). Let \(X\) be uniform on this centered set. Any nonzero linear functional on that span has positive variance under \(X\), since its points span the space and their mean is zero. Write its value \(Y\) as the sum of independent centered scalar block values \(Y_i\), each uniform on a list of \(m_i-1\) real numbers (a binary-alphabet block contributes zero). Let \(v_i=\mathbb E Y_i^2\), \(v=\sum_i v_i>0\). Since the list is uniform, the maximal squared entry of \(Y_i\) is at most \((m_i-1)v_i\). Consequently \(\mathbb E Y_i^4\le(m_i-1)v_i^2\). Expanding the fourth power and using independence and zero means yields
\[
 \mathbb E Y^4
 =\sum_i\mathbb E Y_i^4+6\sum_{i<j}v_iv_j
 \le K v^2,\qquad K=\max(3,\max_i(m_i-1)).
\]
The standard \(L^1,L^2,L^4\) interpolation inequality (also directly Hölder) gives \(\mathbb E|Y|\ge v^{3/2}/\sqrt{\mathbb E Y^4}\ge\sqrt{v/K}\). Since \(\mathbb EY=0\), \(\mathbb E Y_+=\mathbb E Y_-=\mathbb E|Y|/2\), and by Cauchy–Schwarz,
\[
 \Pr(Y>0)\ge\frac{(\mathbb E Y_+)^2}{v}\ge\frac1{4K},
 \qquad
 \Pr(Y<0)\ge\frac1{4K}.
 \tag{11}
\]
Both strict signs have uniform mass; possible atoms at zero cause no difficulty. This is the required geometric depth of the exact marginal-uniform center.

### 6.2 A finite random convex-hull capture bound

Here is a self-contained sampling lemma. Let \(X_1,\ldots,X_k\) be iid copies of a centered, spanning random vector \(X\in\mathbb R^r\), \(r\ge1\). Suppose every nonzero linear functional has each strict sign with probability at least \(\varepsilon\). If zero is outside the (compact) convex hull of the samples, take its unique nearest point \(z\ne0\). For every \(j\), the variational inequality for nearest point gives \(z\cdot X_j\ge\|z\|^2\). Any convex representation of \(z\) uses only equality points with positive weights. They all lie in the exposed hyperplane \(z\cdot x=\|z\|^2\) of dimension \(r-1\). By Carathéodory's theorem, some subset \(J\) of at most \(r\) sample indices has \(z\) in its convex hull. Therefore \(z\) is also in their affine span and is orthogonal to all differences of chosen points. This means \(z\) is the orthogonal projection of the origin onto this affine span. In particular, conditional on the samples in any proposed fixed subset \(J\), its projection \(z_J\) is a fixed vector. If \(z_J=0\) it cannot witness failure. Otherwise all samples outside \(J\) must satisfy \(z_J\cdot X_j>0\), a condition of probability at most \(1-\varepsilon\) by (11). Independence conditional on the fixed subset gives a bound \((1-\varepsilon)^{k-|J|}\). Union over all subsets provides
\[
 \Pr(0\notin\operatorname{conv}(X_1,\ldots,X_k))
 \le\sum_{j=1}^r\binom{k}{j}(1-\varepsilon)^{k-j}.
 \tag{12}
\]
This also works if some sample points repeat or the hull is degenerate, because the nearest point and affine projection are unique and Carathéodory only uses the face dimension upper bound.

For \(k\ge64r/\varepsilon^2\), the right side is at most \(\exp(-\varepsilon k/4)\). Indeed \(k\ge2r\) and the binomial coefficients increase up to \(r\), so the sum is bounded by \(r(ek/r)^r e^{-\varepsilon(k-r)}\). The elementary inequality \(\log(ex)\le2\sqrt x\) for \(x\ge1\) gives \(r\log(ek/r)\le2\sqrt{rk}\le\varepsilon k/4\). Also \(\log r\le r\le\varepsilon k/4\) and \(r\le k/4\), using \(\varepsilon\le1\) and the stated size bound. Adding yields the claimed exponent. The conclusion concerns exact containment, not approximation.

### 6.3 Simultaneous containment for every input word

Draw \(N=\lceil2kR\rceil\) response words independently uniformly from all \(Q\) words. For a single fixed input \(a\), the probability of compatibility is \(1/R\), so the number of compatible draws is binomial of mean at least \(2k\). A usual binomial Chernoff bound gives probability at most \(e^{-k/4}\) of fewer than \(k\) compatible draws (since \(k\) is at most half the mean). Conditional on the compatibility flags, all compatible response words are still independent uniform elements of the compatible set, because the original response words were independent and each flag concerns only that same response word. Hence if at least \(k\) are present, their first \(k\) induce iid centered points from §6.1, and (12) and the choice of \(k\) bound the probability of failure to capture the exact center by \(e^{-\varepsilon k/4}\). Combining,
\[
 \Pr(x_a\text{ not captured})\le e^{-k/4}+e^{-\varepsilon k/4}.
\]
Union over all \(Q\) input words yields an upper bound \(Q(e^{-k/4}+e^{-\varepsilon k/4})<1\), because \(k\ge8(\log Q+1)/\varepsilon\) and \(\varepsilon\le1\). Thus there exists a fixed collection of at most \(N\) response words capturing every center exactly. Drop duplicates; this does not alter any convex hull. For each input independently choose convex weights realizing its center. Such weights may be taken rational by solving the finite linear system of rational coordinates with nonnegative variables and sum one (a nonempty rational polytope has a rational vertex). This is an exact classical encoding using private randomness on this fixed message set, not free shared randomness. Because sending the entire input word is also available, (7) follows.

If \(r=0\), every \(m_i=2\) and the unique compatible response word determines the input by complementing all labels. Transmitting that word realizes (1) in dimension \(Q\); (6) gives the matching quantum and classical lower. For fixed common \(m\ge3\), \(r=n(m-2)\), \(\log Q=n\log m\), \(k=O_m(n)\), so (7) is \(O_m(n)(m/(m-1))^n\). Together with (6) this proves (8) including the claimed additive logarithmic message overhead.

The substantially easier problem lacking exact conditional uniformity is equivalent classically (after replacing stochastic decoder outputs by a fixed allowed label per query and message) to total domination by response words in the direct product \(\prod_i K_{m_i}\). A response word covers a fraction \(1/R\) of all inputs. Standard random covering with \(N=O(R\log Q)\) suffices to hit every input's compatible set, and counting gives the matching exponent immediately. See also H. Vemuri, *Domination in direct products of complete graphs*, Discrete Applied Mathematics 285 (2020), 473–482, DOI [10.1016/j.dam.2020.06.015](https://doi.org/10.1016/j.dam.2020.06.015), [arXiv:1908.02445](https://arxiv.org/abs/1908.02445), for the graph-product context. No new support-only coding/covering technique or asymptotic information inequality is claimed. The content of §§6.1–6.3 is that the **stronger exact conditional marginal probabilities** cost only the same order of logarithmic overhead, by weighted convex hull containment instead of just hitting the compatible set.

## 7. Distinction from shared randomness and from the joint matrix

The exclusion-success objective without any exact conditional table constraint is linear in a strategy, so shared randomness cannot improve its best score at fixed dimension. This does not extend to the marginal-equality constraints (1), which could hold after averaging randomized strategies even if their individual branches are nonuniform. For example, in the two-trit case, suppose Alice and Bob share two independent uniform permutations \(\pi_1,\pi_2\) of the three labels. Alice finds a label absent from \(\{\pi_1(a_1),\pi_2(a_2)\}\) (choose the smallest absent label), sends that trit, and Bob on query \(i\) outputs its inverse image under \(\pi_i\). Zero error holds always. For fixed \(a\), the distribution of the output label given query \(i\) is invariant under permutations of the two allowed letters fixing \(a_i\): precomposition of the uniformly random \(\pi_i\) by such a permutation leaves the transformed word and transmitted label unchanged, but permutes the inverse image. Hence the allowed outputs occur equiprobably. Thus free shared randomness would permit dimension 3 rather than 6 for (1). Our no-shared-randomness model is explicit and matches the simple finite-message dimension question being considered.

The joint table (2) is a tensor product of the invertible \(A_m=(J-I)/(m-1)\) factors, of ordinary rank \(Q\). Its classical nonnegative rank is exactly \(Q\) by ordinary rank lower bound and trivial factorization. Its complex PSD rank is at least \(\sqrt Q\) since the real vector space of complex Hermitian matrices of size \(d\) has dimension \(d^2\). This directly proves the asymptotic contrast following (8). The source's joint two-trit exact rank4 is preserved; see its §V.2 Eq.(16) and the stated fidelity lower bound. We do not claim the exact quantum joint rank for arbitrary lengths or nonsquare alphabets.

## 8. Primary and other prior screening

The original REC task and its joint uniformity calculation are explicitly credited in §1. The exact He solution of probabilistic advantage and two-query qubit optimum, *Random exclusion: quantum advantage, optimal decoders and a GPT separation*, [WRS-P000309-v1](https://worldresearchstate.com/research/papers/WRS-P000309/v/1/), 30 November 2026, historical DOI [10.5281/zenodo.24666568](https://doi.org/10.5281/zenodo.24666568), is separate: directly inspected Theorems 1–4 cover classical-bit benchmark and all-length strict advantage, exact two-query one-qubit probability, and a hexagon decoder comparison. It does not give the distinct marginal-uniform dimension result. The standard Holevo/Nayak random access converse, MUB construction of coordinate/Fourier bases, Carathéodory's theorem, random covering, and product-graph domination context are prior methods credited above. The proposed new conclusions are the exact operational separation (5), the all-alphabet classical pair formula, the affine simplex obstruction, and exact marginal uniformity at the same asymptotic rate as zero error alone.

Direct World Research State catalog 25 December 2026 (12,447 papers / 12,637 versions) returned zero for “Bae random exclusion qutrit dimension” and “random exclusion code Holevo”; “random exclusion uniform marginal dimension” returned three unrelated papers on d-process correlations, contact clocks and majorization; “uniform exclusion code rate” returned one unrelated beta-polytope paper. Direct He exact source was inspected in the related Euclidean REC project. Exact internal repository search for source ID 2506.07701 gave no match at the checked commit; broader marginal dimension terms yielded only unrelated research packets. Conventional primary literature searches for random exclusion marginal uniform dimension, qutrit exclusion uniform, and rate/Holevo returned the source and separate dimension-bounded perfect-game literature, not the exact marginal theorem here. Ordinary graph covering and random-access entropy prior are explicitly credited. Screening is provisional, not exhaustive or external validation.

No claim is made about optimal finite quantum dimensions outside the cases explicitly stated, about quantum advantage at subleading asymptotic order, about approximate or noisy communication, or about actual hardware. The joint source theorem and marginal model should always be kept distinct.


## Internal review record

- Director independent cold audit, 2,247 bytes, SHA-256 `f36bdd7e59bae264e400369b458ba26d1b93ab4d0db512638c6bebf0490ac3e7`, `Bae-Marginal-Uniform-REC-Director-Independent-Cold-Audit-20261225.md`.
- Recovery4 independent cold audit, 7,173 bytes, SHA-256 `282de295e58425f3b1ceec37789564c41dc9e462c61193286c4312bd9712ee46`, `Bae-Marginal-Uniform-Exclusion-Independent-Recovery4-Cold-Audit-20261225.md`.
