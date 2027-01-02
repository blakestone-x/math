# Comparison-only reachability labels: the sharp graph-specific dimension and a universal-decoder separation

2 January 2027. **Scope correction:** the exact graph-specific inverse-ordered-Bell theorem is distinct. The universal coefficient $1/8$ was already established by our January 1 amplitude-marker manuscript [AM] (https://github.com/blakestone-x/math/blob/0ec37aba90740dc4db5b54a00a25cbcb7e0ec1f8/Combinatorics/AmarilliBonamyEsperetGroenlandScott-ComparisonOnlyReachabilityLabels-SharpAsymptoticDimension-PermutationAmplitudeCoding-20270101/proof.md); the elementary universal interval proved here is a contextual weaker bound, not a new open gap.

## Abstract

Amarilli's live list of open questions asks whether a fixed-dimensional labeling of the nodes of every DAG, in which reachability is determined from comparisons between all the coordinates of two node labels, is possible; he cites the related 1990 local-presentation model of Gambosi, Nešetřil and Talamo. We answer the question negatively even if the Boolean decoding function may depend on the individual DAG. For \(n\)-element posets the maximum minimum dimension in this weaker, graph-specific decoder model has the sharp asymptotic
\[
 \frac{\log n}{\log\log n-\log\log\log n-1-\log\log 2+o(1)},
\]
and is within an absolute additive constant of the inverse ordered Bell numbers. The proof identifies all possible cross-comparison patterns as lonesum binary matrices and gives a matching encoding by surjective ordered partitions. In fact every pair of these encoded labels reveals both underlying symbolic labels from the cross comparisons alone. This also converts arbitrary standard reachability labels into a graph-independent comparison-only decoder. With the asymptotically optimal bit labels of Bonamy–Esperet–Groenland–Scott, the minimum dimension for a single decoder valid on every \(n\)-vertex DAG lies between \((1/8-o(1))n/\log_2 n\) and \((1/4+o(1))n/\log_2 n\). These elementary bounds are contextual; the earlier [AM] determines the leading coefficient exactly, by a different construction. We include an explicit sequence of height-two posets with unbounded graph-specific comparison dimension, independent of the counting proof of the sharp worst-case order.

## 1. Exact model and statement

For a finite poset \(P=(V,<_{P})\) we consider the strict order relation on distinct elements. A **cross-comparison presentation of length \(d\)** consists of a labeling
\[
                \lambda:V\longrightarrow\mathbb N^d
\]
and a Boolean map \(f:\{0,1\}^{d\times d}\to\{0,1\}\) such that for all distinct \(u,v\in V\),
\[
           f(M(u,v))=\mathbf 1_{\{u<_{P}v\}},
           \qquad M(u,v)_{ij}=\mathbf 1_{\{\lambda_i(u)<\lambda_j(v)\}} .
\tag{1}
\]
Coordinates belonging to distinct vertices are required to have distinct numerical values. Allowing equal coordinates within a single vertex does not affect our bounds: they may be consistently perturbed to distinct consecutive values without changing any comparison for distinct vertices. All our constructions actually have all \(nd\) values distinct. Only cross comparisons in (1) are available to the decoder; no actual coordinate values, no comparisons within a single tuple, and no hidden access to the input graph are used. DAG reachability between distinct vertices is exactly its strict transitive-closure poset; every finite poset is the transitive closure of some DAG. Thus the question is equivalent in these two formulations.

The actual stated source is Antoine Amarilli, *List of open questions*, section "*Graph reachability labellings with total orders*", https://a3nm.net/work/research/questions/#graph-reachability-labellings-with-total-orders , live as of January 2, 2027. The author defines labels in \(\mathbb N^d\), a graph-independent decoder restricted to comparisons across the two tuples, and asks whether there is any fixed \(d\) and decoder labeling all DAGs; he also says he did not find an explicit poset family where the size of local presentations is unbounded. We use exactly the strict, no-cross-ties comparison version he describes. The related historical antecedent is Giorgio Gambosi, Jaroslav Nešetřil and Maurizio Talamo, *On locally presented posets*, Theoret. Comput. Sci. 70 (1990), 251–260, DOI 10.1016/0304-3975(90)90125-2. Its actual publisher abstract and Amarilli's discussion identify the older notion of local presentation and its efficient-poset-encoding motivation. Amarilli notes that the older formulation also allows equality comparisons and repeated labels. We state and prove results for the exact model (1), and explicitly distinguish the equality-allowed variant in §6; we do not claim that our sharp constant applies to every convention for local presentations. This is not the usual Boolean dimension (which allows only comparisons of corresponding coordinates), nor Ueckerdt's local dimension.

Define \(D(P)\) to be the least \(d\) admitting (1), **allowing \(f\) to depend on \(P\)**, and \(D_{\max}(n)=\max_{|P|=n}D(P)\). Define \(U(n)\) to be the least length \(d\) for which there exists a single \(f=f_n\) working for every \(n\)-element poset, with a different labeling permitted for each poset. Thus \(U(n)\ge D_{\max}(n)\). Allowing a separate decoder for each size \(n\) weakens the source's potential requirement of one fixed decoder for all sizes at a fixed \(d\); in particular unboundedness of \(D_{\max}(n)\) already gives a negative answer even to the weaker graph-specific question, and then certainly to the source's universal one.

Let
\[
 A_d=\sum_{k=0}^d k!\left\{\begin{matrix}d\\k\end{matrix}\right\}
\tag{2}
\]
be the ordered Bell number (also called a Fubini number), the number of ordered partitions of a labeled \(d\)-set into nonempty blocks. The braces are Stirling numbers of the second kind, and \(A_0=1\). Put \(d_0(n)=\min\{d:A_d\ge n\}\).

**Theorem 1 (graph-specific decoder).** For every sufficiently large \(n\),
\[
                        d_0(n)-2\le D_{\max}(n)\le d_0(n)+1 .
\tag{3}
\]
The lower bound is satisfied by almost all labeled height-at-most-two posets obtained as arbitrary bipartite relations between two fixed parts of sizes \(\lfloor n/2\rfloor,\lceil n/2\rceil\). Moreover, writing all logarithms in (4) as natural logs,
\[
 \boxed{\displaystyle
 D_{\max}(n)=
 \frac{\log n}
 {\log\log n-\log\log\log n-1-\log\log 2+o(1)}.}
\tag{4}
\]
The upper bound construction applies to every binary relation on distinct pairs of \(n\) objects, not just posets, with its graph-specific decoder; the same worst-case asymptotic and additive bounds therefore hold for that larger class.

**Theorem 2 (universal decoder).** For the same strict comparison-only model with one decoder for all \(n\)-element posets,
\[
 \left(\frac18-o(1)\right)\frac{n}{\log_2 n}
 \ \le U(n)\le\
 \left(\frac14+o(1)\right)\frac{n}{\log_2 n}.
\tag{5}
\]
The same bounds hold for reachability of arbitrary directed graphs if the lower bound is interpreted via their DAG subclass and the upper bound via the ordinary general-digraph bit labels. The upper assertion for general directed graphs treats ordered pairs of distinct vertices, including mutually reachable ones, and is not a claim that their strict relation is a poset. The exact leading coefficient is already known from [AM]; (5) records only the bounds obtained by the elementary conversion and counting argument here.

For contrast an explicit height-two family is the incidence poset on atoms \(a_1,\ldots,a_m\) and maxima \(b_S\) for all \(S\subseteq[m]\), with \(a_i<b_S\) exactly when \(i\in S\). Its comparison dimension obeys
\[
                     (dm+1)^d\ge 2^m
\tag{6}
\]
in every presentation of length \(d\), and hence \(d\ge (1/2-o(1))m/\log_2 m\). This gives an entirely explicit sequence of growing dimension even though the worst-case leading coefficient in (4) is proved by counting.

## 2. All possible cross patterns and a precise counting bound

Consider two \(d\)-tuples of numerical coordinates belonging to distinct vertices, so that no coordinate value of one equals a coordinate value of the other. In the binary matrix \(M\) of (1), row \(i\)'s support is the set of second-tuple coordinates whose values exceed the first-tuple value \(\lambda_i(u)\). Consequently any two row supports are nested by inclusion. There is an equivalent column condition: as the values in the second tuple increase, the column supports are nondecreasing. Such matrices are the familiar Ferrers or lonesum binary matrices (no two-by-two permutation submatrix). The adjective lonesum records that the row and column sums uniquely determine the matrix: after arranging rows by descending sum and columns by ascending sum, the nested support shape determines each entry, with tied rows or columns indistinguishable.

Conversely every binary matrix with nested row supports is realizable by numerical labels with all \(2d\) values distinct. Order the row groups by their distinct nonzero supports in increasing inclusion order (omit an all-zero group when absent). Each increasing nonzero support adds a nonempty disjoint set of columns; the union omitted columns are a possible all-zero column group. Put the first-tuple row values and second-tuple column values in alternating blocks so that the rows in each successive support group are smaller than all columns in exactly its designated support. More explicitly, let
\[
       \varnothing\subsetneq S_1\subsetneq\cdots\subsetneq S_k
\]
be the distinct nonempty supports, define column groups \(T_j=S_j\setminus S_{j-1}\) and \(T_0=[d]\setminus S_k\), and row groups \(R_j\) of support \(S_j\), with \(R_0\) the zero-support rows. Arrange all labeled scalar positions in the order
\[
 T_0,\ R_k,\ T_k,\ R_{k-1},\ T_{k-1},\ldots,\ R_1,\ T_1,\ R_0
\]
with any within-group order, skipping empty groups. Then a row in \(R_j\) precedes precisely the column groups \(T_j,\ldots,T_1\). Empty groups \(R_0,T_0\) are permitted; if \(k=0\) this arrangement is simply all columns before all rows. Distinct integers assigned in this order realize the matrix exactly.

Let \(p_d\) be the number of distinct matrices realizable in this way. For a fixed \(k\ge0\), the row labels form ordered blocks \(R_1,\ldots,R_k\) nonempty and an optional unordered zero group \(R_0\). Add one distinguished sentinel to \(R_0\); this creates a nonempty block distinguished among the \(k+1\) blocks of an ordinary set partition of \(d+1\) items. Choose the order of its other \(k\) blocks. Therefore the exact number of possible row arrangements is \(k!\left\{\begin{smallmatrix}d+1\\k+1\end{smallmatrix}\right\}\). The column groups \(T_1,\ldots,T_k\) with optional zero \(T_0\) are entirely independent and have the same count. Given these arrangements the matrix is unique, and its nested support groups are these very arrangements (the \(T_j\) are nonempty, so the \(R_j\) supports remain distinct). Hence
\[
                p_d=\sum_{k=0}^{d}
                         \left(k!\left\{\begin{matrix}d+1\\k+1\end{matrix}\right\}\right)^2
                       \le A_{d+1}^{\,2}.
\tag{7}
\]
The exact integer identity is classical in the enumeration of lonesum matrices; the elementary derivation is included to avoid depending on any asymptotic theorem for them. The inequality follows because a sum of squares of nonnegative numbers is at most the square of their sum, and \(k!\le(k+1)!\) termwise. Equality is not needed.

Now fix \(n\) labeled vertices. Any length-\(d\) tuple presentation with no values shared between vertices can be normalized to a permutation of its \(nd\) distinct scalar positions, replacing the values by their ranks. If several coordinates originally equal within a single vertex, order such positions arbitrarily; no cross comparison is affected since the distinct-vertex values differ. Thus there are at most \((nd)!\) different comparison arrays on all ordered vertex pairs resulting from these labels. A Boolean decoder might formally have \(2^{d^2}\) possible inputs, but it need specify only one bit on each of the \(p_d\) realizable inputs; its values on other matrices cannot affect any relation. The number of labeled strict relations representable with any graph-specific decoder is consequently at most
\[
                         (nd)!\,2^{p_d}
                          \le (nd)!\,2^{A_{d+1}^2}.
\tag{8}
\]
For a fixed decoder it is at most just \((nd)!\). These bounds also apply to presentations of length at most \(d\): a shorter presentation may add dummy coordinates with distinct values and the decoder may ignore the added rows and columns. For the fixed-decoder count we use only presentations of the prescribed length \(d\), as required by \(U(n)\).

On a fixed bipartition of \(n\) labeled vertices into two parts of sizes \(\lfloor n/2\rfloor,\lceil n/2\rceil\), any selection of directed relations from the first part to the second is a strict poset, since transitivity has no nontrivial two-step premise. There are exactly \(2^{\lfloor n^2/4\rfloor}\) such labeled posets. In particular (8) can be compared to this **labeled** count without any isomorphism correction: every labeling of every \(n\)-element poset can be transported to a fixed labeled ground set.

## 3. A universal pair-recoverable symbolic code of ordered partitions

Fix \(d\ge1\) and \(1\le k\le d\). Let \(\mathcal C_{d,k}\) be the set of surjections \(c:[d]\to[k]\), viewed equivalently as ordered partitions of the \(d\) coordinate positions into exactly \(k\) nonempty levels. Its cardinality is
\[
                         B_{d,k}=k!\left\{\begin{matrix}d\\k\end{matrix}\right\}.
\tag{9}
\]
We will represent a symbolic label by any member of \(\mathcal C_{d,k}\). The crucial property is that comparing the coordinate values of two vertices permits reconstruction of the full pair of their symbolic labels, not just a hash or their mutual ordering.

Suppose vertices \(u\in[n]\) have been assigned symbolic labels \(c_u\in\mathcal C_{d,k}\), which may or may not repeat. Choose the actual numerical coordinates
\[
              \lambda_i(u)=B\,c_u(i)+(u-1)d+i,
                 \qquad B=nd+1,\quad i\in[d].
\tag{10}
\]
All scalar positions have distinct values. Distinct levels are ordered by their level number, since the offset \((u-1)d+i\) lies between 1 and \(nd<B\). Within any common level, every coordinate of the vertex with smaller index precedes every coordinate of the vertex with larger index; this is independent of the coordinate position. Thus for \(u\ne v\),
\[
 M(u,v)_{ij}=
 \begin{cases}
 1,&c_u(i)<c_v(j),\\
 0,&c_u(i)>c_v(j),\\
 \mathbf 1_{\{u<v\}},&c_u(i)=c_v(j).
 \end{cases}
\tag{11}
\]

For each fixed \(u,v\), the row sum of row \(i\) equals the number of levels of the second tuple above \(c_u(i)\), counted with their positive multiplicities, with the equal-level multiplicity included when \(u<v\). Because \(c_v\) is onto \([k]\), these row-sum values strictly decrease as the integer level \(c_u(i)\) increases from 1 to \(k\), in either case \(u<v\) or \(u>v\). Precisely, if \(u<v\) then the sum for level \(r\) is \(\sum_{s\ge r}|c_v^{-1}(s)|\), and its difference from level \(r+1\) is \(|c_v^{-1}(r)|>0\). If \(u>v\), the sum is \(\sum_{s>r}|c_v^{-1}(s)|\), giving difference \(|c_v^{-1}(r+1)|>0\). Because \(c_u\) is onto, all \(k\) of these distinct sums occur. Thus sort the distinct row sums in descending order and assign level 1 to the largest, level 2 to the next, etc.; this reconstructs \(c_u\) exactly, without needing to know the index order \(u<v\).

Symmetrically the column sums are strictly increasing in \(c_v(j)\), since \(c_u\) is onto; if \(u<v\) the sum for level \(r\) is \(\sum_{s\le r}|c_u^{-1}(s)|\), and otherwise it is \(\sum_{s<r}|c_u^{-1}(s)|\). Their sorted distinct values in ascending order reconstruct \(c_v\) exactly. This proves pair recovery using solely the Boolean comparison matrix (11). The argument includes the one-level case \(k=1\), where there is just one symbolic label; it makes no claim that recovery distinguishes different vertices sharing that same label, only that it recovers their assigned symbols.

Consequently, any relation on \(n\) vertices can be represented by a graph-specific decoder whenever \(B_{d,k}\ge n\): assign distinct symbolic labels to the vertices, recover both from (1), and output the arbitrary prescribed relation on that pair. On comparison patterns that do not recover two prescribed symbolic labels, set the decoder to zero. This is a legitimate Boolean map on a finite input table; it is not required to be efficient in its description size in the graph-specific model. In particular with
\[
                  B_d=\max_{1\le k\le d}B_{d,k},
                  \qquad B_d\ge A_d/d,
\tag{12}
\]
we have
\[
                  D_{\max}(n)\le\min\{d:B_d\ge n\}.
\tag{13}
\]
The inequality (12) uses that for \(d\ge1\) the \(k=0\) term in (2) is zero, so \(A_d\) is the sum of exactly \(d\) candidate counts. No graph-specific structure is assumed for (13).

There is also a general transfer principle for the universal decoder model. Suppose a class of \(n\)-vertex binary relations admits ordinary bit labels taking at most \(L\) bits per vertex, with one decoder depending on \(n\) but not on the individual relation. One may normalize the possible bit labels to a finite alphabet of at most \(2^{L+1}\) strings (if lengths vary, include every string of length at most \(L\)); appending a distinct vertex ID, when desired, costs \(O(\log n)\) extra bits. Use a fixed injection from this ordinary label alphabet into \(\mathcal C_{d,k}\) for any \(B_{d,k}\) at least its size. Assign the corresponding symbolic labels, then the numerical labels (10). The receiver reconstructs both symbols by sorting row and column sums, inverts the fixed injection, and applies the ordinary graph-independent decoder. Its resulting Boolean map is fixed across the class, because the encoding alphabet injection, row/column recovery and original bit decoder are fixed for the given size. The vertex indices used merely to perturb ties in (10) need not be decoded; pair recovery works for either index order. This proves a lossless conversion of arbitrary universal bit labels to comparison-only labels. In particular the construction is not just the graph-specific count with its large truth table.

## 4. Exact extremal asymptotics

The ordered Bell numbers satisfy the elementary exponential generating function
\[
                    \sum_{d\ge0}\frac{A_d z^d}{d!}
                         =\sum_{k\ge0}(e^z-1)^k
                         =\frac1{2-e^z}
\tag{14}
\]
near zero. The first identity follows by assigning \(d\) labeled positions to a sequence of \(k\) nonempty blocks; a single nonempty block has exponential generating function \(e^z-1\). The only singularities of the final meromorphic function are at \(z=c+2\pi i j\), with \(c=\log 2>0\) and \(j\in\mathbb Z\). The dominant one at \(z=c\) is a simple pole: since \(e^c=2\), its principal part is \(1/(2(c-z))\). Subtract this principal part. The remainder is analytic in every disk centered at zero with radius strictly less than \(\sqrt{c^2+4\pi^2}\). Choose once and for all a radius \(R\) with \(c<R<\sqrt{c^2+4\pi^2}\). Cauchy's coefficient bound for the remainder on its radius-\(R\) circle yields
\[
                     A_d=d!\left(\frac1{2c^{d+1}}+O(R^{-d})\right).
\tag{15}
\]
Thus there is a fixed \(0<\theta<1\) such that, as \(d\to\infty\),
\[
    \frac{A_{d+1}}{A_d}=\frac{d+1}{c}(1+O(\theta^d)),\qquad
    \log A_d=d(\log d-1-\log c)+O(\log d).
\tag{16}
\]
The logarithmic estimate uses Stirling's elementary formula. This classical sequence asymptotic is proved here directly.

As \(n\to\infty\), \(d_0=d_0(n)\to\infty\). By definition
\(A_{d_0-1}<n\le A_{d_0}\). The ratios (16) show \(d_0=O(\log n/\log\log n)\), either directly from the factorial asymptotic or by first observing \(A_d\ge d!\) and applying Stirling. Moreover
\[
     \frac{A_{d_0+1}}{d_0+1}
             = A_{d_0}\frac{1+o(1)}{c}
             \ge n\frac{1+o(1)}{c}
             >n
\tag{17}
\]
for all sufficiently large \(n\), since the natural logarithm \(c=\log2<1\). Equation (12) therefore gives \(B_{d_0+1}\ge n\); (13) proves the upper bound in (3).

For the lower bound take \(d=d_0-3\), positive for all sufficiently large \(n\). By (16),
\[
                 A_{d+1}=A_{d_0-2}
                    =O(A_{d_0-1}/d_0)=O(n/d_0)=o(n).
\tag{18}
\]
Also \(\log_2((nd)!)\le nd\log_2(nd)=o(n^2)\), because \(d=O(\log n/\log\log n)\). In (8) these two estimates imply that the total number of labeled posets of the fixed bipartition representable with length at most \(d\) is at most \(2^{o(n^2)}\). This is a vanishing fraction of the \(2^{\lfloor n^2/4\rfloor}\) arbitrary bipartite posets. Almost all of them thus satisfy \(D(P)\ge d+1=d_0-2\). This proves all of (3). No probabilistic encoding assumption is present; the upper construction is explicit, and the lower is a finite counting argument.

To obtain (4), use \(A_{d_0-1}<n\le A_{d_0}\) and the logarithmic ratio in (16), which is \(O(\log d_0)\). Consequently for \(D=D_{\max}(n)=d_0+O(1)\),
\[
                     \log n
                         =D(\log D-1-\log c)+O(\log D).
\tag{19}
\]
Let \(L=\log n\). Equation (19) first gives \(D\sim L/\log L\): indeed \(D\to\infty\), \(L=D\log D(1+o(1))\), and taking logarithms gives \(\log D\sim\log L\). Substituting the first equivalent into the logarithm yields \(\log D=\log L-\log\log L+o(1)\). Division of (19) by \(D\) now gives
\[
                      L/D=\log L-\log\log L-1-\log c+o(1),
\]
because \(O(\log D/D)=o(1)\). This is exactly (4). The additive approximation (3) is stronger than this asymptotic; the denominator constant is not obtained merely by substituting a rough leading bound.

## 5. One graph-independent decoder for all relations of a class

For the lower bound in (5), one prescribed decoder of dimension \(d\) can describe at most \((nd)!\) labeled relations by the label-rank count of §2. If this decoder covers all posets it must cover all height-two bipartite posets, so
\[
                      \lfloor n^2/4\rfloor\le nd\log_2(nd).
\tag{20}
\]
If \(d>n\), the desired lower bound already holds. Otherwise \(\log_2(nd)\le2\log_2 n\), and (20) implies
\[
                      d\ge\frac{\lfloor n^2/4\rfloor}{2n\log_2 n}
                        =\left(\frac18-o(1)\right)\frac{n}{\log_2 n}.
\tag{21}
\]
This applies separately to every possible choice of the decoder: it is a bound on the capacity of any single decoder, not the count with a graph-specific choice.

For the upper bound we use the actual theorem of Marthe Bonamy, Louis Esperet, Carla Groenland and Alex Scott, *Optimal labelling schemes for adjacency, comparability, and reachability*, arXiv:2012.01764v4, actual full text https://arxiv.org/html/2012.01764v4 . Corollary 1.6 gives a universal comparability labelling scheme of at most \(n/4+O(n^{3/4}\log^2 n)\) bits per element of an arbitrary \(n\)-element poset, with the direction of comparison as part of the output. The actual source lines 75–83 explicitly distinguish this scheme from mere adjacency and explain the appended linear-order index. Its abstract and general digraph corollary also establish \(n/4+o(n)\)-bit reachability labels for arbitrary digraphs. We credit these ordinary bit-label results fully as prior; the new use is their conversion to the strict cross-comparison model through the ordered-partition code. Let \(L_n=n/4+o(n)\) be the bit bound including any harmless length-encoding and vertex-ID additions as in §3. Choose
\[
                   d=\left\lceil(1/4+\epsilon)\frac{n}{\log_2 n}\right\rceil
\]
with any fixed \(\epsilon>0\). From (12) and (16),
\[
         \log_2 B_d\ge\log_2 A_d-\log_2 d
                       =d\log_2 d+O(d)
                       =(1/4+\epsilon+o(1))n .
\]
This exceeds \(L_n+1\) for all sufficiently large \(n\). Hence \(B_d\) is at least the size of the possible ordinary label alphabet; choose a maximizing \(k\) in (9), and apply the universal decoder transfer of §3. This produces one fixed comparison decoder at the given dimension, usable for every \(n\)-element poset or digraph as appropriate. The extra \(\epsilon\) was arbitrary, giving \(U(n)\le(1/4+o(1))n/\log_2 n\). Combining with (21) proves (5).

The large quantitative separation between the two models comes from the free graph-specific decoder: it may contain the entire relation as a truth table indexed by the recovered pair of individual vertex names. With one decoder fixed across all graphs, the labels must themselves communicate every input graph's information. The graph-specific bound (4) is a distinct result; the exact leading universal coefficient is known from [AM]. Nor do we identify a single decoder simultaneously serving all dimensions; the source's finite universal-\(d\) question is already answered negatively even with one separate decoder per graph.

## 6. Explicit unbounded posets, and robustness of the negative answer

For the incidence poset described before (6), fix the \(m\) atom labels. For each maximum \(b_S\), every comparison with an atom is determined by where each coordinate \(\lambda_j(b_S)\) lies in the sorted list of all \(md\) atom coordinates. With no cross ties there are at most \(md+1\) possibilities per coordinate. Hence, across all atom comparisons, the full ordered vector of matrices can take at most \((md+1)^d\) values as the maximum varies. If two different subsets \(S\ne T\) gave the same vector, applying the same decoder to all its constituent matrices would force identical neighborhoods of \(b_S,b_T\), contrary to the defining incidence relation. There are \(2^m\) distinct neighborhoods, giving (6). When \(d>m\) the claimed lower equivalent is immediate; otherwise taking base-two logs in (6) gives \(m\le d\log_2(md+1)\le d(2\log_2 m+o(1))\). Thus \(d\ge(1/2-o(1))m/\log_2 m\). The poset family has \(m+2^m\) vertices, so it is an explicit unbounded sequence at the same order \(\log n/\log\log n\), up to a factor of two. This requires neither counting all posets nor allowing the decoder to vary.

If one instead permits equality tests and repeated numerical coordinate values across different vertices, as Amarilli describes in the earlier local-presentation model, the same argument gives \((2md+1)^d\ge2^m\): each coordinate of a maximum can lie in an open gap between the distinct atom coordinate values or equal one of them, so there are at most \(2md+1\) possibilities per coordinate. This still forces unbounded length for every fixed \(d\), even with graph-specific decoders. The sharp constant of (4), however, was derived for the exact strict cross-comparison model (1), where tied cross-vertex coordinates are excluded. We do not silently extend it to this different equality-allowed convention.

## 7. References and scope

[AM] B. Stone, *Comparison-only adjacency and reachability labels: sharp tuple dimension via permutation and amplitude coding*, January 1, 2027, immutable proof https://github.com/blakestone-x/math/blob/0ec37aba90740dc4db5b54a00a25cbcb7e0ec1f8/Combinatorics/AmarilliBonamyEsperetGroenlandScott-ComparisonOnlyReachabilityLabels-SharpAsymptoticDimension-PermutationAmplitudeCoding-20270101/proof.md (blob 0b2b041a52533c3bf69b4c977de8f41b5d939ceb). This earlier paper establishes the exact universal coefficient (including digraph reachability) by the permutation-amplitude marker construction. It does not establish the graph-specific sharp inverse-ordered-Bell theorem proved here. The later independent prefix-XOR alternative is also now available. No first universal coefficient or unresolved gap claim is made in this manuscript.

[GNT] G. Gambosi, J. Nešetřil, M. Talamo, *On locally presented posets*, Theoretical Computer Science 70 (1990), 251–260, DOI https://doi.org/10.1016/0304-3975(90)90125-2 . Historical local-presentation antecedent; actual publisher abstract, bibliographic record and Amarilli's discussion are credited. The exact strict model proved here follows the latter's modern formulation.

[A] A. Amarilli, *List of open questions*, section "Graph reachability labellings with total orders", https://a3nm.net/work/research/questions/#graph-reachability-labellings-with-total-orders . Actual live author page lines 227–242 (January 2, 2027 snapshot) defines the cross comparison model and asks finite universal dimension; it also notes the older convention and lack of explicit unbounded family. The present result addresses the specified general graph question, not all his separate questions about characterizing each fixed decoder or Boolean dimension of planar posets.

[BEGS] M. Bonamy, L. Esperet, C. Groenland, A. Scott, *Optimal labelling schemes for adjacency, comparability, and reachability*, arXiv:2012.01764v4, actual Corollary 1.6 and general digraph reachability corollary, https://arxiv.org/html/2012.01764v4 . The ordinary bit-label theorem is imported as prior for the upper bound of (5), not reproved as new.

The mathematical ingredients of the proof are elementary nested-support matrix counting, classical ordered Bell numbers (whose exact coefficient asymptotic is rederived in (14)–(16)), cardinality of labeled height-two relations, an explicit ordered-surjection encoding with exact pair recovery, and the cited ordinary bit-label theorem. The graph-specific sharp maximum and possible universal-decoder conversion are distinct from all usual same-coordinate Boolean-dimension assertions. We do not reprove the prior exact universal leading constant, fixed planar subclasses, an efficient small graph-specific decoder description, or a full classification by particular finite Boolean functions. Exact own/current source screening and independent cold proof reviews are pending.

## 8. Verification and current scope

An independent exact integer diagnostic `ComparisonOnlyLabels-OrderedPartitionPairRecovery-ExactDiagnostic-20270102.js` exhausts all 66,066 binary masks of sizes d=1 through 4, checking the exact nested-support counts 2, 14, 230 and 6,902 against (7). It also exhausts all 195,098 ordered pairs of surjections for d=1 through 5, every nonempty k-level alphabet, and both strict index tie orders, checking exact recovery of both symbolic labels from the resulting row and column sums. All checks passed. The proof is independent of this finite diagnostic.

Independent mathematics reviews by the prior and geometry reviewers reconstructed the complete 28,409-byte proof and reported HARD, including the exact sentinel count, pair-recovery ties, ordered Bell pole and integer inverse, explicit family and both universal bounds. Fresh dual claim-only native current ranking of WRS 14,045 and AIRR 5,391 at 14:07 UTC, plus direct exact author/source and adjacent full-source checks, found no matching sharp graph-specific asymptotic or exact conversion; nearest records concern max-plus undecidability, a probability-function dimension and interchange labels, not the defined cross-comparison poset labels. The original 1990 paper's publisher abstract and its bibliographic review are available, but its full primary text could not be obtained through the indexed interface; accordingly its precise old conclusion is not asserted beyond the source and Amarilli's explicit historical description. This is a scoped priority search, not external peer review or proof of absolute priority.
