# Exact quantum hidden Markov memory minimization: binary fair-coin processes, orthogonal clock supports, and rational Diophantine complexity

Blake Stone — 1 January 2027

## Abstract

Zonnios, Boyd and Binder's work on quantum generative complexity asks how to identify the least Hilbert-space dimension of models generating a prescribed classical stochastic process. We establish an exact arithmetic reduction for this minimization problem. Even binary output processes supplied by entirely classical fair-coin generators can encode the exact PSD rank of a rational matrix over the coefficient field of the candidate quantum instrument. The proof uses a long deterministic delay to amplify an arbitrary factorization cut; the positions of a visible synchronization marker force mutually orthogonal quantum memory supports at the different times, rather than merely independent classical states. We obtain unconditional polynomial-time equivalence between exact rational-real quantum instrument dimension and Hilbert's tenth problem over the rationals, including a promise that a real instrument of the required dimension exists. The result holds for both initialized processes with finite output support and stationary processes consisting of independently generated synchronized cycles. We also give the real-existential completeness consequence without that promise. The field restriction concerns Choi matrices and density matrices, not the choice of individual Kraus amplitudes. The undecidability consequence depends on the announced rational Diophantine result.

## 1. Model and claims

A finite quantum hidden Markov model in the operational generative sense is a Hilbert space of dimension d, an initial density matrix \(\rho\), and a fixed binary quantum instrument \((\Phi_0,\Phi_1)\): the maps act on \(d\)-by-\(d\) matrices, are completely positive (CP), and \(\Phi=\Phi_0+\Phi_1\) is trace preserving. For a word \(w=a_1\cdots a_n\) let
\[
 \Phi_w=\Phi_{a_n}\circ\cdots\circ\Phi_{a_1},\qquad
 p(w)=\operatorname{Tr}(\Phi_w(\rho)).
\tag{1}
\]
These are the probabilities of the first n output symbols, with \(p(\varnothing)=1\). Two models are equivalent if all their probabilities (1) agree. Arbitrary finite quantum instruments are allowed; there is no unifilarity, pure-memory restriction, unitary-gate restriction, rank-one Kraus restriction, or external clock available at no memory cost. There is a single fixed instrument for every step. This is exactly the generative observable-process model of Zonnios, Boyd and Binder [Z, §§II–III, Eqs. (1)–(2)], with memory cost ordered by Hilbert-space dimension (equivalently by its logarithm). A stationary model will mean one with \(\Phi(\rho)=\rho\). This implies stationarity of the observed output; in our stationary theorem the minimizing models may be required to satisfy this stronger internal stationary condition.

Fix one of \(F=\mathbb Q,\mathbb R,\mathbb Q(i),\mathbb C\). An F-model requires \(\rho\) and the two Choi matrices to have entries in F (real symmetric for the real fields, Hermitian for the complex fields). Positivity and complete positivity have their ordinary ambient real/complex meanings; even for real-entry models the maps extend completely positively to complex matrices. Our rational decision problem means the real-entry field \(\mathbb Q\), not the different Gaussian-rational field. A rational CP map need not have a Kraus family whose individual matrices are rational, and no such extra constraint is imposed. Choi entries and superoperator entries are permutations of one another, so imposing the coefficient field on either representation is identical.

Let \(D_F(X)\) be the least d of an F-model generating a process X supplied by a rational classical labelled Markov chain. The latter is always a particular rational-real quantum model on a basis state space: for a classical transition \(t^{(a)}_{ij}\) emitting a and moving from i to j, use the instrument
\[
 \Phi_a(Z)=\sum_{i,j}t^{(a)}_{ij}\langle i|Z|i\rangle
                                             |j\rangle\langle j|.
\tag{2}
\]
Its Choi matrix is diagonal with entries \(t^{(a)}_{ij}\); all entries are rational and the initial state is diagonal with the classical initial distribution. Its trace-preserving sum follows from row stochasticity. This embedding is prior; the hard question is minimization over every quantum instrument on a possibly smaller space, including coherent models.

**Theorem 1.** Deciding \(D_{\mathbb Q}(X)\le d\), for input given explicitly by rational Choi/state matrices, is polynomial-time many-one equivalent to rational Diophantine solvability \(H10_{\mathbb Q}\). The lower reduction has a rational classical binary generator (2) with only fair-coin or deterministic nonzero transitions, and a promise \(D_{\mathbb R}(X)\le d\).

The result holds in each of the following two restricted input classes:
- initialized processes with a deterministic classical initial state, support on words of one fixed finite length followed by ones forever, and an explicit acyclic classical generator before a single absorbing state;
- stationary processes supplied by a classical cyclic generator with an invariant rational diagonal initial state, iid cycle samples after a visible synchronization marker, and a deterministic period between successive markers. An internally stationary real model with at most the threshold dimension is promised, and a rational candidate may also be required to be internally stationary.

Thus these are two separate hardness statements, not the assertion that an initialized absorbing-tail process with nontrivial outputs is already stationary.

The polynomial reductions themselves need no unproved arithmetic input. If the announced theorem [O] about \(H10_{\mathbb Q}\) is accepted, the promised rational quantum memory problem is undecidable and has Turing degree \(0'\). The announced fixed integer-definability theorem [BB] also implies recursively enumerable completeness under computable many-one reductions. These are conditional transfers. No result on approximate equivalence, generic learning performance, a universal lower bound on physical coherence, minimal Kraus rank, or Gaussian-rational Diophantine complexity follows.

**Corollary 2.** Without the always-real-feasible promise, the real-entry exact quantum memory decision problem is \(\exists\mathbb R\)-complete already on either of the same classical binary input classes. For the complex-entry model the same reduction gives polynomial hardness from complex PSD rank and membership in \(\exists\mathbb R\); in particular applying the complex PSD-rank classification of [S2, Theorem 3.4] yields the corresponding \(\exists\mathbb R\)-completeness. We distinguish that cited complex antecedent from the rational-real theorem and do not identify Gaussian-rational PSD rank with rational-real PSD rank.

The key mechanism is the following field-preserving amplification theorem, proved in §§2–6.

## 2. A dyadic preparation/measurement table with exact anchored PSD rank

For any nonnegative rational p-by-q matrix A let \(r_F(A)\) be its positive semidefinite rank over F: the minimum r for which F-entry PSD matrices \(P_i,Q_j\) have \(\operatorname{Tr}(P_iQ_j)=A_{ij}\). We take A nonzero with no zero columns (zero columns can be deleted first).

Recall a useful compression fact over F. Suppose PSD matrices \(P_i\) are supported on a k-dimensional subspace with full-column-rank F-basis matrix B, and set \(C=(B^*B)^{-1}B^*\). Then the factors \(CP_iC^*\) and \(B^*Q_jB\) are F-PSD of size k and preserve every trace pairing, because \(BC\) is the orthogonal projection onto that subspace and \(P_i=(BC)P_i(BC)^*\). The support or kernel of a matrix over F has a basis over F by Gaussian elimination. This uses no orthonormal coordinates assumed rational.

Choose a positive integer D clearing all denominators of A (the product of denominators suffices), and put \(C_0=DA\), with nonnegative integer entries. Choose a power of two \(R=2^b\) such that
\[
                  R> 8\max_j\sum_i(C_0)_{ij}.
\tag{3}
\]
All bit lengths remain polynomial in those of A, and b is polynomial. Let \(v\) be the least power of two at least \(q+1\). Define a rational column-stochastic table M of p+1 outcomes and v preparations by
\[
 M_{ij}=(C_0)_{ij}/R \ (i\le p,j\le q),\quad
 M_{0j}=1-\sum_{i=1}^p M_{ij}\ (j\le q),
\]
\[
 M_{ij}=0 \ (i\le p,j>q),\qquad M_{0j}=1\ (j>q).
\tag{4}
\]
The label 0 denotes the extra outcome, not the output bit; it will receive a fixed binary code word like all other outcomes. The v−q extra preparations are identical deterministic anchors. The table is dyadic. Let the joint probability matrix J, with rows indexed by preparation labels and columns by outcomes, be
\[
                  J_{ji}=v^{-1}M_{ij}.
\tag{5}
\]
It sums to one, has uniform positive row marginal \(1/v\), and dyadic entries of denominator dividing \(Rv=2^{b'}\), where \(b'=b+\log_2 v\). The size and bit length of this description are polynomial. PSD rank is invariant under positive rational global scaling and transposition (swap the two factor families), so \(r_F(J)=r_F(M)\).

**Lemma 2.1.** For all four fields F,
\[
 r_F(J)=r_F(A)+1
 = \min\{d:\ M_{ij}=\operatorname{Tr}(E_i\rho_j),\
        E_i,\rho_j\in\operatorname{PSD}_d(F),\
        \sum_iE_i=I,\ \operatorname{Tr}\rho_j=1\}.
\tag{6}
\]
In particular this is a field-preserving normalization of a single specified stochastic table, not just an approximate conversion.

Proof. Let r be the minimum PSD factor dimension of A. The sum T of its first factors is positive definite, since otherwise all their supports lie in \(\operatorname{im}T\) and the compression fact reduces the dimension. Use the same statement for \(C_0\), which has unchanged rank. Over F choose an invertible matrix S such that
\[
                 \tfrac14 I\preceq STS^*\preceq\tfrac12 I.
\tag{7}
\]
This is possible by approximating \(\sqrt{3/8}\,T^{-1/2}\) in the ambient field by F-entry matrices, using density and strict spectral bounds; invertibility is open. With \(P'_i=SP_iS^*\), \(Q'_j=S^{-*}Q_jS^{-1}\), all input trace pairings are exact. Write \(T'=\sum_iP_i'\); by (7),
\[
             \operatorname{Tr}Q'_j\le4\operatorname{Tr}(T'Q'_j)
                                    =4\sum_i(C_0)_{ij}<R/2.
\]
Define F-entry effects and states in size r+1 by
\[
 E_i=P_i'\oplus0\ (i\le p),\quad
 E_0=(I-T')\oplus1,\quad
 \rho_j=R^{-1}Q_j'\oplus(1-R^{-1}\operatorname{Tr}Q_j')
                   \ (j\le q),\quad
 \rho_j=0_r\oplus1\ (j>q).
\tag{8}
\]
Every effect and state is PSD, the effect sum is identity, the state traces are one, and their pairing is (4). This proves the upper inequalities in (6), with no actual irrational normalization of rational factors.

For any F-PSD factorization of M, write its factors as \(A_i,B_j\) with dimension d and choose an anchor \(j_*>q\). The nonzero value \(M_{0j_*}=1\) implies \(B_{j_*}\ne0\). All original effects satisfy \(\operatorname{Tr}(A_iB_{j_*})=0\), hence \(A_i B_{j_*}=0\). Indeed for two PSD matrices X,Y, trace zero forces \(Y^{1/2}XY^{1/2}=0\) and then \(XY=0\) in the ambient field. All original \(A_i\) are supported on the F-defined kernel of \(B_{j_*}\), of dimension at most d−1. Compress as above, take just j≤q and i≤p, and rescale the second factors by \(R/D\). This gives an F-PSD factorization of A of size at most d−1. Hence \(d\ge r+1\) even before imposing quantum normalization. This proves (6). \(\square\)

The companion prepare-and-measure theorem [P] gives the same one-level normalization for general rational stochastic padding. The particular dyadic padding here makes the eventual classical input use only fair coins. The unrestricted PSD-rank/POVM normalization [L] is classical; field safety and the exact additional anchor rank are essential here.

## 3. Explicit binary output processes and classical fair-coin inputs

We define two output processes from the same J, each using a polynomially long delay \(L\). For row/preparation labels choose distinct fixed-length binary codes \(x_j\) of length h, and outcome codes \(y_i\) of length g, where \(h=\max(1,\lceil\log_2 v\rceil)\), \(g=\max(1,\lceil\log_2(p+1)\rceil)\). In the stationary version replace each ordinary bit a of each code by the two-bit word \(0a\). This doubles the code lengths and ensures that codes contain no consecutive ones even at the joins between their encoded bit pairs; henceforth h,g mean the actual code lengths in the version being used. Set \(B=b'\).

The initialized version has law
\[
       1\,0^B\,x_j\,0^L\,y_i\,0\,1^\infty
                  \quad\text{with probability } J_{ji}.
\tag{9}
\]
All paths have their last zero at the same position N; it is the final written zero before the infinite ones. No other structure of the codes is needed in this version.

The stationary version consists of iid consecutive cycles
\[
              11\,0^B\,x_j\,0^L\,y_i\,0
                \quad\text{with probability } J_{ji},
\tag{10}
\]
with a uniformly random phase in the cycle (of length \(N=2+B+h+L+g+1\)). More formally, take a two-sided sequence of iid choices \((j,i)\) of law J for the cycles, choose a starting phase uniformly from \(0,\ldots,N-1\) independently, concatenate the cycles, then restrict the resulting sequence to times starting at one. This defines a stationary binary process. The marker 11 occurs exactly once per cycle, at its start: the prelude and delay contain zeros, the first bit of every encoded bit pair is zero, the last payload bit is followed by the final zero, and each cycle ends with zero. The marker is therefore a run of exactly two ones, and neither a boundary join nor a code produces any additional 11. The spacing between starts is deterministically N.

Both laws admit explicit polynomial-size classical generators with nonzero transition probabilities only \(1/2,1\). The fair-coin sampling is the same as the binary classical construction in [C, §4], reproduced here. Partition \([0,2^B)\) into consecutive integer intervals with lengths \(2^B J_{ji}\). Decompose each interval into at most \(2B+1\) aligned dyadic intervals: in the binary interval tree, take its maximal contained blocks, arising along the two endpoint boundary paths, with at most two per level. Each block is a binary prefix of length at most B. These prefixes over all cells are disjoint, cover all B-bit words, and form a complete prefix code. Their prefix trie has polynomial size \(O(v(p+1)B^2)\). At every internal node both children exist, so choose by a fair coin, emitting the observed symbol zero for either transition. Once the leaf selects its cell, pad with deterministic zeros until exactly B zeros have been observed. The selected cell has law J; early termination causes no variation of observed prelude length. These padding paths can be stored separately using polynomially many states.

Precede the sampler by the deterministic initial symbol 1 in (9) or deterministic two-symbol marker 11 in (10). After the sampler emit deterministic paths for \(x_j0^Ly_i0\), remembering the selected cell in the classical state. Then enter an absorbing state emitting 1 for (9), or reset to the unique pre-marker start state for (10). The number of states is polynomial in J's explicit input size and L. No randomness other than fair coin choices is used. In (9) take initially the deterministic start state. In (10) take the uniform mixture of the classical state distributions at times \(0,\ldots,N-1\) beginning at the pre-marker start. This mixture is rational, can be computed by N successive iterations of the rational stochastic matrix, is invariant because time N is the same deterministic start again, and gives exactly the uniformly shifted iid-cycle output law. For fixed constructed polynomial N, the exact rational arithmetic has polynomial bit length (transition entries are dyadic with denominator at most two). Embed the classical generators into quantum models using (2), with the same explicitly rational initial distributions. The generator in the initialized case is acyclic before its single absorbing state. In the stationary case there is a deterministic reset at each complete cycle, not an absorbing transient chain.

## 4. Quantum lower bound: clock phases force orthogonal support subspaces

We prove a lower bound on the dimension of *every* F-entry quantum instrument producing the specified process, even if not obtained by compressing a classical generator, and with completely unrestricted coherent operations. A CP map has a positive adjoint under the Hilbert–Schmidt pairing. The adjoint of the trace-preserving sum is unital. Consequently any finite future event A depending on \(\ell\) symbols has an effect
\[
            E_A=\sum_{w\in A}\Phi_w^*(I),
\tag{11}
\]
where the sum is over the corresponding length-\(\ell\) words. It satisfies \(0\preceq E_A\preceq I\), since the full sum over length-\(\ell\) words equals \((\Phi^*)^\ell(I)=I\); the probability of the event from a density matrix \(\sigma\) is \(\operatorname{Tr}(E_A\sigma)\). The effect belongs to F whenever the instrument does. For a specified event of the form 'a particular symbol or marker occurs starting at a designated relative position', the sum can also be written by composing powers of \(\Phi^*\) with the one- or two-symbol effect. We only need finite events, not operator limits for infinite future outputs.

A fundamental positivity implication is
\[
 \operatorname{Tr}(E\sigma)=1,\quad \operatorname{Tr}(E\tau)=0,\quad
 0\preceq E\preceq I,\quad
 \sigma,\tau\succeq0,\ \operatorname{Tr}\sigma=\operatorname{Tr}\tau=1
 \quad\Longrightarrow\quad
        \operatorname{im}\sigma\perp\operatorname{im}\tau .
\tag{12}
\]
Indeed the first identity implies \(\operatorname{Tr}((I-E)\sigma)=0\), hence \(\operatorname{im}\sigma\subseteq\ker(I-E)\); the second gives \(\operatorname{im}\tau\subseteq\ker E\). Distinct eigenspaces of a Hermitian E are orthogonal. This is stronger than the distinguishability of two classical sets of states: it accounts for all possible nonorthogonal quantum memory encodings and mixture decompositions. It is exact because the future events have probabilities one and zero.

Let \(t_0=1+B+h\) for (9) and \(t_0=2+B+h\) for (10), and define the \(L+1\) cuts \(t_d=t_0+d,\ 0\le d\le L\). These cuts are after the row codes and through the deterministic delay, leaving the complete outcome code and following zero still to be read.

In version (9), let \(\sigma_t=\Phi^t(\rho)\) be the averaged density after t observed symbols. If \(t<t'\) are two of the selected cuts, at relative position \(N-t\) in the future the output from \(\sigma_t\) is almost surely zero, while the output from \(\sigma_{t'}\) is almost surely one. This follows from the deterministic last-zero position N and all subsequent ones of (9), together with equivalence of the candidate model's output law. Equation (12) for the effect of this relative-symbol event proves the desired support orthogonality.

In version (10), condition on the event that the first two observed symbols are 11. This has probability exactly \(1/N\), and fixes the start at a cycle marker; the subsequent cell of that cycle has law J. Let \(\sigma_t=N\Phi^{t-2}(\Phi_{11}(\rho))\) for the selected cuts t≥2. It is the trace-one averaged conditional memory state at that cut, since the initial event has probability \(1/N\) and the sum instrument is trace preserving. For distinct selected times \(t,t'\) (whose difference has absolute value ≤L<N), the event that 11 occurs at future relative positions \(N+1-t,N+2-t\) has probability one from \(\sigma_t\) and zero from \(\sigma_{t'}\). Indeed the conditioned law has marker starts exactly at the absolute positions \(1,1+N,1+2N,\ldots\). The same relative positions when started at t' correspond to the absolute marker candidates \(N+1+t'-t,N+2+t'-t\); their displacement is nonzero modulo N. Both event positions are positive because t≤N−1. Thus (12) applies to these conditional memory states exactly. This does not assume that the alternative quantum model carries an explicit classical phase or that its initial density is invariant; equal observable laws alone imply the support constraint. In particular it also holds in the more restrictive stationary candidate class.

In both cases we have constructed \(L+1\) mutually orthogonal subspaces \(V_t=\operatorname{im}\sigma_t\). All defining matrices have entries in F, and so their subspaces admit F-bases. We next show
\[
                         \dim V_{t_d}\ge r_F(A)+1 .
\tag{13}
\]

For the initialized version put \(P_{j,d}=\Phi_{1\,0^B x_j0^d}(\rho)\). These are unnormalized positive post-prefix density matrices with entries in F. Their sum is \(\sigma_{t_d}\), since the possible prefixes at this cut are exactly those words (and any impossible word has zero trace and hence zero PSD output). In the stationary version take
\[
 P_{j,d}=N\Phi_{11\,0^B x_j0^d}(\rho).
\]
Their sum is the corresponding conditional \(\sigma_{t_d}\): every post-delimiter prefix is one of those words, and the factor N is the reciprocal probability of the marker. In either case each \(P_{j,d}\) is supported on \(V_{t_d}\) because it is positive and bounded in Loewner order by their sum.

Define the future effects \(Q_{i,d}=\Phi_{0^{L-d} y_i0}^*(I)\). These are F-PSD, even if the candidate instrument or its effect family has high rank or nontrivial coherences. Taking the product of word maps in (1) gives
\[
                   \operatorname{Tr}(P_{j,d}Q_{i,d})=J_{ji}.
\tag{14}
\]
For version (9) this is the probability of its finite word through the last zero. For (10) it is that probability conditioned on the opening marker, accounted for by the factor N. Compress the factors on \(V_{t_d}\) by the field-preserving compression formula of §2. Equation (14) is then an F-PSD factorization of J of dimension \(\dim V_{t_d}\). Lemma 2.1 proves (13).

Orthogonality of the \(L+1\) supports and (13) imply that every equivalent F-model has dimension at least
\[
                     (L+1)(r_F(A)+1).
\tag{15}
\]
This is a dimension lower bound, not a lower bound on the dimension of the real vector space of density matrices or a square-root Hankel-rank estimate. The perfect distinguishability across clock phases makes the Hilbert-space dimensions themselves add. Equally important, the PSD factorization on each phase is still over the original field, because all prefix states, future effects and compression matrices are in that field. Passing to a convenient irrational orthonormal basis would lose precisely the property needed for rational hardness.

## 5. A matching field-valued upper construction up to bounded overhead

Let \(r=r_F(A)\) and \(s=r+1\). Use the normalized effects \(E_i\) and states \(\rho_j\) from Lemma 2.1. We construct a fixed binary instrument on a direct sum of classical one-dimensional clock/suffix spaces and \(L+1\) copies of \(F^s\). Interpret all of them in the ambient real or complex Hilbert space. All maps described below are linear CP maps on that one direct sum; no time-dependent external control is used. The abstract clock is explicitly included in the counted Hilbert dimension.

The output prefix is deterministic \(1\,0^B\) or \(11\,0^B\), as appropriate. Allocate at most \(B+2\) one-dimensional clock spaces to emit that prefix, one per symbol. Then use a classical row prefix trie consisting only of the proper prefixes of the x_j. It uses at most \(vh\) one-dimensional spaces including its root. Choose row label j uniformly via the conditional next-bit probabilities of this code trie (ratio of the number of descendant labels to the number of labels beneath the current prefix). On the last emitted row bit, instead of moving to a row leaf, prepare the density matrix \(\rho_j\) in the first s-dimensional quantum delay space. This is a CP map from its preceding one-dimensional clock block to the delay block, multiplied by the conditional label selection probability. Thus the normalized density states are produced with exact uniform row marginal \(1/v\).

Use \(L+1\) such s-dimensional delay spaces, copying the same density to the next space and emitting zero at each of the first L transitions. These copies are implemented by the coordinate identity isometries between the two specified blocks, not a global unitary requiring extra levels. The current block index determines the transition inside the one fixed instrument. From the last delay space perform the POVM \(\{E_i\}\) and simultaneously emit the first bit of \(y_i\), then prepare a definite classical state labelled with the remaining suffix. The CP outcome maps from that delay block to the suffix block are explicitly
\[
              Z\ \longmapsto\ \operatorname{Tr}(E_i Z)\,|u_i\rangle\langle u_i|,
\tag{16}
\]
where \(u_i\) is the designated suffix state (shared between equal suffixes). Combine maps with the same emitted bit by summation. There are at most \((p+1)g\) deterministic suffix spaces, including the empty suffix, each remembering the remaining output bits. At the empty suffix emit the final zero. For version (9) transition to the one-dimensional absorbing space emitting 1 forever; for version (10) reset to the initial pre-marker space. The reset is a deterministic classical-state preparation. The output law of one cell is exactly \(v^{-1}\operatorname{Tr}(E_i\rho_j)=J_{ji}\). All parts of (9)–(10) are therefore generated with their stipulated timing.

For clarity we check the global quantum instrument conditions. First pinch the whole input onto the orthogonal direct-sum clock blocks (discard all off-diagonal block terms). This is a real-coordinate completely positive trace-preserving map. In each block apply the appropriate CP branch maps just described, placing their outputs in the designated target blocks. Sum all maps with emitted symbol zero to define \(\Phi_0\), and all maps with emitted symbol one to define \(\Phi_1\). Every summand is CP. On a classical one-dimensional block the sum of its branch probabilities is one; on a delay block the single shift isometric map is trace preserving; on the last delay block the sum of the traces in (16) equals \(\operatorname{Tr}Z\) because \(\sum_iE_i=I\). The suffix and reset/absorbing branches are trace preserving on their blocks. Hence the sum instrument preserves the trace of each diagonal block, and by pinching preserves the full trace. This is a time-homogeneous binary instrument on the whole computed state space, including on inputs with coherent superpositions of different clock blocks.

Every map has entries in F in the fixed coordinate matrix basis: a preparation uses the F-entry matrix \(\rho_j\), a readout (16) uses entries of \(E_i\), a shift uses only zeros and ones, and the scalar row probabilities are rational. For example the Choi matrix of (16) is \(E_i^T\otimes |u_i\rangle\langle u_i|\), after inserting the indicated coordinate blocks, which is PSD and F-entry. Thus no irrational Kraus square root ever has to be used as a certificate. Complete positivity follows either directly from this Choi form or the elementary CP properties above.

A dimension upper bound is
\[
        (L+1)s+H,\qquad H=B+2+vh+(p+1)g+2 .
\tag{17}
\]
The last two one-dimensional spaces allow the tail and any separator overhead; the explicit construction fits this bound in both versions. H is polynomial and does not depend on factor entries or on r. For the initialized version use the pure pre-prefix basis state. For the stationary version start from the pre-marker basis state \(\omega\), and replace it by
\[
           \bar\omega=\frac1N\sum_{\ell=0}^{N-1}\Phi^\ell(\omega).
\tag{18}
\]
The construction returns to precisely \(\omega\) after N steps for every possible cycle, so \(\Phi^N(\omega)=\omega\). This makes \(\Phi(\bar\omega)=\bar\omega\). Formula (18) has the required F entries and is a PSD trace-one matrix. Its observed law is exactly the uniform phase iid-cycle law (10), because starting from the reset state each cycle is independently generated and the conditional memory at any position agrees with that obtained from the corresponding offset of the infinite reset-start sequence. The average over offsets gives the stationary one-sided law. Thus the upper-bound realization is internally stationary when required.

Let \(k\ge1\) be an input PSD rank threshold. Choose \(L=H+1\) (for each version its corresponding h,g) and define the memory bound
\[
                          d=(L+1)(k+1)+H.
\tag{19}
\]
If \(r_F(A)\le k\), (17) realizes the process within d levels. If \(r_F(A)\ge k+1\), (15) forces dimension at least \((L+1)(k+2)>d\), since \(L+1>H\). Therefore
\[
                 r_F(A)\le k\quad\Longleftrightarrow\quad
               D_F(X)\le d
\tag{20}
\]
for both versions. In the stationary version \(D_F\) may even demand invariant initial state; the upper construction is invariant and the lower bound holds without that assumption. All four fields are covered by the *same* J and binary classical source process. Its size, the explicit rational Choi arrays from (2), and the output threshold (19) are polynomial in the rational input matrix and threshold bit lengths. If k exceeds the smaller matrix dimension answer yes directly; similarly treat zero matrices and zero-array edge cases by trivial fixed generators. This makes the transformation a total polynomial reduction.

## 6. Hardness and the real-feasible promise

The companion rational PSD result [S] establishes a polynomial-time many-one reduction from \(H10_{\mathbb Q}\) to \(r_{\mathbb Q}(A)\le k\) for rational nonnegative matrices with a fixed finite integer entry palette, no zero rows or columns, and an always-real-feasible promise \(r_{\mathbb R}(A)\le k\). This is the arithmetic antecedent used here. Shitov's real PSD-rank theorem [S1] and rational-versus-real separation of Fawzi, Gouveia and Robinson [G] are explicitly prior; the field-safe promise in [S] is its specific new construction.

Apply (20) to those matrices. Its rational-real version proves
\[
 f\text{ has a rational zero}\quad\Longleftrightarrow\quad
                 D_{\mathbb Q}(X_f)\le d_f
\tag{21}
\]
while its real version independently gives \(D_{\mathbb R}(X_f)\le d_f\) for every f. Thus the proposed rational memory threshold remains arithmetically hard even though small ordinary real instruments are guaranteed. In the stationary version the small real instrument has an invariant real density matrix by (18). The generator given to the decision routine is the explicit classical fair-coin one of §3, not that hidden small model. This completes the lower reductions of Theorem 1.

For Corollary 2, start with unrestricted real PSD rank [S1, Theorem 7.1], and use (20) directly, without the always-real-feasible restriction. The real-existential upper bound below completes the equivalence. For the standard complex model use the exact F=\(\mathbb C\) version of (20) and the complex PSD-rank theorem cited at [S2, Theorem 3.4]; the recent complexity compendium [K] lists this complex theorem specifically. This is not a hardness inference from real PSD rank to complex PSD rank (which could fail under relaxing the field). The field-specific statement (20) also holds for \(\mathbb Q(i)\), giving a reduction from its Gaussian-rational PSD rank. We do not claim that this latter arithmetic source has already been proved equivalent to \(H10_{\mathbb Q}\).

## 7. Reverse polynomial reductions by Choi positivity and invariant word space

We prove the rational Diophantine upper reduction for arbitrary rational-real quantum input as specified, not only the hard subclass, including stationary candidates if they are requested. With input Hilbert dimension n, a threshold d≥n is trivial for the unconstrained-initial-state problem. For the stationary-input problem we assume the input model is itself internally stationary, as in its definition, so the same trivial yes case applies. Smaller candidates can be padded to exactly d by adjoining unused orthogonal dimensions; pinch block inputs and on the added block use the map preparing a fixed added basis state while emitting 1, and initialize the original block with the smaller initial density and zeros in the new block. This map is trace preserving and retains an invariant initial state if the old one was invariant. Thus we may assume \(1\le d<n\) and quantify candidate matrices of dimension exactly d.

Introduce unknown real-rational symmetric matrices \(J_0,J_1\) of size \(d^2\) for the two Choi matrices, and \(\rho'\) of size d for the candidate initial density. Impose PSD on all three, \(\operatorname{Tr}\rho'=1\), and
\[
             \operatorname{Tr}_{\rm output}(J_0+J_1)=I_d .
\tag{22}
\]
By the Choi theorem these conditions are exactly a valid quantum instrument and density state. The partial-trace formula is in the convention \(J(\Phi)=\sum_{ij}|i\rangle\langle j|\otimes\Phi(|i\rangle\langle j|)\); any fixed equivalent convention gives the corresponding linear equation. For invariant-state candidates add \((\Phi_0+\Phi_1)(\rho')=\rho'\), a system of bilinear equations in the unknown instrument and density entries. These impose the true quantum conditions; it is insufficient to require only entrywise nonnegativity or stochasticity of an arbitrary vectorized operator.

For rational symmetric PSD matrices, positivity can be encoded as \(XX^T\) with a rational rectangular matrix X of width at most four times its order. Indeed rational symmetric LDL elimination with permitted permutations gives nonnegative rational diagonal pivots and a rational triangular factor; every positive rational is a sum of four rational squares by Lagrange's theorem after clearing a denominator. Conversely any such Gram product is PSD. Introduce the Gram witnesses and equality constraints for all three matrices. This does **not** increase the intended Hilbert-space dimension or claim the existence of a rational square Cholesky factor. It is just an exact polynomial representation of rational PSD positivity. All matrices now have size polynomial in n and the input encoding length.

Let \(A_a,B_a\) be the superoperator matrices, in any fixed coordinate vectorization, of the input and candidate maps. They have sizes \(n^2,d^2\), respectively. With \(M_a=\operatorname{diag}(A_a,B_a)\), let
\[
 x=\binom{\operatorname{vec}(\rho)}{\operatorname{vec}(\rho')},
 \qquad z=(\operatorname{vec}(I_n)^T,-\operatorname{vec}(I_d)^T).
\]
With real vectorization these are exact column evolution matrices and row trace functional. Their difference of word probabilities is \(z M_{a_t}\cdots M_{a_1}x\). Thus equivalence means that this expression vanishes for every finite word. Put \(m=n^2+d^2\), introduce unknown m-by-m matrix R, m-by-m matrices \(T_0,T_1\), and a column u of length m, all rational. Require
\[
                    x=Ru,\qquad M_aR=RT_a\ (a=0,1),
                    \qquad zR=0 .
\tag{23}
\]
No rank or invertibility condition on R is necessary. These equations imply equivalence by invariance of the column space of R, containing x and annihilated by z. Conversely if all word probabilities agree, the rational span of \(M_wx\) is a rational invariant subspace contained in the kernel of z. Take a rational basis as columns of R and pad with zero columns to length m; coordinates of x and the action of each \(M_a\) then give u and \(T_a\) satisfying (23). This is the usual finite linear equivalence principle expressed as an existential polynomial system over the actual field. It is similar in purpose to the invariant-space equivalences in the classical companion [C] and the established quantum process identifiability literature [R]. No need to enumerate exponentially many cylinder constraints or assume an exact minimizer has a short rational representation.

The Choi/superoperator permutation relations, Gram certificates, trace constraints, optional invariant-density constraint and (23) comprise polynomially many explicitly represented rational polynomial equations, of degree at most two by taking separate variables for Choi and superoperator entries. The coefficients and number of terms have polynomial bit length. Clear the rational denominators and sum the squares of the residuals to obtain one integer polynomial of degree at most four. Rational solvability is equivalent to the existence of a rational candidate of the required dimension. This supplies the reverse polynomial-time reduction to \(H10_{\mathbb Q}\), also on the promised family (the algorithm need not verify the promise). Rational instruments and states have exactly checkable positivity via rational elimination, and equivalence via the finite linear invariant space, so the decision problem is recursively enumerable by enumerating candidates.

For real-entry candidates the same system with real Gram witnesses gives membership in \(\exists\mathbb R\). For complex candidates split all variables into real and imaginary parts, use Hermitian Gram products \(XX^*\), and take real and imaginary parts of the linear and bilinear equations. The vectorization certificate (23) works over the complex field; its complex column span is invariant and annihilated by the complex-linear trace row. Matrix conjugation becomes a linear sign operation after splitting. The resulting existential real system has polynomial size. This proves the real/complex upper bounds. In particular the complex upper bound is for CP maps, not for arbitrary complex nonpositive linear representations.

## 8. Scope and comparisons

The above reduction is specific to **exact** equality of all output probabilities. It uses the zero-probability anchor preparation and perfectly distinguishable marker phases. If these zeros are replaced by small positive numbers, (12) becomes only an approximate distinguishability statement, which does not imply exact orthogonality or the same rank threshold. There is no claim concerning approximate compression, robust numerical synthesis, or whether physical devices must have rational entries. Nor do we assert anything about stationarity with aperiodicity/mixing: the stationary hard family has a deterministic observable marker period. The initialized finite-support family is a different input restriction, not implied by stationarity.

The chronological source relationship is as follows. The unrestricted normalization of a PSD rank factorization as a one-POVM communication experiment is prior [L]; the one-level rational normalization is proved in [P] and in the tailored dyadic form here. The prior rational-versus-real PSD rank separation [G], unrestricted real PSD rank complexity [S1], and later complex rank complexity [S2] are credited. The exact rational PSD rank arithmetic equivalence under a real-feasible promise is [S], not a new number-theoretic claim here. The classical binary delay/fair-coin amplification is [C]; the new quantum step is that *orthogonal supports* forced by perfectly distinguishable future phases give an additive Hilbert-space dimension bound, and each conditioned support yields an F-valued PSD factorization. Existing spectral invariants and linear realization/identifiability bounds are not claimed new. Unlike a generic rank bound on operator-space representations, (15) uses the exact PSD cone within each orthogonal clock space and therefore survives field restrictions.

## References

[Z] Magdalini Zonnios, Alec Boyd and Felix C. Binder, *Quantum generation of stochastic processes: spectral invariants and memory bounds*, New J. Phys. 27 (2025), 064507, [DOI 10.1088/1367-2630/addc10](https://doi.org/10.1088/1367-2630/addc10), [arXiv:2412.12812v2](https://arxiv.org/html/2412.12812v2) (September 29, 2026). Actual §§II–III, Eqs. (1)–(2), define the fixed-instrument/initial-state generative model and minimum log Hilbert dimension. Introduction discusses the difficulty of identifying memory-minimal models; Theorems 2–3 concern spectral lower bounds and comparison with strictly incoherent/classical maps. We prove a complexity classification on an explicit hard family, not the first generative dimension bound.

[R] Paul M. Riechers and Thomas J. Elliott, *Identifiability and minimality bounds of quantum and post-quantum models of classical stochastic processes*, [arXiv:2509.03004v1](https://arxiv.org/abs/2509.03004). Earlier linear comparison/identifiability of classical, quantum and generalized stochastic models and bounds on minimal quantum dimension. Our polynomial existential certificate uses classical invariant-space linear algebra together with CP/positivity and field constraints.

[M] Soueidi El Gheteb and Abdessatar Souissi, *Hidden Quantum Markov Processes: Mealy Formulation and Observable Reduction*, [arXiv:2611.18040v1](https://arxiv.org/html/2611.18040v1), actual §§2.4, 5 define the operational model and its quantum Mealy lift; their rank obstruction/minimal intermediate dimension for Moore factorization of a fixed transition expectation is distinct from minimizing all models of a fixed measured classical process. Our claim does not address recovery of nonclassical output correlations or the rank of a chosen Kraus lift.

[S1] Yaroslav Shitov, *The complexity of positive semidefinite matrix factorization*, SIAM J. Optim. 27 (2017), [DOI 10.1137/16M1080616](https://doi.org/10.1137/16M1080616), [arXiv:1606.09065](https://arxiv.org/abs/1606.09065), Theorem 7.1, real PSD-rank \(\exists\mathbb R\)-completeness.

[S2] Yaroslav Shitov, *Further \(\exists\mathbb R\)-complete problems with PSD matrix factorizations*, Found. Comput. Math. 24 (2024), 1225–1248, [DOI 10.1007/s10208-023-09610-1](https://doi.org/10.1007/s10208-023-09610-1). Theorem 3.4 is the complex PSD-rank completeness result as explicitly indexed in [K]. Full publisher body was inaccessible in the present check; the exact field-preserving reduction (20) is independently proved here and does not rely on that theorem for the rational-real or real-entry statements.

[K] Marcus Schaefer, Jean Cardinal and Tillmann Miltzow, *The Existential Theory of the Reals as a Complexity Class: A Compendium*, [arXiv:2407.18006](https://arxiv.org/abs/2407.18006), entry for PSD rank credits [S2, Theorem 3.4] for complex PSD rank.

[G] Hamza Fawzi, João Gouveia and Richard Z. Robinson, *Rational and real positive semidefinite rank can be different*, Operations Research Letters 44 (2016), 59–60, [arXiv:1404.4864](https://arxiv.org/abs/1404.4864).

[L] Troy Lee, Zhaohui Wei and Ronald de Wolf, *Some upper and lower bounds on PSD-rank*, [primary manuscript](https://homepages.cwi.nl/~rdewolf/publ/other/LowerPSD.pdf), Lemma 5, the ordinary unrestricted stochastic-table factor normalization.

[S] Blake Stone, *Rational PSD rank and Hilbert's tenth problem: a constant integer palette and an always-real feasible promise*, January 1, 2027. [Immutable companion proof](https://github.com/blakestone-x/math/blob/9b361ebbeab03f0a3d55400b228972aedf997139/Linear-Algebra/Shitov-FawziGouveiaRobinson-RationalPSDRank-HilbertTenth-ConstantPaletteRealFeasiblePromise-20270101/paper.md).

[P] Blake Stone, *Exact rational prepare-and-measure dimension and Hilbert's tenth problem: a field-preserving one-level reduction*, January 1, 2027. [Immutable companion proof](https://github.com/blakestone-x/math/blob/8cc03da74a9dacae999d1365e67e6ef2c56e5888/Mathematical-Physics/LeeWeiDeWolf-Shitov-RationalPrepareMeasureDimension-ExactOneLevelFieldSafeReduction-HilbertTenth-20270101/paper.md).

[C] Blake Stone, *Exact rational state minimization of binary labelled Markov chains is equivalent to Hilbert's tenth problem over the rationals: even fair-coin inputs with a fixed finite observation horizon and a promised real minimizer*, January 1, 2027. Classical companion, which explicitly credits Chistikov–Kiefer–Marušić–Shirmohammadi–Worrell's 2017 growing-alphabet NMF reduction and Shitov's rational NMF universality. [Immutable companion proof](https://github.com/blakestone-x/math/blob/76569cb20c176011eedceb4fdd133d172d0a9775/Theoretical-Computer-Science/ChistikovKieferShitov-BinaryRationalLabelledMarkovMinimization-FairCoinInputs-HilbertTenthEquivalence-20270101/paper.md).

[O] OpenAI, *Hilbert's tenth problem over the rational numbers*, family 004, October 6, 2026, [announced primary manuscript](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf), Theorem 1.1 and Corollary 7.1. Arithmetic antecedent only.

[BB] Manjul Bhargava and Ashay Burungale, *Hilbert's tenth problem over number fields*, [arXiv:2612.08971v2](https://arxiv.org/abs/2612.08971v2), Theorem A and Corollary 1.1(2). Announced fixed-integer-definition antecedent; the stated many-one conclusion is conditional.

Exact direct source checks of [Z] v2 and [M] v1, current searches on quantum hidden Markov exact rational minimization and PSD rank, raw WRS (14,045 entries) and AIRR (5,202 entries) searches of author/source IDs and quantum generative-memory minimization semantics, and broad own-repository searches on these names/terms found no matching field-preserving binary stationary/fair-coin reduction. There is no exhaustive first-priority assertion. The normalized quantum factors, orthogonal phase support argument, both explicit generator constructions and invariant-word-space certificate are fully stated above. A separate exact rational diagnostic for non-diagonal PSD factors verifies all local positivity and trace-preservation conditions in both clock constructions, the stationary density and marker conditioning, 24 exact cell cylinders and 1,806 stationary marker cross-checks, all passed. This is supplementary arithmetic confirmation, not a numerical minimization proof. Three independent cold mathematical reconstructions checked the field-safe dyadic anchor, exact initialized and stationary phase supports, conditional PSD cuts, CP trace-preserving clock and rational Choi/invariant-space reverse encoding. The immutable companion proofs are linked above.
