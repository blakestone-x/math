# Slow Tribonacci walks: prior-aware sharper bound, exact constant-candidate algorithm, and typical depth

Candidate distinct refinement of a previously solved question. Luke Pebody (2023) already answers Spiro Question3.3; this is an alternate short derivation of the known boundedness, a sharper explicit bound using his prior existence threshold, a constant-candidate exact algorithm, and typical-depth concentration. No new named solution or claim about the exact smallest bound.

## 1. Sources and statement

Fan Chung, Ron Graham and Sam Spiro, *Slow Fibonacci walks*, Journal of Number Theory 210 (2020), 142–170, DOI 10.1016/j.jnt.2019.09.016, direct published author PDF https://mathweb.ucsd.edu/~ronspubs/20_01_fibonacci.pdf#page=29, p.170 Question8.5 asks about n-slow Tribonacci walks. Sam Spiro, *Problems that I would like Somebody to Solve*, dated 17 May 2021, §3.2, Question3.3, https://mathweb.ucsd.edu/~sspiro/Research/Problems2Solve.pdf#page=4, is precise: for positive integer starting triple (w_1,w_2,w_3), w_{j+3}=w_j+w_{j+1}+w_{j+2}, choose the largest possible index s with w_s=n, and let p(n) count triples attaining that index. Is there an absolute bound on p(n) whenever it is finite? Both sources explicitly ask, the latter reports p(61)=9 and says p(1)=p(2)=∞. The 2020 paper characterizes the analogous Fibonacci walks and proves multiplicity ≤2 (with earlier results credited); Jones–Kiss (1998), https://ami.uni-eszterhazy.hu/uploads/papers/finalpdf/AAPASM_25_from21to37.pdf, concerns maximal index for the two-term Fibonacci recurrence and is direct prior for the general idea of a polynomial-time maximal-index algorithm, not this third-order theorem. Mandatory direct prior found by independent priority reviewer: Luke Pebody, *On Tribonacci Sequences*, arXiv:2301.12146v1 (28 January 2023), https://arxiv.org/pdf/2301.12146. Theorem2 explicitly answers Spiro with p(n)≤561001. Theorem3 gives f_k(n)≤ceil(1500 n/α^(3k/2))² and Theorem4 gives existence of a positive length-k walk for n>0.2 α^(3k/2); hence the critical depth scale itself is prior. Theorem5 already extends bounded multiplicity to cubic c=1 with a,b≥0, a+b>0 and exactly one real root, and Section4 asks broader recurrences; no new claim for that generalization. Our distinct refinements are explicit improved p(n) bound below, uniform bounded future-coordinate window, constant-candidate polynomial bit enumeration, and statistical depth tail. Direct full source has no algorithm statement. These conclusions are partly elementary corollaries of the prior phase bounds, with the forward-coordinate spectral localization giving an alternate direct route. Live repo queries returned no same prior-aware refinement. No claim of first solution or exhaustive priority.

Write α for the unique real root of x³−x²−x−1=0 (1<α<2).

**Theorem.** There are absolute constants K,C<∞ such that for every n≥3:
1. 1≤p(n)≤K, recovering Pebody’s positive answer to Spiro Question3.3. In fact §6 gives the explicit improvement p(n)≤3763 by using Pebody Theorem4.
2. The maximal index s(n) satisfies
   (2/3)log_α n−C≤s(n)≤log_α n+C.
3. Every n-slow walk has |w_{s(n)+1}−αn|≤C and |w_{s(n)+2}−α²n|≤C.
4. All slow starting triples and their maximal index can be computed exactly in polynomial time in the bitlength of n, using a bounded number of candidate future pairs and O(log n) inverse recurrence steps each.

For uniform integer n in [N,2N], the lower depth bound is deterministic, and the upper excess satisfies
P(s(n)−(2/3)log_α n>t)≤C α^{−3t}  for t≥0, with absolute C.
In particular typical depth is (2/3)log_α n+O_P(1), with all fixed moments of the centered depth bounded (and E s=(2/3)log_α N+O(1)). The deterministic upper coefficient 1 is attained along the sequence from (1,1,1). No assertion of a single centered depth limiting distribution or an exact universal maximum for p(n).

## 2. Spectral structure of the integer transfer

Let
T = [[0,1,0],[0,0,1],[1,1,1]],
so T^m (w_1,w_2,w_3)^t=(w_{m+1},w_{m+2},w_{m+3})^t for m≥0. Its determinant is 1 and
T^{-1}(a,b,c)^t=(c−a−b,a,b)^t,
hence integer points can be pulled back exactly.

The characteristic polynomial x³−x²−x−1 has critical points at −1/3 and 1, with both critical values negative, so it has exactly one real root α∈(1,2) and two distinct complex conjugate roots β,β-bar. Their product with α is 1, whence |β|=α^{−1/2}. Let v=(1,α,α²)^t be the strictly positive Perron vector. Let P be the real spectral projection onto Rv along the real invariant plane for β,β-bar, and Q=I−P. The matrix is diagonalizable over C and its stable plane is similar over R to multiplication by β in C. Thus with Euclidean operator norms and an absolute constant B,
||T^{-m}||≤B α^{m/2},   ||T^m Q||≤B α^{−m/2}     (m≥0). (2.1)
No Diophantine approximation theorem is required. These uniform inequalities follow directly by conjugation to diagonal form.

We also have for all m≥3 and positive x∈R³,
(T^m x)_1≥b α^m ||x||                                  (2.2)
for an absolute b>0. To see this without assuming any cancellation estimate, T is primitive: T³ has strictly positive entries (check multiplication). Hence its positive left Perron eigenvector ℓ can be normalized by ℓ^t v=1, and P=vℓ^t. By (2.1), the first row of α^{-m}T^m converges to ℓ^t, which is entrywise positive, giving a uniform positive lower bound on every entry for large m. For the finitely many m≥3 left, positivity follows from T³>0 and T nonnegative with all columns nonzero. Therefore first-row coefficients are all ≥b α^m (decrease b for finitely many m); sum coordinates of x dominates Euclidean norm. This also guarantees a finite maximal index s(n): for all positive integer x the reached first coordinate grows at least bα^m once m≥3. For n≥3, s≥4 because (1,1,n−2) has w_4=n. At this index every coefficient is positive, so finitely many triples can hit any fixed n. For n=1,2 no hit from index4 onward, and any pair of first two positive integer values with third n gives a slow walk; p(n)=∞ precisely in these exceptional cases.

## 3. Uniform construction of a deep positive walk

Fix n large. Choose integer vector
Y_n = (n, round(αn), round(α²n))^t.
Its difference from n v has norm bounded by 1. For every m≥0, by (2.1),
T^{-m}Y_n= n α^{−m} v + T^{-m}(Y_n−n v),
||T^{-m}(Y_n−n v)||≤B α^{m/2}.
Thus all three coordinates are strictly positive whenever n α^{-m}>B α^{m/2} (because min coordinate of v equals 1), equivalently α^{3m/2}<n/B. They are automatically integers by unimodularity. Choose m=max(0,floor((2/3)log_α(n/(2B)))) for sufficiently large n (we only use the estimate when n>2B). Then T^{-m}Y_n is a positive integer starting triple reaching n at index m+1. Consequently
s(n)≥(2/3)log_α n−C_0.
Extend to all n≥3 by increasing C_0 over finitely many small n. By (2.2) any m=s(n)−1≥3 satisfies n≥b α^m, yielding upper s(n)≤log_α n+C_1.

This alternate construction recovers the scale already established by Pebody's Theorem4 (with a stronger explicit constant than required for this simple derivation): the expanding backward conjugate directions have modulus α^{m/2}, while the positive backward Perron direction has length nα^{-m}. Their balance is n≈α^{3m/2}.

## 4. Uniform multiplicity and exact algorithm

Consider any slow starting vector x∈Z_{>0}³. Put m=s(n)−1 and Y=T^m x=(n,w_{s+1},w_{s+2})^t. By (2.2), ||x||≤b^{-1} n α^{-m}. The projection of Y on the Perron line is of form λ v. Since Y_1=n, λ=n−(QY)_1, hence
Y−n v = QY−(QY)_1 v.
Using (2.1),
||Y−n v||≤(1+||v||) ||T^m Qx||≤(1+||v||)B b^{-1} n α^{−3m/2}.
The lower depth bound of §3 makes the last quantity at most an absolute C_2, independent of n and of the particular slow triple. This proves the next-two-coordinate bounds claimed.

For fixed n and m, T^m is injective, so distinct slow starting vectors yield distinct integer pairs (Y_2,Y_3). These lie in a rectangle of side lengths 2C_2. There are at most (2 ceiling(C_2)+2)^2 such integer pairs. This supplies an alternate direct proof of Pebody’s known finite-multiplicity result. A sharper explicit numerical bound then follows in §6, retaining his prior existence threshold.

Algorithm: enumerate all positive integer pairs (j,k) in that fixed rectangle around (αn,α²n), taking an integer bound larger than C_2 and allowing a small extra margin for computing the centers. For each Y=(n,j,k), repeatedly replace by T^{-1}Y=(k−n−j,n,j), continuing while all three entries are positive, recording the largest number d of valid backward steps. The same replacement at each later step uses the current coordinates, not the original n. This returns the largest m for which T^{-m}Y is all positive: if T^{-m}Y is positive, applying nonnegative T any smaller number of backward steps produces positive coordinates, so there is no later recovery after failure. If all valid steps continued indefinitely then (2.2) would eventually contradict n fixed. The largest d over these pairs equals s(n)−1: every pair with positive d gives a legitimate walk reaching n, and every slow walk arises from a candidate pair by §4. Keep exactly pairs attaining that largest d and their resulting starting triples. Distinct pairs give distinct triples. Existence of at least one candidate is guaranteed by the theorem, not a numerical heuristic.

Each candidate requires O(log n) inverse recurrence steps by (2.2). During successful steps coordinates never exceed their previous maximum: the new first coordinate is positive and less than the previous third, and the two other coordinates are carried over. The unsuccessful last step is also O(n) in modulus. Thus all integers have O(log n) bits. The algebraic centers can be approximated to absolute error ≤1/4 using certified isolating rational intervals for the fixed cubic root, O(log n) bisection steps over [1,2] where polynomial is monotone (strictly for x>1); similarly approximate α². Padding the rectangle by 1 includes all exact candidate pairs and still enumerates only a constant number. All steps, including comparisons and root isolation, take polynomial bit complexity. One can choose effective constants from the fixed 3×3 diagonalization bounds and a rational bound for the remainder in (2.2); finite exceptional n checked up to the resulting fixed threshold or covered by enlarged constant. No efficient irrational equality test or floating-point assumption is needed.

## 5. Typical depth and optimal deterministic upper coefficient

The lower bound holds for each n. To control excess for n uniform in interval [N,2N], fix any m≥3. If s(n)≥m+1, shift a slow walk forward by s(n)−(m+1) terms; its new positive initial triple reaches the same n at index m+1. Consequently every such n has a positive integer triple x satisfying (T^m x)_1=n≤2N. By (2.2) each coordinate is at most 2b^{-1}N α^{-m}. The number of such triples is ≤(2b^{-1}N α^{-m})³ (if the bound is <1 the set is empty), so the number of possible distinct n is bounded by the same quantity. Divide by N (interval cardinality at least N). With m=floor((2/3)log_α N+t)−1 for large N, if s(n)−(2/3)log_α n>t then s(n)≥m+1. Therefore
P(s(n)−(2/3)log_α n>t)≤C N² α^{−3m}≤C' α^{−3t}.
Small N or m<3 absorbed by increasing constant; for m<3 the threshold t is bounded above. Combined with deterministic lower bound, this gives uniform fixed-power moments (even exponential moments in a sufficiently small neighborhood of zero) of the centered depth. Since log_α n−log_α N is bounded on [N,2N], claimed typical depth and mean follow.

The upper coefficient 1 cannot be improved for all targets: take n=w_s from starting vector (1,1,1). Positivity gives this triple the smallest possible value at every index s≥4; its recurrence values strictly increase there, so no walk at index s+1 or later can hit n. Thus s(n)=s exactly on that subsequence, and PF asymptotics gives n∼const α^s. This is why the deterministic lower and statistical typical depth should not be misreported as a universal asymptotic equality.

## 6. Explicit improvement using Pebody's prior existence theorem

At maximal index s=m+1, no length s+1 walk exists. Pebody Thm4 implies n≤0.2 α^(3(s+1)/2)= (α³/5) α^(3m/2)<1.246 α^(3m/2), since 1.839<α<1.840. We now use this known inequality to improve his p(n) upper bound without claiming a new threshold.

Write β=b+ic, b=(1−α)/2, c=sqrt(1/α−b²)>0. For initial unit vector e_i, write its sequence w_{j+1}=P_i α^j+2 Re(B_i β^j) for j≥0. Solving the three initial conditions x=(x_0,x_1,x_2)=e_i gives
D=α²−2bα+1/α=2α²−α+1/α,
P_i=(x_2−2b x_1+x_0/α)/D,
Re B_i=(x_0−P_i)/2,
Im B_i=((α−b)P_i+b x_0−x_1)/(2c).
All constants admit the following simple certified rational intervals. The signs of the cubic at 1839/1000 and 1840/1000 are opposite and its derivative positive there. Substituting these rational endpoints yields 5.467<D<5.477, 0.0992<P_1<0.0995, 0.1532<P_2<0.1537, 0.1826<P_3<0.1830, −0.420<b<−0.4195, 0.605<c<0.608. In the formulas for Re and Im B, these bounds give respectively |Re B_i|<(0.451,0.077,0.092) and |Im B_i|<(0.17,0.542,0.35) for i=1,2,3. Squaring and summing gives |B_i|<0.56 for every i. Moreover |β−α|≤sqrt(2.26²+0.608²)<2.35. Thus 2|B_i||β−α|<2.64; also |β|=α^−1/2<0.738.

For m≥6 each first-coordinate coefficient is
w_{m+1}(e_i) ≥α^m(P_i−2|B_i|α^(−3m/2)) >0.094 α^m,
since α^−9<0.0042 and 0.0992−1.12·0.0042>0.094. So Σ_i x_i≤n/(0.094 α^m) for every positive starting triple. Its first next-value error at a slow hit is
|w_{s+1}−αn|≤2.64 α^(−m/2) Σ_i x_i ≤ (2.64·1.246/0.094)<35.
Likewise the next consecutive error |w_{s+2}−αw_{s+1}| is at most the identical bound times |β|<0.738, hence <26. Consequently there are at most 71 admissible integer values j=w_{s+1} (interval length 70) and, for each j, at most 53 admissible integers k=w_{s+2} (interval length 52). Injectivity gives p(n)≤71·53=3763. This is a conservative integer bound, not asserted sharp. It is simpler for the algorithm to enumerate the slanted two-step window than the rectangle, with the same constant complexity.

For remaining m=3,4,5, the prior threshold gives n≤19,48,120 respectively (use α<1.840 and square rational bounds); coefficient rows are respectively (1,1,1),(1,2,2),(2,3,4). Since first two initial coordinates determine the third, for m=3 count at most 19², for m=4 count at most 48·24, and for m=5 count at most 60·40; each is <3763. This finishes explicit global bound. The argument depends on Pebody Theorem4 for its numerical constant, whereas the independent qualitative proof in §§2–4 needs no prior threshold.

## 7. Exact sanity check (not part of proof)

A simple integer dynamic program checks all target n≤1,000,000. For each coefficient triple d=e_1^t T^m (m≥3), total minimum t=d_1+d_2+d_3; for n≥t the number of positive starting triples at this fixed depth is the coefficient of z^{n−t} in product_i (1−z^{d_i})^{-1}, obtained by three successive ordinary unbounded coin loops. Keep counts from latest feasible depth for each integer n. The independent JS loop returned p(61)=9, s(61)=7 as source and maximum observed p=11 at n=5970,14508,14589,14738,15012 among the tested range. No assertion of exact global bound 11 follows or is needed.

## 8. Scope

Pebody already answered Question3.3; the distinct contributions here are a sharper explicit numerical bound conditional only on his prior existence theorem, alternative elementary proof, certified algorithm enumerating all slow triples, and quantitative statistical depth concentration. These are refinements, not a new named solve; the broader 2020 Question8.5 is exploratory. The companion transfer argument is general mathematical reasoning from unimodularity, dominant positive eigenvector and equal-modulus conjugates, with no claim of a new Pisot theory. In particular it differs from the two-term Fibonacci exact classification and algorithms credited above. No external acceptance, Lean proof or public changes.
