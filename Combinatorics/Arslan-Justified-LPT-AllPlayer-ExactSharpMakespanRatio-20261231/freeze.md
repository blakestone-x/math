# Sharp justified-versus-LPT makespan ratio for every player count

Source B. Arslan, *Balancing a decreasing sequence under a round-robin constraint*, arXiv:2612.46879v1, §9 Question 2 (actual source lines473–475): asks how much a justified rule can improve LPT. The source Theorem 15 instead compares LPT and arbitrary round-robin block allocations and gives (5n−2)/(4n−1) for the largest total: a different comparator, not the present question. Our earlier two-player LP/Lean packet gave 11/10, and finite all-player LP reduction gave effective rational attainment but no closed expression. We now prove the exact all-player makespan factor, with an elementary proof and formula-attaining family, replacing the earlier finite enumeration for this objective. The question may also encompass minimum load or other majorization totals; those are not claimed here.

## Statement

For integer n≥2 and any finite nonincreasing sequence of nonnegative real jobs, let L be the largest final load in an LPT run (assign any minimum current load) and J the largest final load in any justified run. At each step a justified run may select player i provided its current load is at most the load of every player j holding no more jobs than i. All players initially have zero jobs and zero load. If total work is positive then J>0.

Theorem. The exact worst ratio over all such sequences and all valid runs is

   R_n = sup L/J = (7n−3)/(6n−2) = 1+(n−1)/(6n−2).

It is attained by an explicit length-(2n+2) positive integer sequence and a justified perfectly balanced allocation. Hence the asymptotic sharp universal improvement factor is 7/6. In particular n=2 recovers 11/10 by a conceptual proof with no linear-programming certificate or case enumeration. The theorem gives the makespan part of source Q2 for every n, not arbitrary block permutations, minimum-load objective or all partial sums.

## Upper bound

It suffices to consider L>J. LPT produces the same multiset of loads at each time regardless of tie choices: replacing one minimum load a by a+x yields the same multiset when several players tie at a. We may therefore choose an LPT representative run that exactly follows the given justified run (same players and hence same counts) as long as that run selects a minimum-load player, and after its first strict nonminimum choice use any LPT continuation.

In this representative LPT run choose a player with final load L and truncate the job list immediately after its last positive job p. All retained jobs are at least p>0, the LPT target already attains L, and all justified prefix loads are at most the original J. If the prefix total is W, then immediately before p the selected player's load L−p is minimal, so every other LPT load is at least L−p. Thus n(L−p)+p≤W≤nJ, yielding the classical critical-job bound

   g:=L−J ≤ a p,   a=(n−1)/n.       (1)

The first strict nonminimum justified choice must occur within this prefix: otherwise the runs coincide through it and L≤J. Let x≥p be the job at this first divergence, and b_i the shared base loads immediately before it. The chosen player has some count k≥1, because its load exceeds a nonnegative minimum and an empty player has load zero. Every player with strictly smaller load than the chosen player must have count strictly greater than k by justification. In particular a minimum-load player holds at least two earlier jobs, each of size≥x. Consequently all base loads satisfy

   b_i ≥ 2x.       (2)

No extra assumption about orientations, counts after divergence, or number of jobs is needed. The chosen player's load is in fact strictly greater than 2x and receives x under cap J, but we will not need that further bound.

There remain only jobs in [p,x], including x and critical p. For each player let

   c_i=floor((J−b_i)/p),   K=floor((J−2x)/p).

The base loads are ≤J (they are justified prefix loads). A feasible justified continuation under cap J can assign at most c_i further jobs to i, since their sizes are all ≥p. By (2), 0≤c_i≤K. In particular the total remaining job count N≤Σ_i c_i, and K≥1 since at least one job remains. Also by definition of the floor,

   2x+Kp ≤ J.      (3)

Now consider the LPT continuation in the truncated instance, and let k_i be its number of further jobs assigned to player i (including p for the critical player r). There are two possibilities:

* If k_r≤c_r, then its last job is exactly p and all the other k_r−1 jobs are at most x. Therefore
 L≤b_r+(k_r−1)x+p
  = b_r+k_r p+(k_r−1)(x−p)≤J+(K−1)(x−p).
* If k_r>c_r, then Σ_i k_i=N≤Σ_i c_i implies some other player j has k_j<c_j. Just before p is assigned to r, that other player's load is its final truncated load, and is at most
 b_j+k_j x = b_j+k_j p+k_j(x−p)
 ≤ J−p+(K−1)(x−p),
 since k_j≤c_j−1≤K−1. The critical player's preassignment load is minimal by LPT, so adding p gives the same upper bound.

Hence in all cases

   g ≤ (K−1)(x−p).       (4)

This is the crucial comparison: the range of the remaining jobs and the maximum residual cardinal capacity, not the total number of players or jobs, controls any gain from the justified run. We have used justification only at the first divergence; after that, it suffices that the competing run can meet cap J. If K=1, (4) contradicts g>0, so K≥2.

Use (3) in (4):

   g ≤ (K−1)/2 · [J−(K+2)p].

Equivalently, with g/J=u>0, y=p/J, (1) gives y≥u/a, and the last inequality gives
  1≥2u/(K−1)+(K+2)y≥[2/(K−1)+(K+2)/a]u.
Therefore

  u≤a/[K+2+2a/(K−1)]≤a/(4+2a).

For the final inequality, for K=2 the denominators agree. For K≥3 their difference is (K−2)(1−2a/(K−1))≥0 since a<1 and K−1≥2. Substituting a=(n−1)/n yields
   L/J=1+u≤1+(n−1)/(6n−2),
as claimed. This also proves every prefix largest-load comparison if one takes that prefix as the finite instance, with its own J.

## Sharp integer staircase

Let n≥2, J=6n−2, p=n and x=2n−1. There are n−1 high players H_i, indexed i=0,...,n−2 with initial base
   b_i=J−x+i=4n−1+i;
and one low player D. Take the following finite descending job sequence:

1. Initial n−1 jobs b_{n−2}, b_{n−3},...,b_0 (one per high player).
2. Two jobs x,x (to low player D).
3. The n−1 jobs x,x−1,...,p+1.
4. Two jobs p,p.

The list has (n−1)+2+(n−1)+2=2n+2 positive jobs, nonincreasing since b_0=4n−1>x=2n−1>p=n for n≥2. The range in step 3 has exactly n−1 terms. All comparisons including n=2 are valid.

For the justified run, the first n−1 high-base jobs go to distinct previously empty players, and the first x to the last empty player D. It gets second x because its load x is minimal. At this point its load 2x=4n−2 is strictly below every high base, but it holds two jobs while each high player holds one. Assign the step-3 job x−i to H_i in ascending i. At its assignment H_i still has one job; all other players with no more jobs are the remaining high players H_j (j≥i), whose initial base loads b_j≥b_i. Previously completed high players and low player each have two jobs, so they need not be compared. Each H_i ends at b_i+(x−i)=J. Give the last two p jobs to D, which first has load 2x=J−2p and then J−p, thus each is a minimum-load decision. Final justified loads are all J.

LPT acts the same in steps 1–2. Its first job in step 3, x, is given to the low player D since 2x<b_0; its load becomes 3x=6n−3=J−1. For i=0,...,n−3 assign the next step-3 job x−(i+1) to H_i: it is the smallest still-bare high base and is strictly below every completed load J−1, because the largest bare base b_{n−2}=5n−3<J−1. The resulting load is b_i+x−i−1=J−1. (For n=2 there are no such jobs.) Consequently after step 3 the unique still-bare player is H_{n−2}, with load J−(p+1), and all others have J−1. The first p in step 4 goes to this player, giving also J−1. Thus all n LPT loads are J−1 before the final p, which is assigned to any player and gives L=J−1+p=7n−3. Other loads remain J−1. The ratio matches the upper bound for every n.

This exactly settles the makespan objective of source Q2. No smaller-load ratio claim beyond our separately existing two-player result.

## Literature and own prior scope

Direct primary source arXiv 2612.46879v1, §9 Q2 actual lines473–475. Arslan's Theorem15 §8, actual lines423–465, gives different round-robin comparison and different attaining sequence; his Q2 remains stated in current source. Classical LPT unrestricted OPT upper 4/3−1/(3n) (Graham 1969) is not the justified comparator. The first-divergence capacity argument here exploits exactly justified choice, while reusing the elementary classical critical-job bound and our own earlier cutoff observation. Own immutable predecessor packets:
- Combinatorics/Arslan-Justified-LPT-TwoPlayer-SharpRatio-20261231 (11/10, prior rational dual/Lean).
- Combinatorics/Arslan-Justified-LPT-AllPlayer-FiniteSharpRatio-20261231 (finite exact LP for all n, no formula).
Both explicitly credited, not claimed new. The conceptual all-n closed form supersedes those makespan methods (without changing existing files). Current/historical targeted source title, Arslan justified LPT, formula (7n−3)/(6n−2), 7/6, Trure/WRS searches returned original source and unrelated scheduling results, no matching all-n closed form. Independent cold and prior screen requested before publication. No external outreach or upload by this worker.
