# Exact min-entropy-rate comparison is undecidable for a fixed-size, uniformly mixing binary hidden Markov family

Blake Stone / Fathom — January 1, 2027

## Abstract

For a finite stationary hidden Markov source, the min-entropy rate is the exponential decay rate of its most probable output word. We prove an undecidable exact-comparison problem at the fixed threshold one-half bit per output symbol, even for a family of binary, stationary, rational hidden Markov sources with a fixed number of hidden states, a fixed transition-support pattern, a primitive hidden transition matrix, and a common explicit geometric mixing bound. Every source in the family has min-entropy rate at most one-half; deciding whether it equals one-half is undecidable. The construction transfers Rote's fixed-automaton strict-cutpoint problem via the classical Blondel–Tsitsiklis rank-one reset reduction, using a stochastic completion with protected symbol classes and a two-length prefix encoding that makes the binary hidden chain aperiodic without altering the threshold. In particular, the obstruction is not caused by an infinite state space, a variable output alphabet, nonergodicity, or a diverging mixing time. More generally the same mechanism works at every fixed rational threshold strictly between zero and one bit. The result concerns exact threshold comparison, not the computable approximation of the joint spectral radius or the Shannon entropy rate.

## 1. Model and statements

A rational binary edge-emitting hidden Markov source is specified by two nonnegative rational N×N matrices T_0,T_1 whose sum T is row-stochastic. A hidden state i produces an output bit b and moves to j with probability (T_b)_{ij}. We assume T is irreducible and aperiodic (primitive), and start the hidden chain with its unique stationary row distribution ρ. The latter is strictly positive and rational, because it is the unique normalized solution of a rational linear system. With 1 the all-ones column vector, the stationary probability of an output word w=b_1...b_m is

\[
p(w)=\rho T_{b_1}\cdots T_{b_m}\mathbf1.
\]

The min-entropy rate in bits is

\[
h_\infty=-\lim_{m\to\infty}\frac1m\log_2\max_{w\in\{0,1\}^m}p(w).
\tag{1}
\]

The limit exists, as shown below. This is the usual order-infinity Rényi entropy rate, not the Shannon entropy rate or the probability of one finite word.

**Theorem 1.** There is an explicitly specified fixed-support family of 871-hidden-state binary edge-emitting rational hidden Markov sources, depending only on a rational 7-dimensional simplex parameter, with the following properties.

1. Their hidden transition matrices are primitive and all outputs are stationary. There are constants T_*=300 and ε_*>0 independent of the input parameter such that the total variation distance from stationarity of the hidden state after t steps, starting at any state, is at most (1−ε_*)^{⌊t/T_*⌋}. In particular the output processes have a uniform geometric absolute regularity bound, with at most an inessential shift of one time step.
2. Every member satisfies h_∞≤1/2.
3. Determining whether h_∞=1/2 or h_∞<1/2 is undecidable.

The strictly smaller side is recursively enumerable (semidecidable) even on arbitrary rational primitive binary hidden Markov sources. Consequently on the constructed promised family the equality side is not recursively enumerable. We do not claim a fixed positive gap below 1/2 in the strict case.

**Theorem 2 (all rational thresholds).** For every fixed rational h∈(0,1), there is a fixed-size, fixed-support, primitive rational binary edge-emitting HMM family, with a common explicit geometric mixing bound, always having min-entropy rate at most h, for which equality to h versus strict inequality is undecidable. The number of hidden states and the mixing constants depend only on the fixed h. The half-bit case above gives the concrete count 871.

**Corollary 3.** The same undecidability holds for the conventional state-emitting HMM definition with deterministic binary observation, at most 1742 states, primitive rational hidden dynamics, and uniform geometric mixing. One may alternatively require dyadic edge-emitting transition probabilities while retaining a fixed state upper bound, at the cost of the larger fixed PFA from Rote's technical report (Section 7).

The number 871 is a convenient exact construction count, not a claimed optimum.

## 2. Classical antecedents and the elementary rate identity

For nonnegative matrices use the maximum absolute row-sum norm, denoted ||·||_∞. Put

\[
a_m=\max_{|w|=m}\|T_w\|_\infty,\qquad T_w=T_{b_1}\cdots T_{b_m}.
\]

Submultiplicativity of the norm gives a_{m+n}≤a_ma_n. These numbers are positive since the total probability of the 2^m words is one. Fekete's lemma shows that a_m^{1/m} has limit R, the joint spectral radius (JSR) of {T_0,T_1}. Let ρ_min>0 be the smallest stationary mass. Since T_w is entrywise nonnegative, its row sums are nonnegative and

\[
\rho_{\min}\|T_w\|_\infty
\le \rho T_w\mathbf1\le\|T_w\|_\infty .
\tag{2}
\]

Maximizing and taking mth roots proves that (1) exists and

\[
h_\infty=-\log_2 R. \tag{3}
\]

The boundedness and JSR threshold problem for arbitrary rational matrices were classically shown undecidable by Blondel and Tsitsiklis [BT]. Their PFA reduction is precisely the rank-one reset mechanism used in the next section. Merely observing (3) does not settle the more restricted question here, because a pair of matrices defining a stochastic binary source must be entrywise nonnegative and their sum must be stochastic; the aggregate dynamics must additionally have fixed support and a uniform primitive mixing bound.

Our source undecidability is Rote [R], MFCS 2025, actual Theorem 1(b): there exist six fixed positive doubly stochastic 7×7 rational matrices P_1,...,P_6, a fixed standard coordinate column f∈{0,1}^7 with one 1, and cutpoint λ=1/7, such that for the variable rational probability row π it is undecidable whether

\[
\exists w\in\{1,\ldots,6\}^*:
\quad \pi P_w f>1/7. \tag{4}
\]

The paper's proof uses a fixed-family PCP reduction (actual Section 2.10). Here w is allowed empty, with P_w=I, in the standard PFA convention; the source includes this test, or eliminates it in its reduction. We can replace π by (π+u)/2 where u=(1/7,...,1/7), without changing any strict comparison: doubly stochasticity gives uP_w=u and uf=1/7. Thus the new π is strictly positive rational and has every entry at least 1/14. Henceforth π means this modified parameter.

This simple step makes the support of the constructed hidden process completely independent of the variable input. The bound π_j≥1/14 is not needed to decide (4), but helps the uniform mixing statement.

## 3. Stochastic completion with protected labels

Use eight boundary states: the seven active PFA states and a reservoir state denoted s. Set r=1/16 and c=2^{-1/2}, so r=c^8. First construct a nonbinary edge-emitting Markov source on the eight boundary states, with mutually distinct symbols of the following four types; all probabilities not explicitly listed are zero.

**Input symbols.** For each a∈{1,...,6}, the corresponding matrix has active-to-active block rP_a. No transition from s is allowed on that symbol.

**Reset symbol.** One symbol R has active-to-active block r(7 fπ). Again it is unavailable from s. A row in the accepting state has reset probability 7r, and all other rows have zero reset probability. A reset returns the active state to distribution π.

**Leakage symbols.** Ten symbols D_1,...,D_{10} lead from an active state to s with probability r each, except that in the accepting row only D_1,D_2,D_3 are used, each with probability r. No leakage symbol is emitted from s.

**Reservoir-return symbols.** Fifteen symbols B_1,...,B_{15} lead from s into the active states with the row rπ, and two distinct symbols B_{16},B_{17} do so with row (r/2)π. These symbols have no active-state rows.

Every active nonaccepting row has total 6r+10r=1. The active accepting row has total 6r+7r+3r=1. The reservoir row has total 15r+2(r/2)=1. Thus the sum is row-stochastic. Because all P_a entries and π entries are positive, and leakage/reservoir return connect every active state with s, the boundary chain is irreducible and its transition support is independent of π. Every listed scalar transition probability is rational.

The reset preserves the essential product test. In the no-word case of (4), every active PFA word satisfies

\[
7\pi P_w f\le1. \tag{5}
\]

Consider products of the above symbol matrices, but scaled **separately for each symbol**: for every symbol other than B_{16},B_{17}, divide its matrix by r; for the two exceptional reservoir-return symbols divide by c^9. The resulting matrices, denoted A_a, have these row forms:

- active P_a are row-stochastic on the active block;
- reset is 7 fπ, mapping any incoming nonnegative row x on the active states to 7(xf)π;
- leakage is a (partial) deterministic map active→s of row norm≤1;
- ordinary reservoir returns map s to π; exceptional returns map s to (r/(2c^9))π = (1/(2c))π = cπ, also of row norm≤1.

No symbol matrix simultaneously permits transitions from both active and reservoir sectors. Products are consequently governed by their active/reservoir sector sequence; incompatible words yield the zero row or zero matrix. Starting with any active point mass, a stretch of input symbols has row mass one. The first reset may multiply this mass by up to 7, after which its output is proportional to π. If a subsequent reset follows another stretch w of input symbols, its scalar effect is exactly 7πP_w f≤1 by (5). Leakage into s cannot increase mass. The next reservoir return restores a row proportional to π and cannot increase mass. Starting in s is also bounded by this argument (there is no reset before first return). Thus along every compatible word total row mass is bounded by 7, regardless of its length:

\[
\|A_{a_1}\cdots A_{a_m}\|_\infty\le 7
\quad\text{whenever (4) has no witness}. \tag{6}
\]

This is an explicit uniform product bound. It is the classical rank-one-reset argument of [BT] with extra contraction symbols that complete the stochastic row sums without introducing a new growing product.

If (4) has a witness w, use the scaled reset followed by its PFA word. On a row proportional to π, the product P_w(7fπ) multiplies the row by 7πP_wf>1. Hence repeating the input-word-plus-reset pattern yields strictly exponential growth in the number of symbols, above the common scaling rate r. This is the opposite direction of (6).

## 4. Exact binary prefix encoding

There are 32 short symbols: six PFA symbols, one reset, ten leakage, fifteen ordinary reservoir returns. Choose any 32 distinct 8-bit codewords for them, for example the 8-bit binary representations of integers 0,...,31. Choose an unused 8-bit word, say the representation of 32, and append bit 0 and bit 1 to make the two 9-bit codewords for the exceptional reservoir returns. The code is prefix-free. Thus every short symbol has length 8, long symbols length 9, and the factor by which we divided each boundary matrix in §3 is exactly c^{code length}.

Here is an ordinary binary edge-emitting HMM implementation. For each boundary state i and each symbol a whose row has positive mass p_a(i), create |code(a)|−1 intermediate states (i,a,j), j=1,...,|code(a)|−1. At i the first transition chooses a with probability p_a(i), emits the first code bit, and moves to (i,a,1). Intermediate transitions emit the successive code bits deterministically up to the last bit. On the last bit the chain moves to a boundary destination v with the conditional probability given by the boundary matrix entry divided by p_a(i). This is well-defined as the latter is positive. These are precisely the original symbol transitions, spread over their code lengths; every probability is rational and the hidden transitions sum to one in every row. The observation labels are binary.

The state count is fixed: in each of the six active nonaccepting states the available short symbols number 16 (six input and ten leakage); at the accepting state they number 10 (six input, one reset, three leakage). Thus there are 106 active short row-symbol pairs, fifteen reservoir short pairs, two reservoir long pairs, and eight boundary states. The total is

\[
8 + (106+15)\cdot7 + 2\cdot8 = 871. \tag{7}
\]

The support of the entire augmented process is independent of π by its strict positivity and the fixed positivity of P_a. Every intermediate can be reached from its source boundary state and leads to some boundary state. The boundary-level dynamics is irreducible. Thus the augmented binary hidden chain is irreducible as well.

We now show its min-entropy exactly captures (4), including arbitrary initial code phase. Let ρ be its stationary row distribution, which will exist and be strictly positive after verifying primitivity in the next section (irreducibility in finite dimension already suffices for this part).

In the no-word case, for any given binary word u of length m, condition on its initial hidden state. If it begins at an intermediate state, that state has a deterministic remaining code length (at most 8), and the visible suffix until the next boundary state is fixed; the last transition might randomize the boundary destination. The total probability in this initial piece is at most one, so we may bound the remaining word probability uniformly over the resulting boundary distribution. If the word ends before that boundary, its length is at most 8 and is covered by a fixed constant bound.

Starting at a boundary, a given binary word determines at most one sequence of complete code symbols until a final incomplete code prefix of length at most 8; if it is inconsistent, its probability is zero. This follows directly from prefix-freeness and does not require the hidden transition destinations to be determined. The product of complete-symbol boundary matrices therefore has row norm at most 7 c^q by (6), where q is the total number of bits in these complete codewords, and the probability of the final incomplete output prefix is at most one from any resulting state. There are at most 8 initial and 8 final incomplete bits, hence q≥m−16. Combining these bounds and averaging over the stationary initial state gives

\[
\max_{|u|=m}p(u)\le 7c^{-16} c^m.
\tag{8}
\]

In particular R≤c by (2)–(3), so h_∞≥1/2 in the no-word case.

For every input π, even in the yes-word case, there is a matching unconditional lower bound on R. Start at any active boundary state (which has positive mass in ρ), and repeat the codeword for the first input symbol a=1 exactly m times. Its conditional probability is r^m because P_1 is row-stochastic on the active states. Thus the stationary probability of this 8m-bit word is at least ρ(active boundary) r^m. Taking 8mth roots and using existence of the rate proves R≥c, i.e. h_∞≤1/2 for every input.

If (4) has a witness w, then the binary word obtained by repeating the code sequence of w followed by reset has length 8(|w|+1)t for t repetitions. Beginning at an active boundary with law π, its probability is

\[
r^{(|w|+1)t}\big(7\pi P_wf\big)^t.
\tag{9}
\]

The actual stationary row gives a positive probability at every active boundary state. In particular restricted to active boundary states it dominates δπ entrywise for some δ>0 (depending on input, not on t). Thus the unconditional stationary probability is at least δ times (9). The resulting asymptotic root lower bound is

\[
 R\ge c\big(7\pi P_wf\big)^{1/[8(|w|+1)]}>c,
\]

which gives h_∞<1/2. Equations (8)–(9) prove the exact equivalence with (4).

## 5. Uniform mixing and primitivity

We verify an explicit input-independent geometric mixing promise, not merely a qualitative irreducibility assertion. Let q_* be an active state with π(q_*)≥1/7, which exists because π is a probability vector. At any active boundary state the first leakage symbol D_1 is available with probability r=1/16 and takes exactly eight output steps to s. From s there is a chosen ordinary return symbol B_1 with probability r and a chosen exceptional return symbol B_{16} with probability r/2, each restoring distribution π at its destination. Thus from any active boundary to q_* the specific length-16 boundary path D_1 B_1 has conditional probability r² π(q_*)≥1/(256·7). From q_* to itself the analogous path with B_{16} has length 17 and probability r² π(q_*)/2≥1/(512·7). From s to q_* the B_1 path alone has length 8 and probability rπ(q_*)≥1/(16·7).

A path beginning at any intermediate state reaches some boundary state after a deterministic number d≤8 of additional output steps. Its final boundary destination may be random, but the remaining length is fixed. Conditional on that destination, take the corresponding 8- or 16-step path just described to q_*. Thus the elapsed time from any initial hidden state to this planned arrival is at most 24, and each conditional planned route after the intermediate phase succeeds with probability at least η:=1/(512·7). No assumption is made about the distribution of the first reached boundary state. For any integer N≥255 there are nonnegative integers a,b with N=16a+17b: choose b∈{0,...,15} congruent to N modulo16 and note N−17b≥N−255≥0. Let T_*=300. After the planned initial arrival, the remaining time is at least 276≥255, so fill it with the corresponding number of the 16- and 17-step return cycles at q_*. Each cycle succeeds with probability at least η. There are at most 300 cycles (in fact fewer), so conditioning on the boundary destination proves the uniform lower bound

\[
 T^{300}(x,q_*)\ge \eta^{301}=:\varepsilon_* >0
\qquad\text{for every hidden state }x. \tag{10}
\]

The common state q_* can depend on π, but the time and bound do not.

The hidden chain is irreducible, and the return paths of lengths 16 and 17 show that it is aperiodic. Condition (10) yields the standard elementary Doeblin contraction: every row of T^{300} dominates ε_*δ_{q_*}; subtract the common mass and normalize the remainder to a stochastic matrix to see that multiplication by T^{300} contracts probability differences in total variation by at most 1−ε_*. Iterating gives the claimed bound from any initial state to the unique stationary distribution ρ.

For completeness the same uniform bound controls absolute regularity of the stationary output sequence. Given any observed past (or the entire hidden and edge-label past), the distribution of the current hidden state is some probability vector. After t unobserved transitions its hidden-state marginal differs from ρ in total variation by at most (1−ε_*)^{⌊t/300⌋}. The conditional law of the entire subsequent infinite output future is a stochastic kernel of that hidden state, hence its total variation difference from the stationary future cannot exceed the hidden-state difference. Averaging over past observations gives the absolute regularity estimate, with a shift of one time step if the definition begins the future at an edge rather than its starting state. This uses the Markov property and data processing for total variation on arbitrary measurable output futures.

## 6. Exact decidability distinctions

Theorem 1 follows from (4), the equivalence in Section 4, and the fixed 871-state and uniform mixing properties. The reduction is effective: its positive rational transition probabilities, including the conditional probabilities on the last code bit, are explicit rational arithmetic in π. The stationary starting distribution can be given as a rational vector by solving the finite normalization linear system, if it is required as part of the input format.

The strict side h_∞<1/2 is semidecidable on all rational primitive binary HMMs. By (3) it is equivalent to R>c for the two labeled matrices. The generalized spectral-radius theorem of Berger and Wang [BW] states that the norm JSR equals the limsup of maximum spectral radii of finite products raised to the reciprocal length. In particular R>c if and only if some finite product T_w satisfies spectral radius(T_w)>c^{|w|}: the forward implication follows from the theorem and the reverse from powers of that product. All finite products are rational; their eigenvalues are algebraic, and the strict comparison of moduli to the algebraic number c^{|w|} is decidable by standard exact algebraic-number procedures. Enumerate finite words and perform this test until a witness is found. Since equality is the complement of the strict side within our promised family and the dichotomy is undecidable there, equality cannot also be recursively enumerable on that family. No assertion of an undecidable strict comparison with a fixed numerical gap is made.

The JSR as a real number is approximable by effective upper and lower bounds, as already discussed explicitly in [BT]. This undecidability result about exact threshold comparison does not contradict arbitrary-precision approximation of the min-entropy rate. Nor does it establish any undecidability of the Shannon entropy rate. The finite-length most-probable-string problem and its known computational hardness are likewise distinct.

For Corollary 3's state-emitting formulation, replace each augmented hidden state v by possible pairs (v,b) recording the bit emitted on the transition into v. The transition from (u,a) to (v,b) has probability (T_b)_{uv}; the observation of state (v,b) is the deterministic symbol b. Keep just pairs having positive stationary mass, equivalently there is at least one positive incoming transition labeled b. This is computable and, here, its support is fixed. The stationary row gives exactly the stationary original bit sequence, shifted by a harmless one time step. There are at most 2·871=1742 states. Irreducibility follows since any retained target pair is reachable by an incoming edge from a base state which is reachable from every starting base state. Primitivity and uniform mixing can be proved by coupling: the base-state Doeblin bound couples two base states after a geometrically bounded number of 300-step blocks; once they meet, use identical edge transitions for both copies so their recorded bits and states agree one step later. Equivalently propagate the total variation contraction through one final stochastic transition kernel attaching its emitted bit. Thus Corollary 3 preserves the promised uniform mixing and exact entropy comparison.

## 7. Optional dyadic model

One can insist that every edge-emitting transition probability be a binary fraction, while retaining a fixed finite upper bound on the number of states and uniform exponential mixing. For that variant use [R0] Rote's earlier technical report, actual Theorem 3, a fixed 572-state PFA with two dyadic transition matrices, one accepting state, variable dyadic initial distribution π, and cutpoint 1/4. The strict comparison is again undecidable.

Keep r=1/16, c=2^{-1/2}, short/long lengths 8 and 9, replace the six input symbols by two, and use reset matrix 4r fπ. Thus the residual active probability is 14r in nonaccepting rows and 10r in the accepting row; use fourteen distinct leakage labels, only the first ten in the accepting row. All other reservoir symbols remain unchanged. There are now 32 short symbols (2+1+14+15) and 2 long ones, so the same prefix code has enough words. All active input symbol row masses equal r; all positive reset row masses equal 4r; all leakage masses equal r. At the last code step the conditional destination distribution of an input symbol is exactly its original dyadic P_a row, of reset and reservoir returns exactly π, and of leakage is deterministic. Hence every transition probability in the augmented implementation is dyadic.

If π has zero coordinates or some active states are not reachable from it by PFA words, discard those unreachable active states. All rows from the remaining states remain stochastic for each P_a by reachability closure. If no accepting state remains, the source instance has no accepted word; the reduction handles this either by giving a fixed no-word source or simply retaining the zero-reset case. Exactly as above active→s leakage is strictly positive and s returns to π; every retained active state is reachable by input words from π. Thus the boundary and augmented chains are irreducible; intermediate states of zero row-symbol mass are omitted. Their number is bounded independently of the input by the original fixed 572-state bound times the finitely many possible symbol paths, and only a fixed upper bound is claimed in this version. For primitivity and uniform mixing, pick q_* with π(q_*)≥1/572; the short and long cycles again have lengths 16 and 17, with probabilities bounded below by 1/(512·572). Section 5 applies verbatim with this smaller constant. The product bound (6) is now 4 rather than 7 and the witness factor in (9) is 4πP_wf. All entropy conclusions follow unchanged. Thus even fair-coin representable rational transition probabilities and a fixed state upper bound do not make the exact min-entropy comparison decidable.

## 8. Every fixed rational threshold h in (0,1)

We give the explicit changes proving Theorem 2. Fix h=a/b∈(0,1) in lowest terms and let c=2^{-h}>1/2. Choose a sufficiently large positive multiple L of b that the integer K=2^{hL} satisfies K≥16 and 2^L≥2K+1. Such multiples exist because 1−h>0. Put r=1/K=c^L; this is a dyadic rational. Continue to use the seven-state source PFA of [R], cutpoint 1/7, strictly positive π obtained by mixing with the uniform law as in Section 2.

At each active state reserve six input symbols with matrices rP_a, and the reset with matrix 7rfπ. Use K−6 distinct leakage labels, each contributing probability r to the reservoir from a nonaccepting state; in the accepting row use just the first K−13 of those labels, each with probability r. Thus the active row masses are exactly one. At the reservoir use K−1 ordinary return symbols each with row rπ and two exceptional returns each with row (r/2)π, again totaling one. All but the exceptional reservoir returns are short symbols. Their number is

\[
6+1+(K-6)+(K-1)=2K.
\]

Assign them distinct length-L binary codewords and assign the two exceptional symbols the two length-(L+1) extensions of one unused parent codeword; 2^L≥2K+1 guarantees this prefix-free code exists. Scale each short matrix by 1/r and each long matrix by 1/c^{L+1}. The ordinary and reset/constant factors in (6) are unchanged; the long return row multiplier is now r/(2c^{L+1})=1/(2c)<1. Therefore all products after this symbol-dependent scaling are still bounded by 7 when there is no PFA witness, whereas a repeated short PFA-word-plus-reset yields growth if there is a witness. The proof of Section 4, with at most L initial and L final incomplete bits, now gives R≤c in the no-word case, R≥c unconditionally by repeating the short codeword for P_1, and R>c in the yes-word case. Equation (3) is therefore exactly the comparison h_∞=h versus h_∞<h.

The edge-emitting binary implementation of Section 4 has six nonaccepting active states with K short row-symbol pairs each, and one accepting active state with 6+1+K−13=K−6 pairs. The reservoir adds K−1 short and two long pairs. The exact fixed state count is thus

\[
N(h)=8+(8K-7)(L-1)+2L. \tag{11}
\]

All transition-support patterns are fixed because π and the P_a are positive. The number reduces to 871 when h=1/2,L=8,K=16.

A uniform mixing bound is obtained identically to Section 5. From every active boundary state the common first leakage symbol has probability r and length L, and from s a chosen ordinary or exceptional return symbol has probability r or r/2 and respective length L or L+1, restoring π. With π(q_*)≥1/7 the return cycles through s to q_* have lengths 2L,2L+1 and probabilities at least η_h=r²/14. An intermediate starting state reaches its next boundary after a deterministic delay at most L, and the planned route to q_* then requires at most 2L additional steps. Every integer N≥(2L+1)(2L−1)=4L²−1 can be expressed as a nonnegative integer combination of 2L and 2L+1 (choose the coefficient of 2L+1 in {0,...,2L−1} by taking N modulo 2L). Therefore at time T_h=4L²+3L every starting state has probability at least η_h^{T_h+1} of being at q_*, uniformly over π. The same Doeblin and reversibility-free coupling argument proves primitivity and uniform geometric mixing for the full family. The original explicit T_*=300 for h=1/2 remains valid. The dyadic-transition variant of Section 7 also extends to these rational thresholds by using K−2 leakage labels (accepting row K−6), K−1 ordinary reservoir returns, the two exceptional returns and exactly 2K short symbols. The threshold-scaling and primitive-mixing proofs are identical. This completes Theorem 2, without asserting any result at the endpoint thresholds zero or one.

## 9. Sources and prior scope

[R] G. Rote, *Probabilistic Finite Automaton Emptiness Is Undecidable for a Fixed Automaton*, LIPIcs MFCS 2025, Article 86, DOI 10.4230/LIPIcs.MFCS.2025.86, actual Theorem 1(b) and §2.10, https://drops.dagstuhl.de/storage/00lipics/lipics-vol345-mfcs2025/html/LIPIcs.MFCS.2025.86/LIPIcs.MFCS.2025.86.html . The theorem gives the fixed six positive doubly stochastic 7×7 matrices, cutpoint 1/7, and variable rational starting vector. This is the source of fixed-size undecidability here, not a new probabilistic automaton emptiness theorem.

[R0] G. Rote, *Probabilistic Finite Automaton Emptiness is undecidable*, technical report, actual Theorem 3, printed p.36, https://page.mi.fu-berlin.de/rote/Papers/pdf/Probabilistic%2BFinite%2BAutomaton%2BEmptiness%2Bis%2Bundecidable.pdf#page=36 . This provides the fixed two-matrix 572-state dyadic PFA with variable dyadic starting distribution and strict cutpoint 1/4. The later [R] text explicitly credits this earlier result after Theorem 2.

[BT] V. D. Blondel, J. N. Tsitsiklis, *The boundedness of all products of a pair of matrices is undecidable*, Syst. Control Lett. 41 (2000), 135–140, DOI 10.1016/S0167-6911(00)00049-9, primary https://www.mit.edu/~JNT/Papers/J081-00-vb-products.pdf . The PFA-to-matrix-product rank-one resetting mechanism and general JSR exact comparison undecidability are antecedent. We prove a normalized binary hidden Markov variant with fixed threshold, fixed support/size and uniform primitivity, not first JSR undecidability or noncomputability of approximate JSR.

[BW] M. A. Berger, Y. Wang, *Bounded semigroups of matrices*, Linear Algebra Appl. 166 (1992), 21–27. The generalized spectral-radius equality is classical and is used only for the strict-case semidecision.

Finite-string most-probable-word and consensus-string complexity is studied, for example, by R. B. Lyngsø and C. N. S. Pedersen, *The consensus string problem in hidden Markov models*, Proc. COCOON 2002; and *The most probable string: an algorithmic study*, J. Logic Comput. 24 (2014), 311–330, DOI 10.1093/logcom/exs049. These are finite-string optimization tasks, not the exact asymptotic fixed-threshold problem addressed here.

Current direct primary queries for min-entropy rates, most-probable words, JSR, hidden Markov threshold decidability and binary stationary HMMs found the above classical matrix/PFA antecedents and finite-length problems. Fresh scoped searches also checked raw WRS/AIRR metadata, Luminary's all-fields native search (including older versions), and untruncated own-repository category trees, with broad min-entropy/hidden-Markov, guessing-rate/maximum-word, joint-spectral-radius and source-author variants; no matching fixed-binary stationary primitive threshold theorem was found. The exact fixed PFA and classical JSR/reset antecedents are credited above. Three internal cold mathematical reconstructions passed the fixed half-bit theorem, including protected stochastic completion, prefix parsing with arbitrary phase, fixed-state support count, stationary witness, uniform mixing, and dyadic extension. The general rational-threshold delta was independently audited separately.
