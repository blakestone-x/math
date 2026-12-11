"""Exact additive-angle and finite-field extension audit; standard library only."""
from fractions import Fraction as F
from itertools import combinations
from math import gcd,isqrt,lcm
from collections import Counter
import json,sys
N=9;E=list(combinations(range(N),2));I={e:i for i,e in enumerate(E)}
P=12097
assert all(P%d for d in range(2,isqrt(P)+1))

def solve(rows):
 A=[[F(v) for v in row]for row in rows];piv=[];r=0
 for c in range(9):
  k=next((k for k in range(r,len(A))if A[k][c]),None)
  if k is None:continue
  A[r],A[k]=A[k],A[r];v=A[r][c];A[r]=[a/v for a in A[r]]
  for j in range(len(A)):
   if j!=r and A[j][c]:
    v=A[j][c];A[j]=[a-v*b for a,b in zip(A[j],A[r])]
  piv.append(c);r+=1
 if any(not any(a[:9])and a[9]for a in A):return None
 free=set(range(9))-set(piv);out={}
 for j,c in enumerate(piv):
  if not any(A[j][k]for k in free):out[c+1]=A[j][9]
 return out

def star(w):
 q=lambda a,b:w[I[tuple(sorted((a,b)))]]
 arc=list(range(2,9))+[0];used={q(a,b)for a,b in combinations(arc,2)}
 rows=[];r=[0]*10;r[7]=1;r[9]=1;rows.append(r)
 pos=[None]+[q(arc[0],b)for b in arc[1:]]
 for i,j in combinations(range(8),2):
  r=[0]*10;r[pos[j]-1]+=1
  if i:r[pos[i]-1]-=1
  r[q(arc[i],arc[j])-1]-=1;rows.append(r)
 a=solve(rows)
 if a is None:return 'inconsistent'
 assert used<=set(a),'Unfixed used angular length is not a certificate'
 if any(a[j]<=0 for j in used)or any(a[i]>=a[j]for i,j in combinations(sorted(used),2))or a[9]>=3:return 'angular-order'
 coords=[F(0)]+[a[j]for j in pos[1:]];den=lcm(*(t.denominator for t in coords));M=6*den
 assert (P-1)%M==0
 z=pow(5,(P-1)//M,P);assert pow(z,M,P)==1
 assert all(pow(z,M//d,P)!=1 for d in range(2,M+1)if M%d==0 and all(d%k for k in range(2,isqrt(d)+1)))
 Z=lambda k:pow(z,k%M,P);b=[int(t*den)for t in coords]
 lengths={j:int(a[j]*den)for j in used};old={(2-Z(k)-Z(-k))%P for k in lengths.values()}
 assert len(old)==len(used)
 minimum=100
 for endpoint in (0,b[-1]):
  for j,k in lengths.items():
   if j>=8:continue
   for sign in (-1,1):
    k0=sign*k;Q=(Z(endpoint)-Z(endpoint+k0))%P;Qbar=(Z(-endpoint)-Z(-endpoint-k0))%P
    distances={(Q-Z(v))*(Qbar-Z(-v))%P for v in b};distances.add(Q*Qbar%P)
    count=len(old|distances);minimum=min(minimum,count)
    assert count>9,'Known-radius candidate not excluded'
 cap=4*(9-len(used));assert cap<9
 return (M,len(used),cap,minimum)

paths=sys.argv[1:]or['masks-9-2.json.pure-terminal']
words=sorted({tuple(w)for path in paths for r in json.load(open(path))for w in r['words']});stats=Counter();stars=0
for w in words:
 assert len(w)==36
 q=lambda a,b:w[I[tuple(sorted((a,b)))]]
 if all(q(1,j)==8 for j in range(9)if j!=1):stars+=1;stats[star(w)]+=1
 else:
  assert all(q(1,j)==8 for j in [4,5,6,7])
  assert len({q(4,5),q(5,6),q(6,7),q(2,3),q(3,4)})==1
  assert q(2,4)>q(4,7)
  stats['three-chord triangle']+=1
assert len(words)==87 and stars==86 and stats['angular-order']==1 and stats['three-chord triangle']==1
print('87 distinct terminal words:',dict(stats))
print('PASS all h9 step2 words:85 rigid circle stars have at most8 nonextremes,one violates angular order,one violates the three-chord triangle bound.')
