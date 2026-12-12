from collections import Counter
from itertools import combinations

P=frozenset((a,b) for a in range(-2,3) for b in range(-2,3) if max(abs(a),abs(b),abs(a+b))<=2)
assert len(P)==19
def norm(p,q):
 a,b=p[0]-q[0],p[1]-q[1]
 return a*a+a*b+b*b
assert sorted(Counter(norm(a,b) for a,b in combinations(P,2)).items())==list(zip((1,3,4,7,9,12,13,16),(42,30,27,36,12,9,12,3)))
def rot(p):a,b=p;return -b,a+b
def ref(p):a,b=p;return a+b,-b
def orbit(H):
 H=frozenset(H);V=[]
 for K in (H,frozenset(map(ref,H))):
  for i in range(6):
   V.append(tuple(sorted(K)));K=frozenset(map(rot,K))
 return min(V)

rows=[{(a,b) for a in range(-2,3) if (a,b) in P} for b in (-1,0,1)]
assert list(map(len,rows))==[4,5,4]
result=[]
for r in (2,1,0):
 orbits=set();n=0
 for H in combinations(P,r):
  S=P.difference(H);assert any(R<=S for R in rows)
  M=Counter(norm(a,b) for a,b in combinations(S,2))
  assert sorted(M)==[1,3,4,7,9,12,13,16]
  assert sorted(k for k in M if M[k]<=len(S))==[9,12,13,16]
  orbits.add(orbit(H));n+=1
 result.append((len(P)-r,n,len(orbits)))
assert result==[(17,171,22),(18,19,4),(19,1,1)]
print(result)
