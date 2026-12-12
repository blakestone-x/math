from itertools import combinations_with_replacement
from collections import Counter

def cover(ell,leaves):
 ans=ell
 for m in range(1<<ell):
  if any(not(m>>i&1 or m>>((i+1)%ell)&1)for i in range(ell)):continue
  ans=min(ans,m.bit_count()+sum(leaves[i]for i in range(ell)if not(m>>i&1)))
 return ans

def components(ell,S):
 if not S:return [ell]
 start=next(iter(S));runs=[];v=0
 for j in range(1,ell+1):
  if (start+j)%ell not in S:v+=1
  elif v:runs.append(v);v=0
 return runs
rows=0;shapes=Counter()
for ell in range(3,13,2):
 for L in range(13-ell):
  for parents in combinations_with_replacement(range(ell),L):
   leaves=Counter(parents);S=set(parents);tau=cover(ell,leaves)
   formula=(ell+1)//2 if not S else len(S)+sum(k//2 for k in components(ell,S))
   assert tau==formula;rows+=1
   if S:assert tau<=(ell+L)//2
   if tau>=6:
    assert ell+L>=11
    if ell+L==11:assert ell==11 and L==0
    if ell+L==12:
     assert ell in [7,9,11] and L==len(S) and all(k%2==0 for k in components(ell,S))
    shapes[(ell,L)]+=1
print('PASS',rows,'cycle-plus-leaf multisets: exact minimum-cover formula matches exhaustive cycle-mask covers.')
print('Active-order<=12 cyclic shapes with cover>=6:',dict(shapes))
print('PASS h<=11 forces bareC11, and h12 non-bare cyclic equality has distinct leaf parents with even complementary path runs.')
