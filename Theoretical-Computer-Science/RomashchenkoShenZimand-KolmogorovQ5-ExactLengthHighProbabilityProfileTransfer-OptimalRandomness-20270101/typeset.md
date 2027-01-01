# Transferring a full Kolmogorov complexity profile with prescribed lengths and optimal randomness

## Abstract
A single distinguished string in a finite tuple can be replaced by any string of approximately the same plain Kolmogorov complexity, preserving every marginal complexity to logarithmic precision. This existential statement is already a consequence of the stochastic relativization theorem of Muchnik and Romashchenko (2010); we do not claim its first resolution. We give a direct, effective, randomized strengthening. Given the complete integer complexity profile of an existing tuple, its coordinate lengths, a target distinguished string, and its exact complexity, a uniform algorithm samples a new tuple of the prescribed auxiliary lengths. For each fixed polynomial failure probability, the complete profile is correct up to a logarithmic error with at least the prescribed probability. The sampler uses the conditional joint complexity of the auxiliary tuple, up to logarithmic error, in unbiased random bits, and its output is uniform on a set of exactly the corresponding power-of-two number of distinct auxiliary tuples. This number of random bits is necessary, to logarithmic precision, for any effective sampler with the same advice. Runtime is unrestricted; the integer advice is not asserted computable from an arbitrary tuple.

## 1. Statement and scope

Use a fixed optimal plain description machine U and fixed computable tuple encodings. Let d≥2 be fixed. For a source tuple z=(z_1,…,z_d) with each coordinate length at most N, set
\[
 a_S=C(z_S)\quad (\varnothing\ne S\subseteq[d]),\qquad
 a=a_{[d]},\quad b=a_{\{1\}},\qquad \ell=\lceil\log_2(N+2)\rceil .
\]
Let x be any target string of length at most N satisfying \(|C(x)-b|\le c_0\ell\). Fix c_0≥0 and A≥1, both integers. There is a single algorithm, depending only on d,c_0,A and U, which, given x, the exact integer c=C(x), N, all the a_S, and the original coordinate lengths, halts for every random tape on these promised inputs and outputs \((x,y_2,\dots,y_d)\) such that

* \(|y_i|=|z_i|\) exactly for every i≥2;
* with probability at least \(1-(N+2)^{-A}\), simultaneously for every nonempty S,
\[
 |C((x,y_2,\dots,y_d)_S)-a_S|\le K\ell;
\]
* the auxiliary output is uniform on exactly \(2^r\) different tuples, where \(r=\max(0,a-b-E\ell)\) for a fixed integer E. The algorithm uses exactly r fresh independent unbiased bits, so
\[
 r=C(z_2,\dots,z_d\mid z_1)+O_{d,U,A,c_0}(\log(N+2)).
\]

The constants are uniform in the strings and N. The conditional complexity identity at the end is the usual plain-complexity chain rule with logarithmic error (all coordinate lengths ≤N). All algorithms below are partial computable on arbitrary input and total on the promised input set. There is no oracle to decide Kolmogorov complexity; the finitely many exact integers in the supplied profile and c are advice of length O_d(log(N+2)). The source strings themselves are not supplied.

Moreover, if a fixed effective algorithm supplied with these same inputs and at most R unbiased random bits has positive probability of achieving an O(log(N+2)) profile error, necessarily
\[
 R\ge a-b-O(\log(N+2)).
\]
Here the constant may also depend on that algorithm and its promised error constant. Consequently our bit budget is optimal up to the precision at which profiles themselves are measured.

## 2. An online capped enumeration

We first record an elementary accounting convention. All fixed-dimensional tuples of nonnegative integers bounded by O_d(N+2) can be encoded in O_d(ell) bits with a self-delimiting header, after which a final index can occupy all remaining bits. The same is true for the source coordinate lengths and complexity profile. The constants of the enumeration algorithms below can be treated as additional self-delimiting integer parameters; their costs are O_d(log(2+D+E+F+G+A+c_0)), independent of N. We choose these constants in the order displayed below, so the requirements on the coefficient of ell are noncircular. Equivalently all enumeration machines can use a fixed interpreter for these integer parameters. Increasing the minimum N to absorb fixed additive terms and treating finitely many smaller N separately yields uniform constants. The explicit finite-exception procedure at the end preserves both the exact bit budget and the exact output cardinality.

Let \(\mathcal T\) be the c.e. set of all d-tuples w of exactly the original coordinate lengths satisfying \(C(w_S)\le a_S\) for every nonempty S. The enumeration uses dovetailing of the finitely bounded program sets, checking all marginal outputs; repeated tuples are suppressed. This is effective given the integer advice, and the enumeration is finite as a set, although its completion time is not decidable. In particular
\[
 |\mathcal T|<2^{a+1},\qquad |\operatorname{pr}_S\mathcal T|<2^{a_S+1}.
\]
For \(S\ne\varnothing\) impose the positive integer cap
\[
 M_S=2^{a-a_S+D\ell}.
\]
Projection gives \(a_S\le a+O_d(1)\), so a sufficiently large D makes every exponent nonnegative. Process the enumeration in order. Retain a tuple if no one of its projection values has already occurred in M_S retained tuples (including S=[d]); discard it otherwise. The resulting c.e. finite set is \(\mathcal T'\). All its fibers over projection S have size ≤M_S.

**The actual source tuple z is retained.** Indeed if rejected, \(z_S\) for some S has been saturated, i.e. appears in M_S retained tuples. For fixed S all saturated projection values are enumerably listable, in saturation order, and their number is at most
\[
 |\mathcal T'|/M_S<2^{a_S-D\ell+1}.
\]
If the right side is ≤1 no saturated value exists; otherwise an index of length at most \(a_S-D\ell+1\), together with the header, describes z_S. This contradicts its exact complexity a_S for D larger than the header coefficient (and for all sufficiently large N when the fixed integer parameters are incorporated). This proof uses only S, the profile and the source lengths; it does not secretly use the unknown source tuple.

Because z belongs to \(\mathcal T'\), describing its enumeration index in \(\mathcal T'\) gives
\[
 |\mathcal T'|\ge 2^{a-B\ell}                                      \tag{1}
\]
for a fixed integer B depending on the chosen D, d and U. This follows from the plain index coding bound \(C(z)\le\lceil\log_2|\mathcal T'|\rceil+O(\ell)\); no knowledge of the final set size is needed to decode the index. Fix B and then E>B+3.

## 3. Finding a good fiber using the target string

Put
\[
 r=\max(0,a-b-E\ell),\qquad L=2^r .
\]
Call a first-coordinate value rich once its fiber in \(\mathcal T'\) reaches L retained tuples. List rich values at the time of their L-th retained tuple, in the deterministic enumeration order. With each rich value freeze its first L distinct records. This enumeration and these frozen lists are computable as they appear, not as completed sets.

If r>0, the total number of retained tuples with nonrich first coordinate is less than \(2^{b+1}L\), at most half the bound (1). If r=0 all nonempty fibers are rich. Each fiber contains at most \(2^{a-b+D\ell}\) retained tuples, so the number of rich values is at least
\[
 \tfrac12\,2^{b-(B+D)\ell}.
\]
There is at least one rich value in all cases since z was retained. Choose F>B+D+3 and F>c_0+2, and define \(h=\max(0,b-F\ell)\). There are at least \(2^h\) rich values. Also h≤c, since c≥b−c_0ell.

Using x and its exact complexity c, recover a canonical shortest U-program p for x by dovetailing all c-bit programs and choosing the first one that halts with output x. We have \(C(p)\ge c-O(1)\), since p computes x. Read the first h bits of p as an integer index j (zero-based, with the empty index denoting zero), and let u be the j-th rich value. Its frozen list is known once it appears. This step is deterministic and halts.

These two strings have logarithmic information distance:
\[
 C(u\mid x)=O(\ell),\qquad C(x\mid u)=O(\ell).                     \tag{2}
\]
For the first assertion supply the integer header and c, then run the procedure. For the converse supply the same header and the last c−h bits of p, enumerate until u appears and recover index j, write it as an h-bit string, append the supplied suffix, and run U. The suffix is O(ell): when h>0, \(c-h\le(c_0+F)\ell\); when h=0, \(b\le F\ell\) gives the same bound. This gives also \(C(u)\ge h-O(\ell)\), or more strongly \(C(u)\ge c-O(\ell)\).

The construction has replaced an arbitrary source first coordinate by a computably chosen equivalent rich coordinate, without any information about the actual auxiliary strings.

## 4. High-probability two-sided profile bound

Choose a fixed integer G later. Mark a retained tuple bad if for any nonempty S
\[
 C(w_S)<a_S-G\ell.
\]
Badness is c.e., and by the caps
\[
 \#\{\text{bad retained tuples}\}
 \le (2^d-1)2^{a-(G-D)\ell}.                                     \tag{3}
\]
Indeed when the right-hand complexity threshold is nonpositive there are no such values; otherwise fewer than \(2^{a_S-G\ell}\) projection values have complexity below it, each with fiber size ≤M_S.

Let \(\epsilon=(N+2)^{-A}\). Call a rich value spoiled if more than \(\epsilon L\) of its frozen records turn out bad. This is again a c.e. predicate, with an integer rational threshold and finite frozen record sets. Distinct rich fibers are disjoint. Consequently the spoiled values can be enumerated without repetition and their number is no greater than
\[
 (2^d-1)2^{a-(G-D)\ell}/(\epsilon L)
 \le (2^d-1)2^{b-(G-D-E-A)\ell}.                                \tag{4}
\]
For the final inequality note \(a-r\le b+E\ell\), even when r=0, and \(\epsilon^{-1}\le2^{A\ell}\).

The target-associated rich value u is not spoiled. If h>0, then (2) and the exact complexity c imply \(C(u)\ge h-O(\ell)=b-(F+O(1))\ell\). But if u were spoiled, its index in the c.e. enumeration of (4) gives a description of length \(b-(G-D-E-A)\ell+O(\ell)\), which is strictly shorter when G is sufficiently large. The overhead of this enumeration includes the encoding of G, growing only O(log G); the lower bound from (2) does not depend on G. If h=0, then \(b\le F\ell\), so taking G still larger makes (4) strictly less than one, and no spoiled value exists. As before all fixed additive constants can be absorbed by choosing a minimum N sufficiently large.

Take exactly r unbiased bits, regard them as a uniform integer in \([0,L)\), take that numbered frozen record of u, and replace its first coordinate by x. Distinct records with the same first coordinate have distinct auxiliary tuples; hence this output is precisely uniform on L distinct auxiliary tuples. With probability at least 1−epsilon the sampled record is not bad. Its marginal complexities are then between \(a_S-G\ell\) and a_S by construction. Replacing u by x changes all marginal complexities involving the first coordinate by at most O(ell), by (2), using self-delimiting advice of logarithmic length. All other marginals are unchanged. This proves the stated simultaneous profile bound.

**Finite exceptions and exact bit budget.** The preceding choice of constants gives an N_0 such that the proof holds whenever N≥N_0, and E is now fixed. For each smaller N run a deterministic finite procedure enumerating all possible tuples of the prescribed auxiliary lengths lexicographically and choose the first L of them, where L=2^{max(0,a-b-Eell)}. Increase E initially, if necessary, to ensure \(a-b\le\sum_{i=2}^d|z_i|+E\ell\) on all inputs; this follows uniformly by concatenating a shortest first-coordinate description and literal auxiliary coordinates with an O_d(ell)-bit header. Thus L is never greater than the number of possible auxiliary tuples. (For small N one need not increase E again.) Sample uniformly using r bits. There are finitely many possibilities for source and target of lengths less than N_0, so a single larger K makes every sample satisfy the desired profile bound. The exceptional threshold N_0 and K are finite constants depending only on the fixed parameters and machine, not additional input. This procedure permits all claims, including exact uniform cardinality, without any circular treatment of fixed integer overheads.

## 5. Optimal number of random bits

Consider any fixed algorithm with the same advice and target x. Suppose for some random tape of length at most R it outputs a tuple with full complexity \(a+O(\ell)\). Its description consists of a shortest description of x, the integer advice encoded using O(ell) bits, and the random tape. A delimiter for the description length of x costs O(ell); the final tape need not have a delimiter. The fixed algorithm then runs on those inputs and tape. Thus
\[
 a-O(\ell)\le C(x,y_2,\dots,y_d)\le c+R+O(\ell)
 \le b+R+O(\ell).
\]
This lower bound requires only a single successful tape, and no assumptions about the runtime, uniformity of the output distribution, or success probability beyond positivity. It also explains why a deterministic uniformly computable witness from this advice is impossible whenever \(a-b\) greatly exceeds log N. Our sampler attains the lower bound to logarithmic precision.

The same profile transfer automatically preserves the derived conditional complexity and mutual information entries up to logarithmic error, using the usual plain-complexity chain rule. It does not assert polynomial-time sampling, a computable method to acquire the exact advice, or transfer for multiple arbitrary distinguished coordinates.

## 6. Historical context and direct prior

Romashchenko, Shen and Zimand, *27 Open Problems in Kolmogorov Complexity*, arXiv:2203.15109, Question 5, asks whether the possible extension profiles with one fixed distinguished string depend only on its complexity, to logarithmic accuracy. https://arxiv.org/abs/2203.15109

This existential statement follows from Muchnik and Romashchenko, *Stability of Properties of Kolmogorov Complexity under Relativization*, Problems of Information Transmission 46 (2010), DOI 10.1134/S0032946010010059, Theorems 4 and 5 and the observation immediately after Theorem 5. Actual author PDF: https://users.mccme.ru/anromash/ps/itp2010.pdf . Their stochastic-anchor theorem allows an existential extension profile to be transported to or from conditioning on an independent finite oracle. To see the implication for one distinguished string, replace each of two anchors by equivalent shortest descriptions, which are incompressible and stochastic, and make their lengths equal at logarithmic cost by truncation. For independent equal-length descriptions p,q, their XOR b is individually independent of each to logarithmic precision; relative to b the descriptions are intercomputable. Theorem 4 adds b without changing the existential profile, and Theorem 5 removes it on the other stochastic anchor. If the two descriptions are not mutually independent, use an intermediate incompressible string independently chosen relative to both, and apply the preceding argument twice. Replacing equivalent shortest descriptions by the anchors changes complexities only logarithmically. Their proof already uses finite sets with controlled combinatorial entropies and bounds auxiliary description lengths, so neither the existential result nor bounded-length witnesses in that ordinary sense are new claims here. The present strengthening is the direct uniform sampler from logarithmic integer advice preserving the original auxiliary lengths exactly, with configurable high-probability full-profile guarantee, exactly uniform finite output and matching logarithmic-order optimal randomness. Its proof uses only c.e. enumeration, elementary projection counting, and shortest-description equivalence.

A current source search found Tolga Topal, SSRN 6985018 (June 2026), treating one auxiliary string; we make no claim to priority for that special case. The 2010 stochastic result is the stronger direct antecedent for the general existential statement.

Internal audit: the root and two independent internal mathematical reviewers reconstructed the complete argument. The 2010 antecedent was independently checked in its actual author PDF; current searches and raw research-catalogue screens found no matching constructive strengthening. Historical existential implication is explicitly credited and not claimed as a new solution. No external peer review or formal verification is asserted.
