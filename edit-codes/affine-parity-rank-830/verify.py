from itertools import combinations
from collections import Counter
from functools import reduce
from operator import xor
odd = """000000
101111
210122
221033
332103
303232
012331
122220
233310""".split()
even = """000000000000
111111111100
222222110011
333333001111
103023122222
033012213333
302201331233
220130323123
211300232312""".split()
def lev(a,b):
 p=list(range(len(b)+1))
 for i,x in enumerate(a,1):
  q=[i]
  for j,y in enumerate(b):q.append(min(q[-1]+1,p[j+1]+1,p[j]+(x!=y)))
  p=q
 return p[-1]
def inspect(rows,k,details=True):
 assert len(rows)==len(set(rows))==9 and {len(v) for v in rows}=={6*k}
 assert all(sorted(Counter(col).values())==[2,2,2,3] for col in zip(*rows))
 H={sum(a!=b for a,b in zip(u,v)) for u,v in combinations(rows,2)};assert H=={5*k}
 w=[int(s,4) for s in rows]; piv={}
 for a in w[1:]:
  x=a^w[0]
  while x and x.bit_length() in piv:x^=piv[x.bit_length()]
  if x:piv[x.bit_length()]=x
 R=[tuple(i for i in range(9) if m>>i&1) for m in range(1,512) if m.bit_count()%2==0 and reduce(xor,(w[i] for i in range(9) if m>>i&1),0)==0]
 assert len(R)==(1<<(8-len(piv)))-1 and all(len(S)==4 for S in R)
 if R:
  q=R[0];D=U=outside=0;matchings=Counter()
  for j in range(6*k):
   col=[word[j] for word in rows];fq=Counter(col[i] for i in q)
   if len(fq)==4:U+=1;continue
   assert sorted(fq.values())==[2,2];D+=1
   p=tuple(tuple(i+1 for i in q if col[i]==v) for v in sorted(fq));matchings[tuple(sorted(p))]+=1
   outside+=Counter(col).most_common(1)[0][0] not in fq
  assert U==D==3*k and outside*2==k and set(matchings.values())=={k}
 if details:
  print(f'k={k}; pairwise Hamming={5*k}; affine rank={len(piv)}; relations (one-based)={[[i+1 for i in S] for S in R]}; min unit edit={min(lev(u,v) for u,v in combinations(rows,2))}')
  if R:print(f'four distinct={U}; double pairs={D}; triple outside occupied={outside}; matching counts={sorted(matchings.values())}')
 return len(piv)
assert inspect(odd,1)==8
assert inspect(even,2)==7
for k in range(1,13):
 base,mult,expect=(odd,k,8) if k%2 else (even,k//2,7)
 W=[''.join(a*mult for a in s) for s in base]
 assert inspect(W,k,False)==expect
print('checked repeated Hamming examples for k=1 through 12')