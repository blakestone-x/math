# The identity permutation does not maximize the two-sided exit time of a permuted random walk

Blake Stone — mathematical research note, 31 December 2026

## Abstract

Pymar and Sousi's 2014 paper proves that the identity permutation gives the slowest one-sided reflected random walk, and asks whether the analogous two-sided assertion holds for first exit from a symmetric integer interval. The latter assertion is false. At radius three a permutation gives mean exit time 14 instead of 9; at radius four even a permutation fixing both absorbing endpoints gives mean 49/3 instead of 16. We give a constructive infinite family for every odd radius n≥3 with exact mean n²+2n−1. The construction realizes two successive reflected path chains by exploiting the parity paths in the incidence of possible two-neighbor transitions. No claim is made about the exact maximum over all permutations.

## 1. Source and statement

Richard Pymar and Perla Sousi, *A permuted random walk exits faster*, ALEA, Latin American Journal of Probability and Mathematical Statistics 11(1) (2014), 185–195, actual journal §4 p194, https://alea.impa.br/articles/v11/11-05.pdf and arXiv:1304.6704 https://arxiv.org/abs/1304.6704 , consider the walk on {−n,…,n} that, from an interior integer i, jumps with equal probabilities to σ(i−1) and σ(i+1), where σ is an arbitrary permutation of this integer interval. At the endpoints their model supplies reflected transitions, irrelevant before the first endpoint visit. Their §4 poses a question attributed to Yuval Peres: whether the identity maximizes the expected first hitting time of {−n,n} from 0. Shirshendu Ganguly and Yuval Peres, *Permuted random walk exits typically in linear time*, arXiv:1405.3290 https://arxiv.org/pdf/1405.3290 , p3, explicitly restate the open worst-case inequality E_0 τ≤n² before proving typical permutations have much smaller order. These are different questions. We have verified the exact published Pymar–Sousi wording directly, including that there is no requirement to fix the endpoints and that the permutation is applied after the ±1 increment.

Use shifted labels {0,1,…,2n}, so the starting state is n and the absorbing set is {0,2n}. Write p=(p_0,…,p_{2n}) for the shifted permutation, where p_i=σ(i−n)+n. At an interior i, the successors are p_{i−1},p_{i+1} with probabilities 1/2 each. Let τ be the first time the chain state (after applying the permutation) lies in {0,2n}. We may make the two endpoints absorbing without affecting τ.

**Theorem.** The two-sided open problem of Pymar–Sousi §4 has a negative answer. More specifically:

1. For n=3, the shifted permutation p=(2,0,5,4,3,6,1) has E_n τ=14>9.
2. For n=4, the shifted permutation p=(0,1,7,6,2,4,3,5,8) fixes both endpoints and has E_n τ=49/3>16.
3. For every odd n≥3 there is an explicitly constructible shifted permutation on {0,…,2n} with E_n τ=n²+2n−1.

The identity value is n², as follows from the ordinary symmetric-walk Dirichlet equation h_i=1+(h_{i−1}+h_{i+1})/2 with h_0=h_{2n}=0, whose solution is h_i=i(2n−i). The theorem concerns the two-sided conjecture only; it does not contradict Pymar–Sousi's one-sided theorem, nor the subsequent typical-permutation estimates.

## 2. Two exact finite counterexamples

For a fixed permutation, put h_i=E_i τ, h_0=h_{2n}=0. Its interior equations are

    h_i = 1 + (h_{p_{i−1}} + h_{p_{i+1}})/2.              (1)

Whenever every interior state has a directed path to an absorbing endpoint, this finite system has a unique solution equal to the expected hitting times. Indeed choose for every state one path to absorption, of length at most a finite common L. The probability of absorption in the next L steps from any state is at least 2^(−L), so the survival probability decays geometrically over L-step blocks. Finite expectations satisfy (1) by conditioning. The difference of any two solutions solves the homogeneous equation; iterating it Lk times and using zero endpoint values bounds its sup norm by its original sup norm times (1−2^(−L))^k, proving uniqueness.

### Radius three

Take p=(2,0,5,4,3,6,1). The interior successors and exact values are

    i    successors       h_i
    1    2,5               8
    2    0,4               2
    3    5,3              14
    4    4,6               2
    5    3,1              12

Each displayed entry satisfies (1) using h_0=h_6=0. Every state can reach an endpoint: 2→0, 4→6, 1→2, 5→1, 3→5. Thus these are the actual hitting times and h_3=14>3².

In the original labels this permutation is σ(−3)=−1, σ(−2)=−3, σ(−1)=2, σ(0)=1, σ(1)=0, σ(2)=3, σ(3)=−2.

### Radius four with endpoints fixed

Take p=(0,1,7,6,2,4,3,5,8). Now p_0=0 and p_8=8, so σ fixes −4 and 4. The exact equation table is

    i    successors       h_i
    1    0,7              11/3
    2    1,6              10
    3    7,2              26/3
    4    6,4              49/3
    5    2,3              31/3
    6    4,5              43/3
    7    3,8              16/3

Substituting h_0=h_8=0 directly verifies (1). Absorbing paths are furnished by 1→0, 7→8, 2→1, 3→7, 5→2, 6→5, 4→6. Hence h_4=49/3>16. This shows that even imposing an additional endpoint-fixing restriction not present in the original problem would not make its proposed maximum correct.

## 3. A path realization lemma

We now construct the infinite family without any numerical search. A reflected path chain with r transient states, r≥1, has names j=0,…,r−1 and an exit name r. From row j the two equally likely successors are {max(0,j−1),j+1}. Its transition at j=0 is {0,1} (when r=1, name 1 is the exit). The ordered row families are sets of two distinct names. List the r rows in the order

    largest even index, largest even index−2,…,0,1,3,…,largest odd index,       (2)

where absent odd indices are omitted. In this order each consecutive pair of rows shares exactly one successor, and any nonconsecutive rows are disjoint. For rows of positive index this follows because their successor pairs {j−1,j+1} intersect precisely when their row indices differ by two. The row 0 pair {0,1} shares successor 1 with row 2 and successor 0 with row 1, and shares none with any other row. This verifies the claim, including r=1 and r=2 directly.

Equivalently, the ordered row-pair list (2) is of the form {c_0,c_1}, {c_1,c_2}, …, {c_{r−1},c_r} for r+1 distinct successor names c_i, in one definite direction. To see this explicitly, the interior intersections identify all common successors, which are distinct because nonconsecutive pairs do not intersect; at either end use the remaining successor of that pair. For r=1 choose either orientation. The two successor names appearing only once are r−1 and r (for r=1 these are 0 and 1). This follows by counting occurrences of each named successor in the displayed transition pairs: 0,…,r−2 occur twice, and r−1 and r occur once. Thus r−1 and the exit r are exactly the two end names c_0,c_r, in some order.

It follows that such a chain can be realized along any list of interior states spaced by two in the original integer order, whenever one is free to assign the permutation on their r+1 consecutive neighboring positions (also spaced by two). Assign the row-state names 0,…,r−1 to the actual interior states in order (2), assign the exit to any distinct actual state, and place the corresponding named successor positions at the neighboring slots in order c_0,…,c_r. Each actual row then sees precisely its desired two successors, since consecutive actual rows share the intervening neighbor position. Every assigned permutation value is distinct. We will also use the same observation if an extra row is attached to one end of (2), with a pair consisting of the corresponding singleton successor name and one fresh name; the extended list still has consecutive pairs sharing exactly one value and no other intersections.

For later expectation calculations, if H_j is the time to the exit from state j in a reflected path of r transient states, its equations have the solution

    H_j = r(r+1)−j(j+1),  0≤j≤r.                    (3)

Indeed H_r=0; at 0 its successor pair is {0,1}, so H_0=1+(H_0+H_1)/2; at j≥1 the second difference is −2, yielding the interior recurrence. Every state reaches the exit by following upward moves, so the solution is the actual mean, by the same geometric argument used in §2. In particular H_0=r(r+1) and H_{r−1}=2r.

## 4. The infinite counterexample family

Fix odd n≥3. The two parity classes of interior shifted states are

    O={1,3,…,2n−1}, of size n,
    E={2,4,…,2n−2}, of size n−1.

We realize two successive reflected chains.

### First stage

Assign the names 0,…,n−1 of a reflected path of n transient states to the actual states of O, in the order (2), from smallest actual state to largest actual state. Because n is odd, there are (n+1)/2 even row names, and row name 0 occurs at the middle of the list, in position (n−1)/2 when indexed from zero. Its actual state is 1+2((n−1)/2)=n, exactly the prescribed starting point. Choose an exit state e∈E, to be specified below. The source neighbor slots for O are {0,2,…,2n}. By the lemma, assign p on these n+1 slots bijectively to O∪{e} so that the chain on O is the named reflected path, with its single exit given the actual state e. All outputs O∪{e} are interior states, so this stage cannot hit an endpoint. At its first visit to e the chain leaves O. Its mean duration is n(n+1) by (3).

### Second stage

The as-yet unassigned input slots are the odd integers {1,3,…,2n−1}, a list of n positions. The unassigned output values are precisely (E\\{e})∪{0,2n}, also n values. Put r=n−2≥1. We will realize a reflected chain of r transient states named 0,…,r−1 (these are *path names*, not the actual shifted labels), with exit called r, together with the additional entry row e. Assign the ordinary chain's exit name r to one actual endpoint, say 0. The remaining endpoint 2n is a fresh successor name.

In the row-pair order (2) for these r transient states, the successor name r−1 occurs only once, at one of the two ends, as proved above. Attach the extra entry row e at that end, its successor pair being {r−1, fresh endpoint 2n}. The resulting list has r+1=n−1 rows and its pairs are consecutively overlapping along a list of r+2=n distinct successor names. Assign its rows in order to the actual states of E in increasing order; this specifies e to be the first or last actual state as required by the attachment end, and labels the remaining states E\\{e} by the r ordinary transient names. Now assign the permutation values on the odd input slots in the corresponding successor-name order. This construction uses exactly (E\\{e})∪{0,2n}, with no repetitions. It is compatible with the first stage: we use this specified e in its exit slot. Together the assignments cover all input positions 0,…,2n and all output values once, so p is a genuine permutation. There is no requirement to fix endpoints in this family.

At e the chain goes with probability 1/2 directly to endpoint 2n, and with probability 1/2 to the last transient state of the r-state reflected chain. That chain subsequently exits to actual endpoint 0 and cannot return to e or O. By (3) its mean duration from the last transient state is 2r. Hence

    E_e τ = 1 + (2r)/2 = r+1 = n−1.                 (4)

The first-stage exit time is finite almost surely, the second stage has finite mean, and the first-stage exit always lands at e, not at an absorbing state. The strong Markov property at that time gives

    E_n τ = n(n+1)+(n−1)=n²+2n−1.                    (5)

This is strictly larger than n² for every odd n≥3, as required. The construction is finite and explicit: the row-pair list determines each permutation value by the indicated common successor and the two end values. Radius one also has an immediate counterexample, but is not needed for the theorem.

## 5. Scope and source priority

We disprove the exact two-sided worst-case assertion in Pymar–Sousi's published §4 and Ganguly–Peres's later restatement. The finite rational examples are independently checkable by direct substitution and absorption paths, with no computer-assisted premise. The odd-radius family supplies a constructive unbounded sequence rather than a small-n-only obstruction. We make no claim that the displayed family is optimal, about the maximum at every even radius, or that the family fixes endpoints. The radius-four example separately meets that additional restriction. No claim is made about the one-sided reflected assertion, which the source proved, or the asymptotic behavior of a typical random permutation.

Source-priority checks: the full published Pymar–Sousi article (journal pp194–195) and Ganguly–Peres arXiv:1405.3290 p3 were directly read; both explicitly state the conjecture for unrestricted permutations. Own repository exact arXiv:1304.6704 and title queries were empty. Raw WRS 14,045 records and AIRR 5,021 records were searched for the source title, authors together, permutation-exit terminology, and the source identifier; no same result was found. Targeted current/historical search returned the original two-sided question and the typical linear-time Ganguly–Peres theorem, not an exact counterexample or general resolution. Searches of indexed certxiv and aiXiv also did not yield a matching theorem. Independent cold reproduction and final priority review are required before publication.
