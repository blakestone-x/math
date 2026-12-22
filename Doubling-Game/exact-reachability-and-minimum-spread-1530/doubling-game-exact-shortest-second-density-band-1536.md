# Exact shortest fair balancing throughout k ≤ N < 3k
New exact per-instance shortest-move formula for the second density band 2k≤N<3k, complementing ST's 1525 first band and equal-target theorem. Primary Schürenberg–Freudenberg arXiv:2612.34504v1 §6 explicitly asks worst-case shortest moves and complexity; §4 algorithms generally polynomial in N not log N. No claim beyond this density band or general shortest problem. Independently audit required.

## Theorem
Let k≥2, 2k≤N<3k and N=2k+r, 0≤r<k. For any positive initial tuple d of total N from which fair is reachable, put m=#fields holding 1 and h=#fields holding at least 3. The minimum number of legal elementary doubling moves to fair is exactly
 D(d)=m+max(0,r−h).
Indeed fairability in this band is equivalent to the initial odd count being at least r, which is necessary by the source parity invariant, and sufficient by the constructive algorithm below. The maximum of D over fairable starts is k−1 when r=0 and k+r−2 when 1≤r<k. In particular the formula settles the exact worst-case length of all good pairs in this band (r=0,1; see source Theorem 3). For k=1 the length is zero.

## Lower bound
Goal counts are 2 and 3, with exactly r occurrences of 3. Every field initially at 1 must receive at least once; before its first reception it cannot increase and cannot make a positive donation leaving a positive state. (Zero is permanent, so no fair-reaching path can empty a field.) Its first reception doubles 1 to2, and each move serves a single receiver. Hence at least m moves of receiver count 1.
The number h of fields currently at least3 must reach r. A move increases h by at most1, and any increase requires a receiver of count2 becoming4 (a receiver of count1 remains below3, and a receiver already ≥3 cannot add a new high field). Thus at least max(0,r−h) additional moves, disjoint from all first receptions of the initial ones. This proves the lower bound.

## Constructive upper bound
Write current m,h as above, and let o be the odd count. Maintain o≥r and positivity. The excess above2 on high fields is
 E=Σ_{d_i≥3}(d_i−2)=m+r
by total N=2k+r. Whenever h<r, there exists a field holding at least5. Otherwise highs are all3 or4, so if a,b are counts of 3 and4 fields, respectively, then a+b=h, a+2b=E=m+r. Consequently o=m+a=2h−r<r, contradiction.

While h<r do:
- If a field of count2 exists, choose a donor with count at least5, and let it pay2 to that field. The donor remains≥3, the receiver becomes4, so h increases by exactly1. The odd count and number m of ones remain unchanged, and all fields stay positive.
- If no2 exists, then h<r<k implies some1 exists. We can create a field2 preserving h and maintaining o≥r. If any even high exists (count≥4), let it pay1 to a one; donor remains≥3, receiver becomes2, and parity count is unchanged. Otherwise every field is odd (ones or odd highs). Since total parity gives k≡r mod2 and r<k, we have o=k≥r+2. Choose a high donor≥5 (already proved), pay1 to a one, and donor remains high, receiver becomes2; odd count drops by exactly2, still ≥r. In either case m decreases by1 and h stays constant. Now a 2 exists; the invariant o≥r and h<r still guarantees some high≥5, so perform the preceding split, increasing h by1.
The loop thus performs exactly (r−h_initial)_+ high-increasing moves, and every possible preliminary move eliminating a one is counted towards the m_initial budget.

At termination h≥r. Choose any r high fields to finish at3 and all other high fields to finish at2. For each high field, its count minus its selected final value is a nonnegative integer. Their total is E−r=m_current. Pay those unit amounts to distinct remaining fields holding1, one transfer per such field. Every donor remains at least its desired value ≥2, so these transfers are legal and preserve positivity. All other fields already have count2. After exactly m_current transfers the goal has precisely r threes and k−r twos. Total number of moves is m_initial+(r−h_initial)_+ as required. This proof also shows initial o≥r is sufficient, no separate gcd hypothesis needed in this band.

## Exact worst case and complexity
For r=0, D=m≤k−1 and equality occurs at (1,...,1,k+1).
For r≥1, if h≥r then D=m≤k−r≤k+r−2. Otherwise h≥1 (since N>2k), and m≤k−h, so D=m+r−h≤k+r−2. The concentrated tuple (1,...,1,k+r+1) has h=1,m=k−1, odd count≥k−1≥r, so is fairable and attains k+r−2. Linear-time arithmetic gives exact D and a constructive optimal sequence (O(k+r) moves). Together with prior 1525 first band, every fairable initial state with N<3k has exact shortest distance formula:
- k≤N≤2k: sum(d_i−2)_+, worst max(0,N−k−1);
- 2k≤N<3k: m+(r−h)_+, worst k−1 at r=0 or k+r−2 at r>0.
The formulas agree at N=2k since sum high excess equals number of ones there. No general shortest claim for N≥3k.

Prior gate: source §3.2, §4.4–4.6 and §6 verified; no analogous second-band shortest formula found in targeted searches of doubling-game fair balancing; classical double pouring shortest bounds address emptying, not fair positive targets.
