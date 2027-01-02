# Exact universal comparison entropy for all hereditary finite pair relations

2 January 2027. Independent reconstruction draft.

## 1. Model and theorems

Fix a finite alphabet \(\mathcal A\) of size \(q\) and an involution \(\iota:\mathcal A\to\mathcal A\). A pair-state structure on \([n]\) is a state \(a(u,v)\in\mathcal A\) for each ordered pair of distinct vertices, with \(a(v,u)=\iota(a(u,v))\). Undirected \(q\)-colored complete graphs have \(\iota=\mathrm{id}\). Simple digraphs with both opposite arcs allowed have four states \((0,0),(0,1),(1,0),(1,1)\), reversed by coordinate swap; tournaments have two states. A fixed collection of finite binary relations can be encoded as one such alphabet.

Let \(\mathcal F_n\) be a nonempty family for arbitrarily large \(n\), closed under increasing-order restrictions: restrict to any subset of \(k\) indices and renumber increasingly to obtain a member of \(\mathcal F_k\). We do not assume closure under arbitrary permutations. Both ordinary isomorphism-closed hereditary classes and ordered hereditary classes are covered. Define
\[
 h_k=\frac{\log_2|\mathcal F_k|}{\binom{k}{2}},\qquad
 h=\lim_{k\to\infty}h_k .
\tag{1}
\]
This limit exists and is between 0 and \(\log_2q\), proved below. The query is the ordered pair state, not just whether a single relation holds.

For each input of order \(n\), assign integer tuple labels \(\lambda(v)\in\mathbb N^d\), with all \(nd\) scalars distinct. Let \(A_{\mathcal F}(n)\) be the least dimension \(d\ge1\) in which a single decoder, depending on \(n,\mathcal F\) but not the input, maps the matrix of all \(d^2\) bits \(\mathbf1_{\{\lambda_i(u)<\lambda_j(v)\}}\) to \(a(u,v)\). Only distinct vertices are queried, with optional unary/self states discussed in §8. This generalizes Amarilli's strict cross-comparison reachability model, not the equality-allowed historical local-presentation convention.

**Theorem 1.** For every such fixed finite alphabet and hereditary sequence,
\[
 \boxed{A_{\mathcal F}(n)=\left(\frac h4+o(1)\right)
                            \frac n{\log_2 n}.}
\tag{2}
\]
For \(h=0\) this is a uniform little-oh upper bound, not a claim at smaller natural scales. Ordinary bit-label length is likewise exactly \((h/2+o(1))n\) to leading order. No efficient encoding or succinct/fast decoder is asserted.

There is a separate additive coding theorem. For a permutation of \([g]\), a prefix chain consists of its \(g+1\) zero-one prefix indicator vectors, including empty and full prefixes. Let \(r_s(g)\) be the least number of such chains whose additive Minkowski sum covers \((\mathbb Z/s\mathbb Z)^g\).

**Theorem 2.** For every fixed integer \(s\ge2\), including composite \(s\),
\[
 \boxed{r_s(g)=(1+o(1))\,\frac{g\log_2s}{\log_2g}.}
\tag{3}
\]

**Actual antecedents.** [AM], our January 1 amplitude-marker manuscript, already proves the exact universal DAG and arbitrary-digraph reachability coefficient \(1/8\) and every undirected hereditary coefficient \((1-1/r)/4\) for coloring number \(r\ge2\). Its internal permutation code is also prior. Our January 2 prefix-XOR parent [P] is an alternative proof of those reachability coefficients, not first coefficient priority. Our binary hereditary companion [B] gives another proof plus the zero-entropy and unrestricted directed adjacency cases. [BEGS] is the earlier full entropy-optimal ordinary bit-label theorem for undirected hereditary graphs. These are credited in full. The genuinely broader scope in (2) is arbitrary finite palettes and reversal, all hereditary directed classes and ordered hereditary sequences, with entropy as the sole leading coefficient. The new statement (3) extends [P]'s binary lemma to all cyclic groups using a simpler continuous-cutoff Fourier estimate. We give two upper-bound constructions for (2): weighted global-order slots using (3), and a shorter receiver-marker variant extending [AM]. Both use a new weighted palette bound obtained directly from finite induced restriction counts, rather than a classification of colored/ordered entropies.

## 2. Entropy and counting lower bound

For uniform \(X\in\mathcal F_n\), index its variables by unordered pairs in canonical lower-index orientation. If \(S\subset[n]\) has size \(k\), its restricted state tuple after increasing renumbering belongs to \(\mathcal F_k\), so has entropy at most \(\log_2|\mathcal F_k|\). Shearer's inequality gives
\[
 H(X)\le\binom{n-2}{k-2}^{-1}\sum_{|S|=k}H((X_e)_{e\subset S}).
\]
Indeed order all pairs; expand each restricted entropy by the chain rule, and each conditional entropy is at least the corresponding one given all preceding pairs. Sum; each pair appears \(\binom{n-2}{k-2}\) times. Thus \(h_n\le h_k\) for \(n\ge k\ge2\), proving (1). No arbitrary relabeling closure or exchangeability is used.

Every fixed decoder at dimension \(d\) realizes at most \((nd)!\) labeled pair-state tables, as the total rank order of the \(nd\) scalars determines all comparison matrices. Even if ties are allowed within one vertex, they can be refined without changing cross comparisons. Hence \(\log_2((nd)!)\ge (h+o(1))n^2/2\). If \(d\le n\), the left side is at most \(2nd\log_2n\), giving the lower bound in (2); for \(d>n\) it is immediate asymptotically. For \(q=1\) a dimension of one is enough; assume \(q\ge2\) below.

## 3. Multicolor regularity, induced palette weights and ownership

### 3.1 Regular partition

For disjoint nonempty sets \(A,B\), \(d_c(A,B)\) is the fraction of ordered pairs in \(A\times B\) having state \(c\). A pair is \(\epsilon\)-regular simultaneously in all colors if for subsets of both sides of relative size at least \(\epsilon\), each state's density differs from its original density by less than \(\epsilon\). By reversal the condition is orientation-independent when one inverts the states. The simultaneous multicolor regularity lemma gives, for fixed \(\epsilon>0,m_{\min}\ge2\) and all sufficiently large \(n\), an exceptional set \(V_0\), \(|V_0|\le\epsilon n\), and \(m\) equal-size groups \(V_i\) of size \(g\), with \(m_{\min}\le m\le M\) for constant \(M\) and at most \(\epsilon\binom m2\) irregular nonexceptional group pairs.

For precision this directed-state variant follows by the classical energy argument, with a \(q\)-tuple of state indicator matrices. Assign diagonal pairs any fictitious state. Treat exceptions as singletons in the actual refining partition, and use energy
\[
 \sum_{A,B}\frac{|A||B|}{n^2}\sum_c d_c(A,B)^2
\]
over all ordered cells, including equal cells; bounded by 1 and nondecreasing on refinement by Jensen. If more than \(\epsilon\binom m2\) regularity failures, select one color and two witness subsets for each offending pair, split each group by its at most \(m-1\) witness sets. The witness rectangle in its chosen orientation has size at least \(\epsilon^2g^2\), density change at least \(\epsilon\); the energy increment, computed as weighted squared deviations from the old means, is at least \(\epsilon^4g^2/n^2\) per distinct offending pair. Since \(mg\ge(1-\epsilon)n\), \(\epsilon<1/2\), and \(m\ge2\), the total gain exceeds \(\epsilon^5/16\). Let \(T=\lceil16/\epsilon^5\rceil+1\). Re-equitabilize by chunking each of at most \(2^m\) atoms per group into pieces of size \(g'=\lfloor g/K_m\rfloor\), \(K_m=\lceil 2^{m+2}T/\epsilon\rceil\), and treating leftover vertices as exceptional singletons. This is a refinement, not an energy-decreasing merge. New exceptions are at most \(m2^mg'\le\epsilon n/(4T)\), and each old group yields at least one chunk since its leftover is below \(\epsilon g/(4T)\). Start with \(m_{\min}\) equal groups and fewer than \(m_{\min}\) exceptions. Each refined group count is at most \(4mK_m\), for large \(n\) ensuring \(g\ge2K_m\). Iterating this bound at most \(T\) times gives finite \(M\) and then \(n_0\) chosen large enough for all such \(g\). Total exception is below \(\epsilon n\) (initially below \(\epsilon n/2\)), and bounded energy forces termination. This is the usual multicolor regularity proof, not a first claim of regularity.

### 3.2 Palette weights from finite restriction counts

Fix small \(\theta>0\). Choose \(k\ge2\) such that
\[
       \frac{\log_2|\mathcal F_k|+\log_2(k!)}{\binom k2}
                        \le h+\theta .
\tag{4}
\]
Choose a small density threshold \(0<\beta<1/q\), and \(\epsilon<\beta/4\) with \(2k\epsilon<(\beta/2)^k\). Take \(m_{\min}\ge k\) large as indicated below and apply §3.1. For each regular pair \(i<j\) set
\[
  P_{ij}=\{c:d_c(V_i,V_j)\ge\beta\},\quad
  s_{ij}=|P_{ij}|\ge1,\quad w_{ij}=\log_2s_{ij}.
\tag{5}
\]
For an irregular pair set \(w_{ij}=0\); it will be handled separately. State orientation in a palette is always from smaller GROUP index to larger, whether or not natural vertex indices agree.

For any \(k\) different group indices, every assignment of one allowed state to each regular group pair occurs on some choice of one vertex from each group, with irregular pairs unconstrained. Greedy embedding proves this. Maintain candidate pools in later groups, initially full. For a regular-color requirement to a later pool of size at least \(\epsilon g\), fewer than \(\epsilon g\) vertices of the current full group have fewer than a \((\beta-\epsilon)\) fraction of neighbors in that pool of the required state. Otherwise the witness set and pool contradict regularity. For reverse-oriented requests use the involuted state. At most \(k\) successive choices shrink a pool by factors at least \(\beta-\epsilon\ge\beta/2\), so at all stages it has size at least \((\beta/2)^kg>2k\epsilon g\). Fewer than \(k\epsilon g\) bad vertices are excluded in the current group, so a valid vertex can be selected. No shrinkage is required for an irregular pair.

After embedding, renumber the chosen \(k\) vertices in their natural input order. Their induced table belongs to \(\mathcal F_k\). Different palette assignments on a fixed list of groups can correspond to the same renumbered table, but at most \(k!\) of them can: the group-to-rank permutation and that table determine each specified state, with reversal as needed. Therefore the number of assignments, \(\prod s_{ij}\), cannot exceed \(k!|\mathcal F_k|\). By (4) the sum of weights on every \(k\)-set of groups is at most \((h+\theta)\binom k2\). For an arbitrary group subset \(J\) of size \(j\ge k\), average over its \(k\)-subsets to get
\[
 \sum_{\{i,i'\}\subset J} w_{ii'}\le(h+\theta)\binom j2.
\tag{6}
\]
For \(1\le j<k\) use the crude bound \((\log_2q)\binom j2\). Increasing \(m_{\min}\) to ensure \(k\log_2q/(2m_{\min})\le\theta\) yields for every nonempty \(J\subset[m]\)
\[
     \sum_{\{i,i'\}\subset J} w_{ii'}
                          \le |J|(h/2+\theta)m.
\tag{7}
\]
This is the weighted reduced-graph bound without any colored ABT or entropy-value classification. The parameter order is \(k\) by (4), \(\beta,\epsilon\) fixed, \(m_{\min}\) large, then \(M\) by regularity and finally \(n\to\infty\). No embedding of arbitrarily many vertices at one fixed regularity tolerance is assumed. The \(k!\) term is exactly the allowance for non-isomorphism-closed ordered families.

### 3.3 Integral owner and channel allocation

Each positive-weight group pair is an item of size \(w_{ij}\), assignable to either endpoint. A fractional assignment to group capacities \(B=(h/2+\theta)m\) exists by max-flow/min-cut: every subset of items has total demand at most the weight induced by its endpoint union and hence at most that union's capacity by (7). Real capacities present no issue. Eliminate cycles of split edges: orient such a cycle cyclically, transfer a common amount of assigned weight from tail to head along every edge until some share vanishes. The group loads stay unchanged, and no unsplit edge becomes split. After finitely many steps the remaining split edges form a forest. Root its components and assign each such edge entirely to its child endpoint. Each group receives at most one full split edge, so its final load exceeds its prior fractional load by at most \(\log_2q\). Thus every whole table has one owner, with outgoing weight \(\le(h/2+\theta)m+\log_2q\).

At each owner, split its tables into two channels greedily placing the next weight in the lighter channel. The imbalance never exceeds \(\log_2q\). Consequently, with larger fixed \(m_{\min}\) if needed, each channel has per-owner weight at most
\[
             (c+\theta)m,\qquad c=h/4 .
\tag{8}
\]
Palette-size-one tables need no owner. Irregular pairs do not consume principal weight; they are stored separately.

## 4. Proof of cyclic prefix-sum shattering

Fix integer \(s\ge2\), \(\zeta=e^{2\pi i/s}\), \(G=(\mathbb Z/s\mathbb Z)^g\). For a permutation \(\pi\), let \(\mu_\pi\) be the uniform measure on its prefix vectors. For character \(a=(a_j)\in G\), \(\widehat\mu_\pi(a)=E_{x\sim\mu_\pi}\zeta^{\sum a_jx_j}\). We prove a uniform bound for nonzero \(a\) with \(m\ge1\) nonzero coordinates:
\[
       E_\pi|\widehat\mu_\pi(a)|^2
                        \le \min(1-b_s,C_s/m)
\tag{9}
\]
with \(b_s>0,C_s<\infty\) depending only on \(s\).

Generate the uniform order by independent continuous uniform times \(U_j\in[0,1]\). Conditional on their order \(\pi\), the \(g+1\) gaps have the uniform simplex law (the ordered uniform times have constant joint density \(g!\)), hence each has mean \(1/(g+1)\). Consider
\[
 Z(U)=\int_0^1\zeta^{\sum_{j:U_j\le t}a_j}\,dt .
\]
The conditional expectation of \(Z\) given \(\pi\) is exactly \(\widehat\mu_\pi(a)\); Jensen yields
\[
 E_\pi|\widehat\mu_\pi(a)|^2\le E_U|Z(U)|^2.
\]
For two cutoffs \(t,u\), \(p=|t-u|\), the intervening arrival indicators are independent Bernoulli-\(p\). The expectation of the phase difference therefore has absolute value
\[
 \prod_{a_j\ne0}|1-p+p\zeta^{a_j}|
      \le\exp(-\alpha_s m p(1-p)),
\qquad \alpha_s=\min_{1\le a<s}(1-\cos(2\pi a/s))>0 .
\]
Indeed the squared factor is \(1-2p(1-p)(1-\cos(2\pi a_j/s))\), and use \(1-x\le e^{-x}\). Fubini and triangle inequality bound
\[
 E|Z|^2\le2\int_0^1(1-p)e^{-\alpha_s m p(1-p)}\,dp .
\tag{10}
\]
At \(m=1\) this integral is strictly below 1, and it decreases with \(m\), giving \(1-b_s\). It is at most \(8/(\alpha_sm)\) by splitting at \(1/2\) and using \(p(1-p)\ge\min(p,1-p)/2\). This proves (9), including characters of nonprime order, since every nonzero \(a_j\) has nontrivial root of unity independently of primality of \(s\).

Fix \(\delta>0\) and take
\[
       R_s(g)=\left\lceil(1+\delta)\frac{g\ln s}{\ln g}\right\rceil
\tag{11}
\]
independent uniform permutations. Let \(\mu\) be the convolution of their prefix measures and \(B\) its support, exactly their Minkowski sum. Fourier multiplicativity and independence give
\[
 E\sum_{a\ne0}|\widehat\mu(a)|^2
    \le\sum_{m=1}^g\binom gm(s-1)^m
                             \min(1-b_s,C_s/m)^{R_s(g)} .
\tag{12}
\]
For \(m\le g/(\ln g)^2\), the number of frequency vectors summed is \(\exp(O_s(g\ln\ln g/(\ln g)^2))=\exp(o(g/\ln g))\), by \(\binom gm\le(eg/m)^m\) or the binomial entropy bound, and the factor \((1-b_s)^{R_s(g)}=\exp(-\Omega(g/\ln g))\). For larger \(m\), the count is at most \(s^g\) and the factor at most \((C_s(\ln g)^2/g)^{R_s(g)}\), so the combined logarithm is \(\le g\ln s+R_s(g)(-\ln g+O_s(\ln\ln g))\le-\delta g\ln s/2\) for large \(g\). Thus (12) is at most \(\exp(-\kappa g/\ln g)\) with \(\kappa=\kappa(s,\delta)>0\). Parseval under this Fourier normalization gives
\[
 \frac1{|G|}\sum_x(|G|\mu(x)-1)^2=\sum_{a\ne0}|\widehat\mu(a)|^2.
\]
The left side is at least the absent fraction \(\xi=1-|B|/|G|\). Consequently with probability \(1-\exp(-\Omega(g/\ln g))\), \(\xi\le\exp(-\kappa g/(2\ln g))\), by Markov. The bounds can be uniform over any fixed finite set \(2\le s\le q\).

If \(\xi=0\), the chains cover. Otherwise choose \(L_g=\lceil 2g\ln s/\ln(1/\xi)\rceil=O(\ln g)\) independent uniform translates of \(B\). The probability one of the \(s^g\) points misses all translates is at most \(s^g\xi^{L_g}\le s^{-g}\), so there exist translates covering \(G\). Represent any translation \(t\in G\), with entries in \(\{0,\ldots,s-1\}\), as the sum of the \(s-1\) indicators \(\mathbf1_{\{j:t_j\ge a\}}\) for \(1\le a<s\). Each subset is a prefix of some permutation, and its chain also contains zero. Append these \(s-1\) chains for each translation. In the translated block choose these indicated prefixes, and in every other block choose zeros, so the full sum contains every desired translate. Thus \(R_s(g)+(s-1)L_g\) chains suffice, proving the upper bound in (3) as \(\delta\downarrow0\). The lower follows from \((g+1)^{r_s(g)}\ge s^g\). We will use the high-probability small-deficit statement just proved, together with separate deterministic corrections, for each table.

## 5. Weighted global-order schedule

Fix a target tolerance \(\eta>0\) for (2), and choose \(\theta>0\) sufficiently small with \(5\theta<\eta/2\). Write \(a_g=g/\log_2g\). Choose \(\delta>0\) with \((1+\delta)(c+\theta)<c+3\theta/2\); \(c\) may be zero. Give each second-channel owned table of palette size \(s\ge2\) demand \(R_s(g)\) global order slots, as in (11). The total per-owner demand is at most \((1+\delta)(c+\theta)m a_g+m\le(c+2\theta)m a_g\) for large \(g\), by (8). Individual table demand is at most \(K a_g\), with \(K\) a constant depending on \(q,\delta\). A table's owner has at most one table to any other fixed group.

We seek
\[
                 R=\lceil(c+4\theta)m a_g\rceil
\tag{13}
\]
slots such that each slot is a collection of disjoint oriented stars: target groups are centers, owner groups leaves; an owner is in at most one star as leaf, a target may serve many leaves, no group has both roles in the same slot. Each table receives its full demand of distinct slots. The slot schedule is independent of subsequent orderings.

Mark each group in each slot independently with probability \(p=\theta/[16(c+4\theta+1)]\). Marked groups may be centers, unmarked groups leaves. Chernoff implies probability \(1-\exp(-\Omega(R))\) that a specified owner has at most \(2pR\) marked slots. Condition ONLY on that owner's own marks satisfying this bound. Its free slots number \(R'\ge(c+3\theta)m a_g\) for large \(g\), and the distinct target groups' marks in these slots are still independent Bernoulli-\(p\). To satisfy an owner, use bipartite matching with one left copy per demand unit of each target, and a right vertex for each free slot. Copies of one target have IDENTICAL neighbors. Hall failure is equivalent to existence of a subset \(J\) of WHOLE target groups whose total demand \(d(J)\) exceeds the union of their marked slots: any violating set of copies can be enlarged to all copies of participating groups without enlarging neighbors. For \(j=|J|\ge1\), \(d(J)\le K a_g j\) and \(R'-d(J)+1\ge\theta m a_g\). The failure probability for this fixed subset, after enlarging the insufficient right neighbor set to size \(d(J)-1\), is at most
\[
   \binom{R'}{d(J)-1}(1-p)^{j(R'-d(J)+1)}.
\]
For some constant \(C>1\), \(R'\le C m a_g\) for large \(g\). Uniformly,
\[
 \ln\binom{R'}{d(J)-1}\le K a_g j\ln(e(C+K)m).
\tag{14}
\]
If \(K a_g j\le R'\), apply \(\binom Rz\le(eR/z)^z\) and monotonicity of \(z\ln(eR'/z)\) on \([0,R']\), with empty case one; otherwise use \(\ln\binom Rz\le R'\ln2\le K a_g j\ln2\). This proves (14). The second factor contributes logarithm at most \(-p\theta m a_g j\). Choose \(m_{\min}\) so large that \(K\ln(e(C+K)m)+1+\ln m\le p\theta m/2\) for every \(m\ge m_{\min}\). The union over at most \(m^j\) possible subsets of size \(j\) and then all \(j\ge1\) is bounded by \(\sum_{j\ge1}\exp(-p\theta m a_g j/2)\), using \(a_g\ge1\). Thus the conditional failure probability is exponentially small in \(m a_g\), uniform in all allowed own marks. A union bound also over \(m\) owners and their mark-count failures gives a realization with every demand matched. This uses repeated target demands correctly, not independent copies of a target's marks. Fix the marks and separate matchings.

After fixing this schedule, independently assign a uniform permutation of its \(g\) vertices to every marked target group in every slot. For a given owner-target table its designated \(R_s(g)\) target orders are independent uniform permutations, although different tables may share some target permutations. The high-probability small-deficit statement of §4, union bounded over at most \(M^2\) tables, gives one realization simultaneously having small absent fractions for every assigned table. Fix it.

Apply the translation correction of §4 separately to each table, reserving \(O_{q,\delta}(\ln g)\) extra slots for its own translation prefixes. Make these extra slots globally disjoint between distinct tables; in each slot there is just that target and that owner. The total extra count \(O(M^2\ln g)=o(n/\log_2n)\) since \(M\) fixed. This separation prevents any conflict between adaptive translation corrections determined by different tables sharing earlier random target orders. Each table's own selected original and extra slot target-prefix chains now cover its entire desired \((\mathbb Z/s)^g\) row space.

For each owner vertex, regard its target row as a vector of palette digit indices \(0,\ldots,s-1\) in canonical smaller-group-to-larger orientation. If a true entry is off-palette, provisionally replace it by a fixed palette state. Choose one prefix per assigned slot whose additive sum modulo \(s\) is the whole row. In each slot insert each owner vertex just after its chosen prefix of the target permutation, before the rest. Arbitrarily order all owner vertices in an equal gap; all leaf groups of the same center can be inserted independently. No owner is simultaneously a target or leaf in two stars of that slot, so disjoint stars concatenate into a global permutation of all \(n\) vertices, including all unassigned vertices in arbitrary positions outside the star blocks. This also works in every dedicated correction slot. For a table query, the target precedes the owner in a slot precisely when its row position belongs to the selected prefix, so summing those comparison bits modulo \(s\) decodes the exact provisional palette state. Complement individual bits if the available comparison has opposite order; all distinct vertices have different ranks. Invert the returned state by \(\iota\) when the requested ordered pair goes against canonical group orientation.

The total number \(R_{\rm tot}\) of global order slots is
\[
 R_{\rm tot}\le(c+4\theta)m a_g+O(M^2\ln g+1)
                  \le(c+4\theta+o(1))\,n/\log_2n ,
\tag{15}
\]
since \(mg\le n\), \(mg\ge(1-\epsilon)n\), \(m\le M\) fixed and \(\log_2g/\log_2n\to1\) uniformly. The slot assignment for every table can be recorded in a common padded bit table of \(M^2R_{\rm tot}=o(n)\) bits. This metadata is not constant, unlike the binary round schedule; its precise sublinear size suffices. No chosen target order or prefix needs to be stored as metadata, since encoded by the global order itself.

## 6. Local payload and complete decoder

[AM,P] give for every dimension \(d\) a fixed permutation code \(\mathcal P_d\) with at least \(d!/2^d\) symbols, obtained by greedy avoidance of disjoint adjacent rank swaps (equivalently no two codewords differ by at most one in every slot). For arbitrary symbols \(c_v\in\mathcal P_d\) and \(d\) arbitrary global vertex rank permutations \(\pi_r\), give the integer label
\[
               \lambda_i(v)=(n+1)c_v(i)+\pi_{c_v(i)}(v).
\tag{16}
\]
Every vertex has one coordinate per level, and all \(nd\) values are distinct. In a cross-comparison matrix, the number of coordinates from the opposite label smaller than a particular coordinate is either its level or its level minus one. Thus at most one codeword is compatible at each vertex, by the code's separation. Recover the symbols; the equal-level positions then give all \(d\) global comparison bits \(\mathbf1_{\{\pi_r(u)<\pi_r(v)\}}\). This is the previously established dual-channel argument, with local capacity
\[
             \lfloor\log_2|\mathcal P_d|\rfloor
                          \ge d\log_2d-O(d).
\tag{17}
\]
No new claim for the rank code itself is made here.

For each first-channel owned table of palette size \(s\), store each owner vertex's \(g\) provisional palette indices as a base-\(s\) integer, using \(\lceil g\log_2s\rceil\) bits. Outgoing rows ordered by target group, with target's group position determining the requested digit, cost at most \((c+\theta)n+M\) bits per vertex by (8). The entire first-channel payload is recoverable via the permutation symbol, so the digit can be extracted with no further comparison.

The auxiliary payload includes unique IDs, group indices, within-group positions, full common group descriptor including pair classification, palettes, owners and channel choices, and slot assignments from §5. Finite group metadata and local indices cost \(O(\log n)\) bits for fixed parameters, and slot assignments cost \(o(n)\). Padding and field layout may depend on class, parameters and \(n\) only, and the entire common descriptor is stored in both queried labels so no graph-dependent external information is used.

Let \(L=\log_2q\). Additional raw states are stored as follows.
* Nonexceptional vertices store ordered state rows against \(V_0\); exceptional vertices store their internal rows against \(V_0\). This costs at most \(\epsilon n L+O(1)\) per vertex. A query meeting exceptions uses that row or its involution.
* Each nonexceptional vertex stores its internal group row, cost at most \(Ln/m_{\min}+O(1)\).
* The irregular pair graph has at most \(\epsilon m^2/2\) edges, hence degeneracy at most \(\lceil\sqrt\epsilon m\rceil\) by the minimum-degree edge-count contradiction. Orient accordingly to have bounded owner outdegree, store owner's entire outgoing raw table rows. Cost \(\le(\sqrt\epsilon+1/m_{\min})Ln+O(M)\).
* On a regular group pair, rare discrepancies are entries not in its palette. Their bipartite graph has density below \(q\beta\) and is \(q\epsilon\)-regular since the union density discrepancy is bounded by the sum of at most \(q\) individual discrepancies, and the larger size threshold meets each original one. Its degeneracy is at most \(\lceil2q\beta g\rceil\): any subgraph of higher minimum degree has both sides larger than \(2q\beta g\) and density higher than \(2q\beta\), contradicting regularity and the original density below \(q\beta\) because \(\epsilon<\beta\). Orient each discrepancy graph along a degeneracy ordering to give bounded outdegree; every vertex stores its set of outgoing discrepancy neighbors indexed by unique vertex IDs, and actual state in canonical group orientation for each. Combined across all opposite groups, this is at most \(2q\beta n+M\) entries per vertex. With \(2q\beta<1/2\), the set can be encoded in \(H_2(2q\beta)n+o(n)\) bits by the binomial entropy bound, and states cost \(2q\beta L n+o(n)\), where \(H_2\) is binary entropy. Test membership in either endpoint's list and if present override the provisional state with the stored true state, reversed if appropriate. Every discrepancy is stored once. A singleton palette needs only its default state and this discrepancy mechanism.

Hence all auxiliary bits use at most
\[
 ((\epsilon+2/m_{\min}+\sqrt\epsilon)L
               +H_2(2q\beta)+2q\beta L+o(1))n+O(\log n).
\tag{18}
\]
Choose \(\beta,\epsilon\) sufficiently small and \(m_{\min}\) sufficiently large, after choosing \(\theta,k\) as in §3, to make the constant part below \(\eta/4\). These and \(M\) are fixed before \(n\to\infty\). Take \(d=\lceil(c+\eta)n/\log_2n\rceil\). The local symbol capacity (17) is \((c+\eta+o(1))n\), even if \(c=0\), and first-channel rows plus (18) are at most \((c+\theta+\eta/4+o(1))n\). Global-order slots (15) fit in \(d\) as \(4\theta<\eta\). Pad unused local bits and global slots, map payloads injectively into the fixed symbol code, and use (16).

The decoder recovers both payloads and all equal-level order bits. Their descriptor determines whether a query uses exceptional or internal raw rows, irregular owner rows, a scalar default palette, first-channel stored row, or the second-channel sum modulo palette size from its designated slots (§5); it returns the correctly ordered state, after overriding any rare discrepancy. Every bit of descriptor information needed is in the recovered payloads. Invalid comparison matrices can be mapped arbitrarily. The decoder is fixed for the class, order and selected parameters, not for an individual input. This proves the matching upper bound for every \(\eta>0\), including \(h=0\) since \(\theta,\eta\) furnish positive packing margin independent of the actual entropy. Take \(\eta\to0\) after the limsup, or choose a sufficiently slow staircase in \(n\). Together with §2 this proves (2).

## 7. Second proof of the coding step: amplitude markers

The weighted palette bound of §3 also admits a shorter alternative packing proof by extending the actual [AM] receiver-marker method, without needing the cyclic prefix theorem. Use the same table owner/channel splitting (8) and auxiliary payload (18), omitting all global slot assignments. Choose \(\beta_n=\lfloor\log_2n-3\log_2\log_2n\rfloor\), \(Q_n=2^{\beta_n}\). A second-channel row of palette size \(s\) is divided into chunks of \(b_s=\lfloor\beta_n/\log_2s\rfloor\) digits, padding the last chunk by zeros. Base-\(s\) chunk values lie in \(\{0,\ldots,Q_n-1\}\); each table has \(\lceil g/b_s\rceil=(1+o(1))g\log_2s/\log_2n+O(1)\) chunks uniformly for the fixed range \(2\le s\le q\). Since each owner has second-channel weight \((c+\theta)m\), its total chunks fit in \(d_0=\lceil(c+\eta/2)n/\log_2n\rceil\) levels for large \(n\) and small \(\theta\). Use one main coordinate per level and place its amplitude within that level to encode one chunk. The levels can use bases \(2Q_nr\), amplitude values \(0,\ldots,Q_n-1\). The rank permutation of the main \(d_0\) slots represents first-channel local bits and auxiliary metadata, as in [AM] and (17), with capacity \((c+\eta/2+o(1))n\), sufficient when \(\theta+\eta/4<\eta/2\). Comparing only main slots recovers both permutations by the same rank-count separation, regardless of amplitude values.

For a target vertex \(y\), each possible owner group requires at most one queried chunk rank from every sender in that group: the descriptor, table ordering and \(y\)'s position determine that same chunk and digit for all senders in the group. Give \(y\) one reserved marker array for each of at most \(M\) possible owner groups, containing the \(Q_n-1\) half-integer thresholds in precisely that needed level. Unused arrays get arbitrary dummy values. From the recovered payload a decoder knows whether a second-channel table is queried, its owner and that target position's chunk rank/digit. Compare the owner's main amplitude slot with the receiver's marker array, using transpose and complement if needed, to recover the whole chunk integer; extract the base-\(s\) digit, apply discrepancy correction and orientation exactly as in §6. It is only necessary to retrieve this one chunk, not every chunk of the owner. This is [AM, §3.3]'s exact principle with q-ary chunks instead of binary words.

The extra dimension is \(M(Q_n-1)=O(Mn/(\log_2n)^3)=o(n/\log_2n)\). Perturb all scalar values by distinct amounts of magnitude below \(1/10\) to break all ties, preserving every used main-to-marker comparison by half-integer separation and every strict interlevel order. Same-level main cross comparisons may change, but rank counts still agree to within one and the code recovers the main permutation. Compress all values to distinct integer ranks. The total dimension is thus \(d_0+o(n/\log_2n)\le(c+\eta)n/\log_2n\) eventually. This proves (2) again after the same weighted hereditary decomposition, using the prior marker method rather than the new weighted global-slot argument. The weighted order packing remains an independent construction preserving arbitrary global orders; Theorem 2 is also independent of either labels result.

## 8. Broader scope and references

Optional finite unary labels or loops do not affect the result: project the hereditary class to its pair arrays, still hereditary, and its count differs from the original by at most an exponential in \(n\), leaving the same entropy. Append the vertex's unary/loop state to its local payload in \(O(1)\) bits. For self-queries the comparison matrix of (16) has exactly \(r-1\) smaller coordinates for level \(r\), so its local symbol is recoverable; with a unique ID it detects self-query and returns the unary/loop data. The marker scheme's main rank counts similarly recover the symbol. This covers fixed finite unary and binary relational languages; no higher-arity claim is made. If natural input order is itself queried, store the index in \(O(\log n)\) bits. Neither argument requires arbitrary isomorphism closure.

For ordinary bit labels, rank-compress the tuple scalars to \([nd]\), then store each rank literally in \(\lceil\log_2(nd+1)\rceil\) bits. The coefficient in (2) yields ordinary label length at most \((h/2+o(1))n\); for zero entropy it gives \(o(n)\). Conversely fixed \(b\)-bit labels on \(n\) vertices realize at most \(2^{nb}\) pair-state tables, giving the same lower bound by (1). No sparse-class precise scale or efficient algorithm is asserted.

Examples: the full alphabet family has \(h=\log_2q\); all tournaments have coefficient \(1/4\), all directed adjacency tables have \(1/2\). For undirected binary hereditary classes ABT gives \(h=1-1/r\), recovering [AM,B] (not new). For strict posets the classical entropy is \(h=1/2\), recovering \(1/8\), already known [AM,P]. In a hereditary ordered or directed class with no known closed form for its entropy, (2) gives its exact leading dimension in terms of that entropy. The theorem is not a blanket statement for arbitrary nonhereditary classes of the same speed.

[AM] B. Stone, *Comparison-only adjacency and reachability labels: sharp tuple dimension via permutation and amplitude coding*, January 1, 2027, actual https://github.com/blakestone-x/math/blob/a02abc53d5642626a8d97bfe99f63d830a4360a9/Combinatorics/AmarilliBonamyEsperetGroenlandScott-ComparisonOnlyReachabilityLabels-SharpAsymptoticDimension-PermutationAmplitudeCoding-20270101/proof.md (blob 0b2b041a52533c3bf69b4c977de8f41b5d939ceb). Abstract and §§3,5,6 already prove exact \(1/8\) DAG and digraph reachability, every undirected hereditary \(r\ge2\) coefficient, rank code and marker arrays. No finite multicolor/ordered hereditary entropy theorem or cyclic prefix-sum lemma appears there. Exact own priority is credited.

[P] B. Stone, *Sharp universal comparison-only reachability labels: a dual-channel encoding using prefix-XOR shattering*, January 2, 2027, https://github.com/blakestone-x/math/blob/a02abc53d5642626a8d97bfe99f63d830a4360a9/Theoretical-Computer-Science/GambosiNesetrilTalamo-Amarilli-UniversalComparisonReachability-ExactLeadingOneEighth-DualChannelPrefixXORRegularity-20270102/proof.md . The binary prefix-XOR lemma and unweighted star schedule are prior within our work; exact reachability coefficient itself is credited to [AM]. The present argument generalizes to cyclic groups of arbitrary fixed order and weighted per-table slot demands.

[B] B. Stone, *Optimal universal comparison-only adjacency labels for every hereditary graph class*, January 2, 2027, separate binary application, actual https://github.com/blakestone-x/math/blob/a02abc53d5642626a8d97bfe99f63d830a4360a9/Theoretical-Computer-Science/BonamyEsperetGroenlandScott-Amarilli-HereditaryGraphComparisonAdjacency-ExactEntropyCoefficient-AllHereditaryClasses-20270102/proof.md , whose positive-entropy undirected coefficient is credited to [AM]. Its zero-entropy and unrestricted digraph adjacency cases are now special cases of the broader theorem.

[BEGS] M. Bonamy, L. Esperet, C. Groenland, A. Scott, *Optimal labelling schemes for adjacency, comparability, and reachability*, actual https://arxiv.org/html/2012.01764v4 , Theorem 1.2, §2.1 entropy theorem and §3 structural labeling proof. Full ordinary-bit binary hereditary theorem is prior. Our weighted palette bound uses finite restriction counts instead of their gray \(K_{r+1}\)-free theorem.

[A] A. Amarilli, *List of open questions*, actual author source https://a3nm.net/work/research/questions/#graph-reachability-labellings-with-total-orders . The present state-query problem generalizes the strict comparator model, not a claim that the source literally asked this multicolor law. The historical G. Gambosi, J. Nešetřil, M. Talamo, *On locally presented posets*, TCS 70 (1990), 251–260, DOI https://doi.org/10.1016/0304-3975(90)90125-2 permits equality and repetitions; no claim for it.

[H] B. Stone, *Exact integral biclique entropy for hereditary graph properties*, January 2, 2027, actual https://github.com/blakestone-x/math/blob/a02abc53d5642626a8d97bfe99f63d830a4360a9/Combinatorics/HatamiJansonSzegedy-Krapivin-ErdosPyber-HereditaryGraphClasses-ExactLocalBicliqueEntropy-CutLimitUpperEnvelope-20270102/proof.md (blob f7589cf8b362bdfef23d2a5010bd2362780f62ba). Different undirected biclique covering/partitioning theorem; weighted Hall concept credited; no finite colored comparator theorem there.

[FOU] V. Falgas-Ravry, K. O'Connell, A. Uzzell, *Multicolour containers, extremal entropy and counting*, actual arXiv:1801.05195v1, https://arxiv.org/html/1801.05195v1 . Definition 1.1 explicitly uses the order-hereditary convention; §§2.3–2.4, Theorem 2.13 and Corollaries 2.14–2.15 prove extremal-template entropy and asymptotic speed for every such colored property; §3.1 encodes digraphs, oriented graphs and tournaments. This established multicolor entropy theory and palette-template viewpoint are explicitly credited. Our local weighted palette-density bound (7) is a direct elementary finite-restriction/regularity route suited to a fixed-size descriptor and pointwise vertex load; the conclusion is comparator labels, not a first entropy or template theorem. See also V. Alekseev and S. Sorochan, *On the entropy of hereditary classes of colored graphs*, Discrete Mathematics and Applications 10(3) (2000), 273–277, actual primary https://www.mathnet.ru/eng/dm327 (color entropy classification antecedent).

Classical hereditary entropy bounds and simultaneous multicolor regularity are not claimed new. Each direct restriction-count, weighted owner rounding, finite cyclic Fourier estimate and weighted global-slot packing step is proved in full. Independent cold reconstructions by three agents checked the full mathematics (37,359-byte proof before final references), including the weighted flow rounding, composite cyclic Fourier estimate, whole-target Hall argument, per-table correction slots, and both decoder constructions; all passed. The exact supplementary diagnostic `FinitePairRelations-CyclicPrefixWeightedSlots-ExactDiagnostic-20270102.js` passed 361,299 phase checks (moduli 2, 3, 4, 6), 34,631 translation checks (moduli 2 through 7), and a repeated-target Hall slot check with 4,016 demand units. Diagnostic supplements the proofs; it does not replace them.

Current scoped source screening on January 2, 2027: native WRS 14,045 titles and AIRR 5,394 titles/abstracts; two independent normalized statement rankings at 14:35 and 14:40 UTC plus focused direct and Hexagon searches found no matching finite ordered colored hereditary comparator entropy coefficient or cyclic permutation-prefix group sumset covering theorem. Nearest native work concerns hereditary induced subgraph counts, graph powers, prefix products, arbitrary covering codes and Boolean lattice chains, not these conclusions. The old binary coefficient and permutation/amplitude coding are explicitly credited to [AM]. The scope of the novelty candidate is the finite pair-state entropy law, weighted palette/slot construction and arbitrary fixed cyclic sum cover, not the binary leading coefficient or ordinary multicolor entropy theory.
