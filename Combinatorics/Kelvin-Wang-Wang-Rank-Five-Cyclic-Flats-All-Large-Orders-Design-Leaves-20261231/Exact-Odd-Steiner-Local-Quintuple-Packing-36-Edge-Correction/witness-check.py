from itertools import combinations
from collections import Counter
MASKS=[45,57,108,116,156,184,197,204,209,240,281,293,325,329,340,360,401,404,417,424,525,540,561,564,585,593,645,673,712,736,792,804,848,864,900,904]
L=[tuple(i for i in range(10) if e>>i&1) for e in MASKS]
assert len(L)==len(set(L))==36
assert all(len(e)==4 for e in L)
V=set().union(*map(set,L)); assert len(V)==9
for k,mod in [(1,4),(2,3),(3,2)]:
 d=Counter(s for e in L for s in combinations(e,k))
 assert all(x%mod==0 for x in d.values())
 print(k,Counter(d.values()))
assert len(L)%5==1
print('PASS 36-edge locally divisible gadget')
