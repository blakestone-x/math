# Counting \(k\)-upset forms of tournaments: exact partition transfer in every \(k\), and the sharp large-flow spectral growth constant

January 2, 2027. Complete mathematical proof.

## 1. Historical question and exact answers

On the transitive tournament with vertices \(1,\ldots,n\), orient every arc from its smaller to its larger endpoint, with source 1 and sink \(n\). For \(k\ge1\) let \(F_{n,k}\) denote the number of **sets of arcs** which can be decomposed into exactly \(k\) arc-disjoint directed paths from source to sink. A path can share internal vertices with other paths, as long as their arcs are disjoint. Two different decompositions of the same set are not counted twice. This is precisely the model in the 2011 REGS problem [REGS], *Counting \(k\)-paths in transitive tournaments (2010)*, attributed to K. Brooks Reid and Michael Santana. Equivalently such sets are \(k\)-upset forms of order \(n\).

The actual historical source credits Brualdi--Li [BL] and Poet--Shader [PS] for the one-upset theory, Santana's 2011 thesis [S] for the \(k=2\) recurrence, and Gregory Puleo and Dan Cranston for deriving recurrences for \(k=3,4,5\). It expressly says a characteristic equation of some finite transfer matrix is expected to give the recurrence for every \(k\). The source asks how many such sets exist for arbitrary \(k,n\). We give the explicit all-\(k\) transfer, its full asymptotic for each fixed \(k\), and a sharp new asymptotic for its exponential growth rate as \(k\to\infty\). The old small-\(k\) recurrences are not claimed as new.

**Theorem 1 (exact all-\(k\) count).** Let \(\mathcal P_k\) be the set of integer partitions of \(k\) into positive parts, and write \(m_s(\lambda)\) for the multiplicity of the part \(s\) in a partition \(\lambda\). Construct a matrix \(M_k\) whose rows and columns are indexed by \(\mathcal P_k\) as follows. For each vector of integers \(c_s\) with \(0\le c_s\le m_s(\lambda)\), set \(q=\sum_s c_s\), and let \(\operatorname{Next}(\lambda,c)\) be the partition obtained by:
1. decreasing \(c_s\) of the parts of size \(s\) to \(s-1\), omitting zeros;
2. adding a new part of size \(q\) if \(q>0\);
3. ignoring order.

For a fixed pair \(\lambda,\mu\) set
\[
 M_k(\lambda,\mu)=
 \sum_{\substack{0\le c_s\le m_s(\lambda)\\
             \operatorname{Next}(\lambda,c)=\mu}}
       \prod_{s=1}^k\binom{m_s(\lambda)}{c_s}.                         \tag{1}
\]
Then for every \(k\ge1,n\ge2\),
\[
      \boxed{\quad F_{n,k}=(M_k^{\,n-2})_{(k),(1^k)}.\quad}           \tag{2}
\]
Here \((k)\) is the one-part partition, and \((1^k)\) has \(k\) singleton parts. Formula (2) includes zero answers when \(k>n-1\).

In particular the ordinary generating function in \(n\), starting with \(n=2\), is
\[
 \sum_{n\ge2}F_{n,k}z^{n-2}
       =\bigl[(I-zM_k)^{-1}\bigr]_{(k),(1^k)},                       \tag{3}
\]
rational with an explicit linear recurrence of order at most the ordinary partition number \(p(k)=|\mathcal P_k|\) from the characteristic polynomial of \(M_k\). This gives a finite-state exact algorithm and recurrence for every \(k\), not a conjectural existence of a recurrence. It does not require enumerating all possible path decompositions. Prescribed \(k\) gives polynomial time in \(n\) for the exact count in the ordinary explicit vertex encoding, since the fixed matrix and the output integer have polynomial bit lengths; no polynomial time uniform in variable \(k\) is claimed.

**Theorem 2 (fixed flow asymptotic and sharp large-flow growth).** For each fixed \(k\), the matrix \(M_k\) is primitive as a nonnegative matrix. Let \(\Lambda_k=\rho(M_k)>0\) be its Perron root. There exist a positive constant \(A_k\) and \(0\le \theta_k<\Lambda_k\) such that
\[
                         F_{n,k}=A_k\Lambda_k^n+O_k(\theta_k^n)
                       \quad (n\to\infty).                         \tag{4}
\]
If needed \(\theta_k\) can be chosen strictly between the second spectral modulus and \(\Lambda_k\) to absorb Jordan polynomials. Furthermore
\[
                \boxed{\displaystyle
             \lim_{k\to\infty}\frac{\log\Lambda_k}{\sqrt{k}}
                          =\frac{\pi}{\sqrt3}.}                      \tag{5}
\]
Thus the growth factor per internal vertex is \(\exp((\pi/\sqrt3+o(1))\sqrt k)\) as the number of arc-disjoint source-sink paths grows. Equation (5) concerns the Perron rate from the fixed-\(k\), \(n\to\infty\) limit; no interchange of these two limits or error estimate uniform when \(k\) grows with \(n\) is asserted.

The proof of (5) is based on a length-weighted counting upper bound and an independent matching entropy construction using many block pairs, each chosen as an arbitrary regular bipartite binary matrix. The construction keeps the exact flow across every cut, not merely its expectation, which is essential to the lower bound.

## 2. Flow balance and the exact partition transfer

A subset \(E'\) of the arcs of the transitive tournament decomposes into \(k\) arc-disjoint source-sink paths if and only if its selected directed subgraph has
\[
 \deg^+_{E'}(1)=k,\qquad \deg^-_{E'}(n)=k,\qquad
 \deg^+_{E'}(v)=\deg^-_{E'}(v)\quad(1<v<n).                          \tag{6}
\]
Necessity is immediate by summing the paths' incidence flows. For sufficiency, start from a selected outgoing source arc and follow unused selected arcs. At each entered intermediate vertex, degree balance provides an outgoing arc that has not yet been used on the current path: the path cannot repeat vertices because the digraph is acyclic. Equivalently one can use the balance of the remaining subgraph after subtracting every complete preceding path. Thus the path ends at the sink. Subtract its arcs, reducing both endpoint degrees by one and preserving every intermediate balance. Repeat \(k\) times. No selected residual arc can remain afterward: with source and sink balanced too, any nonempty balanced digraph contains a directed cycle (follow outgoing arcs), whereas all arcs still point forward. Therefore the paths account for exactly the selected set. This proof does not choose or weight the possible decompositions in the enumeration.

Summing (6) over the initial prefix \(1,\ldots,j\) shows that the number of selected arcs crossing every proper cut \(j\mid j+1\), for \(1\le j<n\), equals exactly \(k\). No selected arc points backward, so no cancellation is involved. Conversely the equal crossing count together with the endpoint conventions implies (6) by successive cut differences. We will use both descriptions.

Process vertices from left to right. Just after vertex \(j\) has been processed (but before choosing the heads of its future arcs), give every previously processed vertex having at least one selected arc to a still unprocessed vertex its **pending count**, the number of these outgoing arcs whose heads have not yet been chosen. Their positive counts sum to \(k\) by the cut condition. Ignore vertices of zero pending count. Ignoring the labels of active vertices gives a partition \(\lambda\) of \(k\), but those labels are still distinct objects when making choices. Initially, after the source, its \(k\) outgoing arcs are all pending, and the state is \((k)\). Their heads are not chosen before processing the later vertices.

Now process an intermediate vertex \(v\). Since the original tournament is simple, there can be at most one selected arc from each active vertex into \(v\). Choose any subset of the currently active processed vertices as its incoming neighbors. If it contains \(c_s\) vertices with pending count \(s\), the choice can be made in
\(\prod_s \binom{m_s(\lambda)}{c_s}\) different ways, since these are actual distinct vertices. Exactly one pending count is removed from each chosen vertex, and those which become zero disappear. There are \(q=\sum_s c_s\) incoming arcs. By (6), this newly processed vertex must have exactly \(q\) future outgoing arcs; we introduce it as a new active vertex of pending count \(q\) if \(q>0\). These are not assigned heads yet. The resulting partition is exactly \(\operatorname{Next}(\lambda,c)\), and the total pending count remains \(k\). There is no other choice at this vertex: its outgoing head choices are made precisely when their later heads are processed.

Crucially, for every actual collection of distinct active vertex labels with the same pending partition, the number of one-step choices yielding any successor partition is the number (1), independent of those labels or their previous adjacencies. There are no previously chosen arcs from these earlier vertices to an unprocessed vertex; each such pair is encountered exactly at the later endpoint. Thus by induction the number of labeled partial histories with each partition evolves by multiplication by \(M_k\). This is the exact reason for the binomial factors in (1); a transfer on indistinguishable paths without these factors would overcount or undercount the actual arc sets.

After processing all \(n-2\) intermediate vertices, the only remaining possible future head is the sink. The process completes to a valid arc set if and only if each active vertex has exactly one pending arc, since there is just one potential outgoing arc from it to the sink. This is precisely \((1^k)\); the completion itself is then unique, assigning all these arcs to the sink. Some partial trajectories may have promised too many future arcs earlier, but none of them can pass this final test unless every promised head has in fact been assigned to a distinct later vertex at the correct step. A trajectory passing the test directly yields the selected subset satisfying (6).

Conversely every actual selected subset satisfying (6) determines exactly one such labeled history: its incoming neighbors at each processed vertex are given by the subset, and its outgoing pending count equals the resulting indegree at every intermediate vertex. Thus no decomposition into individual paths is chosen or counted separately. This proves (2) bijectively. The formula is exact for small \(n\) as well (including \(n=2\)); no connectedness or non-isomorphism assumption beyond the given fixed labeled transitive tournament occurs. In particular if \(k>n-1\), the source cannot have \(k\) distinct heads, and necessarily no completed history exists.

Summing matrix powers gives (3) in formal power series, and Cayley--Hamilton gives the asserted recurrence. For example for \(k=1\), \(M_1=(2)\), yielding \(F_{n,1}=2^{n-2}\). For \(k=2\) the characteristic polynomial is \(X^2-4X+2\); for \(k=3\) it is \(X^3-8X^2+16X-10\). These reproduce the exact antecedent recurrences reported in [REGS] rather than constituting novelty at these small values. The separate diagnostic checks the transfer against every arc subset on \(2\le n\le6\), and those first three recurrences numerically at exact integer lengths through 30; the proof is analytic and independent of these checks.

## 3. The Perron rate for fixed \(k\)

Every partition has a self-loop by choosing no incoming vertices in (1). From any partition we can reach \((1^k)\) by repeated splitting: choose just one active vertex with part \(s\ge2\), decrease it to \(s-1\), and add the new part 1. This is a positive transfer and reduces the sum of parts above the singleton baseline by one (increases the number of parts by one). Repeat until all parts equal one.

Conversely from \((1^k)\) we can reach any target partition by selecting, for each desired part \(s\ge2\), any \(s\) still-unused singleton vertices as incoming vertices; they disappear and are replaced by a single new part \(s\). Leave already formed larger parts unselected. There are enough singletons at each step because the intended part sizes sum to \(k\). At the end leave the required singleton parts. Thus every state can reach every other state by concatenating these paths. The matrix is irreducible and aperiodic due to the positive diagonal, hence primitive. One can also see that one sufficiently high power is strictly positive by padding the finite state-to-state paths with self-loops.

By Perron--Frobenius the Perron root \(\Lambda_k\) is simple, with strictly positive right and left eigenvectors \(u,v\) normalized so \(v^Tu=1\). All other eigenvalues have smaller modulus. Hence
\[
 (M_k^{n-2})_{(k),(1^k)}
       =\Lambda_k^{\,n-2}u_{(k)}v_{(1^k)}+O_k(\theta_k^{\,n-2})
\]
for an appropriate \(\theta_k<\Lambda_k\), giving (4) with \(A_k=u_{(k)}v_{(1^k)}/\Lambda_k^2>0\). This also proves
\[
                 \lim_{n\to\infty} F_{n,k}^{1/n}=\Lambda_k.           \tag{7}
\]
It will be useful that \(\Lambda_{k+1}\ge\Lambda_k\). Indeed insert one additional vertex immediately before the sink in a valid \(n\)-vertex arc set, preserving the relative order of all original vertices, and add the two arcs from the source to that new vertex and from it to the sink. They form an additional path disjoint in arcs from the old set, which remains unchanged on its original vertices. This is an injection from the old arc sets into those on \(n+1\) vertices of flow \(k+1\), since deleting the new vertex and its two arcs recovers the old set. Therefore \(F_{n+1,k+1}\ge F_{n,k}\); taking the fixed-\(k\) limits (7) proves monotonicity. No comparison of individual Perron eigenvectors under changing state dimensions is needed.

## 4. Upper bound on the large-flow Perron growth

Give arc \(i\to j\) length \(j-i\). By the exact cut relation from (6), every valid selected set has
\[
                   \sum_{i\to j\in E'} (j-i)=k(n-1).                 \tag{8}
\]
This identity counts each selected arc once for every proper cut it crosses, and every proper cut has exactly \(k\) selected crossing arcs. For any real \(0<q<1\), summing the weights \(q^{\sum(j-i)}\) over all subsets of arcs of the transitive tournament therefore gives
\[
 F_{n,k}q^{k(n-1)}
 \le\prod_{\ell=1}^{n-1}(1+q^\ell)^{n-\ell}
 \le\left[\prod_{\ell\ge1}(1+q^\ell)\right]^n.                       \tag{9}
\]
The first inequality selects only the valid flow subsets from all subsets, and the second uses \(n-\ell\le n\) and positivity. The infinite product converges for every fixed \(q<1\) since \(\sum q^\ell<\infty\). Take \(n\)-th roots and \(n\to\infty\) at fixed \(k,q\) using (7):
\[
                \log\Lambda_k\le -k\log q+
                             \sum_{\ell\ge1}\log(1+q^\ell).
\]
For any fixed \(\beta>0\), set \(q=e^{-\beta/\sqrt{k}}\). Riemann summation of the positive decreasing integrable function \(t\mapsto\log(1+e^{-\beta t})\) gives
\[
 \limsup_{k\to\infty}\frac{\log\Lambda_k}{\sqrt{k}}
 \le \beta+\int_0^\infty\log(1+e^{-\beta t})\,dt
 =\beta+\frac{\pi^2}{12\beta}.                                       \tag{10}
\]
For the integral, the alternating expansion of \(\log(1+e^{-u})\), integrated termwise with Abel regularization (or dominated convergence of bounded partial sums), gives \(\sum_{\ell\ge1}(-1)^{\ell-1}/\ell^2=\pi^2/12\). Its absolutely convergent integrated series also gives the limit directly. Minimizing the right-hand side of (10) at \(\beta_0=\pi/\sqrt{12}\), we obtain
\[
                  \limsup_{k\to\infty}
                   \frac{\log\Lambda_k}{\sqrt{k}}\le
                                  \frac{\pi}{\sqrt3}.               \tag{11}
\]
This bound did not discard the fixed flow in favor of an uncontrolled expectation; the exact energy (8) gave its full exponential weight.

## 5. An entropy lower bound with exact balance

We first prove a simple counting lemma for regular bipartite matrices. Let \(R(b,h)\) denote the number of \(b\)-by-\(b\) binary matrices with every row and column sum equal to \(h\), where \(0\le h\le b\). Let \(H(p)=-p\log p-(1-p)\log(1-p)\), with the continuous values \(H(0)=H(1)=0\). Then
\[
 R(b,h)\ge\frac{\binom bh^b}{(b+1)^b},
 \qquad
 \frac1b\log R(b,h)\ge b H(h/b)-2\log(b+1).                          \tag{12}
\]

Here is a self-contained verification. There are \(\binom bh^b\) binary matrices with the prescribed row sums. Their column-sum vectors take at most \((b+1)^b\) values. We show the uniform column-sum vector \((h,\ldots,h)\) has the largest number of completions. For any possible column-sum vector \(c\) with \(c_i-c_j\ge2\), form \(c'\) by subtracting one from \(c_i\), adding one to \(c_j\). Fix all entries of the other \(b-2\) columns with their prescribed sums. In each row the remaining two entries must sum to 0, 1 or 2; otherwise there are no completions. Rows with remaining sum 0 or 2 are forced. If there are \(u\) forced doubly occupied rows and \(a\) rows needing exactly one entry, the number of completions with column totals \(c_i,c_j\) is
\[
                          \binom a{c_i-u}
\]
when the prescribed totals are compatible (otherwise zero). The new totals require \(\binom a{c_i-u-1}\); since \(c_i-u\) exceeds \(c_j-u\) by at least two, the coefficient weakly increases as its index moves one step toward the midpoint. In particular every feasible fixed configuration stays feasible after balancing, and a formerly infeasible configuration cannot decrease the total count. Summing over all the fixed other-column patterns shows that balancing \(c\) cannot decrease the number of row-regular completions. Repeated balances strictly decrease \(\sum_i(c_i-h)^2\) and reach the unique constant vector of total \(bh\). Thus the uniform vector has at least the average number of matrices across all column-sum vectors, proving the first bound of (12).

For the second, the standard entropy inequality
\(\log\binom bh\ge bH(h/b)-\log(b+1)\)
follows by taking \(p=h/b\), observing \(h\) is a binomial mode, so \(\binom bh p^h(1-p)^{b-h}\ge1/(b+1)\); the endpoints \(h=0,b\) have binomial coefficient one. Then apply the first bound and divide by \(b\). This establishes (12) with polynomial rather than exponential loss per row relative to its entropy. In particular regular matrices exist, also explicitly by cyclic shifts of \(h\) ones in each row.

Now fix positive integers \(b,L\) and integers \(0\le h_\ell\le b\) for \(1\le\ell\le L\), not all zero. Put
\[
                     k_0=b\sum_{\ell=1}^L \ell h_\ell.              \tag{13}
\]
Consider an auxiliary ordered infinite set of consecutive blocks indexed by the integers, each consisting of \(b\) vertices in a fixed order. Between every pair of blocks \(j,j+\ell\) of distance \(1\le\ell\le L\), select a bipartite set of arcs from the earlier block to the later block described by a binary \(h_\ell\)-regular \(b\)-by-\(b\) matrix. At other distances and within each block select no arcs. Choices for different block pairs are independent. Every vertex then has the same finite number \(\sum_\ell h_\ell\) of selected incoming arcs as outgoing arcs, exactly, regardless of the matrices chosen.

Across a boundary between entire blocks, for each distance \(\ell\) there are exactly \(\ell\) ordered block pairs crossing it, each carrying \(b h_\ell\) selected arcs. Thus the crossing count at every such boundary is exactly (13). As we pass through individual vertices within a block, the crossing count changes by outgoing minus incoming selected degree at that vertex, which is zero. Hence the crossing count remains exactly \(k_0\) across **every** vertex cut. There are no arcs from later to earlier vertices, and no parallel arcs. This gives an exact balanced flow at every internal vertex, not an approximation or a random flow with occasional defects.

We use this infinite construction only as a proof of a lower bound on the already finite transfer matrix. Take \(D\) consecutive whole blocks, with \(D>L\). Fix a definite regular matrix for all block pairs not wholly inside these \(D\) blocks (including pairs crossing either boundary). Allow the matrices of all pairs wholly inside to vary independently. There are exactly \(D-\ell\) such pairs at distance \(\ell\), so the number of distinct assignments is
\[
                      \prod_{\ell=1}^L R(b,h_\ell)^{D-\ell}.        \tag{14}
\]
At the cut just before the \(D\) blocks, the active vertices from earlier blocks have a fixed collection of positive pending counts summing to \(k_0\), determined entirely by the fixed external matrices. Only finitely many such vertices occur, since selected arcs have block length at most \(L\), and their individual labels may be fixed once for all assignments. Let \(\lambda\in\mathcal P_{k_0}\) be this initial pending-count partition. Process the \(bD\) vertices of the segment exactly as in §2. At each vertex the incoming selected arcs come from distinct active processed vertices, and create exactly that many outgoing pending arcs because of local balance. Thus each choice of the internal regular matrices gives a valid **partial** labeled transfer history of length \(bD\) beginning at the same active labels and partition \(\lambda\). Its final pending counts need not be forced; we count all final partitions. Two distinct assignments in (14) differ by at least one arc set wholly inside the segment, whose incoming occurrence at its later endpoint is recorded in the history. Thus they give distinct such histories. We have not counted repeated decompositions or hidden permutations of labels.

For any actual initial collection of active labels realizing \(\lambda\), the number of all possible labeled transfer histories of length \(bD\) with arbitrary final partition is precisely the row sum \((M_{k_0}^{bD}\mathbf 1)_\lambda\), by the same label-independent multiplicity argument as in §2. Therefore
\[
                  (M_{k_0}^{bD}\mathbf 1)_\lambda
                         \ge \prod_{\ell=1}^L R(b,h_\ell)^{D-\ell}.
                                                                    \tag{15}
\]
This explains why it is legitimate to use a locally balanced periodic-length flow without explicitly routing \(k_0\) distinct paths out of a source at its first block: (15) counts transfer histories from a fixed valid partition, and the primitive transfer matrix has the same Perron growth for every such initial partition. In particular boundary costs are fixed before \(D\to\infty\), not ignored in a finite source-sink count.

For the fixed \(k_0,b,L,h_\ell\), Perron--Frobenius and positivity give \(\lim_{D\to\infty} (1/(bD))\log(M_{k_0}^{bD}\mathbf 1)_\lambda=\log\Lambda_{k_0}\). Take logs in (15), divide, and let \(D\to\infty\). The result, with (12), is the exact lower estimate
\[
 \boxed{\quad
          \log\Lambda_{k_0}\ge \frac1b\sum_{\ell=1}^L\log R(b,h_\ell)
       \ge b\sum_{\ell=1}^L H(h_\ell/b)-2L\log(b+1).\quad}            \tag{16}
\]
No independence of individual vertex imbalances is assumed; all imbalances are deterministically zero.

## 6. Sharp large-\(k\) optimization of the exact block bound

Let \(\beta_0=\pi/\sqrt{12}\), fix any \(\beta>\beta_0\), and fix any finite \(A>0\). As \(k\) tends to infinity through integers, choose
\[
 b=\lfloor k^{1/4}\rfloor,\qquad
 \Delta=b/\sqrt{k},\qquad
 L=\lfloor A/\Delta\rfloor,\qquad
 p(t)=\frac{1}{1+e^{\beta t}},\qquad
 h_\ell=\lfloor b\,p(\ell\Delta)\rfloor\quad(1\le\ell\le L).
                                                                    \tag{17}
\]
Then \(b\to\infty,\ \Delta\to0\), and for sufficiently large \(k\) every \(h_\ell\) is positive, since \(p(t)\ge p(A)>0\) on the fixed compact interval. All are at most \(b\). Therefore the corresponding \(k_0\) from (13) is positive. Its exact scaled budget is
\[
 \frac{k_0}{k}=\Delta\sum_{\ell=1}^L
                     (\ell\Delta)\frac{h_\ell}{b}
      \ \longrightarrow\ \int_0^A\frac{t}{1+e^{\beta t}}\,dt.        \tag{18}
\]
Indeed \(h_\ell/b=p(\ell\Delta)+O(1/b)\) uniformly, so the floor error in this sum tends to zero, and the remaining sum is a standard Riemann sum. The full integral over \(0\le t<\infty\) equals \(\pi^2/(12\beta^2)<1\), using the alternating expansion of \((1+e^u)^{-1}\) or integration by parts of the integral in (10). Thus for all sufficiently large \(k\), \(k_0\le k\) exactly. The strict choice \(\beta>\beta_0\) avoids any subtle rounding or overshoot at the boundary.

By the monotonicity of \(\Lambda_k\) established in §3 and the lower bound (16),
\[
 \frac{\log\Lambda_k}{\sqrt{k}}
  \ge \Delta\sum_{\ell=1}^L H(h_\ell/b)
                        -\frac{2L\log(b+1)}{\sqrt{k}}.              \tag{19}
\]
The last term is at most \(2A\log(b+1)/b\), tending to zero. The first term tends to \(\int_0^A H(p(t))\,dt\) by uniform floor error and continuity of \(H\) on \([0,1]\), and Riemann summation. Consequently
\[
 \liminf_{k\to\infty}\frac{\log\Lambda_k}{\sqrt{k}}
              \ge\int_0^A H\left(\frac{1}{1+e^{\beta t}}\right)\,dt.
\]
The bound holds for every fixed \(A>0\), so we can let \(A\to\infty\), using nonnegativity and integrability. The elementary identity
\[
   H\left(\frac{1}{1+e^u}\right)
          =\log(1+e^{-u})+\frac{u}{1+e^u}
\]
gives the exact integral
\[
 \int_0^\infty H\left(\frac{1}{1+e^{\beta t}}\right)\,dt
    =\frac1\beta\left(\frac{\pi^2}{12}+\frac{\pi^2}{12}\right)
    =\frac{\pi^2}{6\beta}.
\]
Finally let \(\beta\downarrow\beta_0\) from above, obtaining
\[
 \liminf_{k\to\infty}\frac{\log\Lambda_k}{\sqrt{k}}
            \ge \frac{\pi^2}{6\beta_0}
            =\frac{\pi}{\sqrt3}.                                    \tag{20}
\]
Combining (11) and (20) proves the sharp growth constant (5). All asymptotic steps first use the fixed-\(k_0\) Perron limit of §5 with the number \(D\) of blocks tending to infinity; only thereafter do we choose \(b,L,h_\ell\) depending on the large \(k\). Thus there is no simultaneous-limit assumption.

## 6.1. A quantitative remainder uniform in integral \(k\)

In fact the preceding bounds prove, with a universal constant \(C<\infty\),
\[
 0\le \frac{\pi}{\sqrt3}\sqrt{k}-\log\Lambda_k
              \le C k^{1/4}\log(k+1)\qquad(k\ge1).                  \tag{21}
\]
The upper bound on \(\log\Lambda_k\) has no remainder: the right Riemann sum of the positive decreasing function in (10), with mesh \(1/\sqrt{k}\), is at most its full integral. Choosing \(\beta=\beta_0\) proves the first inequality in (21).

For the other inequality it suffices to treat sufficiently large \(k\), absorbing the finite remainder in \(C\). Choose
\[
  b=\lfloor k^{1/4}\log k\rfloor,\quad
  \Delta=b/\sqrt{k},\quad A=\frac{4}{\beta_0}\log k,\quad
  L=\lfloor A/\Delta\rfloor,\quad
  \beta=\beta_0+8\Delta,\quad h_\ell=\left\lfloor
         \frac{b}{1+e^{\beta\ell\Delta}}\right\rfloor .
\]
Here \(\beta_0<\beta\le2\beta_0\) for large \(k\); some late \(h_\ell\) may be zero, which (13)–(16) permit. The first one is strictly positive.

First check the exact integral budget without a moving-cutoff limiting argument. Write \(f_\beta(t)=t/(1+e^{\beta t})\). Its total variation is at most \(2/\beta\), since
\[
 |f_\beta'(t)|\le (1+\beta t)e^{-\beta t},\qquad
 \int_0^\infty |f_\beta'(t)|\,dt\le 2/\beta .
\]
For any absolutely continuous function with integrable derivative, the discrepancy between its infinite right mesh sum and its integral is bounded by the mesh times the integral of the absolute derivative: bound the difference on each interval of length \(\Delta\) by \(\Delta\) times that interval's variation and sum. Thus
\[
 \frac{k_0}{k}
   =\Delta\sum_{\ell=1}^L(\ell\Delta)\frac{h_\ell}{b}
   \le \Delta\sum_{\ell\ge1} f_\beta(\ell\Delta)
   \le\frac{\beta_0^2}{\beta^2}+\frac{2\Delta}{\beta_0}.
\]
Since \(\beta\le2\beta_0\),
\[
 1-\frac{\beta_0^2}{\beta^2}
   =(\beta-\beta_0)\frac{\beta+\beta_0}{\beta^2}
   \ge\frac{\beta-\beta_0}{2\beta_0}
   =\frac{4\Delta}{\beta_0}.
\]
In particular \(0<k_0\le k\) exactly; no rounding in the opposite direction is used.

Let \(g_\beta(t)=H((1+e^{\beta t})^{-1})\). It is positive decreasing, starts at \(\log2\), and has integral \(\pi^2/(6\beta)\). Its infinite right mesh sum has integral deficit at most \(\Delta\log2\), by telescoping the upper and lower sums. Also
\[
 g_\beta(t)=\log(1+e^{-\beta t})+
                   \frac{\beta t}{1+e^{\beta t}}
       \le(1+\beta t)e^{-\beta t}.
\]
The omitted part of the mesh sum, from \(\ell=L+1\) onwards, is at most \(\int_{L\Delta}^\infty g_\beta(t)\,dt\) by monotonicity. Since \(L\Delta\ge A-\Delta\), \(\beta_0\le\beta\le2\beta_0\), it is \(O((1+A)e^{-\beta_0(A-\Delta)})=O(k^{-4}\log k)\), uniformly as chosen above.

For \(0\le u\le v\le1/2\), concavity and \(H(0)=0\) give \(H(v)-H(u)\le H(v-u)\); this follows directly by integrating the decreasing derivative \(H'\), using continuity at zero. Hence the error in replacing each exact probability \(p_\ell=(1+e^{\beta\ell\Delta})^{-1}\) by \(h_\ell/b\) in its entropy is at most \(H(1/b)\le (\log b+1)/b\) for \(b\ge2\). Using (16) and \(\Lambda_k\ge\Lambda_{k_0}\) yields
\[
\begin{split}
 \log\Lambda_k
 &\ge b\sum_{\ell=1}^L g_\beta(\ell\Delta)
            -L(\log b+1)-2L\log(b+1)\\
 &\ge \sqrt{k}\,\frac{\pi^2}{6\beta}
      -O\!\left(b+\sqrt{k}\,k^{-4}\log k+L\log(b+1)\right).
\end{split}
\]
The integral difference \(\sqrt{k}(\pi^2/(6\beta_0)-\pi^2/(6\beta))\) is \(O(\sqrt{k}(\beta-\beta_0))=O(b)\). Finally \(b=O(k^{1/4}\log k)\), and \(L\log(b+1)\le(A\sqrt{k}/b)\log(b+1)=O(k^{1/4}\log k)\) with our specified \(b,A\). This proves (21). The growing block scale and cutoff affect only the numerical lower bound (16), already established for each fixed parameter choice after taking the Perron limit. No exchange of two limits is required.

## 7. Sources, priority boundary, and verification

[REGS] Douglas B. West, *Counting \(k\)-paths in transitive tournaments (2010)*, originators K. Brooks Reid and Michael Santana, presented by Michael Santana at REGS 2011, actual https://dwest.web.illinois.edu/regs/kpaths.html , lines 4–8. Its exact question is the number of **sets of edges** decomposable into \(k\) arc-disjoint directed source-sink paths. It reports the \(k=1\) formula, \(k=2,3\) explicit recurrences and additional \(4,5\) recurrences, and expects a matrix recurrence for every fixed \(k\). Equation (2) supplies exactly that transfer in every \(k\) and (5) examines the new growing-\(k\) spectral regime.

[S] Michael Santana, *Two investigations on tournaments: intersection spectra and score sequences*, Master's thesis, California State University San Marcos, 2011. Its k-upset chapter gives the stated score characterization, \(k=2\) recurrence, and counting questions; the work on non-isomorphic \(k\)-upset tournaments is distinct from our count of labeled reversal arc sets. We neither identify non-isomorphic tournaments with path decompositions nor claim an enumeration of unordered isomorphism classes.

[BL] Richard A. Brualdi and Qiao Li, *The interchange graph of tournaments with the same score vector*, Progress in graph theory (Waterloo, 1982), Academic Press, 1984, 129–151. [PS] Jeffrey Poet and Bryan Shader, *Score certificate numbers of upset tournaments*, Discrete Appl. Math. 100 (2000), 177–189. The source [REGS] credits their exact one-upset score and path theory. Our starting cut-flow identity is the elementary integer conservation condition, not a new general network-flow decomposition theorem. The finite-state recurrence and Perron–Frobenius asymptotics use standard linear algebra, and the entropy estimates in §§4–6 are proved directly.

Independent exact portable diagnostic: ReidSantana-KUpsetPartitionTransfer-ExactDiagnostic-20270102.js. It exhaustively checks all \(33,866\) arc subsets on the transitive tournaments \(2\le n\le6\), comparing every positive possible \(k\) against exact BigInt transfer powers, and reproduces all 81 instances of the \(k=1,2,3\) known recurrences up to \(n=30\). Its counts and recurrence checks are corroboration only, not dependencies of the general proof or the asymptotic. The finite-size complexity bound is in explicit vertex count \(n\) for fixed \(k\), and no claim of polynomial complexity uniform in variable \(k\), exact simultaneous limits with \(k/n\) fixed, or isomorphism-class counts is made.

Independent scoped current gate at 16:55–16:56 UTC: direct current and explicit Hexagon queries returned actual [REGS], Santana's thesis, the one-upset antecedents, no all-\(k\) partition-pending transfer or sharp growing-\(k\) Perron result; fresh AIRR 5,406 and complete cached WRS 14,045 title records (live request HTTP403) were screened under two independent normalized term rankings around upset tournament/score/path partition and arc-disjoint source-sink/transitive/transfer/Perron growth. The nearest Hamilton-cycle and carousel counts, WRS-P011948 transitive oriented Hamilton types, source-sink width in symmetric digraphs and weighted automaton spectral results were unrelated. Director's exact canonical own gate actual main 0466093a inspected the complete recursive untruncated Combinatorics (3,615 paths), Discrete-Mathematics (894), Graph-Theory (5,901), Number-Theory (3,485), and Theoretical-Computer-Science (1,831) with Reid/Santana/k-upset/source-sink flow aliases, no exact match. The geometry, discovery and prior lanes independently reconstructed the original transfer, entropy argument and sharp leading limit (HARD). All three independently cold-reconstructed the quantitative §6.1 delta as well (HARD): moving mesh budget with signed strict margin, entropy floor and tail bounds, and universal \(O(k^{1/4}\log(k+1))\) remainder. Root independent mathematical reconstruction passed, including the quantitative remainder. No claim of external peer review or full formalization.
