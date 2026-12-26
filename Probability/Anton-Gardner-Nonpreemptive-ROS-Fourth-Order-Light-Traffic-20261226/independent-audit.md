# Anton–Gardner genuine nonpreemptive ROS light-traffic independent cold audit PASS

Exact frozen manuscript 15709 B SHA 3fd45a79bfa05244b381555de64136240e8e49af92c61bc21674de15a9dfbc51; exact companion checker 3833 B SHA bf284227cf737f3c7e482e646d09dd6b2d9366a03d13f49333abab7babd9f97e. Both direct read in full.

Mathematical PASS. The three-server uniform-pair model must use independent exponential replica requirements; keeping actual in-service indices matters, as cancel-on-completion of a replicated job frees precisely its active servers and cannot preempt other active jobs. Each active server has rate1 completion by independent exponential memorylessness. The active-state representation captures all needed variables; stationary mass supported only on empty-reachable class. At least two servers busy for any nonempty system, bounded total rate and negative count drift a-2 ensure finite expected empty-return for a<2. A rigorous stopped-generator proof gives E tau≤m/(2-a), truncating at count/time and monotone convergence. Bounded rates avoid explosion and justify stationary flux m−1 to m. Each jump changes job count by one and there are b≥2 possible completion clocks even if two clocks lead to the same target. Consequently p_m/p_0≤(a/2)^m, including first moment tail, so no assumed analytic extension or stationary infinite-series differentiation.

Coefficient recurrence rigorously follows by induction on degree and descending job count at each degree: current-level coefficient is determined by prior-degree arrival and negative diagonal arrival term, and next-higher-level departure contribution already established at new degree. The missing top level is O(a^(K+1)) by the tail estimate. No same-level inversion or omitted unknown term. Summation and division by Z justified finite states plus geometric tail, Z_0=1. All statistics and moment differences have O(a^5) error from K=4 recurrence. Exact FCFS two-job relative probability independently equals (a/3)^2[3/(2×2)+6/(2×3)]=7a²/36 by product form. Symmetry and flux yield marginal P(Q>0)=a/3 exactly. Sum queue lengths=2N pathwise. H1 difference -1/19683, H2 +1/19683, M +1/13122; each from exact fractions. Mean response divide by a. These are strictly positive mean differences for small a, not all-load dominance.

Exact original BigInt checker replay EXIT0, all assertions pass; output agrees all tables including H0/H3/H4. Independent Python Fraction implementation below built ONLY reachable states within count4 and propagated outgoing contributions rather than using original all-state incoming graph. Its level4 ROS reachable count 549 vs formal legal 1272 as expected (minimum arrivals to some legal states require higher excursions); all coefficients nevertheless matched exactly. This is independently justified since any state with nonzero coefficient through degree4 must be reachable via at most four arrivals; dropping transitions beyond level4 therefore changes only degree5+.

Source audit: primary Springer indexed original Dorsman–Gardner DOI10.1007/s11134-024-09914-1 verifies exact Anton/Gardner 2023 reference (51(2),9–11). Full original short paper not retrieved independently, so avoid asserting precise original hypotheses beyond the explicit model. Crucially direct primary indexed full §4.2 Remark 4.1 of Xie–Anton–Gardner–Righter https://link.springer.com/article/10.1007/s11134-025-09943-4 explicitly reports broader prior disproof including three servers d=2, and its exhibited random-matching transition probability depends on per-state service-completion choice proportional to compatible counts (rather than active choices remaining fixed). Thus the quantitative genuine nonpreemptive local ROS coefficients are distinct from the shown matching calculation; no first-disproof or settled priority claim. Prior related EvidencePress bounded swaps https://evidencepress.org/releases/pass-and-swap-bounded-swaps/ explicitly acknowledges it does not resolve the random-cap redundancy question, and no exact same coefficient found in allowed conventional primary search. No direct special archive bypass.

Independent code:
```python
from fractions import Fraction as F
from itertools import product
from collections import defaultdict
K=4
classes=((0,1),(0,2),(1,2))
E=((),(-1,-1,-1))
def run(ros):
    # Forward event graph with one job identified by its position.
    def arr(s):
        J,A=s
        for j in classes:
            B=tuple(len(J) if a<0 and h in j else a for h,a in enumerate(A))
            yield (J+(j,),B), F(1,3)
    def dep(s):
        J,A=s
        for v in A:
            if v<0: continue
            Jn=J[:v]+J[v+1:]
            options=[]
            for h,a in enumerate(A):
                if a>=0 and a!=v:
                    options.append((a-int(a>v),))
                else:
                    cand=tuple(i for i,j in enumerate(Jn) if h in j)
                    if not cand: cand=(-1,)
                    options.append(cand if ros else cand[:1])
            combos=list(product(*options))
            for B in combos: yield (Jn,B),F(1,len(combos))
    # Discover by reachability, not cartesian enumeration.
    seen={E}; q=[E]
    for s in q:
        for t,p in (list(arr(s)) if len(s[0])<K else [])+list(dep(s)):
            if t not in seen: seen.add(t);q.append(t)
    lv=[set() for _ in range(K+1)]
    for s in seen: lv[len(s[0])].add(s)
    old={E:F(1)}
    allc=[old]
    for k in range(1,K+1):
        new=defaultdict(F); rhs=defaultdict(F)
        for s,w in old.items():
            if w and len(s[0])<K:
                for t,p in arr(s):rhs[t]+=w*p
            if s!=E:rhs[s]-=w
        for j in range(k,0,-1):
            for s in lv[j]:
                b=sum(a>=0 for a in s[1])
                new[s]=rhs[s]/b
                for t,p in dep(s):rhs[t]+=new[s]*p
        old=new;allc.append(new)
    def co(fn):return [sum((f*fn(s) for s,f in c.items()),F(0)) for c in allc]
    Z=co(lambda s:1)
    def norm(Y):
        U=[]
        for k,v in enumerate(Y): U.append(v-sum(Z[j]*U[k-j] for j in range(1,k+1)))
        return U
    H=[norm(co(lambda s:int(sum(0 in j for j in s[0])==r))) for r in range(5)]
    M=norm(co(lambda s:len(s[0])))
    print("ROS",ros,"reachable states",[len(x) for x in lv],"Z",*[str(x) for x in Z])
    print("T2",*[str(x) for x in co(lambda s:int(len(s[0])==2))])
    for r,h in enumerate(H):print("H",r,*[str(x) for x in h])
    print("M",*[str(x) for x in M])
run(False);run(True)

```
Independent actual output:
```
ROS False reachable states [1, 3, 9, 27, 81] Z 1 1/2 7/36 5/72 31/1296
T2 0 0 7/36 0 0
H 0 1 -1/3 0 0 0
H 1 0 1/3 -5/54 -1/243 -1/2187
H 2 0 0 5/54 -19/972 -1/486
H 3 0 0 0 23/972 -19/5832
H 4 0 0 0 0 101/17496
M 0 1/2 5/36 1/24 17/1296
ROS True reachable states [1, 3, 24, 183, 549] Z 1 1/2 7/36 5/72 2515/104976
T2 0 0 7/36 0 1/26244
H 0 1 -1/3 0 0 0
H 1 0 1/3 -5/54 -1/243 -10/19683
H 2 0 0 5/54 -19/972 -79/39366
H 3 0 0 0 23/972 -19/5832
H 4 0 0 0 0 101/17496
M 0 1/2 5/36 1/24 1385/104976

```
