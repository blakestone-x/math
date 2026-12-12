from itertools import combinations,product
from collections import Counter
H=range(10);E=list(combinations(H,2))
def dis(e,f):return not(set(e)&set(f))
def cross(e,f):
 a,b=e;c,d=f
 return (a<c<b)!=(a<d<b)
def diag(e,f):
 a,b,c,d=sorted(e+f)
 return [(a,c),(b,d)]
def candidates(U):return [e for e in E if e not in U and all(not dis(e,f) or cross(e,f) or all(i in U for i in diag(e,f)) for f in U)]
def canonical(U):
 return min(tuple(sorted(tuple(sorted(((a+s*i)%10,(a+s*j)%10))) for i,j in U)) for s in [1,-1] for a in [0,5])
def allU():
 by={}
 for gaps in product([-1,0,1],repeat=3):
  U=tuple([(i,5+i) for i in range(1,5)]+[(i+(g<0),5+i+(g>0)) for i,g in enumerate(gaps,1) if g])
  cu=canonical(U);by.setdefault(cu,[]).append(gaps)
 return sorted(by,key=lambda u:(len(u),u))

def hside(i):return 1 if 0<i<5 else -1 if 5<i<10 else 0
def good(U):
 P=candidates(U);out=[]
 for m in range(1<<len(P)):
  W=[e for i,e in enumerate(P) if m>>i&1]
  if (0,5) not in W:continue
  if any(dis(e,f) and not cross(e,f) and not any(i in U for i in diag(e,f)) for e,f in combinations(W,2)):continue
  if any(hside(i)*hside(j)>0 for i,j in W):continue
  # D and d free half-lens of 8 nonanchor points forces both anchors to have an incident d contact in heavy side.
  if not any(all(any(e in W for i in H if hside(i)==s for e in [tuple(sorted((a,i)))]) for a in [0,5]) for s in [1,-1]):continue
  # Global C4-free d; use optional separate counts later.
  out.append(m)
 return P,out

types=allU()
assert len(types)==10 and Counter(map(len,types))=={4:1,5:2,6:4,7:3}
M={(i,5+i) for i in range(1,5)}
P=candidates(M)
A={b for a,b in P if a==0}
B={a if b==5 else b for a,b in P if a==5 or b==5}
assert A-{5}=={4,6} and B-{0}=={1,9}
U=types[9]
assert U==((1,6),(1,7),(2,7),(3,7),(3,8),(3,9),(4,9))
P=candidates(U)
S=[(i,j) for i,j in P if not hside(i)*hside(j)>0]
assert len(P)==10 and len(S)==8
A=[(i,i+1) for i in (1,2,3,6,7,8)]
def N(a):return {b if a==c else c for b,c in U if a in (b,c)}
keep=[(a,b) for a,b in A if not any(len(N(c))>=3 for c in N(a)&N(b))]
assert keep==[(3,4),(6,7)]
assert 7+len(keep)+len(S)==17
print('Ten lens types:',sorted(Counter(map(len,types)).items()))
print('Last seven-diameter shape: hull d at most',len(S),'; supported doubles only',keep,'; d pairs at most 17')
