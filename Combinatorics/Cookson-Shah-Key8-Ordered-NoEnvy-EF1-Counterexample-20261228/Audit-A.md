# Cookson–Shah four-agent ordered EF1, independent geometry cold audit
PASS exact 9673B SHA db35673b30cd4ddf5e1077da08e9b55e9397ef962c54f9f829a701c83da067cb. Direct source arXiv2608.31121v1 https://arxiv.org/html/2608.31121v1 lines416–438 Lemma8 expressly defines no i envies j for i<j, EF1 for pair bundles via less valuable good. Lines572–577 explicitly ask simultaneous ordered EF1 for two keys. Appendix B Def13 lines622–640 exactly total eight goods, rank2, classes3,3,2 cap1; lines667–690 explain four-agent reduction; lines691–708 Lemma12 only rules out sufficient top-favorite separation and expressly leaves desired stronger property open. The displayed witness refutes stronger prescribed-order property, not ordinary EF1, not necessarily all possible topological orders, not size12 or general 4 agents.

Claim-only independent enumeration distinct from author matching recursion: for mask=0..4^8−1, treat its base-four digits indexed by good as assigned owner. Reject if owner gets third good or any same-class goods. Remaining assignments all have two goods per owner, exact total864. Evaluate additive sums and smaller single-good values for each ordered pair i,j. Count ordinary EF1=232, prescribed-order no-envy=44, both=0. Evaluated all transformed values 2x+1 independently; both=0 also. Thus no numerical optimization or SAT trust needed.

Replay pseudocode:
```
V=[[4,4,0,0,0,0,5,2],[4,4,5,0,2,0,0,2],
   [2,2,0,0,2,0,1,1],[0,0,3,0,3,0,2,1]]
groups=[0,0,0,1,1,1,2,2]
for mask in range(4**8):
  B=[[],[],[],[]]
  for g in range(8): B[(mask>>(2*g))&3].append(g)
  if any(len(b)!=2 or groups[b[0]]==groups[b[1]] for b in B): continue
  s(i,j)=sum(V[i][g] for g in B[j])
  b(i,j)=min(V[i][g] for g in B[j])
  ef=all(s(i,i)>=b(i,j) for i!=j)
  ordered=all(s(i,i)>=s(i,j) for i<j)
  count += 1; ordinary += ef; orderedCount += ordered; both += ef and ordered
```
This owner encoding enumerates every complete allocation exactly once. Independent canonicalization of these arrays also reproduces all ten table rows: 03,14,26,57:[6,2,1,0]; 03,14,27,56:[6,2,1,0]; 03,15,26,47:[6,6,4,0]; 03,15,27,46:[6,2,2,0]; 03,16,24,57:[6,2,1,0]; 03,16,25,47:[6,2,1,0]; 03,17,24,56:[6,2,1,0]; 03,17,25,46:[6,2,1,0]; 04,16,23,57:[6,2,0,0]; 04,17,23,56:[6,2,0,0]. Swaps 0↔1,3↔5 preserve all row valuations and class memberships. 36 unlabeled matchings from 3×3×2×2, each 24 owner permutations. EF1 reduces exactly to sum own≥min other under nonnegative additive pair values; forward no-envy stronger. Strict original failed inequalities persist after 2x+1 transformation because pair-vs-pair margin doubles, single-vs-pair margin becomes 2m−1≥1. Normalize each row by positive factor if desired. Explicit ordinary EF1 witness (03),(15),(26),(47) checked. 

No correction. Prior source current exact accepted statement and earlier sufficient condition fully credited; no external acceptance or priority certification.