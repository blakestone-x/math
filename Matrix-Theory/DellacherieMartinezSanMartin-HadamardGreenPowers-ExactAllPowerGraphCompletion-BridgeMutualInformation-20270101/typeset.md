# Exact transition-graph completion and Green-bridge entropy dynamics under Hadamard powers

Blake Stone — January 1, 2027

## Abstract

A 2006 paper of Dellacherie, Martínez and San Martín established that the entrywise powers \(U^{\circ a}\), \(a\ge1\), of an inverse nonsingular \(M\)-matrix are again inverse \(M\)-matrices, and explicitly asked how the Markov chain of the original potential is related to that of its power. We give an exact structural and infinitesimal answer in arbitrary finite dimension, with no symmetry, irreducibility or genericity assumption. For **every real \(a>1\)** the off-diagonal inverse support is the same: an arc \(i\to j\) is present if and only if \(j\) is reachable from \(i\) in the original directed transient graph and no third vertex separates all directed \(i\)-to-\(j\) paths. Equivalently, either the original arc exists or there are two internally vertex-disjoint directed paths. For symmetric supports this completes each biconnected block to a clique, leaving articulation separations unchanged. Moreover the entire evolution of every off-diagonal inverse entry admits an exact differential identity in terms of the mutual information between the first successor and the last predecessor of a random Green bridge, minus an explicit direct-edge term. A logarithmic differential bound proves that a positive transition cannot disappear at a finite power. Combining this with analyticity and the classical strict path-product large-power argument gives the exact all-power graph, along with exponentially accurate leading rates. This sharpens the eventual sign results of Johnson and Smith (2007), explicitly credited below. It is not a new proof claim for the original closure of the class of inverse \(M\)-matrices under Hadamard powers.

## 1. Statement

Let \(M\) be a real nonsingular \(M\)-matrix of size \(n\), i.e. \(M=sI-N\), \(N\) entrywise nonnegative, \(s>\rho(N)\). Its inverse \(U=M^{-1}\) is entrywise nonnegative. For \(a\ge1\) let
\[
 A(a)=U^{\circ a},\qquad M(a)=A(a)^{-1},\qquad
 w_{ij}(a)=-M(a)_{ij}\quad(i\ne j).
 \tag{1}
\]
We use \(0^a=0\) and \(0\log0=0\). The Dellacherie–Martínez–San Martín theorem [1, actual p.6, Theorem 2.2] gives that \(M(a)\) is a nonsingular \(M\)-matrix for every \(a\ge1\). In particular \(w_{ij}(a)\ge0\) and \(d_i(a)=M(a)_{ii}>0\).

Write \(\mathcal G\) for the directed graph with vertex set \([n]\) and arcs \(i\to j\) for \(i\ne j\) and \(M_{ij}<0\). Paths may always be taken simple. Consider the following condition for distinct \(i,j\):
\[
 \mathcal C_{ij}:\quad
 i\leadsto j\text{ in }\mathcal G,\quad
 i\leadsto j\text{ in }\mathcal G-\{k\}
       \ \text{for every }k\notin\{i,j\}.
 \tag{2}
\]
In particular for \(n=2\) the deletion condition is vacuous. A direct arc automatically satisfies (2). When no direct arc exists, by the directed vertex form of Menger's theorem, condition (2) is equivalent to the existence of two internally vertex-disjoint directed paths.

**Theorem 1 (exact all-power support and rates).** For every nonsingular real \(M\)-matrix as above, for every \(a>1\) and every \(i\ne j\),
\[
 \boxed{\quad w_{ij}(a)>0\quad\Longleftrightarrow\quad \mathcal C_{ij}.\quad}
 \tag{3}
\]
Thus all real powers strictly greater than one give the same directed support; no previously existing arc is lost. For every surviving arc,
\[
 w_{ij}(a)=
 \left(\frac{U_{ij}}{U_{ii}U_{jj}}\right)^a
        (1+O(\xi_{ij}^{\,a})),\qquad a\longrightarrow\infty ,
 \tag{4}
\]
for some fixed \(\xi_{ij}<1\) depending on the input. For each diagonal,
\[
 M(a)_{ii}=U_{ii}^{-a}(1+O(\xi_i^{\,a}))
 \tag{5}
\]
with \(\xi_i<1\). Consequently the embedded jump weight \(w_{ij}(a)/M(a)_{ii}\) of a surviving arc is asymptotic to \((U_{ij}/U_{jj})^a\), with exponentially small relative error.

Theorem 1 applies to reducible matrices and exact zero entries. For symmetric off-diagonal support the graph in (3) is precisely the block-clique completion: distinct vertices are joined iff they belong to a common biconnected block, with bridge edges counted as two-vertex blocks. In particular original tree or forest support is unchanged; that special result is known from [3] and is not claimed as new.

The following theorem describes the transition strengths at every intermediate power, not merely their signs or large-power limits. Use logarithmic power time \(t=\log a\), so \(a=e^t\). Throughout Section 2, write \(A=A(e^t)\), \(M=M(e^t)\), \(d_i=M_{ii}\), \(w=-M_{ij}\) for a fixed \(i\ne j\). The quantities on the right hand side are those of the **current** powered matrix.

For \(x=A_{ij}>0\), define a Green-bridge law \(T^{ij}\) on ordered pairs of vertices. For \(k\ne i\) and \(l\ne j\), put
\[
 \begin{aligned}
 p_k&=-M_{ik}/d_i,&q_l&=-M_{lj}/d_j,\\
 r_k&=p_k A_{kj}/x,& s_l&=q_l A_{il}/x,\\
 R_{kl}&=p_k q_l A_{kl}/x,& \tau&=w/(d_i d_j x),\\
 T_{kl}&=R_{kl}+\tau\,\mathbf1_{\{k=j,\;l=i\}} .
 \end{aligned}
 \tag{6}
\]
Here \(p_k,q_l\) need not separately be probability laws. We will prove that \(T\) is a probability distribution with marginals \(r,s\). Let
\[
 \mathcal I(T)=\sum_{k,l:T_{kl}>0}T_{kl}
                         \log\frac{T_{kl}}{r_k s_l}
 \tag{7}
\]
be its ordinary Shannon mutual information (natural logarithm). This is nonnegative, and vanishes iff \(T=r\otimes s\).

**Theorem 2 (exact Green-bridge differential law).** For every reachable ordered pair \(i\ne j\), as a function of \(t\ge0\),
\[
 \boxed{\quad
 \frac{dw}{dt}
 =d_i d_j A_{ij}\,\mathcal I(T)
 -\Psi(w,A_{ji}),\qquad
 \Psi(w,b)=
 w^2[(b+1/w)\log(b+1/w)-b\log b]\quad(w>0),\quad
 \Psi(0,b)=0 .
 \quad}
 \tag{8}
\]
The law \(T\) is exactly the joint distribution of the first successor and last predecessor of a random finite Green bridge from \(i\) to \(j\). At an absent reachable arc \(w=0\) the derivative is exactly the nonnegative mutual-information term. It is strictly positive iff
\[
 \operatorname{rank} A[N^+(i),N^-(j)]\ge2,
 \tag{9}
\]
where the neighbor sets are those of the current graph. In particular the derivative at \(a=1\) detects which missing edges appear to first order. Some edges satisfying (3) can have zero first derivative and arise at higher order; (3) does not require (9) at the original matrix.

No derivative formula is required for unreachable pairs: their off-diagonal inverse entries stay zero for all powers. Formula (8) is an exact probabilistic relation between the generators in the open question in [1]. It does not assert that the new chain is a deterministic time change or a pathwise thinning of the old one.

## 2. Green-bridge identity and no finite extinction

### 2.1. Positive Green series and bridge distribution

For any nonsingular \(M\)-matrix \(M\), write \(D=\operatorname{diag}(M_{ii})\), \(W=D-M\ge0\) with zero diagonal, and \(P=D^{-1}W\). Then \(\rho(P)<1\). Indeed \(h=M^{-1}\mathbf1>0\), since the inverse is nonnegative with positive diagonal; hence \(Ph=h-D^{-1}\mathbf1<h\), and similar scaling by \(h\) makes the row sums strictly less than one. In particular
\[
 A=(I-P)^{-1}D^{-1}
   =\sum_{\ell\ge0}P^\ell D^{-1}.
 \tag{10}
\]
Its \(i,j\) entry is positive iff \(j\) is reachable from \(i\), where vertices reach themselves by the empty path. Applying this to \(M(a)\) and noting that the entrywise zero pattern of \(A(a)\) is fixed shows that every powered graph has the same **reachability relation** as the original graph. This does not presume the desired arc support.

Every walk \(i=v_0,v_1,\ldots,v_L=j\) with \(L\ge1\) in the current graph has nonnegative Green weight
\[
 \frac1{d_j}\prod_{b=0}^{L-1} P_{v_b,v_{b+1}}.
\]
The sum of all such weights equals \(x=A_{ij}>0\). Dividing by \(x\) gives a genuine probability distribution on finite walks, with repeated vertices allowed. No stochastic row normalization of the nonsymmetric \(P\) is needed here. Alternatively conjugate by the positive \(h\) above: this gives a killed Markov chain, and the telescoping factors of \(h\) are constant over all walks with fixed endpoints, so the normalized bridge law is unchanged.

For walks of length at least two, the first successor \(k\ne i\) and last predecessor \(l\ne j\) have Green weight \(p_k A_{kl} q_l\). This follows by summing the interior walk \(k\leadsto l\) (including length zero) in (10); the last factor \(P_{lj}/d_j\) becomes \(q_l/d_l\). For the direct length-one walk the weight is \(w/(d_i d_j)\), and its first successor and last predecessor are \(j,i\). This proves exactly the joint law in (6).

The marginal formulas can also be checked algebraically. Since \(i\ne j\), the two identities \(MA=AM=I\) give
\[
 \sum_{k\ne i}p_kA_{kj}=x,\qquad
 \sum_{l\ne j}q_lA_{il}=x.
 \tag{11}
\]
For fixed \(k\), \(\sum_l q_lA_{kl}=A_{kj}-\mathbf1_{\{k=j\}}/d_j\). Thus the row marginal of \(R\) is \(r_k-\tau\mathbf1_{\{k=j\}}\), and similarly its column marginal is \(s_l-\tau\mathbf1_{\{l=i\}}\). Adding the direct atom gives the stated marginals exactly. In particular the formula is valid with zeros in \(A\), or with a singleton bridge support.

### 2.2. Differentiating the inverse

The entrywise derivative for logarithmic power time is
\[
 \dot A=A\circ\log A,\qquad \dot M=-M(A\circ\log A)M ,
 \tag{12}
\]
also at entries identically zero. Put \(f(z)=z\log z\). Expanding the two diagonal terms of the \(i,j\) entry gives
\[
 \frac{\dot w}{d_i d_j}
 = f(x)-\sum_k p_k f(A_{kj})
          -\sum_l q_l f(A_{il})+\sum_{k,l}p_k q_l f(A_{kl})
 =:E .
 \tag{13}
\]
All sums over \(k\ne i,l\ne j\) are finite. Whenever \(R_{kl}>0\), the marginal weights \(r_k,s_l\) are positive and
\[
 \log\frac{R_{kl}}{r_k s_l}
 =\log x+\log A_{kl}-\log A_{kj}-\log A_{il}.
\]
Using the just-computed marginals of \(R\) and its total mass \(1-\tau\), we obtain
\[
 \frac{E}{x}
 =\sum_{R_{kl}>0}R_{kl}\log\frac{R_{kl}}{r_k s_l}
       +\tau\log\frac{x}{A_{jj}A_{ii}} .
 \tag{14}
\]
The diagonal entries in this logarithm are positive. This identity has no undefined log at a zero entry: zero weights eliminate those summands.

If \(w=0\), then \(\tau=0\), \(T=R\), so (13)--(14) give \(\dot w=d_i d_j x\mathcal I(T)\). If \(w>0\), let \(R_*=R_{ji}\), \(r_*=r_j\), \(s_*=s_i\), \(c=p_j q_i/x=w^2/(d_i d_j x)>0\). Then
\[
 R_*=c A_{ji},\qquad \tau=c/w,\qquad
 \frac{r_*s_*x}{A_{jj}A_{ii}}=c .
\]
Replacing the \(R_*\) term in (14) by its \(T_*=R_*+\tau\) counterpart yields
\[
 \frac{E}{x}
 =\mathcal I(T)
  -[(R_*+\tau)\log(R_*+\tau)-R_*\log R_*]
  +\tau\log c.
\]
The \(c\log c\) terms cancel when \(R_*=c A_{ji}\), \(\tau=c/w\) are substituted. Multiplying by \(d_i d_j x\) proves (8), including the case \(A_{ji}=0\) by the convention \(0\log0=0\).

At \(w=0\), the nonzero row/column weights \(p,q\) in (6) pick exactly the respective neighbor sets. On that rectangle \(T\) is \(A\) scaled by positive diagonal weights and the scalar \(1/x\); scaling preserves rank. Since \(T\) is a normalized nonzero nonnegative matrix, it equals its independent product iff it has rank one. This proves (9).

### 2.3. No positive arc disappears

The matrices \(M(e^t)\) and \(A(e^t)\) are continuous, bounded on every finite interval, and differentiable with the stated derivative. Suppose for contradiction that a reachable weight \(w\) is positive at some finite time \(t_1\) and becomes zero at a later finite first time \(t_2\). It is positive on \([t_1,t_2)\). For all sufficiently late times in that interval \(0<w\le1\) and \(0\le A_{ji}\le B\) for a fixed finite \(B\). Elementary bounds on \(z\log z\) give
\[
 |\Psi(w,b)|\le C_B w(1+|\log w|)
   \qquad(0<w\le1,\;0\le b\le B).
 \tag{15}
\]
Indeed \(b+1/w\in[1,(B+1)/w]\), and \(b\log b\) is bounded on \([0,B]\). Nonnegativity of mutual information in (8) therefore gives
\[
 \dot w\ge-C_B w(1+|\log w|).
\]
On that late interval \(y=-\log w\ge0\) satisfies \(\dot y\le C_B(1+y)\), and hence is bounded up to \(t_2\) by Gronwall's inequality. This contradicts \(w\to0\). Thus a positive arc cannot disappear at finite time. This is a one-sided Osgood-type argument; it does not assume uniform strict negativity of the inverse off-diagonals.

For later use, \(w_{ij}\) is real analytic as a function of \(a\) on \(1<a<\infty\), since each positive scalar \(U_{kl}^a\) is analytic there, zero entries are identically zero, and the determinant is never zero by [1]. Therefore if a weight is positive for even one power \(a>1\), it is positive at **every** \(a>1\): otherwise a zero at \(a_0>1\) would, by analyticity and nonidentical vanishing, have an earlier strictly positive value in \((1,a_0)\), contradicting the no-extinction result. Original positive arcs persist from \(a=1\) by the same differential estimate. This analytic upgrade is important: eventual signs alone, without no-extinction, would not show (3).

## 3. Strict path products and the exact graph

### 3.1. Separating vertices give permanently absent arcs

For an arbitrary index \(k\), the complement \(F=[n]\setminus\{k\}\) has principal submatrix \(M[F,F]\) a nonsingular \(M\)-matrix. The inverse block identity (Schur complement of the scalar \(A_{kk}>0\)) is
\[
 A[F,F]-A[F,k]A[k,F]/A_{kk}=M[F,F]^{-1}.
 \tag{16}
\]
By (10) applied to the principal submatrix, its \(i,j\) entry for distinct \(i,j\in F\) is positive iff there is a directed path \(i\leadsto j\) in the graph with \(k\) deleted. In particular, in the original matrix,
\[
 U_{ij}\ge U_{ik}U_{kj}/U_{kk},
\]
with equality iff there is no such path. This is the classical path-product inequality and its exact graph interpretation. If the deletion condition in (2) fails, that equality survives raising every entry to any positive power \(a\), and (16) applied to the powered inverse implies that there is still no path avoiding \(k\), hence no direct \(i\to j\) arc. An originally unreachable pair remains unreachable by (10). This proves the zero direction of (3) for every \(a\ge1\).

It also shows directly the classical special implication from a path-product equality to a zero inverse entry, discussed in [2, Lemma 1 and path-product analysis]. We use it here as an antecedent, not as a new claim.

### 3.2. Surviving pairs: dominant direct entry for large powers

We detail the standard normalized path-product large-power mechanism [2, Theorems 3--4]; the new use of (8) is to transfer that asymptotic sign to the entire range \(a>1\).

Let \(h=U\mathbf1>0\), \(D_h=\operatorname{diag}(h_i)\), and set
\[
 \widetilde M=D_h^{-1} M D_h,\qquad
 \widetilde U=D_h^{-1}UD_h,\qquad
 H=\widetilde U\,\operatorname{diag}(U_{ii})^{-1}.
 \tag{17}
\]
The row sums of \(\widetilde M\) are positive. Its embedded jump matrix \(\widetilde P\) in (10) is substochastic with every row sum strictly smaller than one. Thus \(H\) is the matrix of hitting probabilities of this killed chain, including \(H_{ii}=1\). Indeed the number of visits at \(j\) starting from \(i\) factors by the probability of first reaching \(j\) and the expected number of visits starting at \(j\), by the strong Markov property; (10) has an extra \(1/\widetilde M_{jj}\) factor in both entries and it cancels. Every distinct-pair hitting probability is bounded by the largest row sum of \(\widetilde P\), so for some \(\rho<1\)
\[
 0\le H_{ij}\le\rho\quad(i\ne j),\qquad H_{ii}=1 .
 \tag{18}
\]
If \(\rho=0\), the graph consists only of isolated vertices and all the results follow directly from the diagonal inverse. Otherwise take \(0<\rho<1\).

Positive diagonal scaling preserves the exact sign/equality of path-product inequalities. If (2) holds for \(i,j\), write \(b=H_{ij}>0\). Then
\[
 H_{ik}H_{kj}<b\qquad (k\notin\{i,j\}).
 \tag{19}
\]
All path-product inequalities \(H_{uv}\ge H_{uz}H_{zv}\) hold, including repeated endpoints, by (16) for distinct triples and trivially for repetitions by (18).

Consider a walk \(v_0=i,v_1,\ldots,v_L=j\), \(L\ge2\), in the graph of positive entries of \(H\) excluding the diagonal. Its path product is \(B=\prod_{\ell=1}^L H_{v_{\ell-1}v_\ell}\). It is at most \(\rho^L\). Moreover if \(v_1\ne j\), by iterative path-product inequalities on the tail,
\[
 B\le H_{iv_1}H_{v_1 j}<b.
\]
If \(v_1=j\), the remaining walk returns from \(j\) to \(j\) using at least two off-diagonal edges (there are no loops); hence \(B\le b\rho^2\). Therefore for some \(0<c<1\), depending only on the input and pair, every such walk has \(B\le cb\). Choose a fixed \(a_0>1\) with \(n\rho^{a_0}<1\). The off-diagonal part \(B_a=H^{\circ a}-I\) has norm less than one for \(a\ge a_0\), and
\[
 (H^{\circ a})^{-1}=I-B_a+B_a^2-\cdots .
\]
For the given pair, the absolute magnitude of the terms of length at least two is bounded by the sum over all those walks of \(B^a\). Splitting the exponent at \(a_0\) gives the bound
\[
 \sum_{L\ge2}\sum_{\text{walks}} B^a
 \le (cb)^{a-a_0}
         \sum_{L\ge2}n^L\rho^{La_0}
 =O((cb)^a).
 \tag{20}
\]
This proves
\[
 -(H^{\circ a})^{-1}_{ij}
 = b^a(1+O(c^a))
\]
and in particular strict positivity for all sufficiently large \(a\). For a diagonal entry the same expansion shows
\((H^{\circ a})^{-1}_{ii}=1+O((\rho^2)^a)\), since the first-order off-diagonal part has zero diagonal and walks of length at least two have a geometrically summable bound.

Because
\[
 U^{\circ a}
  =D_h^a H^{\circ a}\operatorname{diag}(U_{jj}/h_j)^a ,
\]
the inverse entry is multiplied by the positive factor
\((h_i/(U_{ii}h_j))^a\). For \(i\ne j\),
\(b h_i/(U_{ii}h_j)=U_{ij}/(U_{ii}U_{jj})\).
This proves (4) and (5) with exponentially declining relative error. By the analytic no-extinction conclusion in Section 2.3, positivity for sufficiently large powers implies positivity at every \(a>1\). Combined with Section 3.1 this completes Theorem 1.

The proof of the large-power assertion is an elementary all-entry variant of the normalized path-product estimates of [2]. The crucial distinction of our result is the no-extinction transfer through **every finite real power** and the exact graph-independent-of-weights classification, not the idea of dominant path products for large powers.

## 4. Consequences and explicit examples

### 4.1. Complete graph algorithm and idempotence

For a given directed graph \(\mathcal G\), compute its reachability relation and the reachability relations of each of the \(n\) vertex-deleted directed graphs. For distinct \(i,j\), insert \(i\to j\) iff all the conditions in (2) hold. A simple breadth-first implementation takes polynomial time (e.g. \(O(n^2(n+m))\) on a graph with \(m\) arcs). No real matrix data beyond the original zero pattern are needed, and the classification is independent of all positive rates or killing weights.

Call this completion \(C(\mathcal G)\). Every directed graph is realizable as the off-diagonal support of a nonsingular \(M\)-matrix, for example take negative unit off-diagonals on its arcs and sufficiently large equal positive diagonals. Equation (1) gives the semigroup property
\[
 (U^{\circ a})^{\circ b}=U^{\circ (ab)} .
\]
Applying Theorem 1 twice for \(a,b>1\) shows \(C(C(\mathcal G))=C(\mathcal G)\). Thus this particular directed vertex-connectivity completion is idempotent. It is also extensive directly from condition (2), and monotone under adding arcs because each reachability condition is monotone.

For symmetric supports identify bidirectional edges with undirected edges. Menger's theorem gives that any nonadjacent pair surviving deletion of every third vertex belongs to a common biconnected block; every original adjacent pair belongs to a common block, including bridges. Hence every block becomes a clique and no extra edge crosses an articulation separation. For connected trees this is the original graph, consistent with the exact tree results of Dellacherie, Martínez and San Martín [3]. A cycle on at least four vertices, by contrast, becomes a complete graph for **every** real power strictly greater than one, even arbitrarily close to one.

### 4.2. Zero initial derivative need not prevent filling

For a concrete directed example take two length-three directed paths from \(i\) to \(j\) with disjoint interior vertices, with every possible edge between the two middle layers but no others: \(i\to a,b\), every \(a,b\to c,d\), and \(c,d\to j\). Let all arcs have equal negative entries and choose a strictly row-dominant equal diagonal. This acyclic layered graph has \(U[\{a,b\},\{c,d\}]\) of rank one (all four entries equal), hence (9) gives zero initial derivative for the missing arc \(i\to j\). Nevertheless two internally disjoint paths exist, so (3) gives strict positivity for every \(a>1\). This illustrates why first-order positivity alone would be insufficient to characterize the graph; analyticity plus the entropy no-extinction argument is decisive.

For the Markov-chain special case of [1], \(M=I-P\) with \(P\ge0\), \(P\mathbf1\le1\), and \(\rho(P)<1\), their Theorem 2.3 gives
\[
 M(a)=I-Q(a),\qquad Q(a)\ge0,\quad Q(a)\mathbf1\le1.
\]
In this case \(Q(a)_{ij}=w_{ij}(a)\) for \(i\ne j\). Theorems 1--2 give the exact off-diagonal transition support, its entropy-based differential law, and its large-power limiting relative rates. Formula (5) gives the corresponding diagonal asymptotics for \(1-Q(a)_{ii}\). No comparison of sample paths or of mixing times of the two distinct chains is implied.

### 4.3. Reproducible exact diagnostic

The standalone file `HadamardGreenSupportDiagnostic.js` enumerates every directed simple graph on \(2,3,4\) vertices and two strictly dominant positive-weight realizations of each. It forms integer adjugates, uses exact BigInt arithmetic for the second and third entrywise powers, and tests every inverse off-diagonal sign against the deleted-vertex reachability characterization (2). It checks the determinants and signs without floating point, division, or a threshold tolerance; positive scaling by a determinant does not alter any sign. The exact replay yields 8,328 weighted graph instances and 198,176 off-diagonal sign tests. Finite diagnostics supplement the proof, not justify the extension to noninteger powers or arbitrary dimension.

## References and scope

[1] Claude Dellacherie, Servet Martínez, Jaime San Martín, *Hadamard functions of inverse M-matrices*, arXiv:math/0601688v1 (January 27, 2006), https://arxiv.org/pdf/math/0601688 ; SIAM Journal on Matrix Analysis and Applications 31(2), 289–315 (2009), DOI 10.1137/060651082. Actual arXiv p.6 Theorem 2.2 proves closure under every real Hadamard power at least one, and the paragraph immediately before Theorem 2.3 asks about the relation between the two Markov chains. Theorem 2.3 proves the transformed potential comes from a substochastic kernel. We use these exact prior results. We provide a structural and infinitesimal answer to that relational question, not a claim that there is a uniquely intended stronger pathwise interpretation.

[2] Charles R. Johnson and Ronald L. Smith, *Path Product Matrices and Eventually Inverse M-Matrices*, SIAM Journal on Matrix Analysis and Applications 29(2), 370–376 (2007), DOI 10.1137/050636048, https://epubs.siam.org/doi/10.1137/050636048 . Actual paper's path-product equality/cofactor discussion and large-power Theorems 3--4 give the decisive classical eventual-sign mechanism. We credit this directly in Section 3, including the dominance by the direct entry under strict path-product inequalities. Their scope is eventual inverse-M-matrix behavior, not the Green-bridge mutual information law or the no-extinction/all-finite-power transfer.

[3] Claude Dellacherie, Servet Martínez, Jaime San Martín, *Potentials of random walks on trees*, Linear Algebra and its Applications 501, 123–161 (2016), DOI 10.1016/j.laa.2016.03.025, https://repositorio.uchile.cl/bitstream/handle/2250/140575/Potentials-of-random-walks-on-trees.pdf?sequence=1 . Actual Theorem 2.8 proves stability under all positive Hadamard powers for tree-supported potentials. The prior tree-support/power properties are special cases of the graph phenomena and are explicitly credited.

[4] Shencan Chen, *A property concerning the Hadamard powers of inverse M-matrices*, Linear Algebra and its Applications 381 (2004), 53–60, DOI 10.1016/j.laa.2003.09.021. Integer Hadamard powers preserve inverse M-matrices; this is an earlier closure antecedent. Chen also independently proved all real powers greater than one in *Proof of a conjecture concerning the Hadamard powers of inverse M-matrices*, Linear Algebra and its Applications 422, 477–481 (2007), DOI 10.1016/j.laa.2006.11.005. No closure priority is claimed by this manuscript.

Exact current/own registry and independent cold gate pending.
