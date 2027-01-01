# Every finite pattern of exponent-product shifted fiber counts has positive density in every arithmetic progression

January 1, 2027

## Abstract

The recently established solution of Erdős's 1979 exponent-product shift question proves that every individual preimage multiplicity has positive natural density, and identifies the joint stationary profinite law of the counts at finitely many shifted output integers. We strengthen the support statement: every arbitrary finite vector of nonnegative integer multiplicities has positive natural density, even when the output starting point is required to belong to any fixed arithmetic progression. The construction assigns all possible nearby source integers individual large-prime valuation constraints, and leaves the unforced primes to maintain simultaneous squarefreeness at the designated sources. A two-scale conditional moment estimate excludes all distant additional preimages while keeping the probability of the prescribed pattern positive. The earlier individual-multiplicity theorem and joint convergence are imported and credited; no first resolution of Erdős's original one-coordinate question is claimed.

## 1. Definitions, precise prior, and new statement

For a positive integer \(n=\prod_{p\mid n}p^{a_p}\), let
\[
d_0(n)=\prod_{p\mid n}a_p,\qquad d_0(1)=1.
\]
The shifted fiber count is the integer
\[
R(m)=\#\{n\ge1:n+d_0(n)=m\},\qquad R(m)=0\ \ (m\le0).
\]
The function \(d_0\) is the product of positive prime exponents, not the usual divisor-counting function. In the 1979 paper *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), 71–80, Erdős asked in the last paragraph of printed p. 80 whether the sets on which \(R(m)=i\) have natural densities \(\beta_i\), whether the densities sum to one, and explicitly left their strict positivity uncertain. Actual author PDF https://www.renyi.hu/~p_erdos/1979-23.pdf, printed p. 80.

The preceding paper [P] completely settles that question, proving \(\beta_i>0\) for every \(i\ge0\), all moments, effective rational approximations, and the entire stationary joint limiting law at finite collections of shifts. Its Theorem 2 gives joint convergence, but does not assert strict positivity of all joint count vectors. The positivity proof in its §§3–4 treats one output integer at a time. We make no priority claim on those results and use its established law in full.

Precisely, if \(Z=(Z_p)_p\) is Haar-uniform in the product \(\prod_p \mathbb Z_p\) of \(p\)-adic integers, define
\[
F(a)=\max(1,a),\qquad
D_Z(u)=\prod_p F(v_p(Z_p+u)),\quad u\in\mathbb Z,
\]
where \(v_p\) is the usual nonnegative \(p\)-adic valuation. Almost surely every indicated valuation is finite and only finitely many factors differ from one for each \(u\): use \(\Pr(p^2\mid Z_p+u)=p^{-2}\), the first Borel–Cantelli lemma, and a countable union over integer \(u\). Then the joint limiting fiber process of [P, Theorem 2] is
\[
\mathcal R_j(Z)=\sum_{u<j}1_{\{D_Z(u)=j-u\}},\qquad j\in\mathbb Z.                 \tag{1}
\]
The correspondence is \(n=m+u\) for the output integer \(m+j\); positive displacement forces \(u<j\). All the \(\mathcal R_j\) are finite almost surely, by [P] or simply by Tonelli, since \(\mathbb E\mathcal R_j=\sum_{k\ge1}\Pr(D_Z(0)=k)=1\).

**Theorem (full finite-pattern support in each progression).** Let \(J\subset\mathbb Z\) be any nonempty finite set of distinct integer output offsets. For every vector \((c_j)_{j\in J}\in\mathbb Z_{\ge0}^{J}\), every integer \(a\), and every positive integer \(Q\), the set
\[
\mathcal S=\{m\ge1:m\equiv a\pmod Q,\ R(m+j)=c_j\text{ for all }j\in J\}       \tag{2}
\]
has strictly positive ordinary natural density. Its density is
\[
 d(\mathcal S)=\frac1Q
        \Pr\big(\mathcal R_j(Z)=c_j\text{ for all }j\in J\mid Z\equiv a\pmod Q\big)>0. \tag{3}
\]
Here \(Z\equiv a\pmod Q\) denotes the corresponding finite cylinder in the profinite space; it has Haar probability \(1/Q\). In particular, the stationary limiting preimage-count process has full support on the entire product space \(\mathbb Z_{\ge0}^{\mathbb Z}\) with its discrete-coordinate product topology, even after conditioning on any fixed congruence cylinder. The proof supplies a positive, effective (not sharp) lower bound in each case.

The assertion is stronger than existence of the finite-dimensional law, or positivity of individual marginals, because a stationary process can have full one-dimensional support and still prohibit many joint patterns. We do not assert independence, mixing, or a lower bound uniform in the pattern size or progression modulus.

## 2. Conditional moment estimates

We recall the uniform moments from [P, Eq. (5)–(7)]. For every positive integer \(s\),
\[
C_s=\mathbb E D_Z(u)^s
=\prod_p\left(1+\sum_{b\ge2}\frac{b^s-(b-1)^s}{p^b}\right)<\infty,              \tag{4}
\]
independently of \(u\), and
\[
\frac1X\sum_{1\le n\le X}d_0(n)^s\le C_s\qquad(X\text{ a positive integer}).    \tag{5}
\]
For clarity, these bounds are established in [P] by the nonnegative multiplicative divisor expansion of \(d_0^s\), whose factor at \(p^b\), \(b\ge2\), is \(b^s-(b-1)^s\), while the factor at \(p\) is zero. The local sums in (4) are \(1+O_s(p^{-2})\) and the arithmetic mean bound follows by summing \(\lfloor X/d\rfloor\) in that expansion. The constants are effective; for example the sum of the local positive terms is bounded by \(p^{-2}\sum_{b\ge2}(b^s-(b-1)^s)2^{2-b}\).

We need uniformity after finite conditioning. Suppose a \(p\)-adic coordinate has been conditioned to one residue modulo \(p^b\), \(b\ge1\). At any integer offset \(u\), its valuation \(v_p(Z_p+u)\) is either a deterministic integer less than \(b\), or \(b+G_p\), where \(G_p\) is geometric on the nonnegative integers with \(\Pr(G_p\ge h)=p^{-h}\), \(h\ge0\). Indeed if the offset residue is nonzero modulo \(p^b\), its valuation is determined; otherwise the quotient by \(p^b\) is a translation of a Haar-uniform \(p\)-adic coordinate. Thus its conditional \(F\)-moment of order \(s\) is bounded by
\[
L_{b,s}:=\mathbb E (1+b+G_2)^s<\infty,                                        \tag{6}
\]
uniformly in \(p\), the specified residue, and \(u\), since \(G_p\) is stochastically dominated by \(G_2\). Each \(L_{b,s}\) is effective by a convergent polynomial-times-geometric series. All independent coordinates remain independent when each is restricted to a specified residue ball.

Write \(Q=\prod_{p\mid Q}p^{b_p}\), with empty product allowed for \(Q=1\), and let \(E_0=\{Z\equiv a\pmod Q\}\). Under this conditioning, all primes not dividing \(Q\) retain their original Haar distributions. In particular if any finite subset of these unrestricted primes is omitted from the product \(D_Z(u)\), then the remaining product has conditional \(s\)-th moment at most
\[
C_{Q,s}:=C_s\prod_{p\mid Q} L_{b_p,s},                                        \tag{7}
\]
uniformly in \(u\) and the omitted subset, since all local factors are at least one. This estimate is only for the product excluding the omitted primes, without any constraints at those primes.

If, in addition to \(E_0\), finitely many distinct primes \(q_v\nmid Q\) are conditioned each modulo \(q_v^{e_v+1}\), then by the same reasoning the *entire* conditional moment is bounded by
\[
C_{Q,s}\prod_v L_{e_v+1,s},                                                   \tag{8}
\]
uniformly in the numerical values of the primes \(q_v\) and the tested offset \(u\), for a fixed finite list of exponents \(e_v\). This is an upper bound on one-offset moments only. We never assume independence of different offsets at any prime.

## 3. Simultaneous patterns and a squarefree residual event

Fix the prescribed output offsets and counts. Write \(j_-=\min J\), \(j_+=\max J\), and \(r=\sum_{j\in J}c_j\). For each output \(j\), choose \(c_j\) distinct designated integer source offsets \(u\), all less than \(j_- -1\), with all the chosen offsets mutually distinct across the different outputs. We also require the following two congruence properties.

For every prime \(p\mid Q\), require all designated offsets to satisfy \(u\equiv1-a\pmod p\). For every prime \(p\) with \(p^2\le r\), require that the designated offsets be congruent to one another modulo \(p^2\). These two finite sets of requirements are jointly possible: use \(u\equiv1-a\pmod{p^2}\) if a prime occurs in both, use \(u\equiv1-a\pmod p\) if it occurs only in the first, and use \(u\equiv0\pmod{p^2}\) if it occurs only in the second. The Chinese remainder theorem supplies an arithmetic progression of offsets satisfying all of them, from which we can choose the finite list arbitrarily far to the left. If \(r=0\), the list is empty and no offset congruence constraints are needed.

Let \(U_*\) be this list, and for each \(u\in U_*\) let \(j(u)\) be its assigned output. The desired positive displacement at this source is
\[
e_u=j(u)-u\ge2.                                                              \tag{9}
\]
The lower bound two follows from the choice \(u<j_- -1\).

For the residual squarefreeness of these sources, consider first just the progression conditioning \(E_0\). At primes \(p\mid Q\), all \(Z_p+u\), \(u\in U_*\), are nonzero modulo \(p\), since their residue is \(a+u\equiv1\pmod p\). They make no nonunit contribution to the products in (1). For \(p\nmid Q\), the event that all \(Z_p+u\) have valuation at most one omits \(s_p=\#\{u\bmod p^2:u\in U_*\}\) distinct residue classes modulo \(p^2\). We have \(s_p=1\) if \(r>0\) and \(p^2\le r\), whereas \(s_p\le r<p^2\) otherwise. Hence every factor \(1-s_p/p^2\) is strictly positive, and their product
\[
\vartheta=\prod_{p\nmid Q}(1-s_p/p^2)>0                                      \tag{10}
\]
is positive by \(\sum_p s_p/p^2<\infty\). For \(r=0\), take \(s_p=0\) and \(\vartheta=1\). The product is the actual simultaneous squarefree probability under \(E_0\), by independence across primes, without independence of sources at the same prime. An effective positive lower bound is obtained by computing factors up to any \(p_0>\max(2,\sqrt{2r})\), then using \(\log(1-x)\ge-2x\) for \(x\le1/2\) and bounding the remaining reciprocal-square tail by a sum over all integers. In particular \(\vartheta\) depends only on the finite designated offsets and the progression, not on later cutoffs.

Now choose a sufficiently large integer \(T\) that contains every designated source in the finite offset interval
\[
I_T=\{u\in\mathbb Z:-T\le u<j_+\}.
\]
Also require \(T>2+2\max_{j\in J}|j|\). For each nondesignated \(u\in I_T\setminus U_*\), prescribe the exponent
\[
e_u=1+j_+-u\ge2.                                                            \tag{11}
\]
Thus if \(D_Z(u)\ge e_u\), the source's output is strictly above every \(m+j\) under consideration.

Fix the moment order \(s=2\). Enlarge \(T\) so much that
\[
C_{Q,2}\sum_{j\in J}\sum_{u<-T}(j-u)^{-2}<\frac{\vartheta}{4}.                 \tag{12}
\]
This is possible because all terms have positive denominators and their total tends to zero as \(T\to\infty\), uniformly over the fixed finite set \(J\). Take \(T\) fixed from now on. The complete list of exponents \(e_u\), \(u\in I_T\), is fixed; some may be large but are finite positive integers.

Choose a large integer \(P>2\max(T,|j_+|,|j_-|)+10\), and a distinct prime \(q_u>P\) for each \(u\in I_T\), avoiding the finite divisors of \(Q\). Such primes exist by Euclid's theorem. At each of these primes impose the extra residue
\[
Z_{q_u}\equiv -u+q_u^{e_u}\pmod {q_u^{e_u+1}}.                               \tag{13}
\]
Let \(E\) be the intersection of all these residue conditions with \(E_0\). It has strictly positive Haar probability
\[
\Pr(E)=Q^{-1}\prod_{u\in I_T}q_u^{-(e_u+1)}.                                 \tag{14}
\]
Conditioning on \(E\) leaves all primes not dividing \(Q\) and not among the \(q_u\) Haar-uniform; all prime coordinates remain independent as before.

At each forced prime \(q_v\), the valuation at its intended source \(v\) is exactly \(e_v\). For any other source \(u\in I_T\), it is zero: reduce the residue \(Z_{q_v}+u\) modulo \(q_v\), obtaining \(u-v\), a nonzero integer of magnitude strictly less than \(q_v\), by the choice of \(P\). Thus the new primes do not interfere with one another inside the finite controlled window.

Let \(G\) be the event that for all \(u\in U_*\), every unforced prime \(p\nmid Q\), \(p\notin\{q_v:v\in I_T\}\), has \(v_p(Z_p+u)\le1\). Because these prime coordinates retain their unrestricted distributions, its conditional probability is the product (10) with the forced-prime factors removed, and therefore
\[
\Pr(G\mid E)\ge\vartheta.                                                     \tag{15}
\]
In particular no conditions on unwanted offsets at the unforced primes are needed.

On \(E\cap G\), for every designated \(u\), the AP-prime valuations vanish, the forced prime \(q_u\) contributes \(e_u\), all other forced primes contribute one, and every unforced prime contributes one. Consequently \(D_Z(u)=e_u\), giving exactly its intended output \(j(u)\) and no other. Each nondesignated \(u\in I_T\) instead has \(D_Z(u)\ge e_u=1+j_+-u\) irrespective of the unforced prime values. It therefore contributes to none of the prescribed outputs. All \(u\ge j_+\) cannot contribute because the displacement is positive. Thus, subject to excluding additional sources with \(u<-T\), precisely the desired vector has already been forced.

## 4. Uniform exclusion of the entire distant tail

A source \(u<-T\) can add an unwanted preimage to \(j\in J\) only if \(D_Z(u)=j-u\). We split these sources at \(-P/2\), and condition throughout on the full CRT cylinder \(E\), not on the extra squarefree event \(G\). This avoids any requirement to understand the conditional dependence caused by \(G\).

First consider \(-P/2<u<-T\). Every other forced source \(v\in I_T\) satisfies
\[
0<|u-v|<P,
\]
because \(u<-T\le v\) and \(|v|\le \max(T,|j_+|)<P/2\). All forced primes satisfy \(q_v>P\); by reducing modulo \(q_v\) exactly as in §3, none divides \(Z_{q_v}+u\). Thus all those prime factors in \(D_Z(u)\) are identically one on \(E\). The remaining coordinates have the same distributions as under \(E_0\), with the forced primes omitted. Equation (7) gives
\[
\mathbb E[D_Z(u)^2\mid E]\le C_{Q,2}
 \qquad(-P/2<u<-T).
\]
Markov's inequality and (12) show that the conditional probability of an unwanted hit from any source in this intermediate region, at any specified output, is less than \(\vartheta/4\).

For the remaining sources \(u\le-P/2\), the proximity argument is not asserted. Use the full conditional moment bound (8), with the complete finite exponent list \(e_v\), \(v\in I_T\). This gives
\[
\mathbb E[D_Z(u)^2\mid E]\le C^*,
\quad C^*=C_{Q,2}\prod_{v\in I_T}L_{e_v+1,2},                                \tag{16}
\]
for every \(u\), uniformly in \(P\) and the particular primes \(q_v\). Crucially \(T\), and hence every exponent in \(C^*\), was fixed before choosing \(P\). Since \(C^*\) is finite and independent of \(P\), choose \(P\) still larger, *before selecting the primes in* (13), so that
\[
C^*\sum_{j\in J}\sum_{u\le-P/2}(j-u)^{-2}<\frac{\vartheta}{4}.                 \tag{17}
\]
Such a choice is possible by convergence of the reciprocal-square tails, and by the earlier bound on \(P\) all denominators here are positive. Markov and the union bound show that the probability of any unwanted contribution from this far region, conditional on \(E\), is below \(\vartheta/4\).

In particular the conditional probability of any undesired additional preimage outside the controlled window is at most \(\vartheta/2\). Intersecting with \(G\) using the elementary union bound, with no independence between \(G\) and the tail events, we obtain
\[
\Pr\big(\mathcal R_j(Z)=c_j\ \forall j\in J\mid E\big)
 \ge \Pr(G\mid E)-\Pr(\text{some tail hit}\mid E)
 \ge\frac{\vartheta}{2}>0.                                                   \tag{18}
\]
Combining (18) with (14) gives the positive Haar probability within the original progression cylinder \(E_0\). Equivalently
\[
\Pr\big(\mathcal R_j(Z)=c_j\ \forall j\in J,\ Z\equiv a\pmod Q\big)
\ge\frac{\vartheta}{2Q}\prod_{v\in I_T}q_v^{-(e_v+1)}.                          \tag{19}
\]
Every constant and choice can be bounded effectively by (4), (6), (10), (12), (17), and elementary search for sufficiently large primes. In particular this also proves the result when all prescribed counts vanish: then \(G\) is vacuous, \(\vartheta=1\), and the construction forces every nearby source not to land in any of the chosen output sites.

The conditioning is on a finite cylinder only, with the far-prime tail controlled relative to that cylinder itself. This is why a potentially tiny cylinder probability in (14) causes no error in the positivity argument.

## 5. Passage to natural density in a fixed progression

For completeness we justify (3) without silently exchanging a growing congruence modulus and an arithmetic limit. The stationary law in [P, Theorem 2] already gives joint unconditional convergence via finite residue approximation; we use the same proof with one additional fixed congruence restriction.

For integer \(m\) and each \(j\in J\), truncate its fiber sum to displacements \(1\le k\le K\), keeping the true arithmetic restriction \(m+j-k\ge1\). The probability of any omitted hit among these finitely many output coordinates, when \(m\) is uniform on \(1,\ldots,X\), is at most
\[
\sum_{j\in J}\sum_{k>K} C_2(1+\max(0,j)/X)k^{-2},                             \tag{20}
\]
by (5) applied to the arithmetic positive arguments \(m+j-k\) and the union bound. Restricting to a fixed progression \(m\equiv a\pmod Q\) multiplies this bound by at most \(2Q\) for \(X\ge2Q\), since at least \(X/(2Q)\) integers in the range have that residue. Exactly the same unconditional model bound using (4) is multiplied by at most \(Q\) in the conditioned Haar model. Hence the omitted-hit probability in both conditioned laws tends uniformly to zero as \(K\to\infty\) at a fixed \(Q\).

For fixed \(K\), we approximate the finitely many \(d_0(m+j-k)\) by retaining just primes \(p\le Y\) with valuations capped at \(A\ge2\), as in [P, §2]. Any mismatch for a positive source must involve some \(p>Y\) dividing its square, or some \(p\le Y\) with valuation at least \(A+1\). The unconditional density error is at most
\[
 |J|K(1+O_J(1/X))
  \left(\sum_{p>Y}p^{-2}+\sum_{p\le Y}p^{-(A+1)}\right)+O_J(K/X).
\]
This follows by counting multiples in the positive argument range up to \(X+\max(0,j_+)\), and discarding the finitely many nonpositive inputs at the left boundary. The first two sums can be made arbitrarily small by choosing \(Y,A\) large after \(K\) is fixed. Conditioning on the fixed progression again costs at most a factor \(2Q\) for large \(X\); the model calculation is identical by the CRT. The finite approximation depends only on \(m\) modulo \(M=\prod_{p\le Y}p^A\). Uniform integers in the progression have asymptotically uniform residues among its compatible residue classes modulo \(\operatorname{lcm}(Q,M)\), by the elementary count in each fixed residue class. Those same residues are Haar-uniform under \(E_0\).

First take \(X\to\infty\) with \(K,Y,A,Q\) fixed, then the approximation cutoffs to infinity. The preceding tail estimates prove joint convergence in total variation in the fixed progression to the law of \((\mathcal R_j)_{j\in J}\) conditional on \(E_0\). In particular every count-pattern probability converges within that progression. Since its own natural density is \(1/Q\), equation (3) follows. Combining this with (19) proves the theorem and its asserted positive effective lower bound. \(\square\)

## 6. Sources and exact scope

[P] Blake Stone, *Every multiplicity occurs with positive density for Erdős's exponent-product shift*, January 1, 2027, immutable manuscript https://github.com/blakestone-x/math/blob/a0b83c9d3b35b0e8a9ed46ad277cf7a4ded44099/Number-Theory/Erdos-ExponentProductShiftedFibers-FullDensityConjecture-EveryMultiplicityPositive-20270101/paper.md . Theorem 1 establishes the historical full one-dimensional density result including positivity, mean and moments; Theorem 2 establishes the stationary joint law, total-variation convergence and mixed moments; §§3–4 give a different one-output positivity proof. Its §4 also notes conditioning on a fixed arithmetic progression for scalar convergence. All are prior, directly inspected and explicitly imported. In particular the product-coordinate model and ordinary joint convergence, even before adding the AP, are not first results here.

P. Erdős, *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), 71–80, actual https://www.renyi.hu/~p_erdos/1979-23.pdf, printed p. 80. The exact closing shifted-fiber multiplicity question was settled by [P], not by this companion. The new theorem concerns all arbitrary joint multiplicity patterns and all fixed progressions, not the separately mentioned barrier-height distributions, shifted \(\omega,\Omega,\tau,\varphi,\sigma\) fibers, or other historical questions involving those functions.

There is no claim of mixing of this count process. Full support is merely the positivity of every finite cylinder in its output-count coordinates, even conditional on any finite input congruence cylinder; a stationary deterministic factor of a profinite rotation can have this property. No uniform probability lower bound over patterns, growing moduli, or growing output offsets is asserted.

## Internal verification receipt

Frozen mathematical proof awaiting independent cold review. Current exact source scope and own immutable antecedent directly verified. New theorem only joint full pattern support in every fixed arithmetic progression; all scalar positivity and joint existence already in own parent [P].

Final independent audit: root, discovery, and comb each cold HARD on the entire 21,936-byte mathematical manuscript, including the two-stage T-then-P conditional tail control and fixed-progression TV transfer. Prior gate: direct 1979 primary p. 80 and own immutable a0b83c9d3b35b0e8a9ed46ad277cf7a4ded44099; the prior explicitly proves scalar support and joint TV/moments, not the joint full-support theorem in every progression. Live WRS 14,045 and AIRR 5,295 scanned with no exact scoped match; current public searches likewise no exact match. No first scalar density or joint convergence claim. Final frozen for root publication.
