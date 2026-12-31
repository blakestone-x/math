# Sharp quadratic-exponent counterexamples and square-root-space compression for initial-and-final-state opacity

Blake Stone — December 31, 2026

## Abstract

Initial-and-final-state opacity (IFO) is decidable using \(2^{O(n^2)}\) time for an \(n\)-state nondeterministic transition system. Masopust and Osička showed that the usual relation-enumeration and observer algorithms can require super-exponentially many operations, leaving the existence of a single-exponential decision algorithm open. We prove a distinct, unconditional obstruction: already with full observation, a binary alphabet, one secret pair, and linearly many nonsecret pairs, the shortest word witnessing nonopacity can have length \(2^{\Theta(n^2)}\), matching the elementary relation-monoid upper bound in the quadratic exponent. The mechanism is a square \(m\times m\) sequence of bits: a correlated initial/final-state pair remembers a column, while \(O(m)\) actual states check a corresponding row of the next counter configuration. Consequently the language of nonsecret explanations, given by \(O(n)\) endpoint pairs in an \(n\)-state automaton, may require \(\Omega(n^2)\) ordinary NFA states. More generally we give a polynomial-time square-root-state reduction of fixed bounded-space computation acceptance, with arbitrary cellwise permitted initial symbols, to binary fully observed IFO. This is independent of complexity hypotheses. As a classical conditional corollary, ETH would exclude \(2^{o(n^2/\log n)}\)-time IFO decision algorithms, in particular all single-exponential algorithms; this is stated with explicit acknowledgement of the recent OpenAI claim to refute ETH. We do not claim an unconditional lower bound on decision time.

## 1. Exact source question, definitions, and claims

Let \(\mathcal A=(Q,\Sigma,\delta)\) be a nondeterministic finite transition system (the transitions need not be complete), with \(n=|Q|\). For a word \(w\in\Sigma^*\), put
\[
 R_w=\{(u,v)\in Q^2 : \text{there is a path labelled }w\text{ from }u\text{ to }v\}.
\]
Every event is observable in this paper. Given disjoint sets \(Q_S,Q_{NS}\subseteq Q^2\) of secret and nonsecret endpoint pairs, IFO requires
\[
 \forall w\in\Sigma^*,\qquad
 R_w\cap Q_S\ne\varnothing\ \Longrightarrow\ R_w\cap Q_{NS}\ne\varnothing.
 \tag{1}
\]
This is the full-observation, identity-projection specialization of the primary source's definition. If one uses an automaton convention specifying sets of allowed initial/final states, include all designated endpoints in those sets. Equation (1) is unchanged.

Primary source: T. Masopust and P. Osička, *On algorithms verifying initial-and-final-state opacity: Complexity, special cases, and comparison*, Automatica **174** (2025), 112171, [DOI](https://doi.org/10.1016/j.automatica.2025.112171), [arXiv:2402.17000v2](https://arxiv.org/pdf/2402.17000v2), especially pp. 1–2 and Table 1. The introduction explicitly asks whether IFO can be decided in \(O^*(2^n)\) instead of \(O^*(2^{n^2})\). Their lower bounds concern the number of steps taken by existing algorithms; their Corollary 2 uses the large binary relation semigroups of Kim and Roush to show that relation enumeration can take quadratically exponential time on two observable events. This is not a lower bound on the length of a shortest word satisfying the failure condition in (1). J. Balun, T. Masopust and P. Osička, *Speed Me Up If You Can: Conditional Lower Bounds on Opacity Verification*, MFCS 2023, [DOI 10.4230/LIPIcs.MFCS.2023.16](https://doi.org/10.4230/LIPIcs.MFCS.2023.16), established SETH-based exponential decision-time lower bounds; the primary source explicitly credits their \(O^*(2^{n/(2+\varepsilon)})\) barrier. The following results concern different and substantially stronger parameters.

Define a counterexample to opacity to be a word \(w\) for which \(R_w\cap Q_S\ne\varnothing\) and \(R_w\cap Q_{NS}=\varnothing\).

**Theorem 1 (unconditional sharp witness length).** The maximum, among nonopaque fully observed binary \(n\)-state systems, of the minimum counterexample length is \(2^{\Theta(n^2)}\) (with inputs of at most \(n\) states). More precisely, there are systems of \(O(m)\) states with a single secret pair and \(O(m)\) nonsecret pairs, over a fixed binary alphabet, for which every counterexample has length \(2^{\Omega(m^2)}\). The generic upper bound on the shortest counterexample is \(2^{n^2}-1\).

**Corollary 2 (quadratic cost of losing endpoint correlations).** On the same binary family, the language
\[
 L_{NS}=\{w:R_w\cap Q_{NS}\ne\varnothing\}
\]
requires \(\Omega(n^2)\) states in any ordinary NFA, even though the transition system encoding it through endpoint pairs has \(n\) states and only \(O(n)\) nonsecret pairs. The standard construction grouping pairs by their initial state gives an \(O(n^2)\)-state NFA, so this quadratic order is sharp.

**Theorem 3 (unconditional bounded-space compression).** Fix a deterministic single-tape Turing machine \(M\) with a fixed finite tape alphabet and state set, and a tape length \(s\). Each of its \(s\) cells is specified a nonempty allowed set of initial cell labels, where a label is a tape symbol optionally annotated by the head state. Assume these cellwise constraints ensure that each allowed initial configuration has exactly one head, and that on every such input the computation stays in the prescribed tape interval (or is defined to reject on attempting to leave it). In time polynomial in \(s\) one can construct a fully observed binary transition system with \(O(\sqrt{s}+1)\) states, \(O(s+1)\) nonsecret endpoint pairs, and a single secret pair, which is nonopaque if and only if at least one of the allowed initial configurations leads to an accepting configuration of \(M\).

Here the constant in the state count may depend on the fixed machine. The conclusion applies to arbitrary cellwise initial constraints; the \(O(s)\) nonsecret-pair payload records them explicitly. It is not a claim of an \(O(\sqrt{s})\)-bit description of the input computation.

**Classical conditional consequence.** If ETH holds, then IFO has no deterministic \(O^*(2^{o(n^2/\log n)})\)-time decision algorithm, even with full observation and a binary alphabet. This rules out single-exponential time under that classical hypothesis. However, OpenAI's released family 378 explicitly claims and supplies Lean artifacts for a deterministic subexponential fixed-width CNF counting algorithm, which if valid refutes ETH. We do not independently validate that claim here, do not assume ETH as an established fact in this changed research landscape, and do not assert an unconditional answer to the source's *decision-time* question. Theorems 1 and 3 and Corollary 2 do not require ETH or the validity or invalidity of family 378.

## 2. A counter configuration of \(m^2\) bits

Our first construction requires no Turing-machine simulation.

Fix \(m\ge1\). Put \(b=m^2\) for the number of counter bits. Work temporarily over the four-letter auxiliary alphabet
\[
 \Gamma=\{\mathtt D,\mathtt H,\mathtt0,\mathtt1\},
\]
where \(\mathtt D\) begins a row and \(\mathtt H\) separates configurations. A configuration has the syntax
\[
 (\mathtt D\,\{\mathtt0,\mathtt1\}^{m})^{m}.
 \tag{2}
\]
Read the \(b\) bits in row-major order from the first row to the last, and left to right within each row. Regard them as a binary integer with least significant bit first. Denote by \(C(x)\) the configuration encoding integer \(0\le x<2^b\). Every such configuration has length \(m^2+m\).

The particular word
\[
 W_m=C(0)\mathtt H C(1)\mathtt H\cdots
           \mathtt H C(2^b-1)
 \tag{3}
\]
has length \(2^{m^2}(m^2+m+1)-1\). We construct an \(O(m)\)-state auxiliary transition system for which this is the unique counterexample to opacity.

The sole secret pair \((z,z)\) is in a separate one-state component with self-loops on every letter, so every word is a secret word. The nonsecret endpoint relation is the union of the separately designated relations of the components below. Components are state-disjoint; hence no path accidentally transfers between components. It suffices to show that a word has a nonsecret path if and only if it is not (3).

### 2.1 Syntax and endpoint defects

The intended syntax is one or more configurations of (2), separated exactly by single occurrences of \(\mathtt H\). We detect its complement using two complete DFAs, each with \(O(m)\) states:
- A row-syntax checker counts to \(m\) within each row, requires the initial token \(\mathtt D\), allows only bit tokens within a row, and after a completed row allows either another \(\mathtt D\), or \(\mathtt H\) followed by \(\mathtt D\), or end of input. It requires at least one row. This ignores the number of rows per configuration.
- A row-count checker counts \(\mathtt D\)'s between successive occurrences of \(\mathtt H\) (including before the first and after the last). Every completed count must be exactly \(m\), with an overflow sink, and it requires the final count to be \(m\). Other symbols are ignored by this counting condition.

Complement each complete DFA to accept any failure of its condition. For each complement automaton choose its standard initial state and designate the pairs from that state to each of its accepting states as nonsecret. The number of pairs is \(O(m)\) across the two components. Their union accepts exactly all malformed words, because simultaneous satisfaction of the two conditions is equivalent to the intended full syntax.

On well-formed words a constant-state deterministic checker accepts if the first configuration is not all zero bits or the final configuration is not all one bits, or if some nonfinal configuration is already all ones. It need only keep a flag for whether it is in the first configuration, whether the current configuration has contained any zero bits, and whether a defect has already occurred. Every \(\mathtt H\) closes the current nonfinal configuration and starts a new one; at end of input the flag for the final configuration is checked. The initial all-zero condition can be checked by a flag for seeing a one in the first configuration. Its behavior on malformed words is harmless, since those words already have a nonsecret path. This complement-error component likewise uses one initial state with its defect-accepting final states designated as nonsecret endpoints.

### 2.2 Increment checker: use endpoints for the column

It remains to detect an incorrect increment between some two successive configurations of a well-formed word. This is the key check, as there are \(m^2\) bit positions but we use \(O(m)\) states, not \(m^2\).

Create distinct starting states \(s_1,\dots,s_m\) and distinct ending states \(t_1,\dots,t_m\), with designated nonsecret pairs
\[
 (s_j,t_j),\qquad 1\le j\le m.
 \tag{4}
\]
All other pairs between starting and ending states of this component are *not* designated. Each \(t_j\) has self-loops on all letters to consume the rest of the input. The transition system is arranged in the following sequential phases, with disjoint internal states when appropriate.

1. **Choose a configuration and row.** Starting from \(s_j\), scan to the beginning of any configuration, retaining \(j\). The beginning is the initial \(\mathtt D\) or a \(\mathtt D\) immediately after \(\mathtt H\), detected by a constant flag (the scanning state at the start is ready). Choose to begin checking that configuration nondeterministically. Within the chosen configuration, maintain the binary carry \(c\), initialized to \(1\), and update \(c\) to \(cd\) on each bit \(d\) while skipping row delimiters. Here \(c=1\) exactly when all earlier bits of this configuration were \(1\). At any row delimiter, including its first one, nondeterministically choose that row. No transition past a configuration separator is permitted in this carry-tracking/row-selection phase; a branch which did not choose a row in its selected configuration fails. Prefix-scanning and carry-tracking states are indexed by \(j\) and a constant collection of flags, so there are \(O(m)\).

2. **Read the chosen bit.** Upon selecting a row delimiter, count to the \(j\)-th following bit in that row, updating the carry for each of the preceding \(j-1\) bits. The countdown state uses the remaining count and carry, so all starting column choices share the same \(O(m)\) states. At the chosen bit \(d\), store the predicted successor bit \(d\oplus c\). On a well-formed word the selected position is exactly column \(j\) in the chosen row, and the stored bit is precisely the bit required there by binary addition of one modulo \(2^{m^2}\).

3. **Align the successor row.** After reading that bit, count the next exactly \(m\) occurrences of the row delimiter \(\mathtt D\), ignoring all other tokens including \(\mathtt H\). On a well-formed word the \(m\)-th such delimiter is the start of the same numbered row of the immediately following configuration: there are \(m-r\) subsequent rows in the current configuration if its chosen row is number \(r\), and the first \(r\) rows of the next one complete the count. If there is no next configuration, there are fewer than \(m\) remaining delimiters, so this branch cannot proceed. The checker retains only the predicted bit and a row count \(1,\dots,m\), using \(O(m)\) states.

4. **Choose and test the successor column.** Beginning just after that final counted delimiter, scan the next row's bit tokens, counting their position from \(1\) to \(m\). Nondeterministically choose a position \(k\), provided the bit read at it differs from the stored prediction, and enter \(t_k\). There is no transition selecting a nonexistent bit beyond the \(m\)-th within the row; it is not possible to skip a delimiter and choose a bit in a later row. The scan has \(O(m)\) states indexed by count and prediction. Once \(t_k\) is reached, consume the rest of the word using its loops.

Each of these phases uses \(O(m)\) states, with a fixed number of phases, independent of \(j\) and \(k\). No phase retains a pair of unbounded counters. The original chosen column is *not* carried during the row-alignment phase. Instead, a path is a nonsecret explanation in this component only if it starts at \(s_j\) and ends at \(t_j\), as in (4). Thus it must test the correct corresponding column \(k=j\).

On a well-formed word, every path from \(s_j\) to \(t_j\) described here detects a wrong successor bit at the same chosen row and column of successive configurations, by the carry and alignment arguments. Conversely, if any successor configuration is not the binary increment of its predecessor, there is a bit position where the prediction differs; choose its column \(j\), configuration and row in the nondeterministic steps. This yields a path from \(s_j\) to \(t_j\). The checker therefore identifies exactly the increment defect on well-formed words.

All the phase operations described can be implemented by ordinary letter-labelled transitions without epsilon transitions (choices are made on the relevant delimiter or bit). Alternatively, if epsilon transitions are convenient for component initialization, eliminate them by closure on both sides of each letter transition and by updating the designated endpoints through epsilon closure. In this construction all phase changes can use the relevant consumed letter and no epsilon transitions are necessary.

### 2.3 Uniqueness and lower bound over the auxiliary alphabet

If a word has no nonsecret path, Sections 2.1 and 2.2 imply that it has the intended syntax, begins at all zeros, ends at all ones, has no nonfinal all-one configuration, and every successor is the binary increment of its predecessor. The no-nonfinal-all-one condition prevents overflow, so the only possible word is exactly (3). Conversely (3) satisfies syntax, endpoint and increment conditions; none of the nonsecret defect components has a designated accepting path. It has a secret path by the loop component. Thus (3) is the unique counterexample.

The total number of states is \(O(m)\), with \(O(m)\) nonsecret pairs: the syntax components each have only one initial state and \(O(m)\) possible final states, the endpoint checker has a constant number, and the increment checker uses exactly the \(m\) pairs in (4). In particular we have not merely shown that a verification algorithm must enumerate many relations on an opaque system; we constructed a nonopaque system whose first explicit counterexample occurs at quadratic-exponential length.

## 3. Binary coding and the matching generic upper bound

For the four-letter alphabet of the previous section choose any bijection to \(\{0,1\}^2\). More generally for any fixed finite alphabet \(\Gamma\) use an injective fixed-length binary code of some constant length \(d\). Let \(h\) be its concatenation morphism. A binary word lies in \(h(\Gamma^*)\) if and only if it can be parsed as valid consecutive codewords, a constant-state deterministic condition. The parsing is unique.

For any labelled transition system over \(\Gamma\), simulate every auxiliary transition on its full binary codeword. The simulation states are pairs of an original state and the currently read code prefix (of length less than \(d\)); on completing a full valid codeword take the appropriate original transition and reset the prefix. At boundaries (empty code prefix), the simulated paths between designated initial/final endpoints correspond exactly to paths on the unique decoded auxiliary word. This multiplies the state count by an absolute constant when the alphabet is fixed. For each designated nonsecret auxiliary endpoint pair, use its two corresponding boundary states. Add a separate DFA accepting all malformed binary code strings, with pairs from its initial state to its accepting states as nonsecret. Finally make the sole secret component a new universal binary self-loop state, so every binary word has a secret explanation.

Consequently a binary word has no nonsecret path if and only if it is the valid binary coding of an auxiliary word with no nonsecret path. In the preceding family the unique counterexample is \(h(W_m)\), with length
\[
 d\bigl[2^{m^2}(m^2+m+1)-1\bigr].
 \tag{5}
\]
The binary system still has \(O(m)\) states and \(O(m)\) nonsecret pairs. Its unique secret pair is disjoint from all nonsecret pairs. If a convention requires a complete nondeterministic transition system, missing transitions can instead lead to a new absorbing sink which is not an endpoint of any designated pair; this changes no path to an allowed final endpoint and costs one state.

For the upper bound on any fully observed \(n\)-state system, the relation for a concatenation is relational composition \(R_{uv}=R_uR_v\) and \(R_\varepsilon\) is the identity. There are at most \(2^{n^2}\) binary relations on the state set. Along a shortest counterexample, all prefix relations \(R_{w[1:i]}\), including the empty-prefix relation, must be distinct. If two are equal, delete the intervening segment: composing with the same remaining suffix gives exactly the same final relation and hence another word satisfying the failure condition in (1), contradicting shortest length. Therefore a shortest counterexample has length at most \(2^{n^2}-1\). This is the elementary relation-monoid upper bound, not a new algorithm.

In the family (5), the number of states is bounded by \(C(m+1)\) for an absolute constant. Taking \(m\) proportional to the allowed input state count \(n\) proves the lower bound \(2^{\Omega(n^2)}\); the generic upper bound gives Theorem 1.

For Corollary 2, since the secret language is the entire binary free monoid, the unique counterexample is also the unique word outside \(L_{NS}\) in this family. The shortest word rejected by an ordinary \(q\)-state NFA recognizing a nonuniversal language has length less than \(2^q\): determinize it by the subset construction and use a shortest path to a rejecting state, which never revisits a subset. In the present family the shortest rejected word has length (5). Thus every ordinary NFA for \(L_{NS}\) has \(q\ge m^2+O(1)\) states, in particular \(\Omega(n^2)\) along the family. The usual construction with one separate copy of the original transition system for every distinct nonsecret starting state, with all its designated ending states made final in that copy, yields at most \(n^2+1\) NFA states, the extra state being an optional union initial state. This proves the sharp quadratic order.

## 4. General bounded-space computation compression

The counter proof can be generalized to arbitrary fixed deterministic local update rules. We give the details rather than treating arbitrary computation as a consequence of the counter alone.

Let \(M\) be as in Theorem 3. Write \(C\) for its constant-size cell alphabet of unannotated tape symbols or a tape symbol annotated by the head and its state. We may treat any halting configuration as frozen by subsequent steps. On configurations with exactly one head, the next label of each cell is determined by the triple consisting of the current label and its immediate left and right neighbors, with fixed boundary sentinels outside the tape. This is the usual local configuration encoding of a single-tape deterministic Turing machine which moves at most one cell per step. If the head is at the central cell, the transition determines its new tape symbol and whether it stays or leaves; if the head is at an adjacent cell and moves into the central cell, the new state annotation is thereby determined; otherwise the central label is unchanged. For malformed triples, extend the rule arbitrarily to a total function
\[
 f:(C\cup\{\bot\})^3\to C
 \tag{6}
\]
on triples, with central live cell in \(C\). Handle any boundary-exiting transition by changing to a rejecting halting state if needed. From an allowed well-formed initial configuration the update is precisely the designated machine computation and remains well-formed by induction. The size of the rule table is constant for the fixed machine.

Choose \(m=\lceil\sqrt{s}\rceil\). Pad the tape to \(m^2\) cells with a new fixed padding label, extending the finite alphabet \(C\) by this one symbol. The cellwise initial constraints force this label at positions greater than \(s\), and the local rule at a padding center leaves its label unchanged. At a live center interpret a padding neighbor exactly as the boundary sentinel \(\bot\). If a live head attempts a boundary-exiting transition, apply the prescribed rejecting-boundary convention. This extends (6) to a constant-size table on the enlarged cell alphabet and reproduces the original \(s\)-cell computation on the live positions by induction; padding never changes or receives a head. If \(s=m^2\), the outer ghost sentinel already supplies the usual boundary rule. Thus the square padding does not alter acceptance. The tape positions again run row-major. We introduce a *left ghost* and a *right ghost* copy in each row so that an immediate neighbor in the one-dimensional tape is available inside the same encoded row even at its vertical boundary in this display. These ghosts are redundant labels, not additional logical tape cells.

The fixed auxiliary alphabet has all symbols of \(C\cup\{\bot\}\), plus distinct row and configuration delimiters \(\mathtt D,\mathtt H\). Encode each row as
\[
 \mathtt D\,\ell\,c_1\cdots c_m\,r,\qquad
 c_j\in C,\quad \ell,r\in C\cup\{\bot\}.
 \tag{7}
\]
There are exactly \(m\) rows in a configuration. The first row's left ghost is \(\bot\); the last row's right ghost is \(\bot\). For two successive rows in the same configuration, the right ghost of the earlier row is the first data cell of the later row, and the left ghost of the later row is the last data cell of the earlier row. Thus for every data cell its immediate left/right neighbors on the logical tape are the corresponding adjacent encoded labels in the same row, including ghosts at either end.

A word is intended to encode a nonempty sequence of configurations separated by \(\mathtt H\), starting from one of the permitted initial configurations and ending in an accepting one, with every transition equal to a single update by (6).

As before use a universal one-state secret loop component. The nonsecret relation is a union of the following state-disjoint auxiliary defect components.

### 4.1 Well-formedness and final acceptance

Row syntax and the number of rows per configuration are checked exactly as in Section 2.1, except that a row now has \((m+2)\) label tokens after \(\mathtt D\), with the two ghost positions admitting \(\bot\) and the \(m\) data positions admitting only \(C\). Each complement checker is an ordinary DFA of \(O(m)\) states.

Ghost consistency is detectable by a constant-state NFA. At the first row of any configuration (start of word or immediately after \(\mathtt H\)), its first label after \(\mathtt D\) must be \(\bot\); violation is a fixed finite local pattern. At the last row of any configuration, its final label before \(\mathtt H\) or the end of input must be \(\bot\), again a fixed finite local pattern. At each row boundary within one configuration the consecutive five tokens are
\[
 c_m^{\text{old}},\ r^{\text{old}},\ \mathtt D,\
 \ell^{\text{new}},\ c_1^{\text{new}} .
 \tag{8}
\]
A mismatch between the first and fourth or second and fifth tokens of (8) is a defective ghost copy. Recognize the union of these finite defective patterns by nondeterministic prefix scanning, retaining at most two labels from the constant alphabet, testing the remaining tokens, then freely consuming the suffix. This has constant state count. On a correctly formed row syntax the five-token test applies exactly at boundaries within a configuration: at the first row after \(\mathtt H\) the two preceding tokens are not both labels, so (8) cannot trigger erroneously. At the first row of the entire word there are no such preceding tokens. Ghost copies are therefore correct exactly when none of these errors is found, on syntactically valid words.

A constant-state deterministic checker accepts when the last configuration contains no accepting-head label: keep a Boolean flag for seeing such a label, reset it at every \(\mathtt H\), and test the flag at the end. On ghost-consistent words, observing an accepting-head label in a ghost is equivalent to observing it in the corresponding data cell of that same configuration, so it is harmless that this constant-state checker scans all label positions. These components use their ordinary initial/final-state pairs as nonsecret, and accept every specified defect.

### 4.2 Cellwise initial constraints encoded by endpoints

Let \(A_{ij}\subseteq C\) be the allowed initial label set of data cell at row \(i\), column \(j\), \(1\le i,j\le m\). The sets are input data to the reduction.

Use \(m\) initial states \(u_i\), \(1\le i\le m\), and ending states \(v_{j,a}\), \(1\le j\le m,\ a\in C\), with free loops consuming the suffix after reaching such a state. Designate the nonsecret pairs
\[
 (u_i,v_{j,a})\quad\text{for precisely those triples with }a\notin A_{ij}.
 \tag{9}
\]
There are at most \(m^2|C|=O(s+1)\) pairs. Starting from \(u_i\), count to the \(i\)-th row delimiter in the *first* configuration (a countdown shared by all \(i\), with no transition across \(\mathtt H\)); ignore all labels in skipped rows. On reading that delimiter skip the left ghost, then scan the data-cell positions from \(1\) to \(m\), and nondeterministically select one column \(j\). On reading its label \(a\), enter \(v_{j,a}\). This scan and the shared countdown have \(O(m)\) states because the alphabet \(C\) is fixed. No ghost position can be selected as data: the initial ghost is skipped and the count stops after \(m\) data cells. On a well-formed word, the existence of a designated path in this component is exactly the existence of an initial cell whose label is not allowed, by (9).

Thus the \(m^2\) input constraints are encoded in the *pairs*, not in an expanded \(m^2\)-state position counter.

### 4.3 Local-transition checker using a correlated pair

Use new starting states \(s_j\), ending states \(t_j\), and designated pairs \((s_j,t_j)\) as in (4), disjoint from other components. On a well-formed word perform these phases:

- From \(s_j\) retain \(j\) while scanning to any row delimiter in any configuration. Choose such a delimiter nondeterministically. Read the left ghost as the initial preceding-cell label.
- Count down to the \(j\)-th data cell, retaining the preceding label, which is updated whenever a nonselected data cell is read. The selected cell and the next label token give the central and right labels (the right label is the row's right ghost when \(j=m\)). Compute from these three labels the predicted successor data symbol \(f(\text{left},\text{center},\text{right})\), using the fixed table (6). The remaining count and a constant-size tuple of label values suffice, so there are \(O(m)\) states.
- Count the next \(m\) occurrences of \(\mathtt D\), ignoring all labels and configuration separators, retaining the predicted symbol. The last label read for the local triple was inside the source row (possibly its right ghost), so none of these \(m\) delimiters has been consumed in the triple scan. As in Section 2.2, on a well-formed word the \(m\)-th next delimiter is the corresponding row in the immediately following configuration, or the branch fails if there is no such next configuration.
- Skip the target row's left ghost, then scan its \(m\) data cells counting \(1,\ldots,m\). Nondeterministically choose a column \(k\) whose label differs from the predicted symbol and enter \(t_k\), which freely consumes the suffix. No ghost or position beyond this row is tested.

All state counts are \(O(m)\): the phases retain only a column count or a row count together with constant-size label data, and the starting column index is absent during the alignment phase. A designated pair forces \(k=j\). On a word with correct row syntax and correct ghost copies, this tests precisely a violation of (6) at one actual tape cell across successive configurations. If every update is correct no such diagonal-endpoint path can exist; if an update is wrong, choosing that cell yields a path from \(s_j\) to \(t_j\).

### 4.4 Completion of the reduction

Every malformed record has a nonsecret explanation by Section 4.1. For a syntactically valid ghost-consistent record, no nonsecret explanation is equivalent to satisfying all cellwise initial conditions, all local successor conditions, and final acceptance. By the assumptions on the allowed initial configurations, any record satisfying these conditions is exactly a prefix of a deterministic computation from one permitted input. Conversely each such accepting computation can be encoded as a record whose conditions all hold and so has no nonsecret explanation. Every record has a secret explanation from the universal loop component. Thus nonopacity is exactly existential acceptance of one permitted initial configuration.

The total auxiliary transition system has \(O(m)\) states, with \(O(m^2)=O(s+1)\) nonsecret pairs including (9). Its alphabet is fixed for the fixed machine \(M\). All transition tables and pair sets can be generated in polynomial time in \(s\) (the constant-size local table is fixed, and the largest input data are the \(m^2\) allowed-label sets). The binary coding of Section 3, with fixed-length codewords of sufficient constant length, preserves both malformed-word rejection by the defect language and existence of an accepting-record counterexample. It increases states by a constant factor and pairs by at most a constant number for the malformed-code detector. This proves Theorem 3.

## 5. Classical ETH implication, with current status explicitly separated

Assume the traditional deterministic Exponential Time Hypothesis (ETH): 3-SAT on \(N\) variables has no \(2^{o(N)}\)-time algorithm up to polynomial input factors. By the classical sparsification lemma of Impagliazzo, Paturi and Zane, ETH also excludes such an algorithm restricted to formulas with \(O(N)\) clauses (choosing the sparse family of clauses with fixed linear coefficient appropriate to the hypothesis).

Given a sparse 3-CNF, encode its formula in binary using \(O(N\log(N+2))\) tape cells, followed by \(N\) assignment cells with independently permitted labels \(0,1\), working blank cells, and a prescribed unique head state/position. There is a fixed deterministic single-tape verifier that accepts if and only if the displayed assignment satisfies the encoded formula, using at most \(s=O(N\log(N+2))\) cells for all assignments. For example it repeatedly reads each encoded literal's variable index, finds the corresponding assignment position by counting, and evaluates the three values of each clause, using ordinary counters and temporary marks in a bounded work area. A fixed machine can perform these scans with space linear in the input encoding; a multi-track implementation only enlarges its finite tape alphabet by a fixed factor. The allowed initial cell labels are all prescribed by the given formula except the assignment positions, and the verifier is designed to accept exactly satisfying assignments. Its fixed space bound can be made explicit from the encoding and included in the padded square tape length.

Applying Theorem 3 in polynomial time gives a fully observed binary IFO instance with
\[
 n=O\bigl(\sqrt{N\log(N+2)}\bigr)
\tag{10}
\]
states and polynomial-size explicit transition/pair description, nonopaque precisely when the formula is satisfiable. One may add isolated unused states if needed so that \(n\) is within constant lower and upper multiples of the right-hand expression in (10) for large \(N\); this cannot change opacity. In particular \(n^2/\log n=O(N)\). A deterministic \(O^*(2^{o(n^2/\log n)})\)-time IFO algorithm would therefore decide sparse 3-SAT in \(2^{o(N)}\) time, contradicting ETH. Since \(O(n)=o(n^2/\log n)\), all single-exponential decision-time bounds \(O^*(2^{O(n)})\) fall inside this classical conditional exclusion.

For the precise current research context, the OpenAI mathematics release lists family 378 as *Disproof of the Exponential Time Hypothesis*, and its [formalization overview](https://github.com/openai/math/blob/main/lean/docs/378.md) reports a fixed-width CNF exact-counting algorithm of time polynomial in the encoding length times \(2^{O_k(N(\log\log N)^2/\sqrt{\log N})}\) (with a further sparse-input improvement). If that reported theorem and its scope are valid, the ETH premise of the preceding conditional implication is false. We explicitly make no novel unconditional decision-time lower bound from it. The unconditional square-root-space compression of Theorem 3 remains mathematically meaningful irrespective of ETH: any \(2^{O(n)}\)-time IFO algorithm would give a \(2^{O(\sqrt{s})}\operatorname{poly}(s)\)-time procedure for the bounded-space accepting-record problem of that theorem, for every fixed deterministic machine with arbitrary permitted cellwise initial labels.

Theorem 1 and Corollary 2 are entirely unconditional and demonstrate that algorithms required to return a counterexample as an explicit event string cannot in general have single-exponential running time, even if the decision problem were much easier. A compressed witness representation may avoid the explicit-output obstruction; no lower bound on compressed witness size or on arbitrary decision algorithms is inferred.

## 6. Prior and limitations

The primary source's actual latest arXiv v2, December 24, 2024, explicitly gives quadratically exponential upper bounds for the two common IFO algorithms and matching lower bounds for those algorithms based on the number of reachable Boolean relations. Its Corollary 2 and Section 4 are credited as antecedents for the binary relation-monoid and quadratic observer context. Kim and Roush (1978) established large generated Boolean-relation semigroups; Balun et al. (2023) established conditional exponential verification barriers. The classical use of computation tableaux, nondeterministic local-error detection, and the deterministic state-subset bound for a shortest rejected word is standard. The extra mechanism here is the use of *correlated endpoint pairs* to remember a column without carrying it in the transition state while counting rows. It gives the unconditional \(2^{\Theta(n^2)}\) explicit counterexample length and the \(O(\sqrt{s})\)-state bounded-space compression rather than a lower bound only on the runtime of a particular enumerating procedure.

The verification setting throughout is full observation and arbitrary nondeterministic transitions with arbitrary explicit endpoint-pair sets. There is no claim of the same lower bounds for deterministic transition systems, a Cartesian-product nonsecret relation, or the various restricted transition graphs analyzed in the source. Indeed the quadratic compression deliberately depends on non-Cartesian endpoint correlations. The bounds for the full general alphabet or partial observation follow as lower bounds from the fully observed binary subclass, but no new partial-observation upper bound is asserted. No independent validation of the OpenAI SAT family, and no unconditional separation of the decision version of IFO from single-exponential time, is asserted.

Primary links: [source preprint](https://arxiv.org/pdf/2402.17000v2), [publisher record](https://www.sciencedirect.com/science/article/pii/S0005109825000627), [Balun et al. MFCS 2023](https://doi.org/10.4230/LIPIcs.MFCS.2023.16), [OpenAI family 378 reported formalization](https://github.com/openai/math/blob/main/lean/docs/378.md).
