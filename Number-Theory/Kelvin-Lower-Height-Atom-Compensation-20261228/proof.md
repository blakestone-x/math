# A fibre-lifting criterion for three classes of maximal zero-sum sequences over C2²⊕C_(2n)

**Research manuscript, 29 December 2026 UTC.** Internally audited mathematical results with provisional priority. Not externally reviewed, formally verified, or a resolution of the general rank-three problem.

## Abstract

Let π:G'→Q be a quotient of finite abelian groups with Q≅C2²⊕C_c, c even, kernel H=⟨h⟩ cyclic of order m≥2, and exponent of G' dividing c. Suppose an indexed sequence T projects to a maximal minimal zero-sum sequence of one of three specified Schmid types, and its total sum is h. We prove that all elements omitted by subset sums of h^(m−2)T are contained in a nonzero coset of an index-two subgroup. The covered types are (b*) and (d), with the parameter modifications of Geroldinger–Yang, and the full original class (e). The proof combines multiplicity exchanges with a two-lift criterion for complete quotient-fibre coverage. The exceptional equal-lift cases are handled by parity characters, including two small cyclic-order boundaries. In the nonuniform repeat case, classes (b*) and (d) can omit elements only over one quotient point, and class (e) covers the entire group. These results are scoped to a lifted maximal-atom configuration and do not establish that every long zero-sum-free sequence in a rank-three group admits that configuration.

## 1. Context, notation and theorem

Let d(G) be the small Davenport constant, the maximal length of a zero-sum-free sequence over G. The Emde–Boas constant ν(G) is the least length threshold above which every zero-sum-free sequence has all omitted subset sums contained in a coset of a subgroup excluding 0; its refinement ν_2(G) requires index two. Gao's 2000 conjecture ν(G)=d(G)−1 for all nontrivial finite abelian groups was disproved by Geroldinger, Wang and Yang [2, v2, 27 October 2026]: Their Theorem 1.1 already provides rank-four counterexamples C2³⊕C_(2n) for odd n≥3, with further-rank examples in Theorem 1.2. They explicitly leave the rank-three or homocyclic equality question open. The special quotient group Q=C2²⊕C_(2n) itself satisfies ν(Q)=ν_2(Q)=d(Q)−1 by Geroldinger–Yang [1, Theorem 4.7], reiterated in [2, Theorem B]. Their Proposition 4.2 recalls Schmid's classification [3] of maximal-length minimal zero-sum sequences over Q. Our restricted lift theorem concerns an ambient extension of Q with specific lifted projected atoms, neither re-proving the special quotient result for Q nor resolving the already disproved general conjecture or the open unrestricted rank-three question. Existing classification, subgroup covering, and one-hole translation methods are credited; none is claimed new.

All groups are written additively. A sequence is an indexed multiset; repetitions at different indices may be selected independently. Write Σ*(U) for all subset sums of sequence U, including the empty sum 0, and σ(U) for its total sum.

Fix c=2n and a surjection π:G'→Q with kernel H=⟨h⟩ of order m≥2, where Q has basis (α,β,γ) of respective orders 2,2,c and exp(G') divides c. Let P=h^(m−2), including the empty sequence when m=2. Assume π(T) is one of the following maximal atom forms and σ(T)=h. The term “lift” refers to the actual elements of G' projecting to prescribed terms in Q, with indices retained.

**Theorem.** Under these hypotheses, for each class below there is a homomorphism χ:G'→F2, not identically zero, such that χ(g)=1 for every g∈G'∖Σ*(PT).

1. **Class (b*)**: π(T)=γ^p(β+γ)^q(α+xγ)(α+β−xγ), where p≥q≥1 are odd, p+q=c, 2≤x≤n−2.
2. **Class (d)**: π(T)=γ^p(β+γ)^q β (α+xγ)(α+β+(1−x)γ), where q=2s, 1≤s≤n−1, p=c−1−q is odd, 2≤x≤n−1.
3. **Class (e)**: π(T)=γ^(c−2)(β+xγ)(β+(1−x)γ)(α+yγ)(α+(1−y)γ), where 2≤y≤x≤n−1.

In (b*) and (d), if two lifts within either repeated projection class are unequal, all omitted points (if any) project to β. In (e), if two lifts of γ are unequal, Σ*(PT)=G'.

Here (b*) is the modified class in [1] obtained by excluding x=n−1 from original class (b), since that endpoint is transformed into class (a). Class (d) refers only to s≥1, excluding the separate class (d*) with s=0. The latter and other triple-special subcases are outside this manuscript.

The conclusion is containment of the omission set in χ^{-1}(1), the nonzero coset of ker χ. Characters used below factor through π and either the two elementary coordinates of Q or those together with the cyclic-coordinate parity. If no omissions exist, any nonzero character suffices.

## 2. Common fibre lemmas

The underlying one-hole translate compensation method is already present in [2, §4 Case 2]. Since h generates H, Σ*(P)={0,h,…,(m−2)h}=H∖{−h}. If two distinct subset sums s,t of T project to the same quotient point, then
(s+Σ*(P))∪(t+Σ*(P))
covers that entire H-coset: the two translates omit different single points. Thus a fibre with an omitted point cannot have two distinct subset-sum lifts.

In particular, if a repeated projection class contains unequal indexed lifts and some projected representation of a target uses a proper nonempty number of that class, its fibre is full. Exchange one of two unequal indexed lifts while keeping all other selected terms fixed. The two sums have the same projection and are distinct. We use this repeatedly.

The fibre over 0 is always full, since empty and full T give distinct lifts 0 and h.

## 3. Class (b*)

Write A_i→γ (p indexed terms), B_j→β+γ (q terms), X→α+xγ and Y→α+β−xγ; set L=X+Y. For a target uα+vβ+Jγ, u,v∈{0,1}, choose neither or both of X,Y when u=0, and choose X or Y when u=1. After fixing the specials, the required total count k of repeated terms is the adjusted cyclic residue modulo c; choose its representative in [0,c], where both k=0,c can be used for residue zero. The B count j ranges over
max(0,k−p)≤j≤min(q,k),
with parity determined by v minus the β coefficient of the chosen specials.

### 3.1 Unequal lifts

Suppose q≥3. For 2≤k≤c−2 the interval for j contains at least three consecutive integers. For either parity there is a permissible j strictly between 0 and q: if at least two permissible values exist they cannot be both endpoints, since q is odd; if only one exists it is the middle of a three-value interval and not an endpoint. The same statement holds for the A count k−j since p is odd. Thus any such count permits an unequal-lift exchange in whichever class is nonuniform.

For u=1 the two adjusted counts modulo c are J−x and J+x, with difference 2x∈[4,c−4]. They cannot both lie in {0,1,c−1}, so one of them is central and the fibre full. If q=1, only the A class can be nonuniform. For X and Y choices the selected B counts are respectively v and 1−v. Failure of either choice to allow a proper A count would require
k_X∈{v,c−1+v}, k_Y∈{1−v,c−v} (mod c).
Their possible differences are 0,±1,±2, incompatible with 2x∈[4,c−4]. Again u=1 fibres are full.

For u=0, the remaining nonzero k cases have a two-consecutive-value j interval: k=1,c−1 when q≥3, or every 1≤k≤c−1 when q=1. The two adjacent count choices require respectively neither and both specials. For any particular A_i,B_j, one can realize these configurations by exchanging those two terms, using identical residual indexed subsets. Indeed the smaller A count and smaller B count can be selected avoiding the two distinguished indices, because the two adjacent count choices are feasible. If the fibre has an omission, the two lift sums must agree. This forces L=±(B_j−A_i), with fixed sign for every choice of the two indices. Varying each index forces both repeated classes internally constant, contrary to nonuniformity. So all these fibres are full as well. At u=0,J=0,v=0, use the empty/full T argument. The sole possible omitted quotient point is β, proving the strong nonuniform assertion.

### 3.2 Uniform lifts

Now A_i=A, B_j=B; write D=B−A. Since cA=0, the total sum identity gives h=qD+L. Repeated lift sums take the form kA+jD.

First consider u=0. At J=0,v=1 the two choices of specials and repeated terms yield L and qD, so omission implies 2L=h; v=0 is covered. If q≥3 and 2≤k≤c−2, two consecutive j exchanges occur with the status “neither/both specials” alternating. Equality of all representations would require both D+L=0 and D−L=0. These imply 2D=0 and h=(q+1)D=0 since q odd, contradiction. At k=1 or c−1 the j interval is respectively [0,1] or [q−1,q], lower endpoint even. Comparing the no-specials and both-specials choices shows that omission requires D=−L for v=0, and D=L for v=1.

Suppose q≥3 and 2D=0. These necessary conditions for nonzero k imply h=0; the J=0,v1 condition 2L=h also gives D=L by h=qD+L=D+L, hence h=0. Therefore u=0 fibres are all full and the character u suffices.

Suppose next q≥3 and 2D≠0. For u=1, if either adjusted k lies in [3,c−3], its j interval has at least four consecutive integers, permitting two of the required parity differing by 2. Their lift difference 2D is nonzero. Thus possible omissions require both k_X,k_Y in {0,±1,±2} modulo c. Their difference 2x∈[4,c−4] forces either
- (k_X,k_Y)=(c−2,2), x=2, J=0; or
- (k_X,k_Y)=(2,c−2), x=n−2, J=n.
At k=2 the j interval [0,2] has even endpoints and only the odd parity has a singleton feasible value. At k=c−2 the interval [q−2,q] has odd endpoints and only the even parity has a singleton feasible value. At the first alternative the X choice must take even parity v=0 and the Y choice odd parity 1−v=1. At the second alternative the parities reverse and v=1 is required. Thus candidate u=1 parity vectors are (1,0,0) and (1,1,n mod 2), respectively. Notice the different required v values.

Both alternatives could occur for the same atom only when x=2=n−2, hence c=8, p=5,q=3. If both targets were omitted, the two singleton-choice lift sums in each would have to coincide. At J=0,v=0 the X representation uses k=c−2,j=q−1 and the Y representation k=2,j=1; equality gives
Y−X−4A+(2−q)D=0.
At J=4,v=1 the roles reverse and equality gives
Y−X+4A+(q−2)D=0.
Subtracting and using 8A=0,q=3 yields 2D=0, contradicting this branch. Hence at most one u=1 parity vector can actually occur.

The possible u=0 omission vectors in coordinates (u,v,J mod 2) are (0,0,1),(0,1,1),(0,1,0), requiring respectively D=−L,D=L,2L=h. The first two cannot coexist because 2D≠0. So there are at most two distinct nonzero vectors in the u=0 plane, and at most one outside. Any such collection is linearly independent over F2: two distinct nonzero vectors in the plane are independent and an outside vector is not in their span. A linear functional taking value 1 on every vector exists, proving the conclusion here.

Finally let q=1. Then h=D+L. For u=0 and nonzero k the same adjacent comparison above requires D=−L for v=0, impossible, or D=L for v=1. The zero cyclic residue v1 omission condition also implies D=L. If no u=0 omissions occur, use character u. Otherwise D=L and h=2L≠0. All u=0 omissions then have v=1. For u=1, the lift difference between choosing Y and X is
Y−X+2xA+(1−2v)L.
This uses cA=0 and the B count determined by v (including the k=0/c endpoints). The two expressions for v=0,1 differ by 2L=h≠0. At most one can vanish, hence all omitted binary labels lie among (0,1) and a single (1,v). A linear functional on the two binary coordinates takes value 1 on both if present. This proves class (b*) in full.

## 4. Class (e)

Let the four special lifts be B_1,B_2 projecting to β+xγ,β+(1−x)γ, and A_1,A_2 projecting to α+yγ,α+(1−y)γ. There are c−2 lifts of γ. For target uα+vβ+Jγ, choose independently from each pair: no terms or both for binary bit 0, and one of the two terms for bit 1. Each special subset determines a required repeated count k in [0,c−1]; it is available iff k≠c−1, and proper nonempty iff 1≤k≤c−3.

### 4.1 Unequal repeated lifts

A proper count gives full fibre by exchange. At (u,v)=(0,0), the four choices of specials have cyclic sums 0,1,1,2, giving required counts J,J−1,J−1,J−2 modulo c. These can all be among {0,c−2,c−1} only if J=0 (the source range ensures c≥6), where empty and full T already give coverage.

If at least one binary bit is 1, fix all other special choices and toggle the singleton in that pair. The two adjusted repeated-count residues differ by 2x−1 or 2y−1, lying in [3,c−3]. Two residues of {0,c−2,c−1} differ only by 0,±1,±2 modulo c. Therefore one adjusted count is proper and the fibre full. In particular every fibre with binary label (1,1) is also covered. This proves the stronger full-coverage assertion for nonuniform repeats.

### 4.2 Uniform repeated lifts

Let the common repeated lift be A. Normalize special lifts by subtracting their cyclic exponents times A, and denote the two normalized pair sums by L_A,L_B. Since cA=0 and the sum of special cyclic exponents is 2, while c−2 copies of A occur, L_A+L_B=h≠0. A projected representation of target with cyclic component J has actual lift JA plus its normalized special sum.

At (u,v)=(0,0) the four options have respective corrections 0,L_A,L_B,h and cyclic special sums 0,1,1,2. At most one of 0,1,2 special cyclic sums can be unavailable (required count c−1). If 1 is unavailable or none unavailable, both 0 and h occur. If 0 is unavailable, the remaining three corrections L_A,L_B,h cannot all agree since L_A+L_B=h≠0. If 2 is unavailable, the remaining 0,L_A,L_B likewise cannot all agree. Thus all fibres of label (0,0) are full.

At label (1,0), the four cyclic sums are y,1−y,y+1,2−y; these are distinct modulo c by 2≤y≤n−1. At most one is unavailable, so for some choice of α singleton both choices of the β pair (neither/both) are available. Their normalized corrections differ by L_B. If L_B≠0 the fibre is full. Likewise at label (0,1), a fibre is full if L_A≠0. Since L_A+L_B=h≠0, at least one of these two labels is entirely covered. Omitted labels belong to at most two distinct nonzero vectors of F2², so a linear functional taking value 1 on each exists. This proves class (e).

## 5. Class (d), s≥1

Let A_i→γ (p terms), B_j→β+γ (q terms), Z→β, X→α+xγ and Y→α+β+(1−x)γ. Here p odd ≥1, q even ≥2, p+q=c−1. For quotient target uα+vβ+Jγ choose neither/both X,Y when u=0, or X/Y when u=1. Denote the β and cyclic coefficients of those chosen specials by sβ,sγ. The required count k=J−sγ mod c has unique representative in [0,c−1], and B count j lies in [max(0,k−p),min(q,k)]. Include Z iff δ=v−sβ−j mod 2. Hence all j values in the interval are feasible. For u=0 the k residues are J,J−1; for u=1 they are J−x,J+x−1, differing by 2x−1∈[3,c−3].

### 5.1 Unequal repeated lifts

Every count 1≤k≤c−2 permits a proper count in either repeated class that can be nonuniform. Indeed for a class of capacity r≥2, with other capacity s≥1, the interval [max(0,k−s),min(r,k)] meets [1,r−1] because 1≤k≤r+s−1. There is no additional parity restriction because Z can adjust it. So a central count covers the fibre by unequal-lift exchange. For u=1 both k residues cannot lie in {0,c−1}, because their difference 2x−1 is neither 0 nor ±1 modulo c. For u=0 both can be endpoints only if J=0, and v=0 there is covered by the empty/full T argument. Thus only β can be an omitted quotient point.

### 5.2 Uniform repeats and initial cases

Let A_i=A,B_j=B, and set D=B−A,L=X+Y,R=L−A. Then D,Z,R all project to β, and the total sum identity, using cA=0, is h=qD+Z+R. For fixed specials the actual sum of repeated terms and Z is kA+jD+δ Z. For central k the j interval has at least two adjacent counts, whose lift difference is D+(1−2δ)Z for the lower count's δ. If D≠±Z this is nonzero for every adjacent exchange. Consequently the central counts cover and the same β-only conclusion holds.

If D=Z and 2D=0 (including the D=−Z case when these coincide), jD+δZ=(v−sβ)Z. The two u=0 representations differ by L−A+(1−2v)Z=R+Z=h, using q even and cA=0. Thus all u=0 fibres are full; character u suffices.

It remains to treat D=Z or D=−Z with 2D≠0.

### 5.3 The case p≥3

For 2≤k≤c−3 the j interval contains at least three consecutive integers, so the two adjacent differences D+Z and D−Z are both seen. At least one is nonzero. Consequently an omission requires both k residues in {0,1,c−2,c−1}. For u=1 their difference 2x−1∈[3,c−3] can only be +3 or −3 modulo c. This forces either
- k_X=c−2,k_Y=1, x=2,J=0; or
- k_X=1,k_Y=c−2, x=n−1,J=n.
At k=1 the j interval [0,1] has even lower endpoint; at k=c−2 the interval [q−1,q] has odd lower endpoint. In the first alternative, the required adjacent exchange differences in each representation are D+(2v−1)Z, so v=0 for D=Z and v=1 for D=−Z. In the second, both differences are D+(1−2v)Z, forcing the opposite v.

Both alternatives can occur for one atom only when c=6,x=2. As p≥3,q≥2 even and p+q=5, we have p=3,q=2. Choose j_X=q,j_Y=0 in the first alternative and j_X=0,j_Y=q in the second. At J=0 omission requires equal lift values, giving
Y−X−3A−2D+(1−2v)Z=0.
Here adjacent equality forces (1−2v)Z=D, hence Y−X−3A−D=0. At J=3 equality gives
Y−X+3A+2D+(1−2v)Z=0,
and now adjacent equality forces (1−2v)Z=−D, hence Y−X+3A+D=0. Both would imply 6A+2D=0, impossible because exp(G') divides 6 and 2D≠0. This contradiction is explicitly confined to the nondegenerate branch; when 2D=0 both targets may omit, but that branch was already handled by full u=0 coverage. Thus at most one u=1 parity vector occurs in the present branch.

For u=0, both k=J,J−1 lying in the exceptional four residues forces J=0,1,c−1. At J=0 only v=1 can omit. At J=1 use neither X,Y with k=1 and lower j=0; at J=c−1 use both with k=c−2 and lower j=q−1. In both cases adjacent equality forces D+(1−2v)Z=0, so these two cyclic residues share the same required v, namely 1 for D=Z and 0 for D=−Z. There are at most two distinct nonzero vectors in the u=0 parity plane, and at most one vector outside it. They are independent and admit a common nonzero odd linear functional, as in Section 3.

### 5.4 The case p=1

Here q=c−2 and every central k has j interval [k−1,k]. At the lower count δ=v−sβ−k+1 mod 2. Adjacent equality D+(1−2δ)Z=0 requires δ=1 when D=Z and δ=0 when D=−Z, because 2D≠0. Equivalently v−sβ≡k+ε mod2, with ε=0 for D=Z and ε=1 for D=−Z.

For u=1 at least one k is central, and either choice yields the necessary v+J≡x+ε mod 2. For u=0,J≠0 at least one k is central, and either special choice gives v+J≡ε. At J=0 only v=1 can omit.

If D=Z, consider u=0,J≠0, with necessary v≡J. Both special choices then have residual β parity equal to their required k parity. Their repeated-plus-Z lift contribution is kB: for 1≤k≤c−2 select j=k,δ=0; for k=0 select nothing; for k=c−1 the only available count is j=q=k−1 even, with δ=1, giving kA+(k−1)D+Z=kB. Thus the two representations have lifts JB and (J−1)B+L. Equality forces L=B and hence R=D. Then h=qD+Z+R=(q+2)D=cD=0, contradiction. The only possible u=0 omission vector is (0,1,0); u=1 omissions require v+J≡x. The character v+J+(x+1)u takes value 1 on all of these.

If D=−Z, the necessary u=0 condition is v+J=1, also satisfied at the possible J=0 omission; u=1 requires v+J≡x+1. The character v+J+xu takes value 1 on all these. This completes class (d).

## 6. Intended rank-three application and limitations

The reduced setting arises in a specific rank-three flag construction, not automatically for every long zero-sum-free sequence. For example, let G=C_a⊕C_b⊕C_c with 2|a|b|c and b=2m≥4, and let E,F be the first cyclic line and first-two-factor plane. Suppose a zero-sum-free sequence S has disjoint blocks U,V supported respectively on E and F such that 2E⊆Σ*(U), the projected second block in F/2E admits a disjoint pairing into m−2 nonempty blocks all summing h generating the doubled subgroup H, and two unmatched singleton terms. Contract each pair to its block sum; such contractions remain zero-sum-free and all subset sums of the contracted sequence lift to disjoint indexed subsets of the original. In G'=G/2E, write P=h^(m−2) and T for the remaining terms, including the two unmatched ones. If π(T) is any maximal atom shape of the theorem and P T is zero-sum-free, then σ(T)∈H. In fact σ(T)=h: every other H-element has its negative in Σ*(P), contradicting zero-sum-freeness of P T. All hypotheses hold, including exp(G') dividing c, and the theorem gives the claimed odd coset conclusion on Σ*(P T). The larger original sequence can only have fewer omissions: recover the contracted subset sums using their original pairs and pull back through 2E, which is covered by U. Thus any original omitted sum lies in the same pulled-back nonzero index-two coset.

This implication does not assume d(G)=d*(G). In particular, d*−1 and d−1 need not coincide. The hard tasks of forcing the required flag, pair contraction and maximal projected-atom condition in arbitrary long zero-sum-free sequences remain open in this work.

The unified triple-special argument, covering classes (c), (d*) and some subcases of other classes, is treated separately. The remaining full maximal atom classes are (a) and general (f); also unresolved are projected sequences that are not minimal zero-sum sequences. We are not claiming a complete classification of lifted maximal atoms or a counterexample or solution to the global rank-three/homocyclic ν conjecture.

## 7. Internal verification record

The proofs are deductive. Exact finite subset-sum checks were used to challenge signs, parameter endpoints and parity conditions. These are internally audited computational receipts, not external refereeing or formal verification.

The basic replay procedure encodes each tested finite group element exactly by mixed-radix integer coordinates; starting from {0}, for each indexed term g replace the set S by S∪(S+g). Check the zero-free condition on each insertion when applicable, evaluate the omitted residues and their images in the stated quotient basis, and test the seven nonzero F2 parity characters or the stronger omission restriction. Lift shifts range over H, with the final special lift forced so σ(T)=h. Small cases exhaust all shifts and larger cases use deterministic sampled shifts plus exhaustive uniform tuples. Samples may repeat; counts are evaluations, not distinct instances.

Class (b*) initial standard-basis author test: 7,193 exact evaluations with zero observed violations of the theorem. The first cold audit found a sign error in the initial attempted proof: the alternative (k_X,k_Y)=(c−2,2) requires v=0, not v=1. It also supplied the c=8 simultaneous-alternative contradiction. Both repairs are incorporated in Section 3; the original incorrect proof is not used. First cold auditor's independently executed evaluation counts by (m,c)=(2,8),(2,12),(3,12),(4,16) were 1,024,1,872,2,043,5,280, totaling 10,219, with zero theorem or stronger nonuniform-omission violations.

Class (e) initial standard-basis author test: 9,490 exact evaluations, zero violations; original proof showed nonuniform omissions confined to binary label (1,1). First cold audit strengthened this to no omission for nonuniform repeats using the singleton toggle argument in Section 4. Independent auditor counts for (m,c)=(2,8),(2,12),(3,12),(4,16) were 1,536,2,160,2,810,9,576, totaling 16,082, with zero violations of the stronger conclusion. A second independent cold audit of both (b*) and (e) rebuilt the corrected count/parity arguments and tested arbitrary quotient bases in (b,c)=(4,8),(6,6),(6,12),(8,16), where ambient G'=C2⊕C_b⊕C_c: 4,344 (b*) evaluations and 4,808 (e) evaluations, comprising 9,152 total and 6,864 nonuniform, zero violations. This included all permitted source parameters at each sampled ordered basis and eight lift-shift patterns (two uniform, six nonuniform).

Class (d) author standard-basis test: 13,386 evaluations, zero violations including nonuniform omissions only β. First cold audit independently reconstructed both p=1 signs and the c=6 double-exception contradiction, then tested 15,000 mixed-quotient-basis samples and exhaustively verified 27,216 uniform-lift tuples at c=6,b=6,p=3,q=2,x=2 across all 336 quotient bases. In 12,096 cases in the relevant D=±Z,2D≠0 branch, simultaneous u=1 omissions at J=0 and J=3 never occurred. Other branches admitted 1,008 simultaneous cases, which are permitted because their u=0 fibres are full. Second cold audit also passed, testing 14,892 evaluations across four mixed-basis models with zero violations, including 240 critical-branch tests (72 c=6,p=3 cases and 104 p=1 cases). Thus total first-audit tests were 42,216; second-audit 14,892. The branch restriction is preserved explicitly in Section 5.

No computation replaces the general proof. No claim is made that all sampled evaluations represent independently sampled mathematical events or that every test was over a distinct sequence. The exact statement and its limitations, rather than raw test volume, determine mathematical status.

## References

[1] A. Geroldinger and W. Yang, *On a classical zero-sum invariant*, arXiv:2608.19090v1, Proposition 4.2 (Schmid's classification), subsequent modifications defining b* and d*, and Theorem 4.7. https://arxiv.org/html/2608.19090v1. Classification credited to Schmid's cited Theorem 3.13; this work does not reproduce his classification proof.

[2] A. Geroldinger, G. Wang and W. Yang, *On a classical zero-sum invariant II: Disproof of a long-standing conjecture*, arXiv:2609.17127v2, 27 October 2026, Theorems B, 1.1–1.2, §4 Case 2 (one-hole translate coverage) and the open problem concerning rank-three and homocyclic groups. https://arxiv.org/html/2609.17127v2.

[3] W. A. Schmid, *The inverse problem associated to the Davenport constant for C2⊕C2⊕C_(2n), and applications to the arithmetical characterization of class groups*, Electron. J. Combin. 18(1) (2011), Paper P33, 42 pp., Theorem 3.13. https://emis.de/ft/6148.

**Priority and version note.** The cited source versions and specifically modified parameter ranges were inspected. This manuscript is an independent scoped argument using known atom forms, not a claim of first discovery. No exhaustive priority determination, external expert acceptance, or general rank-three solution has been established.

## Executable exact replay
Run `node verify.mjs` without dependencies. The included verifier exhausts two standard-basis ambient models over C2⊕C_(2m)⊕C_c, H generated by (0,2,0), imposing total h and checking indexed subset closure, zero-freeness, all seven parity characters, and the stronger nonuniform assertions. The actual four sets of evaluations are 1,024 class (b*) and 1,536 class (e) at (m,c)=(2,8), 3,072 class (d) at (2,8), and 4,374 class (d) at (3,6), totaling 10,006 evaluations with no violation. Some overlap earlier checks; not new distinct cases by assertion. `verification.json` records the exact output. The general proofs are independent of these tests.

**Literature status clarification (29 December 2026).** A later preprint by Gao–Geroldinger–Wang–Zeng, [arXiv:2611.24775v6](https://arxiv.org/html/2611.24775v6), revised December 20, proves exact Davenport constants for fixed-rank homocyclic groups at all sufficiently large exponents (Theorem 1.2). The first part of its Proposition 9.1 proof in §9.1 directly implies that, for any fixed rank s, sufficiently large n satisfies ν(C_n^s)=s(n−1)−1, including rank three. The general nonhomocyclic rank-three question and cases not covered by that eventual result are distinct. This manuscript concerns its particular lifted configurations, exact index-two subset-sum coverage and/or selected-flag obstruction, not a proof of the already established eventual homocyclic result. Its scoped mathematical statements are unchanged. We checked the updated primary implication, not independently replayed the entirety of Theorem 1.2.
