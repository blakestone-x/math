# Exact rational state minimization of binary labelled Markov chains is equivalent to Hilbert's tenth problem over the rationals

## Even fair-coin inputs with a fixed finite observation horizon and a promised real minimizer

Blake Stone — 1 January 2027

## Abstract

Chistikov, Kiefer, Marušić, Shirmohammadi and Worrell's 2017 work on irrational nonnegative matrix factorizations implies that exact minimization of labelled Markov chains can require irrational transition probabilities. We give a field-preserving binary-alphabet reduction that amplifies a single nonnegative factorization cut over a long deterministic observation block. The existence of an equivalent rational chain of a prescribed number of states is polynomial-time many-one equivalent to Hilbert's tenth problem over the rationals. This holds even when the explicit input chain has only fair-coin and deterministic transitions, has a deterministic initial state, is acyclic before one absorbing tail state, and emits a finite binary word of one prescribed length followed by ones forever. On the hard family a real chain with the prescribed state bound is always guaranteed to exist. The proof handles both transition-labelled and state-labelled conventions; the basic distinction between real and rational minimization and the original growing-alphabet NMF reduction are prior. The equivalence itself is unconditional. The undecidability consequence depends on the announced arithmetic result on Hilbert's tenth problem over the rationals.

## 1. Two standard labelled-chain conventions

We state explicitly the finite-state models, since exact minimization is quite different from minimization up to bisimulation, approximate minimization, or equivalence with arbitrary finite automata.

A **transition-labelled Markov chain** over the alphabet \(\{0,1\}\), with entries in an ordered subfield F of \(\mathbb R\), consists of nonnegative square matrices \(T_0,T_1\) of size d, whose sum is row stochastic, and an initial state \(s_0\). When in state s, an edge bearing label a and ending in state u has probability \(T_a(s,u)\). The probability of a finite observed word \(w=a_1\cdots a_t\) is
\[
 {\mathbb P}(w)=e_{s_0}^T T_{a_1}\cdots T_{a_t}{\bf1}.
\tag{1}
\]
An arbitrary randomized initial distribution is not needed, although the lower-bound argument below works for it as well. The stipulated decision problem is whether a given rational chain admits an equivalent chain of at most d states with probabilities in F, where equivalence is equality of (1) for every finite word (hence of the law on infinite sequences).

A **state-labelled Markov chain** has a row-stochastic matrix T, the initial state \(s_0\), and a fixed label \(\ell(s)\in\{0,1\}\) attached to each state. Its first observed symbol is the label of the initial state, followed by the labels of successive states. In particular the first symbol is deterministic with a deterministic start. It is equally described by (1) with \(T_a=D_aT\), where \(D_a\) is the diagonal zero-one projector onto states with label a. We call minimization in these two conventions transition minimization and state minimization, respectively.

For either convention, a **fair-coin input** means that every nonzero individual transition probability is \(1/2\) or 1. In a transition-labelled chain the entries of \(T_0,T_1\) are considered separately. In particular every row has at most two positive transitions (counted with their labels). The minimizing chain is not required to obey this restriction: its probabilities may be arbitrary elements of F. We study real versus rational probabilities, not whether an unrestricted minimum is attained among fair-coin chains.

Write \(H10_{\mathbb Q}\) for the set of integer polynomials in finitely many variables that have a rational zero, with ordinary binary coefficient encoding. All reductions use explicit finite matrices or transition lists and binary integer state thresholds.

**Theorem 1.** For each of the two binary labelled-chain conventions above, deciding exact rational minimization is polynomial-time many-one equivalent to \(H10_{\mathbb Q}\). The lower reduction satisfies all of the following promises simultaneously:

1. the input has deterministic initial state, only transition probabilities \(0,1/2,1\), and a single absorbing state labelled (or emitting) 1;
2. every other reachable state is transient, and the directed graph of these states is acyclic;
3. a prescribed positive integer \(N\), effectively obtained from the input construction, is such that every output has its last zero at position N and has only ones thereafter; thus the infinite-sequence law has finite support, specified by binary words of one fixed length;
4. an exactly equivalent **real** chain of at most the prescribed threshold number of states is guaranteed to exist.

The two reductions are unconditional. In particular they transfer either decidability or undecidability of \(H10_{\mathbb Q}\) and its Turing degree. On acceptance of the announced result [O], this gives undecidability and Turing degree \(0'\) for both rational minimization problems, even with the promises. The stronger announced integer-definition result [BB] also transfers recursively enumerable completeness under computable many-one reductions. None of these arithmetic assertions is independently proved here.

The alphabet restriction is genuine. In the stochastic infinite-output convention, a unary alphabet yields just the single deterministic output process and a one-state minimizer. Binary is therefore the least alphabet size on which Theorem 1 can hold.

## 2. Source prior: ordinary labelled-chain minimization and NMF universality

For a nonnegative rational matrix A let \(r_+(A;F)\) denote the minimum inner dimension of a factorization \(A=UV\) with U,V entrywise nonnegative over the specified ordered field F. Positive scaling of the whole matrix, or of individual rows and columns, does not change this quantity. Zero rows and columns can be deleted without affecting it. For two nonnegative matrices the rank is additive on a block diagonal matrix: each nonzero nonnegative rank-one summand can have positive support in at most one diagonal block, or it would place a positive entry in a forbidden cross block. Restricting and combining summands proves both inequalities. These assertions apply over F, not only over the reals.

The relevant direct source is [CK, §5, Proposition 5.1 and Corollaries 5.1–5.2], which already connects nonnegative factorization and labelled Markov chain minimization. Their construction uses separately named row and column labels, plus an absorbing label. It establishes the field dependence of minimal transition probabilities, relying on the negative answer to the Cohen–Rothblum rational NMF question. We do not claim the first connection, the first irrationality example, or the first hardness of ordinary unrestricted real minimization. Combined with Shitov's later Theorem 17, their growing-alphabet reduction already gives the unrestricted rational minimization hardness directly; the binary fair-coin promises are the substantive new constraints. Our contribution is the binary alphabet reduction, with a strong finite-path and fair-coin promise, using a long forced block to avoid losses in the cost accounting of variable-size code trees. It is important that the same field F is used at every cut.

We also use Shitov's actual NMF universality theorem [S1, expanded primary manuscript, p.3], stated over an ordered field F and its real closed extension. Given a finite system of polynomial inequalities over F, there is a nonnegative matrix over F and a target factorization size \(k\) whose solution space is strongly F-equivalent to the solutions in the unit cube. Here the equivalence is generated by rational coordinate projections with unique lifts given by rational functions over F. In particular it preserves the existence of F-points as well as real points. The construction is polynomial for rational input in the source's specified encoding (rational coefficients in unary and monomials expanded as products). Its Theorem 17 additionally gives the equivalence between rational Diophantine solvability and rational nonnegative rank. Thus unrestricted rational NMF's arithmetic complexity is already a direct result of Shitov. We supply an explicit bounded small-gate preprocessing to guarantee a real-feasible promise with binary coefficients, and then apply a binary operational reduction, rather than claim the NMF theorem as new.

## 3. Always-real bounded NMF instances from binary rational Diophantine systems

We first show that the prior rational NMF universality theorem implies the particular **promised** NMF source required below. Let \(f(x_1,\ldots,x_s)\) be an integer-coefficient polynomial. Convert its computation into a finite arithmetic circuit using constants 0,1, signed addition/subtraction, and multiplication. Binary integer coefficients are built by doubling and adding bits, and powers by repeated squaring; if the input uses sparse monomials with binary exponents, this still takes polynomially many gates. Introduce a variable for every input and gate value. At the output prescribe value zero. The resulting polynomial equations have degree at most two and coefficients of bounded absolute value.

To fit the unit cube without losing any rational solutions, introduce a scale t and another variable w, with
\[
 t=2w^2-1,\qquad 0\le w\le1,\qquad -1\le t\le1 .
\tag{2}
\]
For each original circuit variable (including gate outputs) introduce a scaled variable \(v_i\in[-1,1]\). The equations of the circuit are homogenized as follows:
\[
\begin{array}{ll}
 z=0:& v_z=0,\\
 z=1:& v_z=t,\\
 z=x+y:& v_z=v_x+v_y,\\
 z=x-y:& v_z=v_x-v_y,\\
 z=xy:& tv_z=v_xv_y .
\end{array}
\tag{3}
\]
Prescribe the scaled output to be zero. All of these equations are polynomial of degree at most two.

If the original polynomial has a rational zero, evaluate all its gate variables as rational numbers. There are finitely many values. Rationals w can approach \(1/\sqrt2\) from above inside \([0,1]\), giving arbitrarily small positive rational t. Choose one such that every gate value multiplied by t lies in \([-1,1]\). These scaled values solve (2)–(3). Conversely, in any rational solution t is nonzero, since \(2w^2=1\) has no rational solution (the usual irrationality of \(\sqrt2\)). Dividing every scaled variable by t recovers all original gate equations, and hence a rational zero of f.

Over the reals the new system is always solvable: set \(w=1/\sqrt2,t=0,v_i=0\) for every scaled variable. This satisfies every homogenized equation including the zero-output equation. Finally replace every variable in \([-1,1]\) by \(2y-1\) with \(0\le y\le1\), leaving w unchanged. Each equation can be replaced by the pair of opposite inequalities. Coefficients are bounded absolute constants even after this fixed-degree affine substitution, with a bounded number of terms per gate. The resulting system has polynomial encoding length in precisely the unary coefficient and expanded product convention of [S1]. No exponentially large integer coefficient is handed to its universality construction.

Apply [S1] over \(\mathbb Q\). Strong rational equivalence preserves rational point existence: a rational point projects rationally, and its unique reverse image is computed by rational functions with rational coefficients defined at that point; a finite composition of these operations preserves existence. It also preserves real point existence. We obtain a rational nonnegative matrix A and target k satisfying
\[
 r_+(A;\mathbb Q)\le k
 \quad\Longleftrightarrow\quad f\text{ has a rational zero},
 \qquad r_+(A;\mathbb R)\le k .
\tag{4}
\]
The size and binary coefficient bit length of A, and the length of the threshold encoding, are polynomial. Here one must take account of the exact-size convention in [S1] (nonzero rank-one summands): for a nonzero matrix and positive k, a smaller factorization can always be padded to exactly k nonzero rank-one factors by splitting an existing summand into two positive rational multiples, repeatedly. Thus its feasible exact-size space is equivalent to rank at most k. If the real-feasible construction produces a zero matrix or a vacuously large k (at least the smaller matrix dimension), the answer to (4) is rationally affirmative, and the reductions can output a fixed trivial yes-instance. In all other cases k≥1 and A is nonzero. We may delete zero rows/columns, checking once more if the new dimensions make the question trivial. This proves (4) in the required nontrivial form.

This compactification is not claimed new: the nonsquare denominator is the mechanism already used in [S1, Theorem 17]. The explicit contribution of this subsection is to apply it to a bounded-coefficient circuit in the actual stated source encoding, and to retain the automatic real solution. The subsequent labelled-chain encoding is the new step.

## 4. Dyadic joint-probability padding and a fair-coin sampler

Fix a nonzero A as in (4) with p rows, q columns, all rows and columns nonzero. Let D be the product of the positive denominators of its entries in any rational representation, and set \(C=DA\), an integer nonnegative matrix. Put \(n_0=\sum_{i,j}C_{ij}\ge1\); choose a power of two \(Q=2^b>n_0\) with the least such b (so \(b\ge1\)). Form the rational joint-probability matrix
\[
 J=\frac1Q
 \begin{pmatrix}
 C & 0\\ 0& Q-n_0
 \end{pmatrix},\qquad
 u=p+1,\quad v=q+1,\quad K=k+1 .
\tag{5}
\]
Its entries are dyadic nonnegative numbers summing to one; all row and column marginals are positive. It has dimensions u-by-v. By the rank facts in §2,
\[
 r_+(J;F)=r_+(A;F)+1\qquad(F=\mathbb Q,\mathbb R).
\tag{6}
\]
All the integer operations in (5) have polynomial bit length. The product of denominators has bit length at most their summed bit lengths. So b is polynomially bounded by the explicit matrix input size, even if Q itself is exponentially large.

Partition the integer interval \([0,Q)\) into consecutive integer half-open intervals \(I_{ij}\) of lengths \(QJ_{ij}\), in a fixed row-column ordering, omitting intervals of length zero. Choose a uniform b-bit word; its numerical value lies in one such interval and selects the corresponding pair (i,j) with probability exactly \(J_{ij}\). There is a polynomial-size fair-coin implementation that does **not** need to expand all \(2^b\) possible samples.

Indeed any integer interval within \([0,2^b)\) is a disjoint union of at most \(2b+1\) aligned dyadic intervals of the form \([a2^r,(a+1)2^r)\). For example use the maximal dyadic blocks contained in it. At each length \(2^r\) there can be at most two such maximal blocks: three or more would include a consecutive sibling pair whose parent is still contained in the interval, contradicting maximality. Equivalently only the two endpoint boundary paths of the binary subdivision can yield maximal blocks at each depth. This gives the stated bound and a polynomial algorithm via endpoint arithmetic. Each aligned interval corresponds to one binary prefix of length \(b-r\). Over all cells the resulting prefixes partition all b-bit words, and form a complete finite prefix code. Its prefix trie has at most \(1+(2b+1)uv\,b\) nodes (each of the at most \((2b+1)uv\) codewords has length at most b). Every internal node has both children since the code covers every b-bit extension. Choose each branch with probability \(1/2\), and emit the symbol 0 regardless of branch. Upon reaching a codeword leaf early, follow a deterministic path emitting zeros until exactly b symbols have been emitted. The selected cell is then known, and its distribution is J. A prefix leaf of length b requires no padding. The states for early padding may be kept separate for each leaf; at most \(b(2b+1)uv\) additional states suffice. This gives a fair-coin sampler of polynomial size whose emitted prelude is the same fixed word \(0^b\), independent of its selected pair.

For the state-labelled convention the sampler can be implemented by transitions among states of label zero. Use an initial state of label 1, then b states visited along successive fair or deterministic transitions bearing label zero. The state reached after the bth zero stores the selected pair. At each internal trie node its outgoing transitions correspond to the two bits, with their destinations bearing zero as the next observed symbol. At a leaf, any remaining zero-labelled states simply pad to the same depth. With the extra initial symbol 1, the number of emitted prelude symbols is then \(b+1\). The initial 1 is present in all outputs also in our transition-labelled version, using one deterministic edge before the b zero symbols. This makes the two target processes identical.

## 5. Binary process with amplified factorization cuts

Let \(h=\max(1,\lceil\log_2 u\rceil)\) and \(g=\max(1,\lceil\log_2 v\rceil)\). Assign distinct binary words \(x_i\) of length h to the rows and distinct binary words \(y_j\) of length g to the columns. Let L be a positive integer delay length to be fixed below. Define an infinite binary random sequence by
\[
       1\ 0^b\ x_i\ 0^L\ y_j\ 0\ 1^\infty
       \quad\text{with probability }J_{ij}.
\tag{7}
\]
The last zero is at the common position \(N=1+b+h+L+g+1\), with positions counted from 1. It does not matter whether the adjacent row or column words contain further zeros; the forced last zero and ensuing ones determine the last-zero position exactly. The finite law of its first N symbols, and hence its law on infinite sequences, is specified by (7) and J.

The input chain is constructed by the sampler of §4, followed by deterministic paths outputting \(x_i0^Ly_j0\) for the selected pair and then entering a common state emitting 1 forever (transition convention), or bearing label 1 forever (state convention). Paths may be kept distinct until that common absorbing state. All transitions are fair or deterministic. The size is polynomial in the sizes of the explicit data and L, so long as L is polynomial. Every state other than the terminal state is acyclic and transient by the explicit construction. Its observed law is exactly (7). In particular this is not an input automaton with a large alphabet encoded using probabilistic choice at unspecified phase lengths; the observation positions are fixed for every sample.

### 5.1. Disjoint time layers in every equivalent chain

Consider any finite chain over F equivalent to (7), possibly with a completely different architecture. Its infinite observed law agrees with (7), because agreement on finite cylinders determines the law. For each \(0\le t\le N-1\), let \(S_t\) be the set of states reached with positive probability after t symbols have been emitted, where the current state is about to emit symbol \(t+1\). In the state-labelled model this means the state reached after t transitions, before reading its own label; even for t=0 the state is about to emit the first (initial) label. Formula (1) is exactly in this convention.

If \(s\in S_t\), condition on being in s after t observations. The future observed sequence has its last zero at relative position \(N-t\) almost surely: the unconditional measure of the contrary event is zero, and the conditioning event has positive probability. The distribution of this future depends only on s by the Markov property. Consequently \(S_t\cap S_{t'}=\varnothing\) if \(t\ne t'\) and \(0\le t,t'\le N-1\). This disjointness does not rely on the minimized chain being acyclic or being explicitly organized into layers. It follows entirely from positive probability and the deterministic last-zero position. Moreover every state reached at time N has future all ones almost surely, so none of them can lie in a preceding layer. These observations also apply if the alternative chain starts from a randomized initial distribution.

### 5.2. Every delay cut has at least the field-restricted nonnegative rank

Put \(t_0=1+b+h\), the position after all initial and row symbols. For \(0\le d\le L\) consider the cut at time \(t=t_0+d\). Define, using row words and the remaining zero delay,
\[
 a_i^{(d)}=1\,0^b x_i0^d,\qquad
 b_j^{(d)}=0^{L-d}y_j0 .
\]
These are finite words of lengths t and \(N-t\). The cylinder word \(a_i^{(d)}b_j^{(d)}\) has probability exactly \(J_{ij}\), by (7). In an arbitrary equivalent chain, write
\[
 U^{(d)}_{is}=\mathbb P(\text{observed prefix }a_i^{(d)},
                  \text{ current state }s),\qquad
 V^{(d)}_{sj}=\mathbb P_s(\text{future starts with }b_j^{(d)}),
 \quad s\in S_t .
\]
These nonnegative numbers lie in F: each is a finite product/sum of transition weights in F, including the initial vector. (For state-label observations, use the matrices \(D_aT\) in (1).) The Markov property yields the exact factorization
\[
                   J=U^{(d)}V^{(d)}.
\tag{8}
\]
Thus \(|S_t|\ge r_+(J;F)\) for each of the \(L+1\) specified cuts. Since even the cut \(d=L\) leaves \(y_j0\) still to be observed, all these times are at most \(N-1\) and the layer sets are pairwise disjoint. In particular
\[
 \text{every equivalent transition- or state-labelled chain has }
           \ge (L+1)\,r_+(J;F)\text{ states}.
\tag{9}
\]
We will need the slightly weaker \(L\,r_+(J;F)\) for the state-labelled threshold accounting below; the extra cut is allowed and harmless. The factorization lower bound refers to the original full probability table before any truncation or approximation.

## 6. Upper bound from a field-valued factorization

Let \(r=r_+(J;F)\ge1\) and take an F-nonnegative factorization \(J=UV\) of this size. Delete any zero rank-one component, so all rows \(V_{s,*}\) have positive sum \(w_s=\sum_jV_{sj}>0\). Put \(\overline V_{sj}=V_{sj}/w_s\), \(W_{is}=U_{is}w_s\), and \(\pi_i=\sum_sW_{is}=\sum_jJ_{ij}>0\). Then \(W\overline V=J\), the rows of \(\overline V\) are stochastic, \(\sum_i\pi_i=1\), and for each i the numbers \(W_{is}/\pi_i\) form a probability distribution on hidden labels s. These operations use only exact field arithmetic.

A small chain may first emit the fixed initial prelude \(1\,0^b\), then choose a row label i with probability \(\pi_i\), emit \(x_i\), choose hidden label s with conditional probability \(W_{is}/\pi_i\), emit the forced delay \(0^L\) while remembering s, then choose j with probability \(\overline V_{sj}\), emit \(y_j0\), and emit ones forever. The resulting law is (7). The implementation of the row and column words is organized so that the cost of the delay dominates exactly the factorization width, while the row and column overhead is bounded independently of F and r.

For the transition-labelled convention, use \(b+1\) states emitting the prelude with deterministic transitions, the last transitioning to the root of the row prefix trie. In that trie use only the proper prefixes of the x_i; there are at most \(uh\) of them, including the empty prefix. Conditional probabilities for the next bit are ratios of the sums of \(\pi_i\) over completed rows beneath the corresponding children. On the final bit, route directly from its parent prefix to hidden state s with the additional factor \(W_{is}/\pi_i\). Thus the row bit sequence and choice of s have joint law \(W_{is}\); extra row-leaf states are unnecessary. Use \(L+1\) copies of every hidden label, one before delay symbols have begun, one after each of the L zeros. Each of the first L copies emits zero and advances deterministically. From the last copy, choose j on the first emitted bit of \(y_j\) with weight \(\overline V_{sj}\). Route to a deterministic suffix state with the remaining \(g-1\) bits to be emitted. For g=1 this state is the empty suffix, which emits the final zero. For g>1 the deterministic suffix states may be shared by equal remaining words; at most \(vg\) states suffice including the empty suffix. When the empty suffix emits the final zero it enters the common absorbing tail state. The total number of states is at most
\[
 (L+1)r+H_{\rm e},\qquad H_{\rm e}=b+1+uh+vg+1 .
\tag{10}
\]
Every listed probability belongs to F and all rows are stochastic, including the final hidden transition (merge equal label/destination events by addition). All states of this upper-bound construction before the common final state can be taken acyclic.

For the state-labelled convention, use a path of \(b+1\) states bearing labels \(1,0,\ldots,0\) for the prelude. Its last state chooses the row's first-bit prefix using the row marginal. The row trie now stores the nonempty prefixes, including each full length h leaf, and a prefix state bears the last bit of that prefix. Use at most \(uh\) states. Conditional transition probabilities down the tree are again ratios of row prefix masses. The row leaf i transitions to the first hidden-label state (whose label is zero) with probability \(W_{is}/\pi_i\). Use L copies of every hidden label bearing zero, one for each of the L zeros of the delay. From its last copy choose a state bearing the first bit of the full word \(y_j\) with probability \(\overline V_{sj}\). The column suffix states each store a nonempty suffix, bear its first bit and advance deterministically to the next shorter suffix, or directly to a separate state labelled zero when the suffix has length one. There are at most \(vg\) such states. The separate zero state is followed by the absorbing state bearing 1. The total is at most
\[
 Lr+H_{\rm s},\qquad H_{\rm s}=b+1+uh+vg+2 .
\tag{11}
\]
Although (9) has \(L+1\) cuts, the upper bound (11) accounts for the extra cut before the first column symbol in the column suffix states (which number at least r when needed), so the two bounds are consistent. All transitions again belong to F, and the initial state is deterministic and the only cycle needed is the absorbing tail.

Take \(H=H_{\rm s}\), so \(H\ge H_{\rm e}\), and set \(L=H+1\). In both conventions this is polynomially bounded. For an input NMF threshold K, use threshold
\[
 d_{\rm e}=(L+1)K+H_{\rm e}
 \quad\text{or}\quad
 d_{\rm s}=LK+H_{\rm s},
\tag{12}
\]
respectively. If \(r\le K\), (10) or (11) establishes feasibility within the stipulated threshold. If \(r\ge K+1\), (9) gives at least \((L+1)(K+1)>d_{\rm e}\) states in the transition convention, because \(L+1>H_{\rm e}\); and it gives at least \(L(K+1)>d_{\rm s}\) in the state convention, because \(L>H_{\rm s}\). This proves the exact threshold equivalence in either convention. We do not assert that every optimum has our particular architecture or that (10)–(11) are exact minimal sizes. The long delay makes the possible overhead difference irrelevant to the threshold.

Finally combine (4),(6),(12). The constructed fair-coin binary input has a rational equivalent within the threshold exactly when f has a rational zero. In all cases \(r_+(J;\mathbb R)\le K\), so the corresponding real upper construction with the same state threshold is feasible. This proves the promised lower reductions in Theorem 1.

If a source instance was decided trivially affirmative in §3, use instead a fixed two-state deterministic chain outputting \(0\,1^\infty\) and threshold 2, which satisfies all promises including positive last-zero position. This provides a total reduction on all polynomial inputs.

## 7. Polynomial reverse reduction by a finite invariant row space

We prove the exact reverse reduction without listing exponentially many distinguishing words and without assuming that rational witnesses of real feasibility can be approximated.

Suppose an explicitly given rational input chain has n states, with row-stochastic pair of transition-labelled matrices \(A_0,A_1\) and initial row \(\alpha_0\). In the state-labelled convention convert it first into \(A_a=D_aT\). Let d be the supplied candidate threshold. If d≥n the input itself gives a yes-instance, so reduce those cases to a fixed solvable integer polynomial. Otherwise \(1\le d<n\), and padding a smaller equivalent rational chain by unreachable states realizes dimension exactly d. For state-labelled chains the padding may be assigned any fixed label and self-loops; for transition-labelled chains use deterministic self-loops with symbol 1.

For transition minimization let \(B_0,B_1\) be unknown d-by-d entrywise nonnegative rational matrices with rows of \(B_0+B_1\) summing to one. By permuting states we can fix the candidate's deterministic initial row to \(e_1^T\). For state minimization, let T instead be the unknown row-stochastic d-by-d matrix with nonnegative entries, and unknown rational scalars \(\tau_1,\dots,\tau_d\) satisfying \(\tau_j(\tau_j-1)=0\). Set \(D_1=\operatorname{diag}(\tau)\), \(D_0=I-D_1\), and \(B_a=D_aT\). This is exactly the state-label condition and no extra allowed labeling arises because rational solutions of the binary equations are precisely zero and one.

Form the block diagonal matrices and row
\[
      M_a=\operatorname{diag}(A_a,B_a),\qquad
      \alpha=(\alpha_0,-e_1^T),\qquad
      z={\bf1}_{n+d}.
\]
For a given candidate, its equivalence to the input means
\[
       \alpha M_{a_1}\cdots M_{a_t}z=0
                       \quad\text{for every finite word}.
\tag{13}
\]
This infinite family has the following polynomial-size exact existential linear-algebra certificate over Q. Let \(m=n+d\). Introduce unknown rational matrices R of size \(m\times m\), \(C_0,C_1\) also of size \(m\times m\), and a rational row u of length m. Require
\[
                \alpha=uR,\qquad
                RM_a=C_aR\quad(a=0,1),\qquad
                Rz=0 .
\tag{14}
\]
No invertibility or rank predicate on R is imposed. Conditions (14) imply (13) by induction on the word: the row \(\alpha M_w\) always belongs to the row space of R, which annihilates z.

Conversely if (13) holds for rational matrices, let V be the rational span of \(\alpha M_w\) over all finite words. It is a subspace of \(\mathbb Q^m\), and is stable under right multiplication by each \(M_a\), contains \(\alpha\), and annihilates z. Choose a rational basis for V and add zero rows to form R of size m. The coordinate row u and the matrices \(C_a\) representing right multiplication of these rows exist over Q by ordinary linear algebra. They satisfy exactly (14), using zero coefficient rows for the added zeros. The same argument over R proves the familiar real-existential upper bound, but the field-specific equivalence of the certificate is essential here.

Encode nonnegativity of every unknown transition probability \(x\in\mathbb Q\) by \(x=\sum_{\ell=1}^4 y_\ell^2\) with additional rational variables. This is exact because any positive rational u/v is a sum of four rational squares by applying the integer theorem to uv and dividing by v; zero is also covered. Row sums and optional binary labels are polynomial equations. Conditions (14) are polynomial in the unknown entries. If state labels are encoded by the variables \(\tau_j\), introduce explicit \(B_a\) entries and equations \(B_a=D_aT\) to keep all equations at degree at most two. Hence the full system has polynomially many variables, equations and coefficients of polynomial bit length, and degree at most two. Each equation has polynomially many explicitly written monomials. Clear denominators and sum the squared residuals of all equations to obtain one integer polynomial of degree at most four with polynomial encoding length. Its rational solvability is equivalent to the given minimization instance. We need neither solve nor test the real-feasibility promise for this reverse reduction. This proves Theorem 1 in both conventions.

**Corollary 7.1 (unrestricted real target).** For either binary labelled-chain convention, the decision version with a real-valued minimizing chain, without the always-real-feasible promise item 4, is \(\exists\mathbb R\)-complete even on the fair-coin acyclic finite-last-zero input class of items 1–3. Indeed start directly with the real NMF threshold problem, which is \(\exists\mathbb R\)-complete by [S1, Theorem 7], rather than the promised compactification in §3. The construction of §§4–6 and its threshold equivalence applies over \(\mathbb R\) to every such NMF instance. The certificate (14) and its polynomial real equations/inequalities prove the reverse real-existential upper bound (nonnegativity can be encoded by a single real square). This corollary does not apply to inputs already promised to have a small real equivalent, where that real decision question is affirmative by definition.

The underlying ordinary finite linear-algebra criterion for equivalence of weighted automata is classical. We have spelled out its invariant-space existential form only to avoid an exponential word list and rationality assumptions. The undecidability consequence on acceptance of [O] is not a contradiction to real-existential decidability: the question being asked forbids nonrational transition entries. An ordinary real equivalent chain of the requested size may exist throughout the input family. The exact rational problem is recursively enumerable (enumerate rational transition entries and test weighted equivalence using linear algebra). The polynomial equivalence transfers the arithmetic Turing degree and the indicated conditional many-one completeness.

## 8. Scope and sources

[CK] Dmitry Chistikov, Stefan Kiefer, Ines Marušić, Mahsa Shirmohammadi and James Worrell, *On rationality of nonnegative matrix factorization* (SODA 2017), expanded journal *Nonnegative matrix factorization requires irrationality*, [primary SODA manuscript](https://archive.model.in.tum.de/um/bibdb/kiefer/17CKMSW-SODA.pdf), [arXiv:1605.06848](https://arxiv.org/abs/1605.06848). Actual §5, Proposition 5.1 and Corollaries 5.1–5.2 give the concrete matrix-to-chain construction with separately named row and column labels and fixed absorbing label. Its irrationality consequence and basic relationship to NMF are explicitly prior, not a new answer here.

[S1] Yaroslav Shitov, *A universality theorem for nonnegative matrix factorizations*, [arXiv:1606.09068](https://arxiv.org/abs/1606.09068); [expanded January 2021 manuscript](https://vixra.org/pdf/2101.0167v1.pdf). Actual p.3 states the ordered-field/unit-cube strong rational equivalence, its unary-rational-coefficient and expanded-product input model, and polynomial-time construction; Theorem 17 addresses \(H10_{\mathbb Q}\) equivalence directly. We credit the nonsquare compactification as well as the full rational NMF complexity. The new results concern a fixed binary observation alphabet, the fair-coin finite-support promises, and exact minimization over F with a guaranteed small real equivalent.

[O] OpenAI, *Hilbert's tenth problem over the rational numbers*, family 004, October 6, 2026, [immutable announced primary manuscript](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf), Theorem 1.1 and Corollary 7.1. It supplies the conditional undecidability/Turing-degree corollary; our equivalence does not rely on it.

[BB] Manjul Bhargava and Ashay Burungale, *Hilbert's tenth problem over number fields*, [arXiv:2612.08971v2](https://arxiv.org/abs/2612.08971v2), Theorem A and Corollary 1.1(2). Its announced fixed integer definition over Q gives the separately stated conditional computable many-one completeness.

Exact conventional current searches for binary-alphabet labelled-chain minimization and rational hidden-Markov minimization, direct raw WRS (14,045 entries) and AIRR (5,202 entries) searches of labelled Markov/minimization/rational/Diophantine terms, and broad own-repository searches (labelled-chain, rational minimization and Chistikov/Kiefer synonyms) located the credited NMF mechanisms and unrelated probabilistic automata, approximation/bisimilarity and stochastic-process results; no exact binary fair-coin rational minimization with a promised real minimum was located. This is scoped supporting evidence, not an exhaustive first-priority assertion. A separate exact Python diagnostic constructs both chain conventions, both the fair-coin explicit input and the reduced factorization realization, for 20 rational factorization fixtures. It checks 1,264 exact full-cylinder probabilities and 4,176 disjoint-layer steps, all passed. Diagnostic output is supplementary; the proof is not an exhaustive finite test. Two independent cold mathematical reconstructions checked the bounded circuit preprocessing, fair-coin trie, both layer-count reductions and the rational invariant-space reverse certificate. The proof concerns stochastic infinite-output chains and their exact cylinder laws, not weighted automata with arbitrary signs, general memoryless strategy synthesis, fixed-dimension minimization, candidates restricted to fair-coin transitions, or approximate minimization.

