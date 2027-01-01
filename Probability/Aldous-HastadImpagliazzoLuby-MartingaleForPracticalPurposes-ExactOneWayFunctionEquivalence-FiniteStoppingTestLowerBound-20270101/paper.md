# Martingales for practical purposes: an exact one-way-function equivalence and an exponential obstruction to finite stopping tests

Blake Stone — January 1, 2027

## Abstract

Aldous asks how to define a stochastic process which cannot practically be distinguished from a martingale by a stopping-time test, and whether a polynomial number of exact optional-stopping constraints might provide a useful surrogate. We formulate the first question in the ordinary uniform probabilistic polynomial-time model with hidden sampler randomness, exact bounded rational observations and polynomial horizons. We prove an equivalence: an efficiently samplable family that passes every efficient stopping test with negligible absolute expected gain but has an unrestricted stopping advantage bounded below by an inverse polynomial for every sufficiently large parameter exists if and only if one-way functions exist. The forward construction needs only two increments, has exactly equal means at its three deterministic observation times, and has genuine positive stopping gain at least \(3/32\). The converse converts posterior sampling of a random observation history into a stopping test whose advantage detects the squared conditional drift. It applies to arbitrary efficiently samplable polynomial-horizon families, not just the constructed example. Separately and without cryptographic assumptions, any fixed collection of \(m\) optional-stopping equality tests on a fair binary history of depth \(h\) can be passed exactly by a bounded process whose unrestricted stopping gain is at least \((1/8)(1-(m+1)/2^h)\). A balanced terminal sign construction also gives simultaneous exponentially small gain for all circuits of subexponential-in-history size, but without an efficient sampler guarantee. Thus efficient sampling, not merely a large probability space or a large test class, is the exact cryptographic distinction. This answers the optional-stopping formulation under explicit computational and accuracy conventions; it neither proves the existence of one-way functions nor claims a universal model of economically effective trading.

## 1. Source question and computational definitions

Aldous's public open-problem page [A] proposes a notion of a martingale for practical purposes (MPP): an efficient stopping test should not reveal a discrepancy between the stopped and initial expectations. It separately asks whether polynomially many optional-stopping equality constraints can define a natural tractable surrogate for the exponentially many conditions appearing in a discrete process. The same motivation is elaborated on his exposition page [A2].

An asymptotic complexity parameter is needed to make the first distinction mathematical. Here is one precise choice. For each positive integer \(n\), consider a process
\[
 X^{(n)}=(X_0,\ldots,X_{L(n)})\in[0,1]^{L(n)+1},                 \tag{1}
\]
where the horizon \(L(n)\ge1\) is polynomially bounded and computable in polynomial time. We use the same symbol \(X_t\) for each row. Every observation is an exactly represented rational with polynomially bounded bit size, in a unique, efficiently computable encoding. A single uniform probabilistic polynomial-time sampler, given \(1^n\) and independent uniform random tape of a polynomially bounded known length \(b(n)\), generates the entire row. One can always pad a bounded-time sampler's random tape. The sampler's private tape is not revealed to the stopping test. Its algorithm and the parameter are public.

The observable history at time \(t\) is
\[
 H_t=(X_0,\ldots,X_t).
\]
A randomized stopping rule has a private random tape independent of the process. At time \(t\), on input \(1^n,H_t\) and its own tape or accumulated state, it decides whether to stop (if it has not already stopped). It is required to stop at the final observation. It cannot inspect later prices. A uniform PPT stopping rule is one such algorithm with total polynomial running time for a full row, including tape generation. Its absolute advantage is
\[
 \left|E[X_T-X_0]\right|.                                       \tag{2}
\]
The convention of absolute gain matches the source's stopped-expectation discrepancy; a positive-gain version is also satisfied by our example.

A nonnegative function \(a(n)\) is negligible if for every fixed positive integer \(k\), it is at most \(n^{-k}\) for all sufficiently large \(n\). Call an ensemble (1) a computational MPP if (2) is negligible for each uniform PPT stopping rule, with the sufficiently large threshold allowed to depend on the rule. Its statistical stopping advantage is
\[
 V_n=\sup_{T\ {\rm stopping}}\big|E[X_T-X_0]\big|,               \tag{3}
\]
where no computational bound applies. Since the finite random tape gives finitely many histories, ordinary conditional expectations and maxima on the attainable histories suffice. The supremum is unchanged by allowing independent randomized rules: conditioning on the tape gives a mixture of ordinary rules.

We say that an ensemble is a **strong separation** if it is an efficiently samplable computational MPP and
\[
 V_n\ge 1/p(n)\ \text{for all sufficiently large }n              \tag{4}
\]
for some fixed polynomial \(p\). This last all-large-parameters condition is important: an infinitely-often violation alone would lead to an infinitely-often cryptographic formulation, which is not asserted here.

A one-way function means a deterministic uniform polynomial-time \(f\) on binary strings, whose value at uniformly random \(n\)-bit input cannot be inverted with nonnegligible probability by any uniform probabilistic polynomial-time algorithm supplied with \(1^n\) and the output. Inversion means finding any preimage of the given output, not necessarily the original input.

We use two classical theorems, in their uniform algorithmic versions:

- Håstad, Impagliazzo, Levin and Luby [HILL], Theorem 6.3 and Proposition 3.6: one-way functions exist if and only if polynomial-time pseudorandom generators exist, with arbitrary polynomial stretch available by standard iteration. For a generator \(G_n:\{0,1\}^n\to\{0,1\}^{m(n)}\), its output on a uniform seed is computationally indistinguishable from a uniform \(m(n)\)-bit string. Computational indistinguishability here quantifies over each uniform randomized PPT distinguisher and negligible difference of acceptance probabilities.
- Impagliazzo and Luby [IL], the distributional inversion theorem: a distributionally one-way function exists if and only if an ordinary one-way function exists. In detail, a deterministic polynomial-time \(f\) is distributionally one-way if for some polynomial \(q\), every randomized uniform PPT \(I\) satisfies, for all sufficiently large input lengths \(M\),
\[
 d_{\rm TV}\big((f(U_M),U_M),(f(U_M),I(1^M,f(U_M)))\big)
       \ge1/q(M).                                              \tag{5}
\]
Here \(U_M\) is uniform and the same output law is used in both pairs; \(I\) need not always produce a valid preimage. This standard formulation can be found in the equivalent form as Definitions 2.23–2.24 and Lemma 2.25 in [D]. We will construct a function on **all** binary input lengths for this version, so no cryptographic reindexing or circuit advice is hidden.

These are the only cryptographic black boxes in our proof. In particular, a computational MPP is not a new name for a cryptographic martingale or for an algorithmic-randomness betting strategy. It is an actual probability ensemble with the stopping test (2).

## 2. A two-increment equivalence

**Theorem 1.** The following are equivalent:

(i) Uniform strong one-way functions exist.

(ii) A strong separation in the sense of (1)–(4) exists.

(iii) There exists such a separation with just two increments, \(X_0=1/2\), \(X_1,X_2\) dyadic in \([0,1]\), \(E X_0=E X_1=E X_2=1/2\) exactly, and
\[
 \sup_T E(X_T-X_0)\ge 3/32.                                    \tag{6}
\]
The supremum is over unrestricted stopping times taking values in \(\{0,1,2\}\).

The two observations following the initial price can also be placed at \(1/2\) and \(1\) in a piecewise constant process on the unit interval. All computational claims are for the discrete observations, with no computation on a real-number oracle and no auxiliary data correlated with the sampler tape.

### 2.1. From a one-way function to a statistically unfair, computationally fair price

Assume (i). By [HILL], choose a uniform polynomial-time pseudorandom generator \(G_n\) with output length \(m=m(n)\), a power of two satisfying \(4n\le m<8n\). Such a stretch can be obtained from a standard polynomial-stretch generator by truncation. Let
\[
 Y=G_n(U_n),\qquad J\sim{\rm Uniform}\{1,\ldots,m\},
 \qquad H=(J,Y_1,\ldots,Y_{J-1}),\qquad B=2Y_J-1,                \tag{7}
\]
where \(J\) is independent of the seed. Its power-of-two cardinality allows exact finite random-tape sampling. We pad the revealed prefix in \(H\) into a fixed-length binary record, with \(J\) explicitly encoded.

In the alternative experiment \(\widetilde Y\sim U_m\), the marked sign \(\widetilde B=2\widetilde Y_J-1\) is fair and independent of \(\widetilde H=(J,\widetilde Y_{<J})\). Every uniform randomized PPT decision rule \(D(H)\) with values in \(\{0,1\}\) therefore has
\[
 |E[B D(H)]|=\operatorname{negl}(n).                            \tag{8}
\]
To see the reduction explicitly, on input a candidate \(m\)-bit string generate \(J\), construct \(H,B\), apply \(D\), and output a randomized acceptance bit with mean \((1+BD)/2\). The difference of acceptance probabilities is \(E[BD]/2\), because its analogue under uniform input is zero. This procedure is polynomial time. The same argument allows any additional independent random signs or random decision tapes.

The statistical dependence is large. Write \(d(H)=E[B\mid H]\) and let \({\cal H}\) denote Shannon entropy in bits. By the entropy chain rule,
\[
 E h_2\!\left({1+d(H)\over2}\right)
 ={1\over m}\sum_{j=1}^m {\cal H}(Y_j\mid Y_{<j})
 ={ {\cal H}(Y)\over m}\le{n\over m}\le {1\over4}.              \tag{9}
\]
For every \(0\le u\le1\), the binary entropy satisfies
\[
 h_2(u)\ge 2\min(u,1-u)=1-|2u-1| .
\]
This is the pair of chords from the endpoints to \((1/2,1)\) of the concave binary entropy. Consequently
\[
 E|d(H)|\ge 3/4.                                               \tag{10}
\]

To obtain exact unconditional fairness, draw two more independent fair signs \(R,S\in\{-1,1\}\). Set \(W=RB\). The pair \((H,R)\) has conditional sign mean \(R d(H)\); in particular \(E W=0\) exactly and \(E|E[W\mid H,R]|=E|d(H)|\). The independent sign \(S\) will center the revelation step.

Fix an injective efficiently decodable map \(c_n(H,R)\) from the fixed-length binary record into the dyadics in \([0,1)\): for a record of length \(\ell(n)\), use its integer value divided by \(2^{\ell(n)}\). Define the price process
\[
 X_0={1\over2},\qquad
 X_1={1\over2}+{S\over16}\left({1\over2}+{c_n(H,R)\over2}\right),
 \qquad X_2=X_1+{1\over4}W.                                    \tag{11}
\]
All three observations belong to \([0,1]\), since \(|X_1-X_0|<1/16\) and \(|X_2-X_1|=1/4\). They are dyadic of polynomial bit size. The first observation after time zero reveals exactly \(S,H,R\): its sign relative to \(1/2\) gives \(S\), and its magnitude gives \(c_n(H,R)\). Conversely these data compute \(X_1\). No additional observable information is introduced.

Independence of \(S\) gives \(E X_1=X_0\), and \(E W=0\) gives \(E X_2=X_0\). For any randomized stopping rule,
\[
 E(X_T-X_0)=E[(X_1-X_0){\bf1}_{\{T\ge1\}}]
           +{1\over4}E[W{\bf1}_{\{T=2\}}]
           ={1\over4}E[W{\bf1}_{\{T=2\}}].                     \tag{12}
\]
The first-step event is decided from the deterministic \(X_0\) and independent tape, so its expectation vanishes. If the stopping rule is PPT, the second event is a PPT decision from \(H,R,S\) and its own independent tape. Equation (8), or its explicit reduction using the independent signs, makes (12) negligible in absolute value.

An unrestricted stopping test instead always continues to time one and then continues to time two precisely on those histories where \(Rd(H)>0\). This is a legitimate stopping event because \(H,R\) are functions of \(X_1\). No efficient computation of the posterior is assumed. Its gain is
\[
 {1\over4}E(Rd(H))_+
 ={1\over8}E|d(H)|\ge3/32,                                    \tag{13}
\]
where the middle equality uses the independent fair mask \(R\). This proves (iii), and (iii) implies (ii).

The hidden-bit mechanism is classical cryptography. In particular [HILL], Sections 3.5 and 4.1 (including their Proposition 4.1, credited to Goldreich–Levin), explicitly builds bits which are computationally hidden but statistically correlated with other outputs. Our use of a randomly marked bit in a stretched pseudorandom string is the simpler entropy-chain construction (7)–(10). The contribution is its exact bounded scalar stopping-time realization and the converse for arbitrary efficient processes given next, not the invention of computationally hidden bits.

### 2.2. From any efficient statistical drift separation to a one-way function

Assume (ii). For each row let
\[
 \Delta_t=X_{t+1}-X_t,\qquad d_t(H_t)=E[\Delta_t\mid H_t].
\]
The predictable stopping indicator \({\bf1}_{\{T>t\}}\), conditional on the independent test tape as needed, gives the exact decomposition
\[
 E(X_T-X_0)=
 \sum_{t=0}^{L(n)-1}E[{\bf1}_{\{T>t\}}d_t(H_t)] .               \tag{14}
\]
Hence (4) implies
\[
 \sum_{t=0}^{L(n)-1}E|d_t(H_t)|\ge1/p(n).                      \tag{15}
\]
For convenience pad the process by holding its terminal value until horizon \(L_0(n)=2^{\lceil\log_2 L(n)\rceil}\), the next power of two. This preserves computational MPP: a stopping test on the padded process induces an original stopping decision by forcing a stop at the old terminal time, whenever the padded test has not already stopped. Their payoffs agree. It also preserves the unrestricted advantage. Rename the padded horizon \(L\), and choose \(t\) exactly uniformly from \(\{0,\ldots,L-1\}\), independently of the process. With
\[
 H'=(t,H_t),\qquad \Delta=\Delta_t,\qquad d(H')=E[\Delta\mid H'],
\]
equation (15) and Jensen's inequality give
\[
 E d(H')^2\ge (E|d(H')|)^2\ge {1\over p(n)^2 L(n)^2}.            \tag{16}
\]
Let \(a(n)>0\) be an explicit inverse monomial lower bound on the right side for all sufficiently large \(n\), say \(a(n)=n^{-A}\) for a large fixed positive integer \(A\). We may fix \(A\) in all algorithms below.

The observable random time and prefix are the output of an efficient deterministic map on the uniform random time bits and sampler tape. Suppose a candidate distributional inverter for this map supplies a second tape, whose random time matches \(t\) and whose simulated prefix matches \(H_t\), and define \(\Delta'\) to be the simulated one-step increment. If the returned tape is invalid or produces the wrong output, set \(\Delta'=0\). This verification and payoff computation use only the known sampler and the observed prefix.

The actual \(\Delta\) and the candidate inverter's output are independent conditional on \(H'\), since the inverter uses fresh independent coins and sees only \(H'\). If \(\delta\) is the total variation distance between the joint law of the output and candidate tape, and the joint law of that output and the original uniform tape, then
\[
 E[\Delta\Delta']
 =E[d(H')\Delta']
 \ge E d(H')^2-2\delta.                                      \tag{17}
\]
Indeed, a genuine independent posterior tape yields conditional expected increment \(d(H')\), whereas the invalid-tape convention and \(|d|,|\Delta'|\le1\) allow a change of at most \(2\delta\) in this joint-law expectation. The original tape in the second joint law is merely a way of representing a draw from the posterior; it is not handed to the actual test.

A stopping experiment can detect (17) directly. Choose \(t\) independently before observing the process, wait to \(t\), compute \(\Delta'\) from the observed prefix and independent inverter coins, and then continue one further step with probability \((1+\Delta')/2\), otherwise stop at \(t\). Since \(\Delta'\) is a bounded rational of polynomial bit size, this probability can be implemented to additive error at most \(2^{-n}\) with \(n\) independent bits and a rational comparison. The error in expected payoff is at most \(2^{-n}\).

For its stopped-expectation discrepancy we obtain
\[
 \begin{split}
 E(X_T-X_0)
 &=E(X_t-X_0)+{1\over2}E\Delta
             +{1\over2}E[\Delta\Delta']+O(2^{-n})\\
 &=\operatorname{negl}_{\pm}(n)
             +{1\over2}E[\Delta\Delta']+O(2^{-n}).             \tag{18}
 \end{split}
\]
Here \(\operatorname{negl}_{\pm}\) denotes a possibly signed quantity negligible in absolute value. The first random-time term is negligible by the efficient stopping test that simply stops at the independently sampled \(t\). The deterministic final-time test also gives
\[
 E\Delta={E X_L-E X_0\over L},
\]
which is negligible. These assertions use only the computational MPP hypothesis, not any assumption about a true martingale.

We now make the input-length quantifiers of (5) precise. Choose an integer \(k\) so large that all random time and sampler tapes for parameter \(n\) have combined length at most \(n^k\), for every sufficiently large \(n\). Constants and the finitely many smaller parameters can be accommodated by increasing the threshold. For each binary input length \(M\), put \(n=\lfloor M^{1/k}\rfloor\). Thus the interval of lengths for parameter \(n\) is
\[
 {\cal I}_n=\{n^k,\ldots,(n+1)^k-1\}.
\]
It has polynomial size in \(n\), and both \(M\) and \(n\) are polynomially bounded in one another. For sufficiently large \(M\), define a deterministic function \(f\) on \(M\)-bit input by using the first known number of bits as the uniform time and sampler tape, ignoring the rest, and outputting a canonical encoding of \(H'=(t,H_t)\). We may include the parameter and pad output to a fixed polynomial length depending on \(M\); none of this changes its posterior after \(M\) is specified. At smaller lengths define \(f\) arbitrarily. This is one uniform polynomial-time function on binary strings of every length.

Suppose, towards a contradiction, that some uniform PPT algorithm \(I\) violates (5) with \(q(M)=16M^{A+1}\), i.e. has joint total variation less than \(1/q(M)\) at infinitely many lengths \(M\). (Multiplying this by an arbitrary fixed constant or replacing by an integer polynomial is immaterial.) For every length \(M\in{\cal I}_n\) with this property, its distance is at most \(a(n)/8\), once \(n\) is sufficiently large. By (16)–(17), its associated simulation score
\[
 c_M(n):= E[\Delta\Delta'_M]
\]
is at least \(3a(n)/4\). There are infinitely many such parameters \(n\), because each \({\cal I}_n\) is finite.

A possible concern is that a test with parameter \(n\) need not know which of its many associated input lengths gives good inversion. There is a direct uniform remedy that avoids any advice or assumption about the inverter outside its successful lengths. Before observing the actual row, use independent simulated rows from the public sampler. For each \(M\in{\cal I}_n\), estimate \(c_M(n)\) by the empirical mean of \(\Delta\Delta'_M\) on an independent polynomial-size training batch. Each summand is bounded by one in absolute value and is exactly computable from a simulated full row, its independently sampled time and an independently run \(I(1^M,H')\) with the appropriate encoding. Take, for example, at least
\[
 C\,a(n)^{-2}\big(n+\log(2|{\cal I}_n|)\big)
\]
samples per \(M\), with a sufficiently large absolute constant \(C\). Hoeffding's inequality and the union bound give a joint event of probability at least \(1-e^{-n}\) on which every estimate differs from its mean by at most \(a(n)/8\).

Choose a length \(\widehat M\) maximizing the empirical estimates (break ties deterministically). This is a uniform polynomial-time procedure: \(k,A\) and the inverter algorithm are fixed, the interval and training size are polynomial in \(n\), and \(M\) itself is polynomial in \(n\). It uses only the test's independent random tape. For each successful \(n\) as above, on the joint training event,
\[
 c_{\widehat M}(n)\ge \max_{M\in{\cal I}_n}c_M(n)-a(n)/4
                       \ge a(n)/2 .
\]
Outside the event its score is at least \(-1\). Thus the unconditional score of the selected simulation is at least \(a(n)/2-O(e^{-n})\) on infinitely many \(n\). The length selection is independent of the actual observed process, and conditional independence in (17) and (18) is preserved.

Use the selected simulation as the \(\Delta'\) in the efficient stopping experiment leading to (18). Its expected gain on infinitely many \(n\) is at least \(a(n)/4\) minus quantities negligible in absolute value. For all sufficiently large members of that subsequence, this is at least \(a(n)/8\). That contradicts the computational MPP property of a single uniform PPT stopping rule.

It follows that for the explicit deterministic function \(f\), the joint total variation is at least \(1/q(M)\) for each PPT \(I\) at every sufficiently large length, with a threshold allowed to depend on \(I\). This is exactly (5). By [IL], an ordinary uniform strong one-way function exists. Therefore (ii) implies (i), completing Theorem 1.

### 2.3. Unconditional quantitative implication for a given inversion routine

The proof also yields a useful test statement independent of any cryptographic existence claim. Suppose an efficient bounded polynomial-horizon row has a conditional-history inversion algorithm whose joint statistical error at parameter \(n\) is \(\delta_n\), and define
\[
 D_n={1\over L}\sum_{t<L}E|E[\Delta_t\mid H_t]|.
\]
In the same random-time convention, the expected gain of the randomized one-step continuation rule minus the random-time baseline and half the mean one-step increment is at least
\[
 {D_n^2\over2}-\delta_n-2^{-n}.                               \tag{19}
\]
This follows from (16)–(18) without assuming an efficient martingale or positive separation. In particular, if a model admits efficient exact or sufficiently accurate posterior sampling, it cannot maintain a large true optional-stopping discrepancy while passing all efficient tests at the corresponding accuracy scale. This is a sufficient verifiable model property, and it does not require a universal oracle for statistical inference.

There are two quantifier limitations worth highlighting. Theorem 1 is an equivalence of existence statements. Its negation under nonexistence of one-way functions says no ensemble meeting (4) can pass every PPT test. It is not a claim that every individual MPP has a negligible statistical discrepancy on its entire parameter sequence, and it does not resolve variants defined by infinitely-often separation or different cryptographic assumptions. Also a fixed finite price alphabet and horizon two would bound the amount of revealed information independently of \(n\); our construction uses exact dyadics of polynomial bit size. This is intentional, not an assertion about a market with fixed tick size and no incoming information.

## 3. Exact polynomially many stopping tests cannot enforce statistical fairness

The second question on [A] concerns exact constraints, without an assumed efficient sampler. The following unconditional lower bound is a separate answer to that issue. It applies even when every intermediate conditional increment is already fair.

**Theorem 2.** Fix \(h\ge1\), \(N=2^h\), and any collection of \(m\) possibly randomized stopping-rule tests \(T_1,\ldots,T_m\) for a horizon \(h+1\). Arbitrary computational complexity is allowed for these tests. They are chosen as rules on observed histories, with independent random tapes; they are not permitted to inspect the unknown terminal payoff function when deciding before the terminal observation.

There exists a bounded process with exactly specified fair binary observation histories until time \(h\), with
\[
 EX_t=1/2\ (0\le t\le h+1), \qquad
 E X_{T_i}=1/2\ (1\le i\le m),                                \tag{20}
\]
and with
\[
 \sup_T E(X_T-X_0)\ge {1\over8}
               \max\left(0,1-{m+1\over2^h}\right).             \tag{21}
\]
The preterminal process, including the observed scalar prices, is the same for all choices of the tests. If their randomization uses finite rational probabilities, the terminal values can be taken rational; in general real terminal values suffice. No efficient sampler for the unknown terminal payoff is claimed.

**Proof.** Let \(\epsilon_1,\ldots,\epsilon_h\) be independent fair signs and choose
\[
 X_0=1/2,\qquad X_t=1/2+\sum_{j=1}^t 2^{-j-4}\epsilon_j
 \quad(1\le t\le h).                                          \tag{22}
\]
This is a martingale up to time \(h\) and has \(N\) equiprobable histories, with each sign record recoverable from the observed increments. All prices lie within \(1/16\) of \(1/2\). Let \(F:\{-1,1\}^h\to[-1,1]\) be an unknown terminal drift table and put
\[
 X_{h+1}=X_h+{1\over4}F(\epsilon).
\]
The process stays in \([0,1]\). For each test \(T_i\), let
\[
 a_i(u)=\Pr(T_i=h+1\mid \epsilon=u).
\]
This event is decided by time \(h\), and hence the vector \(a_i\in[0,1]^N\) depends only on the specified preterminal price law and the test, not on the unknown \(F\). If the test reaches the final observation it must stop there. Exact optional stopping for the preterminal martingale, or the direct telescoping argument (14), yields
\[
 E(X_{T_i}-X_0)={1\over4N}\sum_{u}a_i(u)F(u).                  \tag{23}
\]
Add the constant row \(a_0(u)=1\) to impose the exact terminal mean condition. Let \(A\) be the matrix with these \(m+1\) rows. Consider the compact nonempty polytope
\[
 {\cal P}=\{f\in[-1,1]^N:Af=0\}.                              \tag{24}
\]
It is nonempty because it contains zero. At every extreme point \(f\) of \({\cal P}\), at most \(\operatorname{rank}A\) coordinates are strictly between \(-1\) and \(1\). Otherwise there is a nonzero kernel vector supported on those strictly interior coordinates, by elementary dimension counting, so sufficiently small positive and negative multiples of it give two distinct feasible points with midpoint \(f\), a contradiction. A nonempty compact polytope has an extreme point. If the rows are rational, its vertices are rational by solving the defining independent active equations.

Choose one such \(F=f\). Then (23) gives all test equalities, and \(a_0 f=0\) gives mean zero. Also
\[
 E|F|\ge {N-\operatorname{rank}A\over N}
              \ge1-{m+1\over N}.                             \tag{25}
\]
The unrestricted rule which always waits to \(h\) and then continues exactly on the histories where \(F>0\) is a stopping time. Its gain is \((1/4)EF_+=(1/8)E|F|\), proving (21), with the trivial lower bound zero when needed. \(\square\)

The result is exact linear geometry, not a statistical sampling statement. In particular polynomially many predetermined stopping equalities cannot certify statistical approximate fairness uniformly over such tables. If the preterminal martingale is known and arbitrary terminal drifts are allowed, the exact linear test dimension is \(N\): every collection of fewer than \(N\) independent linear terminal constraints leaves a nonzero terminal drift, whereas the \(N\) history-specific tests \(T=h+1\) on one prescribed history and \(T=h\) otherwise impose every coordinate. If deterministic terminal expectation is independently imposed, it accounts for one constraint. This is a sharp dimension statement, not a claim that a useful restricted parametric model could never use polynomially many tests.

A simple extension covers deterministic adaptive testing by an exact expected-payoff oracle: follow the branch of the testing algorithm on which all answers are zero, collect its at most \(m\) rules, and apply (24). Every queried answer is then indeed zero, so the constructed law induces that branch. This statement concerns deterministic adaptive selection based on the past oracle answers with the same known preterminal observation law; an algorithm also handed the terminal table or a full model description has additional information not included here.

## 4. Simultaneous small-circuit stopping tests with no computational sampler assumption

The preceding theorem chooses a table to pass prescribed tests exactly. There is also a uniform approximate statement against every small circuit at once, even with nonuniform circuit descriptions and arbitrary dependence on the parameter. This shows why a test-complexity condition alone does not imply one-way functions; efficient samplability is essential to Theorem 1.

**Theorem 3.** For each \(h\) and integer \(S_0\ge h+1\), there exists a terminal sign table \(F:\{-1,1\}^h\to\{-1,1\}\), exactly balanced under the fair binary history, such that for every bounded-fan-in Boolean circuit with at most \(S_0\) gates, whose input is the history and whose output determines whether the test continues past time \(h\),
\[
 \left|E(X_T-X_0)\right|
 \le C\sqrt{(S_0+h+1)\log(S_0+h+2)\over 2^h},                 \tag{26}
\]
for an absolute constant \(C\). Yet the maximal unrestricted stopping gain is \(1/8\). The same conclusion holds for randomized circuits provided every fixing of their random tape has a reach-terminal circuit of this size. In particular, taking \(S_0=\lfloor 2^{h/3}\rfloor\) for large \(h\) yields exponentially small advantage for all polynomial-size horizon-\((h+1)\) stopping circuits (and much larger ones). The table need not be efficiently evaluable or sampled.

The circuit assumption can be imposed on the composed reach-terminal predicate as stated, or on the complete stopping computation observing the binary price histories of (22). In the latter case the full preterminal prices can be generated from \(\epsilon\) by polynomially many gates using exact dyadic additions, and the sequence of stopping decisions can be composed into a single reach-terminal circuit with polynomial overhead. If the stopping rule has bounded randomized circuit size, fixing its tape cannot increase its size except for the standard fixed wiring overhead.

**Proof.** Pair the \(N=2^h\) histories in any deterministic way. Independently for each pair choose a fair sign at its first member and the opposite sign at its second. The resulting random table is exactly balanced. For any deterministic circuit output \(a(u)\in\{0,1\}\),
\[
 {1\over N}\sum_u a(u)F(u)
 ={1\over N}\sum_{j=1}^{N/2}\eta_j (a(u_j)-a(v_j)),             \tag{27}
\]
with mutually independent fair signs \(\eta_j\). Since \(|a(u_j)-a(v_j)|\le1\), Hoeffding's inequality gives
\[
 \Pr\left(\left|{1\over N}\sum_u a(u)F(u)\right|>x\right)
 \le 2\exp(-c N x^2)
\]
for an absolute \(c>0\). The number of bounded-fan-in Boolean circuits of at most \(S_0\) gates on \(h\) input bits, over a fixed finite gate alphabet, is at most
\[
 \exp\{C_0(S_0+h+1)\log(S_0+h+2)\}.                            \tag{28}
\]
Indeed order the gates topologically, choose each gate type and each of its bounded number of input wires from the input bits and earlier gates, and choose the output wire. Allowing all shorter circuits changes only the constant. With
\[
 x=C_1\sqrt{(S_0+h+1)\log(S_0+h+2)/N}
\]
and \(C_1\) sufficiently large, a union bound over (28) has failure probability less than one. If the displayed bound exceeds one, the conclusion is trivial. Some balanced table therefore satisfies the correlation bound simultaneously for every circuit.

For a stopping rule the preterminal martingale contribution is zero and (23) remains valid, now with \(a\) its circuit. This proves (26), absorbing the factor \(1/4\). For a randomized circuit, condition on its random tape and average the deterministic correlations. The unrestricted test which stops at time \(h+1\) when \(F=1\), and at time \(h\) otherwise, has gain exactly \((1/4)P(F=1)=1/8\). No stopping rule can do better: by the preterminal telescoping identity every gain is at most \((1/4)EF_+=1/8\). \(\square\)

In contrast to the efficiently generated dyadics of Theorem 1, the sign table here may require exponential description length. The counting proof proves existence of a favorable table at each size, not a uniform polynomial-time procedure for producing or evaluating those tables. We also do not assert a nonuniform cryptographic equivalence from it.

## 5. Scope relative to the source and predecessors

Aldous's concrete source question [A] is deliberately open-ended. We have selected one explicit computational semantics: public uniform sampler, private sampler randomness, exact finite observations, independent stopping-rule randomness, standard negligible expected advantage, and strong statistical separation on every sufficiently large parameter. Under this semantics Theorem 1 gives a complete existence characterization in terms of the foundational existence of one-way functions. It is unconditional as an equivalence and conditional as an assertion that an efficiently sampled example exists. Theorems 2 and 3 are unconditional and quantify the strength of finite and circuit stopping tests without requiring efficient generation of the adversarial terminal table.

This is not a claim that the ordinary notions of optional stopping, computational indistinguishability, pseudorandom generators, hidden bits, or distributionally one-way functions are new. The cryptographic ingredients are explicit in [HILL] and [IL]. The hidden statistically biased sign is the known computational-entropy idea; the new mathematical formulation here is the exact stopping test on bounded scalar prices and its converse via posterior-simulation gain. In particular the converse explains why efficient statistical sampling of the history, rather than just one hidden future bit or a particular finite market, is the relevant computational problem.

There are meaningful alternative models of practical stopping: input prices may be rounded to a fixed precision, rules may be allowed externally supplied auxiliary signals, and an economic betting system may choose position sizes or take transaction costs. These choices are not equivalent by definition. Our fixed model does not claim to settle all of them. Similarly, a useful parametric family might be fully characterized by polynomially many exact constraints because it restricts the possible conditional drifts; the obstruction in Theorem 2 concerns arbitrary terminal drift with an identical preterminal binary martingale.

Prior review: the Aldous source was checked directly and still presents both questions in its open-problem formulation. Searches of current and historical sources under the exact title, computational martingale, stopping tests, pseudorandom stopping, and one-way functions found ordinary optional stopping and classical cryptographic entropy antecedents but no exact theorem with the two-increment construction, arbitrary efficiently sampled converse and finite-test lower bound together. Direct raw catalog checks of 14,045 WRS and 5,189 AIRR records using the corresponding source and semantic variants returned no matching title or abstract. Existing own-repository searches under the theorem/source synonyms returned no matching manuscript. This is a scoped review, not an exhaustive priority guarantee.

## References

[A] D. Aldous, *Martingale, for practical purposes*, author open problem, https://www.stat.berkeley.edu/users/aldous/Research/OP/fields.html . The questions about the stopping test and polynomially many constraints are the exact two displayed formulations on that page.

[A2] D. Aldous, *Words Paradox*, section discussing the efficient market hypothesis and martingales for practical purposes, https://www.stat.berkeley.edu/~aldous/Real_World/words_paradox.html .

[HILL] J. Håstad, R. Impagliazzo, L. A. Levin and M. Luby, *A pseudorandom generator from any one-way function*, SIAM Journal on Computing **28** (1999), 1364–1396. DOI https://doi.org/10.1137/S0097539793244708 . Author PDF https://www.cs.bu.edu/fac/lnd/pdf/hill.pdf . See Section 3.5, Proposition 3.6, Section 4.1, Proposition 4.1 and especially Theorem 6.3. The theorem and its hidden-bit antecedents are credited explicitly above.

[IL] R. Impagliazzo and M. Luby, *One-way functions are essential for complexity based cryptography (extended abstract)*, 30th Annual Symposium on Foundations of Computer Science (1989), 230–235. DOI https://doi.org/10.1109/SFCS.1989.63483 . Distributional one-way function equivalence, as reproduced in [D].

[D] G. Arnon and G. N. Rothblum, *On prover-efficient public-coin emulation of interactive proofs*, Electronic Colloquium on Computational Complexity, Report 176 (2019), Section 2.5, Definitions 2.23–2.24 and Lemma 2.25 (Impagliazzo–Luby), primary author manuscript https://eccc.weizmann.ac.il/report/2019/176/download/#page=20 . This source gives the explicit uniform statistical-distance formulation used in (5).

## Reproducibility and proof status

All reductions, conditional drift estimates and polytope/circuit bounds are proved above. Cryptographic existence is exactly the classical open assumption in [HILL] and [IL], not a premise silently asserted to be true. No empirical generator is used as evidence of one-wayness. The standalone Python standard-library diagnostic `MPPOptionalStoppingExactDiagnostic-20270101.py` uses exact rational arithmetic and verifies 96 cube-kernel extreme-point fixtures, five masked-price fixtures with 5,792 price records, and the conditional replica-square identity. Its replay output is stored in `MPPOptionalStoppingExactDiagnostic-20270101-output.json`. These finite checks are supplementary; the toy low-entropy tables are deliberately not asserted to provide cryptographic security. Independent internal mathematical audits of the full proof were completed by three readers; each reconstructed the probabilistic and cryptographic reductions, as well as the finite-test arguments, without a mathematical blocker. The scoped source and priority review is described above. No external peer-review status is asserted.
