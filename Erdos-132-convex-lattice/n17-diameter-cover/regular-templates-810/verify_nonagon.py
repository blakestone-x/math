# Pure Python, exact integers and outward-rounded dyadic intervals.
from itertools import combinations,product
from math import isqrt
from collections import defaultdict,Counter
B=7200; W=1<<B; SEP=1<<(B-6300)
def I(n):return (n*W,n*W)
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def neg(a):return (-a[1],-a[0])
def sub(a,b):return add(a,neg(b))
def sc(n,a):return (n*a[0],n*a[1]) if n>=0 else neg(sc(-n,a))
def mul(a,b):
 vs=[x*y for x in a for y in b]
 return (min(vs)//W,-((-max(vs))//W))
def div(a,b):
 if b[1]<0:return div(neg(a),neg(b))
 assert b[0]>0
 return mul(a,(W*W//b[1],-((-W*W)//b[0])))
def rt(a):return (isqrt(max(0,a[0])*W),isqrt(max(0,a[1])*W)+1)
def overlap(a,b):return a[0]<=b[1] and b[0]<=a[1]
def cmp(a,b): # certified only for first-stage bounded algebraic quantities
 if a[1]<b[0]:return -1
 if b[1]<a[0]:return 1
 assert max(a[1],b[1])-min(a[0],b[0])<SEP
 return 0
def dot(p,q):return add(mul(p[0],q[0]),mul(p[1],q[1]))
def minus(p,q):return (sub(p[0],q[0]),sub(p[1],q[1]))
def plus(p,q):return (add(p[0],q[0]),add(p[1],q[1]))
def scale(k,p):return (mul(k,p[0]),mul(k,p[1]))
def perp(p):return (neg(p[1]),p[0])
def norm(p):return dot(p,p)
def dist(p,q):return norm(minus(p,q))
# Leftmost root of x^3-3x+1, increasing on [-2,-1]; x=2 cos(8 pi/9).
a=-2
for i in range(1,B+1):
 n=2*a+1; h=1<<i
 a=2*a+int(n**3-3*n*h*h+h**3<=0)
cx=div((a,a+1),I(2));sx=rt(sub(I(1),mul(cx,cx)))
P=[(I(1),I(0))]
for i in range(5):
 X,Y=P[-1];P.append((sub(mul(cx,X),mul(sx,Y)),add(mul(sx,X),mul(cx,Y))))
O=(I(0),I(0));Z=I(0);V=[];bins=defaultdict(list)
def idv(a):
 assert a[1]-a[0]<SEP
 key=a[0]>>(B-20)
 for k in range(key-1,key+2):
  for j in bins[k]:
   if cmp(V[j],a)==0:return j
 bins[key].append(len(V));V.append(a);return len(V)-1
S={idv(dist(a,b)) for a,b in combinations(P,2)};assert len(S)==4
diam=dist(P[0],P[1]);zero=idv(Z)
off={};generated=0
def admit(p):
 global generated
 generated+=1
 T=tuple(dist(p,a) for a in P)
 if any(cmp(t,Z)==0 or cmp(t,diam)>0 for t in T) or cmp(T[0],T[5])==0:return
 Y=frozenset(idv(t) for t in T)-S
 if len(Y)>3:return
 off[idv(p[0]),idv(p[1])]=(p,Y,cmp(norm(p),I(1))==0)
def bis(a,b,c,R,last=False):
 # Line a,b bisector: m+l v; circle about c has squared radius R.
 m=scale(div(I(1),I(2)),plus(a,b));v=perp(minus(b,a));h=minus(m,c);E=norm(v)
 BB=sc(2,dot(v,h));C=sub(norm(h),R);D=sub(mul(BB,BB),sc(4,mul(E,C)))
 if (D[1]<0 if last else cmp(D,Z)<0):return []
 if not last and cmp(D,Z)==0:D=Z
 return [plus(m,scale(div(add(neg(BB),sc(e,(Z if D==Z else rt(D)))),sc(2,E)),v)) for e in (-1,1)]
for a,b in combinations(P,2):
 u=minus(b,a);v=perp(u);E=norm(u)
 for R,T in product([V[j] for j in S],repeat=2):
  L=sub(add(E,R),T);D=sub(sc(4,mul(E,R)),mul(L,L))
  if cmp(D,Z)<0:continue
  root=Z if cmp(D,Z)==0 else rt(D)
  for e in (-1,1):admit(plus(a,scale(div(I(1),sc(2,E)),plus(scale(L,u),scale(sc(e,root),v)))))
 for c,r in product(P,S):
  for p in bis(a,b,c,V[r]):admit(p)
off=list(off.values());n=len(off);special=Counter()
pair={}
for i,j in combinations(range(n),2):
 l=dist(off[i][0],off[j][0]);key=idv(l)
 assert key!=zero
 pair[i,j]=frozenset([key]) if key not in S and cmp(l,diam)<=0 else frozenset()
for i,j,k in combinations(range(n),3):
 if sum(off[v][2] for v in (i,j,k))>2:continue
 U=off[i][1]|off[j][1]|off[k][1]|pair[i,j]|pair[i,k]|pair[j,k]
 if len(U)<=3:special[U]+=1
print('generated',generated,'off-axis safe sites',n,'palette sizes',sorted(Counter(map(len,special)).items()))
assert all(len(s)==3 for s in special)
def cliq(A):
 adj=set()
 for i,j in combinations(range(len(A)),2):
  L=dist(A[i],A[j])
  if L[1]>diam[0] or any(overlap(L,V[k]) for k in palette):adj.add((i,j))
 best=0
 def rec(Sel,can):
  nonlocal best
  best=max(best,Sel)
  for idx,i in enumerate(can):
   if Sel+len(can)-idx<=best:break
   rec(Sel+1,[j for j in can[idx+1:] if (i,j) in adj])
 rec(0,list(range(len(A))));return best
for U,nt in special.items():
 palette=S|U; A=[p for p,s,_ in off if s<=U]
 for r in palette:
  for p in bis(P[0],P[5],P[0],V[r],True):
   if all(any(overlap(dist(p,a),V[i]) for i in palette) for a in P):A.append(p)
 m=cliq(A)
 print('supporting triples',nt,'candidate boxes',len(A),'relaxed maximum clique',m)
 assert m<7
