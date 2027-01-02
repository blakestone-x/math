# Generic complete eigenstructures and sign characteristics of rank-bounded Hermitian matrix polynomials of every grade

Blake Stone — January 2, 2027.

## Abstract

We classify the generic complete eigenstructures of complex Hermitian-coefficient matrix polynomials of fixed grade and bounded normal rank strictly below their size. For each possible sum a of the balanced common minimal-index lists, there are exactly L=rd−2a simple finite real eigenvalues, no infinite divisors, and the possible positive crossing-sign counts are precisely L/2 in even grade, and all counts c with |2c−L|≤r in odd grade. These bundles are nonempty, relatively open, and their Euclidean closures form a nonredundant cover. We additionally give an exact classification with the real eigenvalues put in increasing order: the sign word is feasible precisely when its cumulative inertia walk fits inside the interval [0,r] with the appropriate endpoint condition. Every such word is realizable at arbitrary prescribed distinct real locations. The proof combines the established singular Hermitian pencil generic theorem and odd-grade structured block Kronecker local reduction with an exact infinity-preserving grade-lowering argument, local rank-one Hermitian sign persistence, and a balanced binary-lane decomposition of inertia walks.

## 1. Setting and main theorem

For a polynomial matrix X, write X*(λ) for coefficientwise conjugate transpose; at a real value t its value equals X(t)* in the ordinary matrix sense. Hermitian means P*=P. Let

    H(d,n,r) = { P(λ)=Σ_{j=0}^d A_j λ^j : A_j=A_j*, nrank P≤r },

where grade d≥2 permits A_d=0, n≥2, 1≤r<n. The case r=0 is the singleton zero polynomial. Normal rank is over C(λ). The topology is the Euclidean real topology of Hermitian coefficient tuples. This rank-bounded set is closed by vanishing of coefficients of all (r+1)-minors.

Finite elementary divisors come from polynomial Smith form; infinite ones from rev_d P(λ)=λ^d P(1/λ) at zero. Right and left minimal-index lists agree by Hermitian symmetry (coefficient conjugation preserves polynomial degrees). We use the classical index-sum theorem [IS]:

    total degree of finite and infinite elementary divisors
        + 2 Σ common minimal indices = rd                 (1)

when the normal rank is r. A simple real finite elementary divisor is a single linear elementary divisor at that eigenvalue, and no other nonunit divisor vanishes there. For such an eigenvalue α, the sign is + or − according as the unique crossing nonzero Hermitian eigenvalue changes from negative to positive or the reverse as t passes α. This is the standard sign characteristic for a simple real root, with scalar block λ−α positive; see [H, Theorem 2.1 and its following conventions]. In §3 we verify this convention directly using local Hermitian Schur elimination.

Put m=n−r. For each integer a with 0≤a≤⌊rd/2⌋ let E_a be the balanced list of length m and sum a, that is, writing a=mq+s, 0≤s<m, it consists of m−s copies of q and s copies of q+1. Set L=rd−2a. Define B(a,c) to consist of those P of normal rank r whose two minimal-index lists equal E_a, with exactly L distinct simple finite real eigenvalues, no other finite or infinite divisors, and c positive versus L−c negative signs.

**Theorem 1.** The complete generic bundle list comprises precisely B(a,c) for

* even d: c=L/2;
* odd d: 0≤c≤L and |2c−L|≤r.

Every listed bundle is nonempty and relatively open in H(d,n,r). Their Euclidean closures cover H(d,n,r); no listed bundle intersects the closure of a different listed bundle. Thus their union is relatively open and dense and the cover is nonredundant. There are rd/2+1 bundles for even d. For odd d the exact number is Σ_{a=0}^{⌊rd/2⌋}(min(r,rd−2a)+1), since r and L have the same parity.

We follow the actual source [H, §2] convention for a Hermitian bundle: one may associate distinct finite eigenvalues in any order, preserving the elementary-divisor sizes and signs attached to the associated eigenvalues. Consequently for simple real roots the sign counts, not necessarily their sorted order, specify that bundle. This is explicit in [H, Theorem 5.1], which labels its generic singular pencil bundles by exactly the number of positive signs. The next result retains the sorted order as well.

**Theorem 2 (exact ordered signs and endpoint inertia).** Fix a parameter a, eigenvalue locations α_1<⋯<α_L in R, and signs ε_j∈{−1,+1}. Fix an integer b, 0≤b≤r. There exists P with normal rank r, lists E_a, precisely these simple eigenvalues/signs, no infinity, and positive inertia b for all sufficiently negative real arguments if and only if

    0≤ b+Σ_{j≤i} ε_j ≤r  for every i=0,…,L;       (2)
    b+Σ_{j=1}^L ε_j = b       if d even,
                       = r−b  if d odd.            (3)

For L=0 the word is empty. The parameter a still ranges as in Theorem 1, and equations (2)–(3) include all restrictions. In particular the possible counts in Theorem 1 follow by forgetting the sorted order and endpoint inertia.

We do not assert a new irreducible-component classification; these are Euclidean generic complete-eigenstructure bundles and the exact finer sign feasibility. Their proof uses established Hermitian pencil and minimal-basis results with precise citations. The canonical problem SP-36 [NLA] requests exactly the higher-grade rank-bounded generic Hermitian classification including signs and minimal indices.

## 2. The established structured local reduction, including signs

Let D=2h+1 be an odd grade, and Q(λ)=Σ_{j=0}^D C_j λ^j Hermitian. The following explicit block Kronecker template is a specialization of [BK, Definition 5.1 and Theorem 5.3] with Möbius matrix I_2 and coefficient adjoint. Write Λ(λ)=[λ^h I,…,λ I,I]^T, and let K be the h by h+1 block pencil with −I on its diagonal and λI on its superdiagonal, all identity blocks of order n. Then KΛ=0. Let M be the diagonal block pencil whose i-th diagonal block, i=1,…,h+1, is

    C_{2(h+1−i)}+λ C_{2(h+1−i)+1}.

Thus Λ* M Λ=Q. Set

    F_Q = [[M,K*],[K,0]].                           (4)

This is Hermitian. By [BK, Theorem 5.3] it is a strong linearization whose size is nD, normal rank n(D−1)+nrank Q, and whose left/right minimal indices are those of Q increased by h. The finite and infinite elementary divisors coincide with Q. This holds for singular Q and a zero highest-grade coefficient.

More importantly, by [BK, Theorem 6.13] and its construction (6.4)–(6.6), every sufficiently small Hermitian pencil perturbation F_Q+ΔF is constant *-congruent to a perturbed Hermitian strong block minimal bases pencil

    F̃ = [[M̃,K̃*],[K̃,0]],

where K̃ is a minimal basis with row degree one, with a dual column basis Λ̃ of column degree h, and Q̃=Λ̃* M̃ Λ̃ tends to Q as ΔF→0. The grade is still D, this is a strong linearization of Q̃ with exactly the same shift h, and the theorem provides a coefficient norm bound. The fact that the local reduction is a *-congruence to this perturbed body and dual bases (not merely an abstract strict equivalence) follows from its first two steps and equation (6.6). We use this established local theorem, not a new backward-stability result. The division by ||Q|| in its displayed relative bound is harmless for the nonzero normal-rank polynomials to which we apply it.

We need a sign-preserving property for this construction that is not part of the usual bare definition of a strong linearization. At each real t, K̃(t) has full row rank hn and Λ̃(t) has full column rank n with image its kernel. Choose a right inverse R(t) of K̃(t); then [Λ̃(t),R(t)] is square invertible since applying K̃ distinguishes the two summands. It can be chosen smoothly in t, for example K̃* (K̃K̃*)^{-1} for the right inverse on the real axis. Congruence of F̃(t) with diag([Λ̃(t),R(t)],I) gives the blocks

    [[Q̃(t),   Λ̃* M̃ R,   0],
     [R* M̃ Λ̃, R* M̃ R,   I],
     [0,       I,          0]].                     (5)

The last square 2hn block J(t)=[[R* M̃ R,I],[I,0]] is invertible with inverse [[0,I],[I,−R* M̃ R]]. Its inertia is (hn,hn,0), by eliminating its upper-left entry by a triangular congruence or by this standard hyperbolic form. The coupling to Q̃ has second block zero, so its Schur correction through J^{-1} is exactly zero. Thus the inertia of F̃(t) is the inertia of Q̃(t) plus (hn,hn,0) at every real t. Constant *-congruence also preserves inertia. Every isolated simple real eigenvalue of the pencil and polynomial therefore has exactly the same crossing sign. This holds also for the unperturbed pencil. We only require finite real signs, not a separate theorem about signs of infinity blocks.

The other imported main input is [H, Theorem 5.1]. For Hermitian N by N pencils of normal rank at most R<N, their generic bundles have normal rank R, balanced common minimal-index lists of length N−R and some sum A∈[0,⌊R/2⌋], exactly R−2A distinct simple finite real eigenvalues with arbitrary sign counts, and no infinite elementary divisors. Every rank-bounded pencil lies in the Euclidean closure of one such bundle. This is the actual singular pencil theorem, not the regular case, which has additionally possible nonreal pairs. We will apply it only when the nullity stays positive.

## 3. Local Hermitian simple-root persistence

We prove the specific relative openness ingredient independently of the pencil theorem. Suppose P has normal rank r and a simple real finite elementary divisor at α in the above sense. Then P(α) has rank r−1. Put a constant unitary basis so its upper-left (r−1) by (r−1) principal block C(α) is invertible (empty if r=1). In a small complex disk about α this block is invertible, and nearby Hermitian polynomial tuples retain that property. For such a polynomial T of rank at most r write its Schur complement

    S_T(λ) = T_22(λ) − T_21(λ) C_T(λ)^{-1} T_12(λ).

It is analytic on the disk, Hermitian for real λ, and has rank at most one identically there. The basic determinant identity follows from block Gaussian elimination over analytic functions. For P, S_P(α)=0 and S_P'(α)≠0: local analytic left/right operations eliminate the invertible leading block, and the remaining nonzero Smith divisor has order one; if every entry vanished to order ≥2 that divisor would too. Its derivative is Hermitian. A further constant unitary change on the trailing coordinates makes its first diagonal derivative nonzero, since a nonzero Hermitian form is not identically zero on vectors.

Thus the scalar analytic function f_T=(S_T)_{11} has, for T sufficiently close to P, exactly one zero α_T in a suitably chosen disk symmetric about the real axis; it is simple by Rouché's theorem. It is real, since f_T has real values on the real axis and its nonreal zeros occur in conjugate pairs (analytic reflection). At α_T, the identity from vanishing two by two minors is

    (S_T)_{1i}(S_T)_{i1} = f_T (S_T)_{ii}.          (6)

The left side at that real point equals |(S_T)_{1i}|², so both off-diagonal factors vanish there. Their product has order at least two; because f_T has a simple zero, (6) implies (S_T)_{ii}(α_T)=0 for every i. A Hermitian matrix of rank at most one with all diagonal entries zero is zero, again by two by two minors. Hence S_T(α_T)=0. Its first diagonal entry has order one, so the nonzero Smith divisor of S_T at α_T is simple, and rank drops by exactly one from the generic value r. Normal rank r for nearby T follows by persistence of one nonzero r-minor of P at some finite value. Thus the simple rank-drop root persists and stays real.

For real t near but unequal to α_T, S_T(t) has rank exactly one. Its unique nonzero eigenvalue has the sign of its nonzero diagonal entry f_T(t): this follows by diagonalizing the rank-one Hermitian matrix or directly from (6). The leading principal block's inertia is locally constant. The sign characteristic is therefore the sign of f_T'(α_T). This derivative tends to f_P'(α), a nonzero real number, because coefficients and roots converge and the Schur expression is analytic on a fixed disk. Hence the crossing sign persists too. This also verifies the local sign convention used in §1 and its consistency with the scalar Hermitian pencil canonical block ±(λ−α). Distinct roots have disjoint disks.

## 4. Density: odd and even grades

### 4.1. Odd grade

Let d=2h+1 and let P have normal rank r. Use (4) at D=d. Its size N=nd, normal rank R=n(d−1)+r, nullity m=n−r>0. By [H, Theorem 5.1] choose arbitrarily close Hermitian pencils of the generic list. Their rank is R, minimal-index lists are balanced with some sum A, their finite eigenvalues all distinct simple real, and there is no infinity. Apply the local reduction of §2 as perturbations tend to zero. The resulting Q̃ of grade d is Hermitian, approaches P, has rank r and balanced lists after subtracting h from each pencil minimal index; these are actual nonnegative polynomial minimal indices. Their sum is a=A−mh. The elementary-divisor count becomes

    R−2A = n(d−1)+r−2mh−2a = rd−2a.

All finite roots are real and simple; no infinity, and the crossing signs are transferred by (5). The index sum implies 0≤a≤⌊rd/2⌋. There are only finitely many possible integer pairs (a,c); passing to a subsequence fixes one pair. We prove below that every such count necessarily lies in the list of Theorem 1.

### 4.2. Even grade: keep precisely r infinity blocks

Let d be even and P of normal rank r. Regard it as Q of odd grade D=d+1 by appending zero highest coefficient. Its reversal is rev_D Q(λ)=λ rev_d P(λ). Every nonzero local Smith entry gains one factor λ; therefore Q has exactly r positive elementary-divisor exponents at infinity, even if P already had infinity divisors. Form its odd-grade Hermitian pencil F_Q, size N=n(d+1), normal rank R=nd+r, nullity m>0. It also has precisely r infinite elementary divisors, counted by number of blocks, not their summed exponents.

We show that F_Q can be approximated by Hermitian pencils of the same rank with exactly r *simple* infinity divisors and generic balanced minimal lists, all other elementary divisors distinct finite simple real. This is the crucial grade-preserving restriction, and [H]'s unrestricted generic lemma alone does not give it.

Use the Hermitian Kronecker canonical form [H, Theorem 2.1] under a fixed constant *-congruence. Split off the full regular infinity-only summand B+λ A of size t, whose reversed pencil has invertible leading coefficient B and only eigenvalue zero, and whose A has nullity r. Here t≥r. The remaining pencil has no original infinity divisors. This follows directly from its explicit signed infinity regular blocks. We will first perturb A slightly at fixed rank t−r to make the zero of the reversed regular pencil semisimple.

Write A=X J X* with X a t by s full-column matrix, s=t−r, and J an invertible Hermitian signature matrix of size s. Such a factorization follows from spectral decomposition of A, including the case s=0 where A=0. For s>0, arbitrarily close full-column matrices X' satisfy

    det(X'^* B^{-1} X') ≠0.                        (7)

Indeed this determinant is a polynomial in real and imaginary parts of X'; it is not identically zero, since one may choose s eigenvectors of the invertible Hermitian B. Its zero set has no open interior. Let A'=X'J X'^*. It tends to A, has rank s, and is Hermitian. For the reversed pencil A'+λ B, the zero eigenvalue of B^{-1}A' has kernel ker X'^* and image B^{-1}im X' of complementary dimensions. If an image vector B^{-1}X'v belongs to this kernel, (7) gives v=0. Thus zero is semisimple, of algebraic and geometric multiplicity r. For s=0 this holds trivially with A'=0. Reversing back to B+λ A' gives precisely r simple infinity divisors and a regular residual part at finite locations. The Hermitian canonical form now splits its r simple infinity blocks as signed constant scalars ±1, separated by a fixed *-congruence.

Keep those r signed constant blocks unchanged and combine everything else into a single Hermitian pencil. Its size is N−r, normal rank R−r=nd, and its nullity is m=n−r>0. By [H, Theorem 5.1] it can be approximated arbitrarily closely by rank nd pencils with balanced common minimal-index lists and all finite elementary divisors distinct simple real, no infinity. Reattach the unchanged r signed constants and undo the congruences. To address conditioning, first choose X' close enough that its perturbation in the original norm is smaller than a prescribed half tolerance; this fixes a finite congruence norm. Then choose the residual generic perturbation sufficiently small in its own norm to stay inside the remaining tolerance after undoing that congruence. We thus obtain a sequence converging to F_Q with exactly the asserted simple infinity divisors and balanced minimal-index list. Their normal rank remains nd+r.

Now apply §2's local structured reduction of odd grade D. The resulting Hermitian polynomial Q̃ approaches Q and has rank r. It has precisely r infinity divisors, all of order one. Its highest coefficient at grade D must be zero: the rank at λ=0 of rev_D Q̃ is the number of nonzero local Smith entries with exponent zero. All r nonzero local entries instead have exponent one; therefore that matrix value is zero. Thus removing the zero highest coefficient regards Q̃ as a polynomial P̃ of grade d. The reversal divides by λ and removes exactly all r simple infinity divisors, while the rational nullspaces and finite elementary divisors are unchanged. The local sign transfers at finite real roots are unchanged by grade removal. The resulting polynomial P̃ approaches P in its given grade d and has normal rank r, no infinity, balanced common minimal-index lists (subtract d/2 from each pencil minimal index), and all distinct simple finite real elementary divisors. If their common index sum is a, count (1) yields rd−2a roots. Passing to a subsequence fixes the pair (a,c), as desired.

This argument requires no even-grade Hermitian structured linearization. The zero-highest-coefficient lift and grade lowering are credited explicitly to the analogous even-grade skew-symmetric technique of [ES, §3 and Theorem 4.3]. The point specific to the Hermitian setting is the fixed-rank Hermitian (7), separation of the signed constants, and applying the singular Hermitian generic theorem only to the remaining positive-nullity pencil, with exact real sign transfer.

### 4.3. Lower normal ranks

Every P of rank r_0<r in H(d,n,r) is a limit of polynomials of rank exactly r there. Choose real t_0 at which rank P(t_0)=r_0; a nonzero minor polynomial for rank r_0 cannot vanish on all reals. In a constant unitary basis P(t_0)=diag(C,0) with C invertible of size r_0. Add a constant Hermitian matrix ε diag(0_{r_0}, I_{r−r_0},0) in that basis. For ε≠0, evaluation at t_0 has rank r, whereas over C(λ) the rank inequality gives rank≤r_0+(r−r_0)=r. Thus the rank is exactly r and these polynomials converge to P. Combining with §§4.1–4.2 and taking a subsequence of the finitely many pairs gives the closure cover in Theorem 1 once the necessary count restrictions are verified.

## 5. Necessity of sign words and complete constructive feasibility

Suppose P has rank r, no infinite elementary divisors and all L roots simple real as above. Then A_d has rank r. For large real t, the leading term t^d A_d dominates on its nonzero eigenspaces: t^{-d}P(t)→A_d, so all r nonzero eigenvalue signs agree with the leading nonzero eigenvalues of A_d after accounting for the sign of t^d, by continuity and rank≤r. Thus the positive inertia starts at b and ends at b (even d) or r−b (odd d). It is constant between roots, and at each simple root ε_j changes it by precisely ε_j, by §3. This proves (2)–(3). In particular even d forces 2c−L=0; odd d forces 2c−L=r−2b, so |2c−L|≤r.

We now prove all these conditions sufficient, even for exact ordered locations. The following elementary combinatorial lemma is useful.

**Lemma 3 (balanced crossing lanes).** Let ε_1,…,ε_L satisfy (2)–(3). There exist r lanes with initial states ±, b of them positive, and an assignment of each event i to exactly one lane, changing that lane's sign state from − to + when ε_i=+1 and from + to − when ε_i=−1, such that:
* even d: each lane has an even number ℓ_j of changes and all ℓ_j differ by at most 2;
* odd d and L≥r: each lane has an odd number ℓ_j, all differing by at most 2;
* odd d and L<r: exactly L lanes each have one change, and the other r−L lanes have none; the inactive lanes split equally between positive and negative initial states.

In each all-even or all-odd case ℓ_j≤d, since Σℓ_j=L≤rd, d has the same parity and counts differ by at most 2.

**Proof.** Start with any b positive lanes and r−b negative lanes. The walk inequalities guarantee at every event at least one lane currently in the required state, because otherwise the global next inertia would leave [0,r]. Assign the event to such a lane. This produces the initial walk of r lanes. The event signs within a lane alternate automatically.

For even d the initial and final positive counts agree. The lanes with odd numbers of changes therefore have opposite initial signs in equal numbers: each initially positive lane among them loses one final positive lane, and each initially negative one gains one. Pair such two odd lanes of opposite initial states. Their states start opposite and end opposite, but at least one event occurs; after the first event on either of them their states are equal. At such a time interchange their complete future event assignments. Since their states are equal the two modified lane walks are valid and follow one another's prior future states. Their final states now coincide with their respective initial signs rather than being reversed. So both become even lanes. Repeat until every lane is even.

For odd d the final number of positive lanes is r−b. The lanes with even numbers of changes have equally many initial positive and initial negative states: if E_+,E_− count them, the final positive count is E_+ plus the number of initially negative odd lanes, whereas r−b=E_− plus that latter number, so E_+=E_−. If an even lane has at least one event, pair it with any even lane of opposite initial state. Their states start and end opposite, meet equal immediately after the first pair event, and interchanging future assignments at equality makes both odd. Repeat, leaving only odd lanes and inactive even lanes (the even lanes all have zero changes). The inactive lanes remain equally split between their initial states.

If L exceeds the number of active odd lanes and there is an inactive pair, some odd lane has at least three events. Select that lane with initial state s, and two inactive lanes, one initially s and one initially −s. Keep its first event on itself; reassign its second event to the inactive lane initially −s and third event to the inactive lane initially s. These actions are valid: the first three signs are the changes s→−s, −s→s, s→−s respectively. The original lane reaches −s after its first event and remains there through the third event, which is exactly the state it would previously have had after all three. All its later assignments remain valid. The two previously inactive lanes now have one change each; the original lane has lost two changes and remains odd. Repeat until no such step is possible. Every active lane is then odd, and either there are r active lanes or all active lanes have exactly one event. Since L and r have the same parity in odd grade, the inactive lanes always form opposite initial-state pairs. We have precisely min(L,r) active lanes. The case L<r is already the claimed structure.

It remains to balance lane counts when all lanes have the same prescribed parity. If two lanes have counts differing by at least 4, call the longer-count lane A and the other B. Consider the event subsequence on these two lanes alone. Every event flips whether their states are equal or opposite. Between two successive times of equality in this restricted walk, there are exactly two events; both on A, both on B, or one on each. Outside these two-event intervals at most one event may be left before the first equality, and at most one after the last equality. If there is no interval with both events on A, the count on A minus B is at most 2, because every two-event interval then contributes 0 or −2 and the endpoints contribute at most 2. By hypothesis there is an AA interval. Reassign both its events to B. At its start the two states were equal, so both actions are legitimate on B; at its end both lanes return to their initial states for that interval. The rest of all walks is unaffected. This lowers the difference in counts by 4 and strictly decreases Σℓ_j², since replacing (u,v) by (u−2,v+2) changes the sum of squares by −4(u−v)+8<0. Parities are unchanged. Repetition terminates in integer counts all within 2. The degree bound follows: if a count exceeded d, it would be at least d+2 and all other counts would be at least d, forcing L>rd. This proves the lemma. ∎

We next realize the lane assignments by a polynomial matrix. In the even-grade case, or in odd grade with L≥r, set

    u_j=(d−ℓ_j)/2.

These are nonnegative integers with sum (rd−L)/2=a, differing by at most one. For each lane j, make a real scalar polynomial s_j whose roots are precisely the prescribed α_i assigned to that lane, with degree ℓ_j and leading coefficient ±1 chosen so that its sign at −∞ is that lane's initial state. The signs then change exactly according to the assigned sign events: polynomials with distinct simple real roots have alternating signs on intervals. If ℓ_j=0 use the corresponding constant ±1. Put S=diag(s_j). It has exactly the designated simple real roots and sign characteristics, and each term satisfies degree bound 2u_j+deg s_j=d.

In odd grade d=2h+1 with L<r, use u_j=h and a scalar degree-one polynomial on each of the L active lanes, with sign chosen according to its initial state and single event. For each pair of inactive lanes having opposite initial states choose respective column degrees h and h+1, and replace their scalar entries by the constant 2 by 2 block [[0,1],[1,0]]. Its inertia is one positive and one negative, yielding exactly their combined contribution at every real t. Each mixed-degree term has degree h+(h+1)=d, so this still meets the grade restriction. There are (r−L)/2 such pairs, and their column degrees plus the active degrees have sum rh+(r−L)/2=(rd−L)/2=a, differing by at most one. The resulting r by r Hermitian polynomial S is invertible over C(λ), and exactly the prescribed simple real eigenvalues occur, with the intended signs and initial positive inertia b.

In both cases take dual minimal bases N of size r by n with row-degree list (u_j), and M of size m by n with row-degree list E_a. They exist by [S, Theorem 3.5], which credits its antecedent [12, Theorem 6.1]; the two degree lists have equal sum a. Their rows have full row rank at every finite value, and N has a unimodular square completion as in [S, Proposition 3.4 and discussion following Theorem 3.5]. No real-coefficient assumption is necessary: take U=N* with coefficient adjoint. Its columns admit a unimodular square completion V. Define

    P(λ)=U(λ) S(λ) U(λ)* =
         V(λ) diag(S(λ),0_m) V(λ)*.              (8)

Degree bound d follows from the individual scalar and mixed-block estimates above. It is Hermitian with rank r, and the rational right nullspace equals that of N since U full column rank and S invertible, with E_a as its right minimal-index list (and hence left). Polynomial unimodular equivalence in (8) transfers exactly the finite elementary divisors. At real t the factors V(t) are invertible, giving Hermitian congruence, so the inertia, signs and all prescribed sign events are exactly those of S. By (1), its L simple finite divisors together with the minimal-index lists exhaust rd, so there are no infinity divisors. This completes sufficiency of Theorem 2.

## 6. Nonemptiness for the count bundles and their precise number

For completeness, every count in Theorem 1 admits an ordered word satisfying (2)–(3). We can directly choose the scalar lane numbers and signs, independently of the proof of arbitrary ordered feasibility:

Even grade: L is even. Distribute L changes among r lanes in balanced even counts, all ≤d, and choose distinct real root sets for each lane with alternating signs and either initial state. Each lane contributes equal numbers of positive and negative crossings, so the total is c=L/2.

Odd grade d=2h+1 with L≥r: choose r balanced odd lane counts summing L, all ≤d. Every such odd lane contributes sign imbalance +1 or −1 according to its initial state (initially negative gives +1). Arbitrary lane choices realize all total imbalances from −r to r in steps of two, precisely the allowed counts. For odd grade with L<r choose L scalar lanes with one crossing each and the remaining opposite-state inactive pairs, as in §5. Each active lane can contribute either sign, so all c from 0 to L occur. In the L=0 case there are only inactive pairs, and r is even. Construct (8) for each such lane collection. This proves every listed B(a,c) nonempty, including all endpoint cases. There are min(r,L)+1 counts for odd grade, because r and L have the same parity, and exactly one even count. The number in Theorem 1 follows.

## 7. Relative openness and nonredundant generic cover

Let P∈B(a,c). Normal rank remains exactly r for all sufficiently nearby members T of H(d,n,r) by the nonvanishing finite r-minor argument, so their common minimal-index lists have length m.

For any grade bound d and degree cutoff J, the dimension of the polynomial nullspace of vectors of degree ≤J is the nullity of a finite coefficient convolution/Sylvester matrix whose entries depend continuously on the coefficients of T. If its right minimal indices are e_i, this dimension is

    dim V_J(T) = Σ_{i=1}^m max(0,J−e_i+1).        (9)

This is the standard predictable-degree formula for a minimal basis. Matrix nullity is upper semicontinuous, so each fixed J dimension cannot exceed that for P when T is sufficiently nearby. Choose for example J=rd, larger than every possible e_i by (1). Then (9) equals m(J+1)−Σe_i. Thus the index sum a_T≥a for nearby T.

By §3 every one of the L distinct simple real roots of P persists as a simple real root of T with the same sign, in disjoint disks. Consequently the degree of the elementary divisors of T is at least L. By (1),

    rd ≥ L+2a_T ≥ L+2a = rd.

All inequalities are equalities: a_T=a, there are no other finite or infinite divisors, and the signs agree. To force balance of the indices, put a=mq+s, 0≤s<m. At J=q−1 when q≥1, P's dimension (9) is zero, forcing every e_i≥q. For q=0 that bound is automatic. At J=q, P's dimension equals m−s, so at most m−s of T's indices equal q. Thus at least s are ≥q+1. Their sum a=mq+s forces exactly s such indices and all of them q+1, all others q. This proves nearby T lies in B(a,c).

Relative openness is therefore exact even at cases L=0, q=0 or s=0. It also proves nonredundancy: if P∈B(a,c) were a limit of a distinct B(a',c'), a relative neighborhood of P contained solely in its own bundle would meet that different bundle, impossible. The closure cover from §4 now yields that the union is dense and relatively open. For Theorem 2, the ordered word and the endpoint leading inertia are likewise separately locally constant within these generic sets, since the distinct real root disks do not cross and the leading coefficient retains its rank r (no infinity). We make no assertion that individual finer sign-word sets or coarser bundles are topologically connected or form irreducible algebraic pieces.

## 8. References and exact scope

[H] Fernando De Terán, Andrii Dmytryshyn and Froilán M. Dopico, *Generic eigenstructures of Hermitian pencils*, actual primary arXiv:2209.10495 PDF https://arxiv.org/pdf/2209.10495 . Its Theorem 2.1 gives Hermitian Kronecker canonical form with signed ±J1(α)=±(λ−α) finite blocks and signed ±J1(∞)=±1 infinite blocks; §2 defines bundle equivalence by an arbitrary association of finite eigenvalues, not necessarily preserving their increasing order. Its Theorem 5.1 gives the singular generic pencil bundle cover with balanced indices, all simple real finite roots and arbitrary sign counts, precisely the established input used above. The higher-grade result is distinct; we do not claim the pencil theorem.

[BK] Froilán M. Dopico, Javier Pérez and Paul Van Dooren, *Structured backward error analysis of linearized structured polynomial eigenvalue problems*, Mathematics of Computation 88 (2019), 1189–1228; actual author PDF https://gauss.uc3m.es/fdopico/papers/mathcomp2017.pdf . Definition 5.1 and Theorem 5.3 are the odd-grade structured block Kronecker template; Theorem 6.13 and equations (6.4)–(6.6) establish its local structured perturbation reduction, with constant *-congruence to a structured strong block minimal bases pencil and common minimal-index shift, also for singular polynomials. We explicitly derived the finite real sign transfer from the local hyperbolic block congruence. Other established sign-preserving linearization results may apply; no novelty claim for the transfer identity in isolation.

[S] Fernando De Terán, Andrii Dmytryshyn and Froilán M. Dopico, *Generic symmetric matrix polynomials with bounded rank and fixed odd grade*, actual arXiv:1911.01408 PDF https://arxiv.org/pdf/1911.01408 . Its Theorem 3.5 and Proposition 3.4 give dual minimum-basis realization by arbitrary equal-sum degree lists, with standard unimodular completion. Their construction of symmetric inverse eigenstructures is credited; our Hermitian proof adds signs and the exact grade-dependent inertia-walk realization.

[ES] Fernando De Terán, Andrii Dmytryshyn and Froilán M. Dopico, *Even grade generic skew-symmetric matrix polynomials with bounded rank*, Linear Algebra and its Applications 702 (2024), 218–239, DOI 10.1016/j.laa.2024.07.024, author primary https://gauss.uc3m.es/fdopico/papers/laa2023-2.pdf . Table 1 and §6 identify the remaining higher-grade structured classes. Its §3 and Theorem 4.3 already use the zero-top grade lift and added infinity divisors for even skew symmetry; explicitly credited here. Hermitian sign-word constraints and the fixed-rank Hermitian perturbation and generic list are separate.

[IS] Fernando De Terán, Froilán M. Dopico and D. Steven Mackey, *Spectral equivalence of matrix polynomials and the Index Sum Theorem*, Linear Algebra and its Applications 459 (2014), 264–333, Theorem 6.5. Standard index-sum identity.

[NLA] Alex Townsend, *Open Problems in Numerical Linear Algebra*, SP-36, *Generic Hermitian polynomial eigenstructures with signs*, actual canonical problem https://raw.githubusercontent.com/ajt60gaibb/OpenProblemsInNLA/main/eigenvalues-and-inverse-problems/SP-36/README.md , last literature checked December 30, 2026. It explicitly seeks the classification for Hermitian-coefficient grade d>1 and normal rank ≤r<n in the relative Euclidean topology, including the sign characteristics and minimal indices. Both the requested bundle classification and the stronger exact ordered sign feasibility are proved above.

Scope: complex Hermitian coefficient matrices, singular upper-rank bound r<n, all integer grades d≥2, full sign convention at simple finite real roots. The theorem does not cover the regular unrestricted rank case r=n (where nonreal roots can be generic), or assert a general structured orbit closure theorem, algebraic irreducibility, or finite-precision perturbation result. Final scoped prior: actual SP-36 canonical primary, actual [H] §2 and Theorem 5.1, [BK] Definition 5.1, Theorem 5.3 and equations (6.4)–(6.6) plus Theorem 6.13, and [S] Theorem 3.5 verified directly. Current targeted searches return the established Hermitian pencil theorem and adjacent sign-preserving linearization results, credited above, but no higher-grade bounded-rank generic list. Fresh full WRS 14,045 / AIRR 5,356 at ~07:00 UTC (HTTP 200) broad Hermitian higher-grade generic/bounded-rank eigenstructure aliases zero. Own complete recursive repository tree at 4b3a09d47f0eb35b00267c728f5952ddf788a7e1 and director's independent refreshed 316f7e5 gate zero.

Independent comb, prior and director cold mathematical audits all HARD on frozen 36,213-byte mathematics: local hyperbolic sign transfer, Hermitian analytic rank-one simple-drop persistence, even-grade fixed-rank infinity split and pullback, exact lane parity conversion and balanced AA-interval transfer, all mixed column degrees and dual minimal bases, endpoint inertia and relative openness. Exact diagnostic accompanying `verify.js` 2,554 bytes reproduces the lane construction for all 63,742 feasible ordered sign words with prescribed starting inertia, r≤5,d≤6,L≤14: 40,920 even and 22,822 odd. This is a finite diagnostic, not a substitute for the general proof. Related same-date complex transpose-symmetric and transpose-palindromic classifications are published at immutable commit 52b209d6116dec7bcb49fe348145a487d88eac91; neither covered the Hermitian case (with its grade-dependent sign constraints), and those classifications are not imported here.
