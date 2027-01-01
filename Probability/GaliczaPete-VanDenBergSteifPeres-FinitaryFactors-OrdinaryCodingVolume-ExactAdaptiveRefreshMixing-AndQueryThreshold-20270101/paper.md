# Ordinary coding volume, adaptive refresh, and sparse information in factors of iid

Blake Stone — January 1, 2027

## Abstract

Galicza–Pete's tail-triviality and sparse-reconstruction theorems for finitary factors of iid require a robustly finite expected coding-ball volume at twice the radius. We replace this hypothesis by the expected volume at the original determining radius, on every locally finite transitive graph, including graphs of exponential growth and nonunimodular graphs. A fresh-copy coupling across a finite adaptive query transcript yields a quantitative bound on dependence between a finite output block and an arbitrary independent sparse observation, absolute summability of bounded spin covariances, a quantitative ordinary-tail mixing bound, and vanishing average clue for all variance-nondegenerate weighted additive targets along exhaustions. The method applies more generally to finite determining query sets, not necessarily balls, if the expected incoming and outgoing query counts are bounded. On unimodular transitive graphs it suffices to bound the expected number of labels queried. Consequently a nondegenerate Bernoulli divide-and-color field on a unimodular transitive graph admits finite expected adaptive query count exactly when its mean percolation cluster size is finite. For free Ising on the regular tree this gives the exact adaptive-query threshold \(\tanh\beta<(d-1)^{-1}\), distinct from the factor-of-iid threshold. This is not a claim of finite expected *metric-ball* coding volume throughout uniqueness. The earlier lattice susceptibility obstruction, matching-specific radius lower bounds, and low-degree algorithmic revealment estimate are explicitly credited.

## 1. Definitions and theorem

Let \(G=(V,E)\) be a connected locally finite infinite graph of countable vertex set, with graph distance \(d_G\). Let \(\xi=(\xi_w:w\in V)\) be iid labels on a standard Borel space with a fixed probability law, and \(X=\Phi(\xi)\) a finite-alphabet process on \(V\). The graph applications will be automorphism-equivariant factors. An independent random observation set \(\mathcal U\) has revealment
\[
 \delta=\sup_{v\in V}\Pr(v\in\mathcal U).
\]
We allow arbitrary dependencies among the indicators of \(\mathcal U\). Its data are \(Y_{\mathcal U}=(\mathcal U,(X_v:v\in\mathcal U))\), with a fixed erasure symbol to make this a countable-coordinate random element. For a fixed nonconstant square-integrable statistic \(f\), its average clue is
\[
 C_{\mathcal U}(f)=
 \frac{\operatorname{Var}(\mathbb E[f\mid Y_{\mathcal U}])}
      {\operatorname{Var}(f)}.
\tag{1}
\]
Independence of the mask implies (1) is the expectation of the clues of the realized deterministic subsets, as in [GP, Definition 1.4].

We first use a general adaptive coding formulation. For each \(v\), suppose there is a deterministic sequential query procedure which starts with no input labels, chooses its next vertex using only labels it has already read, stops after finitely many queries almost surely, and outputs \(X_v\). Denote by \(Q_v(\xi)\) its set of distinctly queried vertices. We may and do avoid duplicate queries by remembering their values. Each procedure can depend on the fixed graph and on \(v\), but no hidden randomness from unqueried sites is allowed. Any external local randomization used to compute \(X\) can instead be included in the iid labels. The output and termination must be certified by the transcript. A finite set of labels chosen retrospectively with knowledge of the whole input, but not obtainable by such a stopping procedure, is not assumed to qualify.

Write
\[
  a_v=\mathbb E|Q_v|,\qquad
  b_w=\sum_{v\in V}\Pr(w\in Q_v),\qquad
  A=\sup_v a_v,\quad B=\sup_w b_w.
\tag{2}
\]
The theorem is nontrivial when \(A,B<\infty\). These are the outgoing and incoming mean query budgets, respectively.

**Theorem 1 (adaptive-refresh bounds).** Suppose the adaptive coding above satisfies \(A,B<\infty\).

(i) For each finite \(F\subset V\) and independent observation set \(\mathcal U\) of revealment \(\delta\), the total variation distance between the joint law of \((X_F,Y_{\mathcal U})\) and the product of its two marginals is at most
\[
            \min\{1,\delta B\sum_{v\in F}a_v\}
                  \le \min\{1,\delta |F|AB\}.
\tag{3}
\]
This also holds when \(\mathcal U\) is infinite. In particular, for any real bounded \(f=f(X_F)\), \(\|f\|_\infty\le K\),
\[
       \operatorname{Var}(\mathbb E[f\mid Y_{\mathcal U}])
                  \le 4K^2\delta B\sum_{v\in F}a_v.
\tag{4}
\]
For a finite-valued statistic, the same coupling gives a mutual-information bound tending to zero, uniformly over observation windows.

(ii) If \(f_v=f_v(X_v)\) are real functions bounded by \(K\), then
\[
             \sum_{v\in V} |\operatorname{Cov}(f_o,f_v)|
                            \le 2K^2a_o B\le 2K^2AB
                       \quad(o\in V).
\tag{5}
\]
The functions need not be identical or invariant. The covariance matrix defines a bounded operator on \(\ell^2(V)\) by the same symmetric row-sum bound.

(iii) If \(F\) is finite, the dependence in total variation between \(X_F\) and all the output coordinates outside growing finite subsets tends to zero. Hence the completed ordinary output tail is trivial. For arbitrary independent masks with \(\delta\to0\), the expected clue of every fixed square-integrable output statistic tends to zero.

(iv) For the transitive-graph applications below, the following stronger additive assertion holds if the determining query sets are equivariant in law under a transitive group of automorphisms of \(G\). Let \(F_n\subset V\) be arbitrary finite nonempty sets, let \(c_{n,v}\) be arbitrary real coefficients, and let \(Z_v\) be fixed uniformly bounded real numerical values of the corresponding output coordinates (possibly different functions of the coordinate at different vertices, with common bound \(K\)). Assume
\[
       S_n=\sum_{v\in F_n}c_{n,v} Z_v,\qquad
       \operatorname{Var}(S_n)\ge
                \gamma\sum_{v\in F_n}c_{n,v}^2>0
\tag{6}
\]
for a constant \(\gamma>0\) independent of \(n\). If the observation masks \(\mathcal U_n\subseteq F_n\) are independent of the field and have revealment tending to zero, then \(C_{\mathcal U_n}(S_n)\to0\). In particular this covers the variance-nondegenerate magnetization of every exhaustion, with no doubled-radius assumption. It is not a theorem about all varying Boolean targets, and we do not assert any transfer to finite approximants with coding errors.

Here [GP] denotes Galicza–Pete, *Sparse reconstruction in spin systems II*, actual Theorem 1.9, Proposition 4.3, Lemma 4.4, and §4.3. Their Theorem 1.9(1) assumes \(\mathbb E|B_{2R(o)}|<\infty\) for an ordinary-tail conclusion. Their part (2) and proof in §4.3 use the same stronger assumption for magnetization. We retain the variance nondegeneracy when treating additive targets, but prove it with a different coupling and the ordinary volume below. The classical lattice susceptibility obstruction from van den Berg–Steif, jointly with Peres, is credited in §7.

## 2. The stopped-transcript coupling

The key elementary fact is the following precise form of refreshing a stopped set of iid coordinates.

**Lemma 2.** Let a deterministic adaptive procedure query finitely many distinct input coordinates almost surely, stopping according to the values already read. It may also use independent randomness available at the beginning, which is included in its transcript. Let \(J\) be the queried set and \(\mathcal T\) the full transcript (indices, values, order, and external randomness). Take a new independent iid field \(\zeta\) and put
\[
          \xi'_w=
             \begin{cases}
               \zeta_w,&w\in J,\\
               \xi_w,&w\notin J.
             \end{cases}
\tag{7}
\]
Then \(\xi'\) has the original iid law and is independent of \(\mathcal T\).

*Proof.* For any possible finite query sequence \((w_1,\ldots,w_m)\), the event that the algorithm makes precisely these queries and stops after them is measurable with respect to the external randomness and the displayed coordinates \(\xi_{w_1},\ldots,\xi_{w_m}\). This holds because every next decision, including stopping, uses only the prefix already seen. Conditional on this event and the corresponding displayed values and randomness, the input coordinates outside \(J=\{w_1,\ldots,w_m\}\) retain their independent original laws. The fresh coordinates \(\zeta_w\), \(w\in J\), also have independent original laws and are independent of the entire old field and external randomness. It follows that every fixed finite list of coordinates of \(\xi'\) has the product law even conditional on the complete transcript on this event. There are countably many finite query sequences, and their events cover probability one. Integrating the conditional identity over these events proves the assertion for any finite coordinate list and any transcript event, and then for the complete field by the monotone class theorem. \(\square\)

For any finite \(F\), run the procedures computing \(X_v\) for all \(v\in F\) consecutively, using any deterministic ordering and caching already-read labels. Such a procedure is again adaptive and has finite termination almost surely. Its transcript \(\mathcal T_F\) determines \(X_F\) and its query set \(J_F\) is the union of their standalone query sets: the cached inputs, when requested by a given procedure, have precisely the same values as in its standalone run. In particular,
\[
                    \mathbb E|J_F|
             \le \sum_{v\in F}\mathbb E|Q_v|.                 \tag{8}
\]
Apply Lemma 2 to obtain the refreshed input \(\xi'\), independent of \(\mathcal T_F\). Write \(X'=\Phi(\xi')\). These two output fields have the same law and are coupled; \(X'\) is independent of \(X_F\).

There is an important direction in the next observation. If the adaptive procedure computing \(X'_v\) on the *new* input reads only coordinates outside \(J_F\), then its run on the old input \(\xi\) is identical at every step, since all coordinates read have exactly the same values. It therefore gives the same output. Thus, on the conull event of terminating correct runs, simultaneously for all \(v\),
\[
          \{X_v\ne X'_v\}\subseteq
                    \{Q_v(\xi')\cap J_F\ne\varnothing\}.      \tag{9}
\]
The same reasoning applies to any function determined by the \(v\)-th transcript. Unlike \(Q_v(\xi)\), the *new* query set \(Q_v(\xi')\) is independent of \(\mathcal T_F\). The union bound in (9) therefore yields
\[
 \Pr(X_v\ne X'_v\mid\mathcal T_F)
          \le \sum_{w\in J_F} q(v,w),
       \qquad q(v,w)=\Pr(w\in Q_v).
\tag{10}
\]
Sum (10) over \(v\) and use Tonelli for nonnegative terms:
\[
 \mathbb E[\#\{v:X_v\ne X'_v\}\mid\mathcal T_F]
     \le \sum_{w\in J_F}b_w\le B|J_F|.
\tag{11}
\]
In expectation, the number of changes is at most \(B\sum_{v\in F} a_v\). Thus this is a coupling of entire infinite output configurations with only finitely many discrepancies almost surely. It does not assume that outputs at distinct vertices have independent coding sets or that the old determining radius is independent of the old transcript.

We will also use (10) with weights measurable in the transcript. In particular, if \(H=H(X_F)\) or any real \(\mathcal T_F\)-measurable variable, then for nonnegative \(|H|\),
\[
 \sum_{v\in V}\mathbb E[|H|\,1_{\{X_v\ne X'_v\}}]
                           \le B\,\mathbb E[|H|\,|J_F|].     \tag{12}
\]
This refinement is useful for the small rare-error fields in §5.

## 3. Mixing, clue, covariance, and ordinary tails

For the random mask \(\mathcal U\), use the same mask on \(X\) and \(X'\), independent of the two fields, and call the new data \(Y'_{\mathcal U}\). Since \(X'\) is independent of the old target \(X_F\), and the mask is independent of all labels and refresh randomness, \((X_F,Y'_{\mathcal U})\) has the product marginal law. Moreover \(Y_{\mathcal U}\ne Y'_{\mathcal U}\) only if the common mask includes at least one changed output. This has probability at most
\[
 \sum_{v\in V}\Pr(v\in\mathcal U)\Pr(X_v\ne X'_v)
                   \le\delta B\sum_{v\in F}a_v,
\tag{13}
\]
by (8) and (11). The coupling inequality for total variation proves (3), and it applies unchanged to infinite masks.

If \(f=f(X_F)\), let \(g(Y)=\mathbb E[f\mid Y]\), chosen bounded in absolute value by \(K\). Then \(g(Y'_{\mathcal U})\) is independent of \(f\), and the old and new data share the same marginal law. Thus
\[
 \begin{aligned}
 \operatorname{Var}(\mathbb E[f\mid Y_{\mathcal U}])
 &=\mathbb E[(f-\mathbb Ef)g(Y_{\mathcal U})]\\
 &=\mathbb E[(f-\mathbb Ef)(g(Y_{\mathcal U})-
                                  g(Y'_{\mathcal U}))]\\
 &\le4K^2\Pr(Y_{\mathcal U}\ne Y'_{\mathcal U}),
 \end{aligned}
\]
which proves (4). If \(f\) takes \(k\) values, the same coupling gives, with \(e=\Pr(Y_{\mathcal U}\ne Y'_{\mathcal U})\),
\[
   I(f;Y_{\mathcal U})\le
          H_{\rm bin}(e)+e\log k.                            \tag{14}
\]
Indeed \(Y'_{\mathcal U}\) is independent of \(f\); by the chain rule \(I(f;Y_{\mathcal U})\le I(f;Y_{\mathcal U}\mid Y'_{\mathcal U})\). Introduce the mismatch flag of the two data elements. Its entropy is \(H_{\rm bin}(e)\). When the flag is zero the old data are determined by the new, and otherwise at most \(\log k\) conditional information about \(f\) is possible. This proves (14). The information bound uses only the cardinality of the *target* alphabet, not of the observation space. For small \(\delta\), (13) makes \(e\to0\).

To prove (5), use \(F=\{o\}\), so the \(o\)-th transcript determines \(f_o\) and \(\mathbb E|J_F|=a_o\). Write \(f_v'=f_v(X'_v)\). Independence gives
\[
 \operatorname{Cov}(f_o,f_v)=\mathbb E[f_o(f_v-f_v')].
\]
The factor \(f_v-f_v'\) is zero off a changed output, and its absolute value is at most \(2K\). Sum the resulting \(2K^2\Pr(X_v\ne X'_v)\) bound using (11) to obtain (5). The matrix symmetry of covariances (with the indicated numerical coordinate functions) and the finite row sum bound give the stated operator estimate, for example by the elementary inequality \(2|c_vc_w|\le c_v^2+c_w^2\) on finitely supported real coefficient arrays.

We record a second extension of the coupling. Let \(\mathcal U_1,\mathcal U_2\) be independent finite random masks, also independent of the spin field, and let \(Y_S^{(1)},Y_S^{(2)}\) be real functions of \(X_S\), uniformly bounded by \(K\). Conditional on the mask realizations, apply the coupling with \(F=\mathcal U_1\), and use the same argument as for (5) for the two bounded subset functions. Averaging the union bound over \(\mathcal U_2\), which is independent of the first mask and its coding transcript, gives
\[
 \mathbb E\left[
   \left|\operatorname{Cov}(Y_{\mathcal U_1}^{(1)},
                         Y_{\mathcal U_2}^{(2)}
                         \mid\mathcal U_1,\mathcal U_2)\right|
          \right]\le
      2K^2\delta_2 AB\,\mathbb E|\mathcal U_1|,
\tag{15}
\]
where \(\delta_2\) is the second mask's revealment. Indeed the probability that the second observed function changes is bounded by the probability of an output discrepancy at one of its vertices. Its expected upper bound conditional on the first mask is at most \(\delta_2 B\sum_{v\in\mathcal U_1} a_v\). This is an ordinary-query counterpart of [GP, Lemma 4.4], whose robust ball-volume coefficient is \(\mathbb E|B_{2R(o)}|\); our coefficient \(AB\) is finite under the weaker hypothesis below. We do not claim a pointwise comparison of the two numerical coefficients for every radius law.

For part (iii), fix any finite output set \(F\). By (11) only finitely many sites differ between \(X\) and \(X'\) almost surely. Given an increasing deterministic exhaustion \(V_m\uparrow V\), the probability of any difference outside \(V_m\) tends to zero. Since \(X'\) is independent of \(X_F\), the coupling inequality shows
\[
 d_{\rm TV}\big(\mathcal L(X_F,X_{V\setminus V_m}),
     \mathcal L(X_F)\otimes\mathcal L(X_{V\setminus V_m})\big)
                       \longrightarrow0.                   \tag{16}
\]
An event measurable modulo null sets with respect to every exterior field is then independent of each finite output cylinder: for each \(m\) its exterior-measurable representative can be used in (16), and the bound is uniform over the choice of representative event. Letting \(m\to\infty\), then applying a monotone-class argument to the finite cylinders, gives independence from the full output sigma-field. Such an event is consequently independent of itself and has probability zero or one. This proves ordinary tail triviality with completions included. Equivalently, one can use finite input-label resampling directly and the independent-input tail law: each finite input refresh changes only finitely many output labels almost surely by the incoming query budget and (9).

Finally, (4) proves vanishing explained variance for bounded finite-coordinate output functions as \(\delta\to0\). Every square-integrable output function is approximable in \(L^2\) by such functions, since finite cylinders generate the output sigma-field. Conditional expectation is an \(L^2\)-contraction, so this extends to every fixed \(L^2\) statistic, uniformly over all masks of the indicated revealment. A nonconstant such function cannot have clue one at arbitrarily small Bernoulli densities. Ordinary tail triviality also forbids exact reconstruction from every member of any decreasing deterministic sequence of observation sets eventually leaving every finite vertex set. No assertion is made about the literal deterministic definition if an observed vertex is permanently retained (the resulting one-site functions give an immediate obstruction, already discussed in [H]).

## 4. Coding balls on all transitive graphs; general sets on unimodular graphs

The ordinary coding radius is the least integer \(R_v<\infty\) for which the labels in \(B_{R_v}(v)\) determine the output at \(v\). To make certification precise for a finite alphabet, define the conditional probabilities \(\pi_{v,r}(a)=\Pr(X_v=a\mid \xi_{B_r(v)})\) using measurable versions. The event that this conditional law is a point mass is measurable with respect to the ball labels. On that event the unique atom value agrees with \(X_v\) almost surely. Taking the minimum radius with this property gives a stopping procedure: query balls in increasing radius, stop as soon as there is a point mass, and return its atom. If an original determining-radius convention is given by conull-domain deterministic certificates, this conditional point-mass test stops no later almost surely: the fiberwise conditional output agrees with the guaranteed value at almost every such certified ball. Equivalently one may start with the radius including certification specified directly in [GP, Definition 4.1]. All vertices and candidate integer radii form a countable collection, so a common probability-one event suffices. Continuous input labels cause no problem because the conditional kernels are measurable; agreement of the ball labels in two same-marginal input couplings implies agreement of these versions almost surely.

Let \(R_v\) be the stopping radius of this procedure and \(Q_v=B_{R_v}(v)\). For a transitive equivariant factor, \(R_v\) has the same distribution at every vertex. The definition is intrinsic up to null sets; in particular its law and the law of the balls are invariant under graph automorphisms. Write
\[
                      V_*=\mathbb E|B_{R_o}(o)|.
\]
By symmetry of the distance and Tonelli, at every vertex \(w\),
\[
 \begin{aligned}
 \sum_{v\in V}\Pr(w\in Q_v)
 &=\sum_{v\in V}\Pr(R_v\ge d_G(v,w))\\
 &=\sum_{v\in V}\Pr(R_w\ge d_G(w,v))\\
 &=\mathbb E|B_{R_w}(w)|=V_*.
 \end{aligned}                                                \tag{17}
\]
There is no use of unimodularity or finite approximability in (17): the radius marginal and the size of distance spheres are the same at every root. Consequently Theorem 1 applies with \(A=B=V_*\) on **every** transitive graph, provided only that \(V_*<\infty\). In particular it improves [GP, Theorem 1.9(1) and Proposition 4.3], each of which assumes \(\mathbb E|B_{2R_o}(o)|<\infty\). The two moment conditions need not be equivalent on exponentially growing graphs. This is not a new distinction claimed on lattices, where the two ordinary volume tests are equivalent up to a fixed dimensional constant.

The ordinary-radius formulation yields an explicit spatial version of (16). Define the volume tail
\[
          L(r)=\sum_{v:d_G(o,v)>r}\Pr(R_o\ge d_G(o,v))
                  =\mathbb E|B_{R_o}(o)\setminus B_r(o)|.
\]
Then \(L(r)\to0\). Use the coupling for finite output set \(F\), and consider the changed output sites \(v\) with \(d_G(v,F)>2r\), for an integer \(r\ge0\). For a queried source site \(w\in J_F\) with \(d_G(w,F)\le r\), every such output site has \(d_G(v,w)>r\). The sum of \(q(v,w)\) over these sites is at most \(L(r)\), by the same identity as (17) restricted to distant \(v\). For other queried sites use the bound \(V_*\). By a union over the queried balls,
\[
 \mathbb E|J_F|\le |F|V_*,\qquad
 \mathbb E|\{w\in J_F:d_G(w,F)>r\}|\le |F|L(r).
\]
Insert these two estimates in (10). The probability of any discrepancy among outputs at distance greater than \(2r\) from \(F\) is at most \(2|F|V_*L(r)\), and hence
\[
 d_{\rm TV}\!\left(
 \mathcal L(X_F,X_{\{v:d_G(v,F)>2r\}}),\
 \mathcal L(X_F)\otimes\mathcal L(X_{\{v:d_G(v,F)>2r\}})
              \right)\le \min\{1,2|F|V_*L(r)\}.              \tag{18}
\]
This is a quantitative exterior absolute-regularity estimate. It does not require using a doubled coding ball.

There is also a general query-set version on a unimodular transitive graph, or more generally for a transitive unimodular automorphism group. Suppose an adaptive determining procedure has a query set \(Q_v\) whose joint law is equivariant under this group. Its expected size \(V_*=\mathbb E|Q_o|\) is the *number of queried input vertices*, not the volume of the smallest ball containing all of them. If \(V_*<\infty\), the mass-transport principle applied to the invariant nonnegative function \(m(v,w)=\Pr(w\in Q_v)\) gives
\[
                \sum_v\Pr(w\in Q_v)=\mathbb E|Q_w|=V_*.
\tag{19}
\]
Thus again \(A=B=V_*\), and all conclusions of Theorem 1 follow. The distance-tail estimate (18) is also valid with
\[
                  L(r)=\mathbb E|Q_o\setminus B_r(o)|:
\]
use mass transport for \(m(v,w)1_{\{d_G(v,w)>r\}}\) in the first term, and count queried labels outside the \(r\)-neighborhood of \(F\) in the second. This strengthens the ball-volume statement in a different direction. The mass-transport hypothesis is needed for arbitrary query sets; it was not needed for metric balls.

For completeness, the grandfather-graph counterexample in the companion paper [N] has an exponentially finitary binary code using just two input labels per output (the local selector and a selected ancestor's sign), but its ordinary tail contains an entire iid sign field. Its metric coding-ball volume has infinite expectation, and its arbitrarily shaped query sets violate the incoming budget. In fact each site is chosen as ancestor with expected multiplicity \(\sum_{j\ge1}p_j b^{h_j}=\infty\) in the notation there. Thus it is not a counterexample to the ordinary ball-volume theorem, and shows specifically why merely bounding the number of labels read without unimodularity or the incoming budget cannot replace (2).

## 5. Weighted additive targets under finite ordinary query volume

Here we prove Theorem 1(iv), for exhaustions of the actual infinite field. We keep \(A,B\) finite, assume transitive equivariance in law of the queries, and use the definitions in (6). The proof extends to fixed nonconstant coefficients of any finite numerical alphabet, so write \(|Z_v|\le K\).

For a deterministic integer \(L\), define a truncated procedure by aborting with a fixed numerical default in \([-K,K]\) whenever the next requested input vertex lies outside \(B_L(v)\). This yields a bounded \(Z_v^{[L]}\) measurable with respect to the deterministic finite ball of input labels \(B_L(v)\). It is equal to \(Z_v\) whenever \(Q_v\subseteq B_L(v)\). The difference
\[
                         D_v^{[L]}=Z_v-Z_v^{[L]}
\]
is determined by the original full transcript at \(v\): given this transcript one can see whether the truncated procedure aborts and what it would return. We therefore have
\[
  |D_v^{[L]}|\le 2K\,1_{\{Q_v\nsubseteq B_L(v)\}}.             \tag{20}
\]
For canonical coding balls the event on the right is \(R_v>L\). The theorem works with arbitrary bounded query shapes as well.

Make the coupling of §2 for the *full query transcript* at \(v\); the refreshed output and its truncated numerical version give \(D_w^{[L]\prime}\). If the full \(w\)-th new procedure never reads inside the refreshed set, both its old and new runs are identical; so are their truncations. Thus (9)–(12) apply to the indicator of \(D_w^{[L]}\ne D_w^{[L]\prime}\), with the same full query sets \(Q_w\). The new difference is independent of \(D_v^{[L]}\). Since \(|D_w^{[L]}-D_w^{[L]\prime}|\le4K\), the weighted bound (12) gives
\[
 \begin{aligned}
  \sum_w |\operatorname{Cov}(D_v^{[L]},D_w^{[L]})|
 &\le4K B\,\mathbb E[|D_v^{[L]}|\,|Q_v|]\\
 &\le8K^2 B\,\mathbb E[|Q_v|\,1_{\{Q_v\nsubseteq B_L(v)\}}].
 \end{aligned}                                                \tag{21}
\]
The right side tends to zero uniformly in \(v\) under transitivity of the query-set law and integrability of \(|Q_o|\). Write this uniform bound as \(e_L\), so \(e_L\to0\). It is not a statement that the difference field has finite expected doubled coding volume; it is a rare-error estimate at the original stopping set.

For any finite coefficient array \(c=(c_v:v\in F)\), symmetry of the difference covariance matrix and (21) give, by \(2|c_vc_w|\le c_v^2+c_w^2\),
\[
 \operatorname{Var}\left(\sum_{v\in F}c_vD_v^{[L]}\right)
                              \le e_L\sum_{v\in F}c_v^2.
\tag{22}
\]
Hence the centered truncated sum \(S_n^{[L]}=\sum c_{n,v}Z_v^{[L]}\), after subtracting its own mean, differs from the centered full sum in \(L^2\)-norm by at most
\[
              (e_L/\gamma)^{1/2}
                    \|\ S_n-\mathbb ES_n\ \|_2,               \tag{23}
\]
uniformly in \(n\), by (6).

For fixed \(L\), let \(D=|B_L(o)|<\infty\), independent of \(n\) by transitivity. As a function of independent input labels in the union of these finite balls, every centered \(S_n^{[L]}\) has Efron–Stein (Hoeffding) degree at most \(D\): each summand is measurable on at most \(D\) input coordinates, and thus has zero components whose supporting index set is larger than \(D\). The degree bound is uniform in the cardinality of \(F_n\).

We now consider the data \(\mathcal U_n\), \(X_{\mathcal U_n}\) of the untruncated field. To compute them, independently sample the mask, then run the procedures computing the selected vertices, caching any already-read input labels. For every input site \(w\), its revealment in this algorithm is at most
\[
 \sum_{v\in F_n}\Pr(v\in\mathcal U_n)\Pr(w\in Q_v)
                                 \le \delta_n b_w
                                 \le \delta_n B .             \tag{24}
\]
The masks are independent of the inputs, exactly as required in this estimate. The procedures can make an unbounded number of queries, but each mask is finite and all terminate almost surely. To apply the usual finite-product revealment theorem, first abort each procedure at a deterministic radius \(T\) with the same default convention. The input set of the resulting algorithm is now contained in \(\bigcup_{v\in F_n}B_T(v)\), a deterministic finite set, and (24) still holds because each truncated run reads a subset of its full query set. Include the inputs of the target \(S_n^{[L]}\) in the finite product if needed. The mask is the independent external randomness of this randomized algorithm.

We use [GP, Theorem 4.8], its product-space and independently randomized-output form of the Schramm–Steif levelwise revealment inequality. It says that a centered random function \(g\) computed by an algorithm of input revealment at most \(q\) has squared Efron–Stein mass on input level \(k\) bounded by \(kq\|g\|_2^2\). Here the external randomness may be included independently; the components supported only on input coordinates used in the covariance with a deterministic-input target satisfy this same bound, exactly as employed in [GP, Eq. (4.11)–(4.12)]. Orthogonality and Cauchy–Schwarz therefore give, for a centered target \(Y\) of input degree at most \(D\),
\[
             |\mathbb E[Yg]|
        \le \|Y\|_2\|g\|_2
                    \sqrt{\frac{D(D+1)}2 q}.                 \tag{25}
\]
This is the existing finite-product analytic inequality, not a new revealment theorem.

For any fixed \(n\), put \(Y=S_n^{[L]}-\mathbb ES_n^{[L]}\). If \(g\) is a bounded function of the complete selected untruncated data and the mask, apply (25) to \(g_T\), the same function evaluated on the radius-\(T\) truncated observation data, minus its mean. The numerical output alphabet and observed vertex set are finite for each \(n\); define any missing impossible-data values in a bounded way. Almost surely, for sufficiently large \(T\) all the finitely many selected query sets fit within their radius-\(T\) balls, hence \(g_T\) equals the original uncentered function minus its truncated mean. Dominated convergence gives convergence in \(L^2\). Let \(T\to\infty\) in (25) with (24), obtaining the same estimate for all bounded functions of the actual untruncated data. In particular the conditional mean \(g=\mathbb E[Y\mid Y_{\mathcal U_n}]\) is bounded (for this fixed finite target), centered, and suitable. Since \(\mathbb E[Yg]=\|g\|_2^2\), we obtain
\[
               \|\mathbb E[Y\mid Y_{\mathcal U_n}]\|_2
                 \le\sqrt{\tfrac12D(D+1)\delta_n B}\,\|Y\|_2.
\tag{26}
\]
Thus no assumption of a deterministic maximum radius for the *observed* variables has been made.

By (23) and contraction of conditional expectation, writing \(X_n=S_n-\mathbb ES_n\),
\[
 \begin{aligned}
 \frac{\|\mathbb E[X_n\mid Y_{\mathcal U_n}]\|_2}{\|X_n\|_2}
 &\le (e_L/\gamma)^{1/2}
  +\sqrt{\tfrac12D(D+1)\delta_nB}\,
                          (1+(e_L/\gamma)^{1/2}).
 \end{aligned}                                                \tag{27}
\]
For fixed \(L\), first let \(n\to\infty\), using \(\delta_n\to0\). Then let \(L\to\infty\), using \(e_L\to0\). The left side tends to zero, proving the vanishing clue after squaring. This proof retains [GP]'s low-degree method but supplies a new rare-error covariance bound (21) with ordinary expected query volume and allows any coefficients satisfying the variance lower bound. The observations are actual restrictions of the infinite factor, so no rate comparison with a finite-model approximation error is presumed.

## 6. Exact finite adaptive-query threshold for Bernoulli divide-and-color systems

We give an application that separates metric-ball moments from the actual expected number of labels read.

Let \(G\) be a simple locally finite unimodular transitive graph of finite degree, and let \(\omega\) be independent Bernoulli bond percolation of parameter \(p\in[0,1]\) on its edges. Form a divide-and-color law by giving each cluster an independent color from a fixed finite nondegenerate distribution. This law is well-defined also if clusters may be infinite (the graph is countable). Let \(C(o)\) be the percolation cluster of a fixed vertex and \(\chi=\mathbb E|C(o)|\in[1,\infty]\).

**Corollary 3.** This divide-and-color law has an automorphism-equivariant iid-label construction with almost surely finite adaptive determining query sets \(Q_v\), equivariant in law and satisfying \(\mathbb E|Q_o|<\infty\), if and only if
\[
                              \chi<\infty.                    \tag{28}
\]
Here query count is the number of distinct queried input vertices, not their enclosing metric-ball volume.

For necessity take a real numerical function of the color with positive variance \(s^2\) (for example an indicator of a nontrivial color event). Independence of distinct cluster colors gives
\[
                    \operatorname{Cov}(Z_o,Z_v)
                         =s^2\,\Pr(o\leftrightarrow v).
\]
Consequently \(\sum_v\operatorname{Cov}(Z_o,Z_v)=s^2\chi\), since cluster size counts its vertices. If a finite expected equivariant query construction exists, (19) and (5) make this sum finite. Hence (28) is necessary.

For sufficiency suppose \(\chi<\infty\), so every cluster is finite almost surely (first at one vertex and then at all vertices by transitivity and countability). We explicitly implement the usual independently colored percolation clusters as an iid vertex-label factor to check the finite-query claim. Each vertex has independent continuous uniform priority \(a_v\), independent continuous priority \(b_v\), independent color \(\eta_v\), and a list of \(d\) independent uniform edge variables \(U_{v,1},\ldots,U_{v,d}\), where \(d\) is the common degree. All lists are independent of the priorities, colors, and of one another. The priorities are distinct whenever compared almost surely.

Orient each edge just for selecting its random seed from the endpoint of smaller \(a\)-priority. At each vertex order its neighbors by their \(a\)-priorities. For edge \(\{v,w\}\) whose smaller endpoint is \(v\), use \(U_{v,i}\) where \(i\) is the rank of \(w\) in this neighbor order; make the edge open if that seed is below \(p\). Conditional on the whole \(a\)-priority field, distinct edges use distinct entries of the independent \(U\) lists: each edge has a unique smaller endpoint, and edges at a common smaller endpoint have different ranks. They are independent Bernoulli(\(p\)) variables with the same law whatever the priorities. Thus the resulting edge percolation is iid and is independent of all \(b\)-priorities and colors. For each finite cluster, choose its vertex of least \(b\)-priority and give the entire cluster that vertex's color. Conditional on the percolation and the \(b\)-priorities, these chosen vertices are different for disjoint clusters; their colors are iid with the specified distribution. This constructs exactly the divide-and-color law, equivariantly under all graph automorphisms.

To determine the color at \(v\), explore its cluster one edge at a time. Computing the seed of an edge incident to a discovered vertex requires labels only at its endpoints and their neighbors, at distance at most two from that discovered vertex. At termination the entire cluster is known, including closed boundary edges, so its least \(b\)-priority vertex and its color are determined. The algorithm may read all labels in the two-neighborhood of each discovered cluster vertex, caching previous labels, and stop when all boundary edges have been checked. This read-set is exactly the union of those two-neighborhoods, a deterministic function of the realized cluster. Any traversal order based on already revealed priorities or a deterministic enumeration yields the same final set. The queries are adaptive and certified by the transcript; the set is equivariant, and
\[
                     |Q_v|\le |B_2(o)|\,|C(v)|.
\]
Thus its expectation is finite, proving the sufficient direction. Any continuous priority tie can be assigned an arbitrary default on the null set; on the probability-one event of distinct relevant priorities the output and query set are equivariant.

For the free zero-field Ising model on the \(d\)-regular tree, \(d\ge3\), this construction has an exact natural interpretation. The law is the tree broadcast measure with uniform root spin and independent edge agreement bias \(\theta=\tanh\beta\). The Bernoulli divide-and-color construction with \(p=\theta\) and independent fair cluster signs gives this law: on every finite tree, conditional on the parent spin, an open edge copies that spin, whereas a closed edge starts an independent fair spin; subtrees below distinct edges are independent. This equality also follows directly from the free random-cluster representation on a tree, stated in [GP, §8, before Question 8.9]. For any \(\theta\), even when some clusters are infinite, the finite-dimensional laws of the divide-and-color construction agree with the same tree broadcast law; different components cut by a closed edge have independent colors. In particular
\[
          \mathbb E|C(o)|
        =1+\sum_{r\ge1}d(d-1)^{r-1}\theta^r,
\]
which is finite exactly when \((d-1)\theta<1\).

Thus on the regular tree
\[
 \boxed{\quad \text{finite expected equivariant adaptive query count
              for free Ising}\quad\Longleftrightarrow\quad
                       \tanh\beta<(d-1)^{-1}.\quad}            \tag{29}
\]
Necessity of infinite expected *ordinary ball* coding volume for every finitary coding also follows when \((d-1)\theta\ge1\) by (17) and (5), with no assumption about an adaptive algorithm separate from the standard determining-radius coding. The sufficiency in (29) is about queried labels rather than the full enclosing metric ball: the cluster diameter can make the latter much larger than the list of labels actually inspected, so we do not assert finite expected metric-ball volume throughout the whole uniqueness range. Nor does the impossibility of finite mean queries resolve whether any almost surely finite coding with infinite mean exists in the strict intermediate regime. The known recent theorem of OpenAI concerning the FIID threshold \(\theta\le(d-1)^{-1/2}\) is an existence result for measurable factors, not for finite adaptive query counts. Our necessary moment distinction in that full intermediate interval is compatible with it.

## 7. Attribution and scope

[GP] Pál Galicza and Gábor Pete, *Sparse reconstruction in spin systems II: Ising and other factor of IID measures*, Probability Theory and Related Fields 195 (2026), 1359–1454, [DOI 10.1007/s00440-025-01395-4](https://link.springer.com/article/10.1007/s00440-025-01395-4), [arXiv:2406.09232](https://arxiv.org/abs/2406.09232). Actual Definition 4.1 includes certification of the coding radius by its input ball; Theorem 1.9(1), Proposition 4.3 assume the doubled-radius volume; Lemma 4.4 assumes the same for subset covariances; Theorem 1.9(2) and §4.3 treat variance-nondegenerate magnetization, with varying-target and finite-approximation distinctions; Theorem 4.8 gives the finite-product randomized-output revealment estimate used in (25), and (4.11)–(4.12) use it for low-degree approximants. Our coupling and ordinary-volume error estimate are replacements for the doubled-radius condition; we credit the finite-degree strategy and preserve the nondegeneracy condition rather than claiming a result for arbitrary varying functions.

[VBS] J. van den Berg and J. E. Steif, *On the existence and non-existence of finitary codings for a class of random fields*, Ann. Probab. 27 (1999), 1501–1522. [Actual author preprint](https://ir.cwi.nl/pub/4614/04614D.pdf), Theorem 4.3, pp. 21–22 in that version, explicitly credited there as a result jointly obtained with Yuval Peres. Their critical-lattice Ising obstruction uses that a finite expected coding volume implies finite susceptibility: their proof bounds the covariance through coding lengths at least half the separation, summing with polynomial growth on \(\mathbb Z^d\). Our absolute covariance bound (5) and equal incoming-ball count (17) give a version on all transitive graphs, including exponential growth, with no radius doubling. This classical lattice principle is an antecedent, not a new discovery here.

[HS] F. den Hollander and J. E. Steif, *On the equivalence of certain ergodic properties for Gibbs states*, Ergodic Theory Dynam. Systems 20 (2000), 231–239, [actual author PDF](https://pure.tue.nl/ws/files/4332125/506143.pdf). Their Gibbs-state equivalence of the \(K\)-property and full-tail triviality under specified summable interactions is part of the broader prior literature cited by [GP]. J. E. Steif, *The \(T,T^{-1}\)-process, finitary codings and weak Bernoulli*, 2001, also addresses finite-expected-volume implications for weak Bernoulli properties in higher-dimensional lattice fields; we credit this antecedent rather than claim a first such implication on lattices. The quantitative adaptive incoming/outgoing estimate, ordinary volume on arbitrary transitive graphs, and explicit local-to-global sparse observation and additive bounds are the scope studied here.

[SS] Oded Schramm and Jeffrey E. Steif, *Quantitative noise sensitivity and exceptional times for percolation*, Ann. Math. 171 (2010), 619–672, Theorem 1.8. We use the product-space randomized-function version stated by [GP, Theorem 4.8], not a new proof of the classical revealment inequality.

[H] Zixuan He, *Sparse information, coding volume and finite approximations of the invariant tree matching*, [WRS-P002042 v1](https://worldresearchstate.com/research/papers/WRS-P002042/v/1/paper.pdf). Actual Theorem 2 proves for every equivariant finitary coding of a perfect matching on a \(d\)-regular tree a reciprocal-sphere lower tail \(\Pr(R(o)\ge r)\ge c(d-1)^{-r}\) for all sufficiently large \(r\), by a one-site input refresh and the two changed vertices per large sphere on an alternating disagreement path. Thus [GP, Question 8.13(d)] was already resolved there, more strongly than the ordinary-tail obstruction following from (17). His Theorem 1 also resolves both matching-specific interpretations of Question 8.13(a), with the exact permanently-observed singleton distinction, and Theorem 3 constructs the matching approximation in part (b). We do not claim any of those matching-specific results as new. Our stopped-set refresh generalizes beyond this specific rigid matching process and gives quantitative bounds for arbitrary factors with finite query budgets.

[S] Blake Stone, *Bernoulli sparse-tail triviality of factors of iid on every sofic transitive graph: a quantitative information-packing theorem*, January 1, 2027, [immutable source](https://github.com/blakestone-x/math/blob/42be6572e3d811daea117a3fee90ba8377390e0e/Probability/Szegedy-GaliczaPete-SparseTailConjecture-BernoulliHalf-AllSoficTransitiveGraphs-ExactInformationPacking-20270101/paper.md). That theorem has no finitary or moment assumptions, but assumes the graph admits finite Benjamini–Schramm approximations. This paper trades finite expected query budgets for a different geometry-free positive theorem and also treats ordinary tail and arbitrary masks.

[N] Blake Stone, *Sparse tails on nonunimodular graphs: a binary exponentially finitary counterexample to Szegedy's conjecture*, January 1, 2027, companion published counterexample. This is the exact two-label-but-infinite-ball-volume and infinite incoming-query-count example discussed in §4. [Immutable corrected source](https://github.com/blakestone-x/math/blob/42be6572e3d811daea117a3fee90ba8377390e0e/Probability/Szegedy-GaliczaPete-NonunimodularSparseTailConjecture-Counterexample-BernoulliAndDeterministic-GrandfatherGraph-20270101/paper.md).

[O] OpenAI, *The sharp factor-of-IID threshold for the free Ising model on regular trees*, September 26, 2026, [primary repository](https://github.com/openai/math/tree/main/preprints/The-sharp-factor-of-IID-threshold-for-the-free-Ising-model-on-regular-trees-September-26-2026). The announced theorem concerns the measurable FIID range including the reconstruction threshold; finitary coding and coding-radius bounds are explicitly outside its scope. No claim of proving that theorem is made.

The exact source and scoped search checks on January 1, 2027 included the current GP publication, VBS author preprint, He actual PDF, direct current searches for ordinary versus doubled expected coding-ball volume and tail triviality, nonamenable finite query susceptibility, and finitary recoloring/percolation. WRS catalog (14,045 entries) included the exact *matching-specific* [H], now credited, not this general adaptive-refresh theorem; the AIRR catalog (5,205 entries) did not supply a matching general result. Direct untruncated own-repository category trees found the adjacent existing Ising covariance-operator theorem (December 25, 2026), which concerns sparse reconstruction of finite-dimensional zero-field ferromagnetic Ising marginals, not the finitary coding-volume obstruction or the general adaptive-query mixing estimates. The two current companions [S] and [N] are likewise distinct and credited. No exhaustive priority assertion, finite-model arbitrary-varying-target conclusion, or matching-specific priority is made. Three independent internal cold mathematical reconstructions passed, including the stopped transcript and fresh-side query argument, finite-volume tail and covariance identities, weighted additive truncation and randomized revealment, and divide-and-color susceptibility threshold. The source statement and preceding scope were checked separately.
