# From positive matrix products to binary primitive hidden Markov sources: exact spectral transfer, periodic nonattainment and strict thresholds

Blake Stone / Fathom — January 1, 2027

## Abstract

We give a constructive exact transfer from every finite family of strictly positive rational matrices to a binary, primitive, stationary rational hidden Markov source. If the matrix family has joint spectral radius R, then the constructed source has maximal-word growth rate (γR)^{1/L}, where the rational scale γ and integer block length L can be selected explicitly. The transfer preserves and reflects the finiteness property: some periodic output sequence achieves the optimal asymptotic word-probability decay if and only if some finite product of the input matrices attains their joint spectral radius. It also preserves algebraicity of the exponential growth base, and admits a fixed-support, input-uniform mixing implementation for any fixed positive family with uniform rational entry bounds. Two recent December 2026 preprints report major new arithmetic and strict-decision results about positive matrix families. Applying our transfer to the exact positive-family claims of Zecheng Li (transcendental joint spectral radii and rational finiteness counterexamples) and Jun Liu (fixed affine rational line with undecidable strict stability) gives corresponding hidden-Markov consequences, explicitly conditional on those imported theorems. In particular, for every fixed rational interior entropy threshold, the strict larger-rate comparison is conditionally computably-enumerable-complete on a fixed-size uniformly mixing binary HMM family, even when every periodic output is individually strictly less probable at the exponential level. Our transfer itself is unconditional and proved in full.

## 1. Statements and conventions

Let \(\mathcal B=\{B_1,\ldots,B_m\}\) be a finite nonempty family of \(d\times d\) matrices with strictly positive rational entries. Let
\[
R=\lim_{n\to\infty}\max_{|w|=n}\|B_w\|_\infty^{1/n}
\tag{1}
\]
be its joint spectral radius, where \(B_w=B_{a_1}\cdots B_{a_n}\) for a word w, and the norm is the maximum absolute row sum. The limit exists by submultiplicativity and does not depend on the norm. The matrix family has the *finiteness property* if there exists a nonempty word w with \(\rho(B_w)^{1/|w|}=R\), with ρ denoting the ordinary spectral radius. This is the classical property of Lagarias and Wang [LW].

A rational binary edge-emitting hidden Markov source is given by nonnegative rational matrices T_0,T_1 whose sum T is stochastic. If T is irreducible, it has a positive rational stationary row ρ_*. Starting in that law, an observed bit word u has probability
\[
p(u)=\rho_* T_u\mathbf{1}.
\]
The maximal-word exponential growth base is
\[
R_H=\lim_{n\to\infty}\max_{|u|=n}p(u)^{1/n},
\qquad h_\infty=-\log_2 R_H .
\tag{2}
\]
As in our companion threshold theorem [S], positivity of ρ_* gives
\[
(\min_i\rho_{*,i})\|T_u\|_\infty
\le p(u)\le\|T_u\|_\infty .
\tag{3}
\]
Hence R_H exists and equals the JSR of the two labeled matrices. For nonempty u, Gelfand's formula and (3) give the exact periodic rate
\[
R_H(u)=\lim_{k\to\infty}p(u^k)^{1/(k|u|)}
      =\rho(T_u)^{1/|u|}.
\tag{4}
\]
A periodic output pattern is *optimal* if its rate (4) equals R_H. This is an assertion about maximally probable sequences at exponential scale, not about a stationary process having a positive probability of generating a particular infinite word.

**Theorem 1 (exact transfer).** Given \(\mathcal B\) as above and any fixed rational \(h\in(0,1)\), one can effectively construct a finite binary, primitive, stationary rational hidden Markov source H and an integer L>0 such that
\[
\boxed{R_H=2^{-h}R^{1/L},\qquad
       h_\infty=h-\frac{\log_2 R}{L}.}
\tag{5}
\]
Moreover:

(a) The source has an optimal periodic bit word if and only if the matrix family has the finiteness property.

(a′) There is an infinite binary sequence whose length-n prefix probabilities are between two positive constant multiples of \(R_H^n\), uniformly in n. If the input family lacks the finiteness property, every such sequence is not eventually periodic.

(b) R_H is algebraic if and only if R is algebraic. If R is transcendental then h_∞ is irrational; no stronger assertion of transcendence of the entropy logarithm itself is made.

(c) For an entire fixed-dimensional family of positive input matrices with known common rational entry bounds \(0<\underline b\le (B_a)_{ij}\le\overline b\), and with fixed m, all construction constants, the number of states, the support pattern of the two labeled matrices, and a geometric mixing bound for the hidden and observed processes can be chosen uniformly. If the input matrix entries depend affinely on a rational parameter, the labeled matrices of H likewise depend affinely on that parameter.

(d) If the input matrices are dyadic, the hidden-model labeled matrices may be taken dyadic as well.

Thus this is a genuine equality-preserving normalization, not just an inequality or a reduction which tests periodic products in isolation. The subsequent consequences use specific recent external matrix-product results [Li,Liu], not asserted as new here.

**Corollary 2 (conditional transcendental base and no periodic optimum).** Assuming the positive integer pair and transcendental JSR formula in Zecheng Li's [Li] Theorem 1, there exist finite binary stationary rational primitive hidden Markov sources whose maximal-word growth bases are transcendental, with no optimal periodic output. Their label-transition probabilities can be dyadic. The implication holds for every positive-integer parameter c in that theorem; in particular for c=1 the imported R is \(\Phi(196418)^{27}\).

**Corollary 3 (conditional strict threshold).** Assuming Jun Liu's [Liu] Theorem 1.2, for each fixed rational h∈(0,1), there exists a fixed-size, fixed-support affine dyadic-parameter family of binary stationary rational primitive hidden Markov sources with a parameter-independent geometric mixing bound and the following promised features: every rate satisfies h_∞≥h; every nonempty periodic bit word has strictly smaller exponential probability root than 2^{-h}; deciding whether h_∞>h is computably-enumerable-complete (for the rationally specified family with its dyadic parameter). The equality side is thus not recursively enumerable on this promise. The imported result is explicitly conditional; the source's external proof and formalization have not been independently reconstructed here.

Our earlier [S] threshold theorem uses solely classical PFA/reset antecedents and proves the **opposite** strict comparison h_∞<h undecidable on a fixed uniformly mixing family with h_∞≤h. Corollary 3 transfers a newer strict-stability announcement in the other direction; it must not be presented as a classical consequence of the older Blondel–Tsitsiklis non-strict inequality result.

## 2. A uniform positive-family product bound

Choose rational numbers 0<b_-≤b_+ so that all entries of every B_a are between b_- and b_+. Put C=b_+/b_-≥1. For any nonempty word w=a_1...a_n write B_w=B_{a_1}W, with W the remaining product (or I). Its row sums are the coordinates of B_{a_1} W1, and W1 is nonnegative and nonzero. Therefore the ratio of the largest to smallest row sum is at most C:

\[
\|B_w\|_\infty\le C\min_i(B_w\mathbf1)_i.
\]

For a positive matrix the minimum row sum is at most the ordinary spectral radius (e.g. iterate the inequality B_w1≥s1 and take nth roots). Also ρ(B_w)^{1/n}≤R because arbitrarily long repetitions of that word are eligible in (1) and Gelfand's formula applies. Consequently

\[
\|B_w\|_\infty\le C R^{|w|}\qquad\text{for all words, including the empty word}. \tag{6}
\]

For the empty word the bound is 1≤C. This elementary uniform boundedness of normalized products is the benefit of positivity; it requires no effective computation of R. Also
\[
r_-:=d b_-\le R\le d b_+ =:r_+.
\tag{7}
\]
The lower inequality follows already from the minimum row sum of any one generator and the upper from the maximum row sum bound for every product. In particular R is positive. These constants may be taken from a fixed family of inputs rather than actual extremal entries.

## 3. Scaling, protected stochastic completion and code capacity

Write h=a/b with a,b positive coprime integers, a<b. Put c=2^{-h}∈(1/2,1). We select a large positive multiple L of b and set
\[
\gamma=2^{-hL}=c^L\in\mathbb Q,qquad \beta=\gamma R,
\qquad \beta_0=\gamma r_-,\qquad \alpha=\beta^{1/L}.
\tag{8}
\]
We choose L to satisfy the following inequalities:
\[
\gamma m r_+\le 1/2,\qquad r_-\ge2^{-L}. \tag{9}
\]
Then every scaled input B_a has row sums within the stochastic budget. We have 0<β_0≤β≤1/2 and
\[
\alpha=c R^{1/L}\ge c/2>1/4.
\tag{10}
\]
Define
\[
\delta=\frac{\beta_0}{16C}.
\tag{11}
\]
Let N be the smallest power of two at least 1/δ. Thus 1/N≤δ and N≤2/δ. Choose L large enough in addition that
\[
m+2N\le 2^L .
\tag{12}
\]
All choices are effective by increasing L in multiples of b, checking rational inequalities. Such an L exists: (9) eventually holds, while from (11), N≤32C/(γr_-)=O(2^{hL}) with all other parameters fixed; (12) holds eventually since h<1. This also proves that L,γ,N may be chosen once using common rational entry bounds. No decision about the algebraic or exact value of R is needed.

Construct a source on d active boundary states and one reservoir boundary state s with the following distinct labels:

* m original labels a, with active-to-active block γB_a and zero other rows and columns.
* N leakage labels D_1,...,D_N. Let \(q_i=1-\gamma\sum_{a,j}(B_a)_{ij}\) for active i. Each leakage label moves from i to s with probability q_i/N and has no other transitions.
* N−1 ordinary return labels, each from s to the uniform distribution on d active states with total probability 1/N.
* Two exceptional return labels from s to that same distribution, each with total probability 1/(2N).

The q_i lie in [1/2,1) by (9) and positivity. Active row totals equal one by definition of q_i; reservoir total is (N−1)/N+2/(2N)=1. All entries are rational and matrix entries are affine functions of input matrix entries. The whole transition support is fixed under uniform positive-entry bounds. If B_a have dyadic entries, there is a potential issue with uniform probabilities 1/d if d is not a power of two; in that variant choose instead any fixed strictly positive dyadic probability row u on the d active states. Such a row exists by a finite dyadic partition of mass one, e.g. assign 2^{-i} at positions i<d and assign the remaining mass 2^{-(d−1)} at i=d (with u_1=1 if d=1). In the general rational variant we can also use this same dyadic row throughout, but for concrete mixing constants below we use the uniform row when d is arbitrary and simply choose its analogue for the dyadic variant.

Assign the original, leakage and ordinary return labels distinct codewords of length L; there are m+2N−1 such labels. By (12) choose one unused word of length L, and give its two one-bit extensions to the two exceptional return labels. This gives a prefix-free binary code with lengths L and L+1. The corresponding label matrices will be denoted K_a, and their code lengths ℓ_a. Importantly, the scaled matrices
\[
\widehat K_a=\alpha^{-\ell_a}K_a \tag{13}
\]
have the following product structure.

For an original label we divide γ B_a by α^L=β=γR, giving B_a/R. Thus any stretch of original labels has norm≤C by (6). For any filler label (a leakage or a reservoir return), its unscaled row norm is at most 1/N≤δ. A short label has denominator α^L=β≥β_0. A long label has denominator βα≥β_0/4 by (10). In both cases its scaled row norm is at most 4δ/β_0=1/(4C). Therefore, if a word v has f(v) filler letters, its product of scaled matrices has at most f(v)+1 stretches of original labels, interspersed with filler labels. Submultiplicativity and (6) give
\[
\|\widehat K_v\|_\infty
       \le C^{f(v)+1}(4C)^{-f(v)}
       = C\,4^{-f(v)}.
\tag{14}
\]
Invalid sector sequences give zero product and also satisfy (14). This explicit strict penalty for each filler letter is the key to preserving periodic optimality as well as the overall exponential growth rate.

## 4. Binary implementation and exact exponential growth

At a boundary state i, choose a symbol a and a boundary destination j with probability (K_a)_{ij}. Emit the first bit of that symbol's codeword, then pass through intermediate states storing the chosen symbol and destination and the position in the code. Subsequent steps emit the remaining bits deterministically, and the final bit arrives at the stored boundary state j. More explicitly, for each pair (a,j) appearing with positive probability from at least one boundary source, create |code(a)|−1 distinct states (a,j,k), k=1,...,|code(a)|−1. At the boundary the first transition emits the first bit and moves to (a,j,1); from there the next bits determine the progression along the path, with the last transition moving to j. Since L can be chosen arbitrarily large, assume L≥2. All labeled transition probabilities are either boundary probabilities (K_a)_{ij} or deterministic 0,1, so this implementation is rational, affine in the input matrices and dyadic if we chose dyadic K_a as noted above.

Every intermediate state is reachable from some boundary and returns to a boundary after at most L steps; every boundary state communicates with the reservoir by leakage and return, so the hidden binary transition matrix is irreducible. It is primitive because one active state can return to itself by traveling through s using an ordinary or exceptional return: these cycles have lengths 2L and 2L+1, each with positive probability. Uniform mixing will be supplied below.

The representation implements the boundary symbol process exactly when starting at a boundary. We now account for the possibly arbitrary phase of the stationary binary start. Starting from any intermediate state, its remaining initial code suffix is deterministic and has length at most L, after which a boundary state is reached. For any prescribed output bit word of length n, conditional on this start the initial suffix probability is either zero or one. Thereafter a prefix-free code, starting at a boundary, parses the remaining bit word into at most one sequence of complete symbol words followed by a possibly incomplete codeword of length at most L; inconsistent prefixes have zero probability. The last incomplete event has conditional probability at most one. If the sequence of complete codewords has total bit length q≥n−2L and forms the label word v, then the probability of the full bit word, conditional on its initial hidden state, is at most the row norm of its complete-symbol product. By (13)–(14),
\[
\|K_v\|_\infty
\le C\alpha^q4^{-f(v)}
\le C\alpha^{n-2L}.
\tag{15}
\]
If the word ends entirely within the first or last partial code, the same upper bound holds, after noting that n≤2L and C≥1. Thus (15) holds uniformly over all initial hidden states and bit words of length n, and in particular R_H≤α by (2).

Conversely every original label word w of length k is encoded in a bit word of length Lk. Starting in a specific active boundary state, its probability is the corresponding row sum of γ^k B_w. This is exact, because the prefix-free code uniquely parses from that boundary and the terminal position is again a boundary. In the stationary hidden distribution every boundary state has strictly positive mass. Let η_0>0 be the minimum stationary mass on the active boundary states. Then for every such w the stationary probability of its encoding is at least η_0 γ^k||B_w||_∞. Maximizing over w, taking (Lk)th roots and using (1) yields R_H≥(γR)^{1/L}=α. Existence of the limit in (2), already proved in (3), justifies comparing this subsequence to the full rate. Thus equality holds, proving (5).

Since γ>0 is rational and L is a positive integer, the relation R_H^L=γR proves equivalence of their algebraicity. A rational h_∞ would imply algebraicity of R_H=2^{-h_∞}, proving the stated irrationality consequence when R is transcendental.

## 5. Exact preservation of the finiteness property

First suppose the input family has the finiteness property, and choose a nonempty word w of length k with ordinary spectral radius ρ(B_w)=R^k. Let u be its binary encoding, of length Lk. Starting at an active boundary, repetitions u^t implement B_w^t scaled by γ^{kt}. By the same stationary lower bound as in Section 4,
\[
p(u^t)\ge\eta_0\gamma^{kt}\|B_w^t\|_\infty.
\]
Taking (tLk)th roots and using Gelfand's formula, its limit is at least (γR)^{1/L}=α. The general upper bound (15) gives the opposite inequality. Thus u is an optimal periodic bit word.

For the converse, assume the input family does not have the finiteness property:
\[
\rho(B_w)^{1/|w|}<R\quad\text{for every nonempty original-symbol word }w.
\tag{16}
\]
Fix any nonempty binary word u of length p. Consider the infinite periodic bit string uuu..., and start at an arbitrary hidden state. Once its initial incomplete code suffix has finished (at most L bits, or it was initially at a boundary), parse the remaining infinite bit string using the prefix-free code. There are finitely many possible initial suffix lengths and hence finitely many possible starting offsets modulo p.

For each offset i modulo p, the infinite cyclic bit string beginning at i either starts with no complete valid codeword, or starts with a uniquely determined codeword of length L or L+1. In the latter case its next boundary offset is the deterministic value i+ℓ modulo p. Thus the parsing dynamics is a partial map on the finite set {0,...,p−1}. Either the parse eventually fails (which makes the probability from that starting phase zero for all sufficiently long repetitions), or it eventually repeats a boundary offset and follows a fixed cycle forever. In the latter case there is a finite label prefix and then a repeated nonempty label word v. The total bit length q of v is positive and a multiple of p, since its endpoint offset equals its starting offset. No hidden probabilities enter this parse criterion; they only affect the matrix products associated with the determined labels. Some parsed label sequences can of course have zero probability due to a sector incompatibility.

We examine the periodic parsing cycle v.

* **At least one filler letter.** By (14), over j repetitions of v the scaled product has norm at most C4^{-j}; any finite parsed prefix and terminal partial cycle can only contribute a bounded constant to this estimate (or apply (14) to the whole complete-symbol word at once). As total bits in j cycles are jq and the bounded residual prefix/tail length does not affect exponential rates, the conditional probability growth root along u^t is at most α 4^{-1/q}<α.
* **Only original letters.** Then q=L|v|. The unscaled boundary matrix of one cycle, restricted to active states, is γ^{|v|}B_v, with no permissible other-sector transition. By (16) its ordinary spectral radius is strictly less than (γR)^{|v|}=α^q. Gelfand's formula on powers of this matrix gives a bit-level growth root strictly below α. A fixed finite parsed prefix and any terminal partial cycle multiply the norm by at most bounded constants and do not change this conclusion.

These statements remain true when the starting suffix ends in a fixed different boundary state, since we used upper bounds uniform over boundary starts. The terminal partial code has probability ≤1 and residual bit length bounded independently of t. More explicitly the number of complete parsing cycles up to the end of u^t differs from tp/q by a bounded constant; finite leading prefix and terminal partial cycles are bounded products among a finite list. Hence their exponent per bit vanishes.

There are only finitely many starting hidden states, and hence finitely many candidate starting offsets and cycle types. Each candidate that can parse indefinitely has a strict upper rate <α as just proved; the candidates that cannot parse eventually have probability zero. Taking the maximum over this finite collection still gives a strict upper bound <α for the exponential rate of the unconditional stationary probabilities p(u^t). Equation (4) then yields
\[
\rho(T_u)^{1/|u|}=R_H(u)<\alpha=R_H.
\tag{17}
\]
This applies to every nonempty binary u. Thus the binary HMM has no optimal periodic word if and only if the positive input family lacks the finiteness property. In particular codewords of unequal lengths did not introduce spurious periodic maximizers: a periodic binary sequence has an eventually periodic parse modulo its bit period, and any repeated filler is strictly penalized.

### 5.1 Attainment by a single infinite output sequence

The optimal exponential rate is actually attained uniformly along every prefix of a single infinite sequence, not merely along separately optimized finite words. Write \(M_n=\max_{|w|=n}\|B_w\|_\infty\). Submultiplicativity gives \(M_n\ge R^n\) for every n. Choose one maximizing word for each n. If its length-k prefix is v, then by the uniform product bound (6) applied to the suffix,
\[
 R^n\le M_n\le \|B_v\|_\infty C R^{n-k}.
\]
In particular each such prefix satisfies \(\|B_v\|_\infty\ge R^k/C\). By repeatedly choosing an initial letter with infinitely many occurrences in these maximizing words and then restricting to that infinite subsequence, the finite alphabet gives an infinite original word all of whose prefixes satisfy the same lower bound.

Encode that infinite word by the original-symbol length-L code. At any complete block boundary n=Lk its prefix probability is at least \(\eta_0\alpha^{Lk}/C\) by the lower bound in Section 4. If a bit prefix ends before the next block boundary, its event contains the event of that next complete encoded prefix, and therefore its probability is at least \(\eta_0\alpha^L\alpha^n/C\) because \(0<\alpha<1\). Equation (15) supplies the common upper bound \(C\alpha^{-2L}\alpha^n\).

Finally, under (16), an eventually periodic sequence would consist of a fixed finite initial bit word followed by repetitions of a fixed period u. The proof of (17) bounds the conditional probabilities of these repetitions uniformly over every possible hidden state at their initial time, with a strict exponential root below \(\alpha\). A fixed leading word cannot change this upper growth root: condition on the hidden state after this word and sum over its finitely many values. Such a sequence therefore cannot satisfy the uniform positive prefix lower bound. This proves (a′).

## 6. Primitive mixing and parameter-uniformity

For explicit uniform mixing take the fixed active target q_* to be any of the d active states. Let u_* be its probability in the fixed reservoir return distribution (1/d for the usual uniform return). From every active boundary, a chosen leakage label D_1 has probability at least 1/(2N), and then a chosen ordinary return to q_* has probability u_*/N. This prescribed path of length 2L has probability at least u_* /(2N²). The same path with an exceptional return has length 2L+1, probability at least u_* /(4N²). From s the ordinary return to q_* has length L and probability u_*/N. Set η=u_*/(4N²)>0.

From an intermediate state the remaining code takes at most L steps and leads deterministically to its stored destination. Then the prescribed path to q_* requires at most 2L more steps, so altogether at most 3L initial steps. For any integer n≥(2L+1)(2L−1)=4L²−1, n is a nonnegative integer combination of 2L and 2L+1: choose the coefficient b∈{0,...,2L−1} of 2L+1 congruent to n modulo 2L, and subtract it to leave a nonnegative multiple of 2L. Put T_*=4L²+3L. For every initial hidden state, after the planned first arrival at q_*, the remaining time at T_* can therefore be filled with these two kinds of return cycles. Each planned route/cycle succeeds with probability at least η. There are fewer than T_* cycles, so the full T_*-step transition matrix satisfies

\[
T^{T_*}(x,q_*)\ge \eta^{T_*+1}=:\varepsilon_*>0
\quad\text{for every hidden state }x.
\tag{18}
\]

This is a common Doeblin minorization. Subtracting ε_*δ_{q_*} from every row and normalizing the remainder yields a stochastic matrix, which proves the uniform total variation contraction factor 1−ε_* per block of T_* steps. The unique stationary row exists by irreducibility and is rational. As explained in [S], conditioning on any observed past, applying this bound to the current hidden-state distribution and then data processing through the future-output kernel gives a geometric absolute regularity bound with a harmless time-index shift.

All probabilities in this proof depend only on L,N,d and the fixed reservoir-row choice, which are shared throughout any input family with uniform bounds. The count of hidden states is likewise fixed: the m original labels have d possible destinations each, leakage has N possible labels with one reservoir destination each, ordinary returns have (N−1)d label-destination pairs, exceptional returns 2d. Thus the number is

\[
d+1+(md+N+(N-1)d)(L-1)+2dL .
\tag{19}
\]

The support is fixed as all original B_a are strictly positive and every leakage/return destination has positive probability. Formulae for K_a and the binary transition implementation are affine functions of all input entries: the active blocks are scaled B_a, leakage is affine in their row sums, and the returns and intermediate deterministic paths are fixed. For dyadic inputs we chose a fixed dyadic return distribution; γ and 1/N are dyadic, so all emission matrices are dyadic. This proves all parts of Theorem 1.

## 7. Two modern matrix-product consequences

### 7.1 Transcendental growth bases and periodic nonattainment

The first imported theorem is Zecheng Li [Li], actual main Theorem 1 of the publicly available December 17, 2026 version. It states that there exist two polynomial-entry integer matrices P_+(X),P_−(X) of order 2,239,488 and determinant one, whose evaluations at each positive integer c are strictly positive and satisfy
\[
\operatorname{JSR}(P_+(c),P_-(c))=\Phi(196418c)^{27},
\tag{20}
\]
with Φ the Böttcher coordinate of x³+x normalized at infinity, and the displayed number is transcendental. We checked the actual author source at the immutable commit in the references, not merely an indexed abstract. The Clopen registry reports an independently accepted Lean verification of its rational finiteness counterexample, with curator-confirmed statement fidelity; the transcendence theorem is separately stated in the manuscript. We did not independently reconstruct Li's long matrix-product and transcendence proofs or rerun the formalization, so here (20) is explicitly an imported hypothesis.

Apply Theorem 1 to P_+(1),P_−(1), or to any positive integer c in the asserted family. The resulting rational hidden Markov source has exponential growth base
\[
R_H=2^{-h}\Phi(196418c)^{27/L},
\]
with L given by the effective scale/code selection. This is transcendental since its Lth power is a nonzero rational multiple of the number in (20). Consequently h_∞ is irrational. Moreover every rational matrix product has algebraic ordinary spectral radius, so no finite input product can attain the transcendental JSR. By Theorem 1 the binary primitive HMM has no optimal periodic output. Equivalently each fixed periodic output word has strict inequality (17), while some nonperiodic patterns of finite prefixes approach the maximal-word rate. The dyadic version of the transfer applies because the input matrices are integer. This proves the conditional Corollary 2.

We do not use any more recent claimed general transcendence or multiplicative-independence application from [Li] beyond its stated main theorem. Nor do we claim the entropy logarithm is transcendental, which does not follow just from transcendence of its exponential.

### 7.2 Strict threshold undecidability and all periodic words strictly below threshold

The second imported theorem is Jun Liu [Liu], actual Theorem 1.2 in the December 2026 preprint, pp.2–3. It asserts that for sufficiently large fixed d and fixed small rational ε,δ>0 there exist three fixed rational d×d matrices X_0,X_1,X_2 such that the family
\[
\mathcal B(t)=\{X_0,(1-t)X_1+t X_2\},\qquad 0<t\le1\text{ dyadic},
\tag{21}
\]
has all entries uniformly bounded between (1−ε)/d and (1+ε)/d, all matrix products uniformly bounded, every nonempty product Schur (ordinary spectral radius strictly below one), and R(t)≤1. Deciding whether R(t)<1 from the dyadic parameter t is asserted to be complete for computably enumerable problems. The positive matrices have fixed prescribed row and column sums, a stronger condition than needed here. This is a reported new solution of the strict JSR stability problem, not the older non-strict comparison of [BT]. The preprint also reports Lean formalization; we have not independently reconstructed that proof or its mechanized check.

Apply Theorem 1 uniformly using the entry bounds in (21), with any fixed rational h∈(0,1). The output matrices are affine in t with fixed rational coefficients, fixed number of states, support and uniform primitive mixing constants. The exact equality
\[
h_\infty(t)=h-\frac{\log_2R(t)}{L}
\tag{22}
\]
shows h_∞≥h, with h_∞>h if and only if R(t)<1. Thus [Liu] gives the conditional computably-enumerable-hardness of the strict greater-rate comparison on this single-parameter HMM family. Membership in that class is elementary and unconditional: by (3) and the Fekete infimum formula, R_H<2^{-h} if and only if for some length n every labeled product T_w of that length has maximum row sum <2^{-hn}. These finite comparisons are decidable exactly in rational algebraic arithmetic (h is rational). Enumerate lengths until one succeeds. This proves the conditional completeness assertion and hence undecidability.

For every parameter in (21), every input periodic product radius is strictly below one. If R(t)<1, all periodic HMM word rates are bounded by R_H(t)=2^{-h}R(t)^{1/L}<2^{-h}. If R(t)=1, the strict input periodic-product condition implies failure of the finiteness property, and Theorem 1 gives every nonempty binary word periodic rate strictly below R_H(t)=2^{-h}. Hence **every periodic bit word has strict rate below the fixed root threshold 2^{-h} on every parameter**, despite undecidability of whether the global source rate is strictly below that threshold. This is Corollary 3. It emphasizes why any search restricted to candidate optimal periodic output patterns cannot generally settle exact equality or strict comparison, even for fixed-size, strongly mixing stochastic models.

The result is conditional on the recent strict-stability theorem. Our earlier source [S] establishes the opposite exact comparison unconditionally using the older fixed-PFA technology. The transfer and the strict-side semidecision are unconditional; we do not assert that the recent source's proof has been independently verified here.

## 8. References and scope

[LW] J. C. Lagarias, Y. Wang, *The finiteness conjecture for the generalized spectral radius of a set of matrices*, Linear Algebra Appl. 214 (1995), 17–42. Classical finiteness property and its original formulation.

[BT] V. D. Blondel, J. N. Tsitsiklis, *The boundedness of all products of a pair of matrices is undecidable*, Systems & Control Letters 41 (2000), 135–140, primary https://www.mit.edu/~JNT/Papers/J081-00-vb-products.pdf . Classical non-strict comparison and product boundedness. We do not attribute the new strict comparison to that paper or claim a new solution of the original JSR matrix problem.

[Li] Z. Li, *Transcendental joint spectral radii and rational counterexamples to the finiteness conjecture*, Clopen version 2, announced December 17, 2026, https://clopen.solutions/submissions/transcendental-joint-spectral-radii-and-rational-counterexamples-to-the-finiteness-conjecture/v2/ . Actual author source and Theorem 1: https://github.com/lang1lang1/transcendental-jsr/blob/393c1190f2930321c8235d31f1116fd8f1b495c8/paper/core.tex . The registry's OP-00161 record reports Lean kernel replay and independent checker acceptance of the existential rational nonnegative finiteness counterexample, using author-defined spectral quantities whose statement fidelity is reported curator-confirmed. The positive integer pair and transcendental-rate identity used here are the actual manuscript's Theorem 1. We import them conditionally and do not claim to have reproduced that external formal verification or to settle the separate multiplicative-independence question.

[Liu] J. Liu, *Undecidability of strict stability for two positive rational matrices*, Hexagon 2612.06421v1, December 2026, primary https://hexagonmath.org/pdf/2612.06421v1 . Actual Theorem 1.2 pp.2–3 states the positive fixed-dimensional affine dyadic-parameter family, uniform product boundedness and all nonempty products Schur, and strict stability complete for computably enumerable problems. The paper also credits the earlier December 2026 strict-stability announcements of Chen, Tanaka and Li, and the finiteness counterexamples of Du and Li. This is a direct imported theorem for Corollary 3, explicitly conditional.

[S] B. Stone, *Exact min-entropy-rate comparison is undecidable for a fixed-size, uniformly mixing binary hidden Markov family*, January 1, 2027, immutable https://github.com/blakestone-x/math/blob/1a2d83afd979a2fa6e1d37e4fafeaf7ea01f6809/Information-Theory/Rote-BlondelTsitsiklis-HiddenMarkovMinEntropyRate-FixedBinaryPrimitiveRationalThresholdUndecidable-20270101/paper.md . Companion threshold theorem based on Rote's fixed probabilistic automaton and the classical rank-one reset. The elementary identity (3), two-length prefix normalization and Doeblin paths are antecedents within our research; the present result preserves the full JSR and finiteness property of arbitrary positive input families, rather than only the older reset-based non-strict threshold.

Scoped prior screening checked actual Li and Liu manuscripts, WRS/AIRR and native registry queries on positive matrix-product arithmetic and periodic min-entropy optimization, and the complete current own repository category trees at commit 1a2d83afd979a2fa6e1d37e4fafeaf7ea01f6809. Independent mathematical cold reviews by the root and peer lanes reconstructed the full transfer and its infinite-prefix strengthening without finding a gap. No identical positive-family-to-binary-primitive-HMM theorem was located in that scope; the baseline threshold paper [S] is explicitly credited. No claim is made to the first rational counterexample to the finiteness conjecture, the first transcendental JSR, or the first nonnegative matrix-family strict-stability undecidability result. The new mathematical assertion is the exact binary primitive HMM transfer, its preservation/reflection of periodic optimality, its fixed-family mixing/affine guarantees, and the scoped subsequent implications of existing source theorems. No claim of transcendental Shannon or min-entropy logarithm is made.
