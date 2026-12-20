# Golden-ratio packing with nonmonotone costs: a Catch-Up structural reduction

**Scope.** An independently audited packing lemma and conditional obstruction to a first-pair loss, not a proof of the 2/5 nonloss band. We compared the exact terminology against prior internal batch 1521 (arbitrary holes 11/27) and 4089/4087 (ordered greedy Wythoff arithmetic counterexample below (3−φ)/4); neither claims the following displacement bound for arbitrary increasing deficit offsets and unordered witnesses.

## Lemma
Let U_1<...<U_q be positive integers, and W_i=U_i+D_i with D_i positive integers. Assume all 2q U_i,W_i are distinct and lie in [1,b]. Put φ=(1+√5)/2, k_- = max(0,max_i(i-D_i)), k_+ = max(0,max_i(D_i-i)). Then
\[
 b\ge W_q\ge \phi^2q-\phi k_--k_+-\phi^2.
\]
It does not require chronological order of W, smallest-eligible choices, contiguous occupied offsets, or distinct D.

For each i put r_i=#{j<i:W_j<U_i} and H_i=U_i-i-r_i. The latter counts unused positive offsets through U_i, since W_j>U_j implies j≥i cannot bring a witness below U_i. Thus H_i is nonnegative and nondecreasing, and U_i=i+r_i+H_i. Let C=k_-/φ+k_++φ², M=(C+k_-)/φ+k_+. We prove simultaneously
\[
 \phi i-C\le U_i\le \phi(i+H_i)+(C+k_-)/\phi .
\]
Assume the inequalities at earlier indices, vacuously at i=1. Then W_j≥φ²j−C−k_- and therefore r_i≤(U_i+C+k_-)/φ². Combining with the count identity and 1−φ^{-2}=φ^{-1} gives the upper bound. For the lower bound suppose U_i<φi−C. The already proved upper bounds for j<i give W_j≤φ²j+φH_i+M. Every positive integer j strictly below a=(U_i−φH_i−M)/φ² then satisfies j<i and W_j<U_i. There are at least a−1 of them (valid also if a≤1). Thus r_i≥a−1 and
\[
 U_i \ge \phi i+(\phi-1)H_i-M/\phi-\phi\ge \phi i-C,
\]
as M/φ+φ=C by the chosen C. Contradiction. Finally W_q≥U_q+q−k_- gives the lemma. In particular symmetric k=max(k_-,k_+) implies q≤b/φ²+k+1. The [ordered greedy construction from batch 4087](../lower-midpoint-ascent-obstruction-4087/theorem.md) shows that the leading coefficient φ² at k=O(1) cannot improve in general.

## Consequence for Catch-Up near 2/5
Fix the actual first-pair board after first pick 3 and actual reply y≥6: x=y−2, remaining [4,N] minus y, b=N−x (three fixed low holes and one high hole). Under [1521's §4 terminal arithmetic](../eleven-twenty-sevenths-arbitrary-boards-1521/theorem.md), the near midpoint case, central triple, and right endpoint pair feasibility require only 3x≥2b+O(1) together with x>b/2+O(1). The sole other sufficiency is t≥2q+p+O(1), where t≥2x−O(1), p≤q+O(1), and q is number of ascents. For a concrete guard use x≥2N/5+27. Here h=4, l=3, g=1, F=6 and C₀=11 in 1521. This guard ensures all first-pair terminal conditions other than the final left-pair inequality t≥2q+p+25. In that branch t≥2x−8 and p≤q+11; a putative loss thus gives 3q>2x−44≥(4/3)b−44, hence q≥(4/9)b−O(1). The lemma forces
\[
 \max_i|D_i-i|\ge (4/9-1/\phi^2)b-O(1)>0.0624b-O(1).
\]
Thus the 2/5 first-pair band is safe for any forced-loss extraction that can be chosen with sublinear cost displacement, even if the deficits skip many labels and the witnesses are out of order. A general nonloss claim would still require an independent theorem controlling displacement or handling the highly disordered cases. No proof of such a control exists here.

Auxiliary: adding only the high–low pair count of the previous private note to the 1521 scalar inequalities is not enough by itself as an optimization certificate. Normalizing b=1,x=2/3, take q=p=j=.45, s=.67, d=.27, R=0. This satisfies the existing depletion and late-large-card inequalities with margin, while t=x+s<2q+p, and its J length about .2167 is below the .2933 early-count capacity. This is not an actual arithmetic or strategic transcript, only a scalar relaxation obstruction.


### Many large displacements
For any K≥0 let r count rows with |D_i−i|>K and remove these rows from the packing (this is a purely numerical subsequence, not a gameplay move). If a surviving row has new index i' then 0≤i−i'≤r, so |D_i−i|≤K gives k_-≤K and k_+≤K+r in the subsequence. Applying the lemma to its q−r rows gives
\[
 b \ge \phi^2 q-\phi^2K-(\phi^2+1)r-\phi^2.
\]
The trivial empty-subsequence case holds as well, since the right side is then negative. Thus a 2/5 obstruction with q≥4b/9−O(1) must have at least (φ²(4/9−1/50)−1)/(φ²+1)·b−O(1)>.0307b−O(1) rows with displacement above b/50, and cumulative displacement at least .000614b²−O(b). This shows genuinely global disorder, not a handful of outliers.

[The optional exact arithmetic checker](check.cjs) checked all 104,962 ordered U / unconstrained W lists with b≤12,q≤4 using exact signs of rational quadratic-field values a+bφ (compare squares against 5 only when signs differ). Neither proof depends on this finite check.

Integrating the stronger whole tail inequality in K gives a sharper bound. Put \(\delta=4/9-\phi^{-2}\); then \(r(K)\ge \phi^2(\delta b-K)/(\phi^2+1)-O(1)\) for \(0\le K\le\delta b\). The identity \(\sum_i|D_i-i|=\int_0^\infty r(K)\,dK\) gives total displacement at least \(\phi^2\delta^2 b^2/[2(\phi^2+1)]-O(b)>0.0014b^2-O(b)\).
