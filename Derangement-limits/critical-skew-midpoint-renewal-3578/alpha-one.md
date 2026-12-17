# Borderline critical skew renewal: an exact weighted parity criterion

December 17, 2026. Independent-audited companion, separate from the marked stable-bridge theorem. It does not require convergence of individual length profiles.

Let C be an infinite skew-closed permutation class; write a_l for its number of skew-indecomposable size-l letters, and c_n for |C_n|. Choose r>0 so p_l=a_l r^l sums to one. Define u_n=c_n r^n, M(n)=Σ_{l≤n} l p_l, and let f_l(t) denote the fraction of size-l letters whose displacement set contains t, set to zero if a_l=0. Assume M(n)→∞, M is slowly varying, and
     
    u_n ∼ 1/M(n).
     
These are explicit renewal conditions; a sufficient tail hypothesis is stated below. Define
     
    B_p(n)= [Σ_{l≤n} p_l Σ_{|t|<l, t≡p−l (mod 2)} f_l(t)]/M(n),  p=0,1.
     
**Theorem.** At size n the derangement ratio equals 1−B_{n mod 2}(n)+o(1). It converges if and only if B_0(2j) and B_1(2j+1) both tend to the same value. This is an exact weighted-average criterion: the letter occupancy fractions are allowed to oscillate along each parity.

**Proof.** By unique skew factorization, u_n is the renewal mass of p. Only the unique skew block strictly straddling the midpoint can contain a fixed point; if the midpoint is a skew cut, none can. In a candidate block of length l with prefix and suffix lengths i=(n−l+t)/2 and j=(n−l−t)/2, the relevant displacement is t=i−j, and a fixed point at those lengths has exact probability
     
    p_l (u_i u_j/u_n) f_l(t).
     
This follows by independent prefix and suffix choices and the shift in the local displacement. Choose a fixed 0<ε<1/2. For l≤εn, all t with |t|<l and the stated parity give nonnegative integer i,j and a strictly midpoint-straddling block. Such i,j both lie in [(1/2−ε)n,n/2], so slow variation and u_n∼1/M(n) give u_i u_j/u_n=(1+o(1))/M(n) uniformly. The accumulated replacement error is o(1) since f_l≤1 and Σ_{l≤εn} l p_l≤M(n). Without marks, the number of admissible t for each l is either l or l−1 (a lattice of spacing two inside −l<t<l). Thus the total mass of these short straddling blocks is M(⌊εn⌋)/M(n)+o(1)=1+o(1), because the error from replacing l or l−1 by l is at most Σ_l p_l/M(n)=1/M(n). All other blocks therefore contribute o(1), including any unmarked cut configurations. Finally, the normalized marked sum over εn<l≤n is bounded by (M(n)−M(⌊εn⌋))/M(n)=o(1). This proves the formula and its convergence equivalence.

**A sufficient tail hypothesis.** In this setting p has span one (the singleton letter occurs). If Pr{step>n} is regularly varying with index −1 and mean is infinite, [Erickson, *Strong renewal theorems with infinite mean*](https://doi.org/10.1090/S0002-9947-1970-0268976-9), (2.4) and its arithmetic discussion on pp. 266–267, give m(n)u_n→1 for m(n)=E[min(step,n)] and m(n)∼M(n). The slow variation of m follows from his Lemma 1. Thus the theorem applies whenever that tail hypothesis holds, including p_l∼c l^−2 L(l) for slowly varying L with Σ_l L(l)/l infinite, by Karamata's tail estimate. No concrete permutation alphabet with such a tail is constructed here; this is a conditional convergence theorem in the specified renewal regime, not a global settlement of Vatter Question 4.3.
