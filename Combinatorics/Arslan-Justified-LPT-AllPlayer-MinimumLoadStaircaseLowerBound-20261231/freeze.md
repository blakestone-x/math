# An all-player staircase lower bound for the justified-versus-LPT minimum-load objective

Source: B. Arslan, *Balancing a decreasing sequence under a round-robin constraint*, arXiv:2612.46879v1, §9 Question 2, asks how much a justified rule can improve LPT. This note treats the smallest final load, distinct from the makespan. In the source's justified rule a player may be selected only if its current total is at most the total of every player with no more jobs. LPT chooses a minimum total regardless of counts.

For n≥2 let S_n be the supremum of J/L over positive-work finite nonincreasing job sequences and valid runs for which L>0, where J is the minimum final load of a justified run and L that of LPT. The following all-n family proves

   S_n ≥ (7n−4)/(6n−3) = 1+(n−1)/(6n−3),     liminf_{n→∞} S_n≥7/6.

For n=2 this is exactly the already obtained 10/9. For n=3 it is 17/15, so the conjecture that the two-player 10/9 extends to all n is false. Unlike the exact makespan theorem, the matching upper for general n is not proved here. The family suggests the precise conjecture that equality holds for every n.

## Construction and complete schedules

Fix n≥2; set p=n, x=2n−1, g=n−1, L=3x=6n−3, and J=L+g=7n−4. There are n−1 low players A_i (i=0,...,n−2) and one high player H. The sorted sequence is

1. One job h=J−x=5n−3.
2. The n−1 jobs x+(n−2),x+(n−3),...,x (one each).
3. The n−1 jobs x,x,...,x.
4. The n jobs x,x−1,...,p.
5. The n−1 jobs p,p,...,p.

Length 1+(n−1)+(n−1)+n+(n−1)=4n−2. All terms are positive, weakly descending, and the last of step4 equals p because x−(n−1)=p. In step1, h exceeds x+n−2=3n−3 as n≥2. For n=2 the sequence is (7,3,3,3,2,2).

Shared prefix: Give h to H and the descending n−1 jobs of step2 to distinct empty A_i, with x+i given to A_i. These are min-load choices. At step3 give each job x to the smallest still-bare A_i in order i=0,...,n−2. Each completed A_i has load b_i=2x+i, while any bare low has load≤x+n−2<2x. The high load h=2x+g exceeds b_{n−2}=2x+n−2, so these are minimum-load choices. After step3 H has count1 and load h, each A_i has count2 and load b_i=2x+i.

Justified continuation: Give first step4 job x to H. It is eligible because it is the only player of count≤1; its load becomes J. Define y_i=x−(i+1), i=0,...,n−2, the remaining step4 jobs in descending order. Give y_i to A_i. Its current count2 and load b_i is minimum among all remaining count≤2 players: H has count2 but total J larger than all b_i, and any earlier processed A_j has count3. The resulting low load is
  b_i+y_i = 2x+i+x−i−1=3x−1=L−1=J−p.
After step4 all low loads equal J−p, high J. Give step5's n−1 jobs p to distinct lows, which are successive minimum-load choices. All justified final loads equal J.

LPT continuation: Before step4 the low bases are strictly increasing and below h. Give first step4 job x to A_0, obtaining 3x=L. For i=1,...,n−2, the next job x−i goes to A_i because its bare base 2x+i is smaller than any completed low load L (largest bare base 5n−4<L) and lower than h. Each obtains 3x=L. At this point only H remains bare, h=5n−3=L−p<L, so the last step4 job p goes to H, also giving load L. Thus all n LPT loads equal L before step5. The n−1 copies of p raise n−1 distinct minima to L+p, leaving one at L. This holds under all tie choices from this point and the LPT load multiset is tie-invariant throughout. The exact ratio is J/L.

## Scope and context
This finite construction establishes an all-n lower bound for the minimum-load objective and disproves the uniform 10/9 guess already at n=3. Known general LPT machine-covering bounds (against arbitrary optimal allocations, not justified allocations) are classical. Csirik, Kellerer and Woeginger, *The exact LPT-bound for maximizing the minimum completion time*, Operations Research Letters 11(5), 281–287 (1992), DOI 10.1016/0167-6377(92)90004-M; actual publisher abstract states exact LPT/OPT=(3n−1)/(4n−2). Consequently their theorem bounds S_n≤(4n−2)/(3n−1), but does not settle the justified comparator.

The same research program established the exact all-n makespan ratio (7n−3)/(6n−2), distinct extremal construction/objective. The present minimum-load family does NOT prove a sharp upper. The previously published two-player minimum-load proof gives 10/9; the family agrees at n=2 but is strictly larger for n>2.

The first-divergence capacity argument for makespan has no direct min-load dual: the last job of the global sequence need not be the final job of the least-loaded player, so a bound by the smallest remaining job cannot control average overshoot. A tentative lower-only abstract capacity approach should not be treated as a general upper.
