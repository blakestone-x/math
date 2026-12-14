#!/usr/bin/env python3
"""Exact finite checks for all-order separating partitions with parts at most nine."""
import hashlib
import json
import sys
from collections import Counter
from fractions import Fraction as F
from functools import cmp_to_key
from itertools import combinations, combinations_with_replacement, permutations, product
from pathlib import Path

def masks4():
    # (Ascending) coefficient tuples for 2 times the anchored Gram entries.
    def ga(a,b,eps=1):
        c=[0]*max(len(a),len(b))
        for i,x in enumerate(a):c[i]+=x
        for i,x in enumerate(b):c[i]+=eps*x
        while len(c)>1 and c[-1]==0:c.pop()
        return tuple(c)
    def gp(a,b):
        c=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):c[i+j]+=x*y
        while len(c)>1 and c[-1]==0:c.pop()
        return tuple(c)
    out=Counter()
    for m in range(1,63):
        S={e:((0,1) if m>>j&1 else (1,)) for j,e in enumerate(combinations(range(4),2))}
        def d(i,j):return S[tuple(sorted((i,j)))] if i!=j else (0,)
        G=[[ga(ga(d(0,i),d(0,j)),d(i,j),-1) for j in (1,2,3)] for i in (1,2,3)]
        Q=(0,)
        for ijk in permutations(range(3)):
            odd=sum(a>b for a,b in combinations(ijk,2))%2
            mon=gp(gp(G[0][ijk[0]],G[1][ijk[1]]),G[2][ijk[2]])
            Q=ga(Q,mon,-1 if odd else 1)
        out[Q]+=1
    assert out=={(0,6,-2):6,(-2,8,-2):12,(-2,6):4,(0,0,6,-2):4,
                 (0,0,8,-4):3,(-2,4,4,-2):12,(0,-2,8,-2):12,
                 (-4,8):3,(0,-2,6):6}
    print("six-site gate: 62 four-core Gram masks, nine determinant polynomials")

masks4()
def find(d,root):
 def q(a=0,b=0):return (F(a),F(b))
 O,U=q(),q(1)
 def a(x,y):return (x[0]+y[0],x[1]+y[1])
 def n(x):return (-x[0],-x[1])
 def s(x,y):return a(x,n(y))
 def p(x,y):return (x[0]*y[0]+d*x[1]*y[1],x[0]*y[1]+x[1]*y[0])
 def r(x):return p(x,x)
 def inv(x):
  b=x[0]*x[0]-d*x[1]*x[1];return (x[0]/b,-x[1]/b)
 def v(x,y):return p(x,inv(y))
 def h(x):return (x[0]/2,x[1]/2)
 def sign(x):
  A,B=x
  if not B:return (A>0)-(A<0)
  if A>=0 and B>0:return 1
  if A<=0 and B<0:return -1
  return ((A*A>d*B*B)-(A*A<d*B*B))*((A>0)-(A<0))
 def op(x,y,f):return (f(x[0],y[0]),f(x[1],y[1]))
 T=q(*root)
 labs=(U,T)
 tally=Counter(); geometry=0
 for m in range(1,63):
  w={tuple(e):labs[m>>j&1] for j,e in enumerate(combinations(range(4),2))}
  def t(i,j):return w[tuple(sorted((i,j)))] if i!=j else O
  A,B,C=0,1,2
  base=t(0,1)
  x2=v(h(s(a(base,t(0,2)),t(1,2))),base)
  y2=s(t(0,2),p(base,r(x2)))
  if sign(y2)<=0:continue
  x3=v(h(s(a(base,t(0,3)),t(1,3))),base)
  y3=v(s(h(s(a(t(0,2),t(0,3)),t(2,3))),p(base,p(x2,x3))),y2)
  def norm(z):return a(p(base,r(z[0])),p(y2,r(z[1])))
  P=((O,O),(U,O),(x2,U),(x3,y3))
  if norm(P[3])!=t(0,3):continue
  geometry+=1
  def dot(e,f):return a(p(base,p(e[0],f[0])),p(y2,p(e[1],f[1])))
  def extensions(mate):
   x,y,z=[i for i in range(4) if i!=mate]
   E=op(P[y],P[x],s); H=op(P[z],P[x],s)
   A,B,C=dot(E,E),dot(E,H),dot(H,H); V=s(p(A,C),r(B)); assert V!=O
   for b,c,d0 in product(labs,repeat=3):
    M,N=h(s(a(A,b),c)),h(s(a(C,b),d0))
    g,j=v(s(p(C,M),p(B,N)),V),v(s(p(A,N),p(B,M)),V)
    Q=op(tuple(p(g,c) for c in E),tuple(p(j,c) for c in H),a)
    if norm(Q)!=b:continue
    S=op(Q,P[x],a); ddi=norm(op(S,P[mate],s))
    if sign(s(ddi,T))<=0:continue
    yield S,ddi
  for X,dx in extensions(0):
   for Y,dy in extensions(1):
    if dx!=dy or norm(op(X,Y,s)) not in labs:continue
    K=P+(X,Y); temp=Counter(norm(op(u,u0,s)) for u,u0 in combinations(K,2))
    key=(dx,tuple(temp[w] for w in (U,T,dx)))
    tally[key]+=1
 return geometry,tally
for field, root, ng, d0, vector in (
    (2,(2,0),3,None,None), (3,(3,0),10,(F(4),F(0)),(9,4,2)),
    (3,(2,1),24,(F(4),F(2)),(5,8,2)),
    (5,(F(3,2),F(1,2)),12,None,None)):
    n0, ext=find(field,root)
    assert n0==ng
    assert ext==({(d0,vector):8} if d0 else {})
print("six-site gate: only squared palettes (1,3,4) and (1,2+sqrt(3),4+2sqrt(3)); 8 labeled extensions each")

# Real coordinate (a+b sqrt3)/2; squared coordinate sum divided by 4.
V=((2,0,0,0),(0,1,1,0),(1,0,0,1),(0,0,2,0),(-1,0,0,1),(0,-1,1,0),(-2,0,0,0),(0,-1,-1,0),(-1,0,0,-1),(0,0,-2,0),(1,0,0,-1),(0,1,-1,0))
def a(x,y):return tuple(v+w for v,w in zip(x,y))
def s(x,y):return tuple(v-w for v,w in zip(x,y))
def d(x,y):
 u,v,w,z=s(x,y);return (u*u+3*v*v+w*w+3*z*z, 2*u*v+2*w*z)
O=(0,0,0,0); allow={(4,0),(8,4),(16,8)}
for n in range(3,7):
 k=0;witness=[]
 for turns in product((1,4,8,11),repeat=n-1):
  dirs=[0]
  for d0 in turns:dirs.append((dirs[-1]+d0)%12)
  if (-dirs[-1])%12 not in (1,4,8,11):continue
  P=[O]
  for i in dirs:P.append(a(P[-1],V[i]))
  if P[-1]!=O or len(set(P[:-1]))!=n:continue
  if any(d(x,y) not in allow for i,x in enumerate(P[:-1]) for y in P[i+1:-1]):continue
  k+=1;witness.append(dirs)
 assert k==(2 if n==3 else 0)
# Cosine angles 60 and 150 degrees correspond to ray differences 2, 5 mod 12.
dirs=(2,5,7,10)
edges=[(i,j) for i,j in combinations(dirs,2) if (j-i)%12 in dirs]
assert all(any((b-a)%12 not in dirs for a,b in combinations(C,2)) for C in combinations(dirs,3))
assert not any(sum((b-a)%12 in (2,10) for a,b in combinations((0,)+C,2))>1
               for C in combinations(dirs,2) if (C[1]-C[0])%12 in dirs)
print("six-site special palette: two 3-cycle orientations; zero unit cycles of lengths 4–6")


CATALOG=json.loads(r"""[[0,[0,0,0,0,0,0,1,0,0,1,2,1,0,1,0,1,2,0,2,1,0,2,0,1,2,0,3,3],{"solutions":[{"f":null,"lengths":["1","3","4","7"]}]}],[60,[0,0,1,0,2,1,3,0,0,2,3,2,1,2,1,1,3,2,3,2,1,2,1,2,2,2,2,2],{"solutions":[{"f":null,"lengths":["1","3/7","1/7","4/7"]}]}],[138,[0,0,1,1,2,2,3,2,1,3,0,3,2,3,1,3,0,2,2,3,0,0,0,3,0,2,0,0],{"solutions":[{"f":null,"lengths":["1","7","3","4"]}]}],[188,[0,0,1,2,0,0,2,1,0,2,0,3,0,0,0,3,0,2,0,3,3,0,0,1,2,3,1,0],{"solutions":[{"f":["1","-4","1"],"lengths":[["1","0"],["2","0"],["4","-1"],["0","1"]]}]}],[494,[0,1,1,1,1,2,2,1,1,0,0,1,1,3,1,2,1,3,2,1,3,1,0,0,1,1,0,2],{"solutions":[{"f":["1","-14","1"],"lengths":[["1","0"],["1/4","1/4"],["1/2","1/2"],["0","1"]]}]}],[495,[0,1,1,1,1,2,2,1,1,2,2,1,1,0,2,1,1,2,1,2,2,1,2,3,2,2,3,2],{"solutions":[{"f":["1","-4","1"],"lengths":[["1","0"],["1/2","0"],["0","1/2"],["0","1"]]}]}],[555,[0,1,1,2,2,3,3,0,0,0,0,0,0,2,1,3,3,2,3,1,2,3,3,2,1,1,2,1],{"solutions":[{"f":["-7","14","-7","1"],"lengths":[["1","0","0"],["0","4","-1"],["7","-5","1"],["0","1","0"]]}]}],[563,[0,1,1,2,2,3,3,2,2,1,1,3,3,3,0,3,2,1,3,0,1,2,3,1,2,2,1,0],{"solutions":[{"f":["1/8","-1","1"],"lengths":[["1","0"],["1","-1"],["0","1"],["1/2","0"]]}]}],[672,[0,1,2,0,0,3,1,0,1,0,2,1,2,3,2,3,2,1,0,3,1,2,1,2,3,2,2,2],{"solutions":[{"f":null,"lengths":["1","3/7","1/7","4/7"]}]}],[692,[0,1,2,0,1,2,3,3,2,1,0,3,1,1,0,2,3,2,3,3,0,1,3,2,2,1,0,0],{"solutions":[{"f":["-9","18","-9","1"],"lengths":[["1","0","0"],["-2","3","-1/3"],["1","-1","1/3"],["0","1","0"]]}]}],[741,[0,1,2,0,3,3,2,2,1,0,3,2,3,0,3,0,2,3,3,0,3,2,2,3,3,3,3,3],{"solutions":[{"f":null,"lengths":["1","7/4","3/4","1/4"]}]}],[981,[0,1,2,2,3,1,0,2,2,1,3,3,0,3,0,0,1,3,3,1,0,3,0,3,3,3,3,3],{"solutions":[{"f":null,"lengths":["1","4/3","7/3","1/3"]}]}],[999,[0,1,2,2,3,3,0,1,1,3,2,3,0,3,0,0,2,3,2,3,0,3,0,3,3,3,3,3],{"solutions":[{"f":null,"lengths":["1","7/3","4/3","1/3"]}]}],[1254,[0,1,2,3,2,3,0,2,1,2,3,3,0,0,2,1,0,1,1,2,0,1,0,1,1,1,1,1],{"solutions":[{"f":null,"lengths":["1","1/3","4/3","7/3"]}]}]]""")

# Q(sqrt(3)) for the catalog palettes, Gram checks, and triangle atlas.
def q(a=0,b=0):return F(a),F(b)
def a(x,y):return x[0]+y[0],x[1]+y[1]
def n(x):return -x[0],-x[1]
def s(x,y):return a(x,n(y))
def p(x,y):return x[0]*y[0]+3*x[1]*y[1],x[0]*y[1]+x[1]*y[0]
def r(x):return p(x,x)
def inv(x):
    b=x[0]**2-3*x[1]**2
    return x[0]/b,-x[1]/b
def v(x,y):return p(x,inv(y))
def h(x):return x[0]/2,x[1]/2
def sg(x):
    u,t=x
    if not t:return (u>0)-(u<0)
    if u>=0 and t>0:return 1
    if u<=0 and t<0:return -1
    return ((u*u>3*t*t)-(u*u<3*t*t))*((u>0)-(u<0))
O,U=q(),q(1)
t=q(2,1)
RT=(U,q(2),t,p(q(2),t))
def normalize(R):
    S=sorted(R,key=cmp_to_key(lambda x,y:sg(s(x,y))))
    assert len(set(S))==4 and sg(S[0])>0
    return tuple(v(x,S[0]) for x in S)

def upstream_extract():
    assert len(CATALOG)==14
    if len(sys.argv)==3:
        raw=[Path(n).read_bytes() for n in sys.argv[1:]]
        sha=lambda b:hashlib.sha1(b"blob "+str(len(b)).encode()+b"\0"+b).hexdigest()
        assert [sha(b) for b in raw]==[
            '809cfc07fe0d00eb76d8014f479d848981466b1a',
            'b5fe35e99b15c041b1b843955c3cca9b3de252a2']
        G,H=map(json.loads,raw)
        assert len(G["patterns"])==len(H["by_pattern"])==1565
        selection=[[i,l,H["by_pattern"][i]] for i,l in enumerate(G["patterns"]) if max(l)==3]
        assert selection==CATALOG
    else:assert len(sys.argv)==1

def catalogue_classes():
    rational=[]; q3=[]; exceptional=[]; nonsurplus=[]
    for i,colors,entry in CATALOG:
        assert len(colors)==28 and set(colors)=={0,1,2,3}
        if min(Counter(colors).values())>=4:
            nonsurplus.append(i)
            continue
        assert set(entry)=={"solutions"} and len(entry["solutions"])==1
        sol=entry["solutions"][0];field=sol["f"];lengths=sol["lengths"]
        if field is None:
            assert normalize([q(x) for x in lengths])==tuple(q(x) for x in (1,3,4,7))
            rational.append(i);continue
        assert field in (["1","-4","1"],["1","-14","1"])
        alpha=t if field[1]=="-4" else r(t)
        N=[]
        for u in (alpha,inv(alpha)):
            def ev(L):
                z=O
                for w in reversed(L):z=a(p(z,u),q(w))
                return z
            assert ev(field)==O
            N.append(normalize([ev(x) for x in lengths]))
        assert N[0]==N[1]
        if N[0]==(U,t,p(q(2),t),r(t)):q3.append(i)
        else:
            assert N[0]==RT
            exceptional.append(i)
    assert nonsurplus==[60,138,188,555,563,672,692,981,1254]
    assert rational==[0,741,999] and q3==[494] and exceptional==[495]
    print("eight-site gate: all 14 catalog records; no-surplus 9, lattice 3, quadratic 1, exceptional 1")

upstream_extract()
catalogue_classes()
C=[q(2,1),q(3),q(2),q(2,-1)]
for x,y,z in product(C,repeat=3):
    det=a(a(q(64),p(q(2),p(x,p(y,z)))),p(q(-4),a(a(r(x),r(y)),r(z))))
    assert det!=O
print("eight-site quadratic palette: 64 nonzero three-ray Gram determinants")

for CLS in [(0,1,2,3)]:
 T=RT
 # All four squared distances are common to each part.
 hist=Counter(); VMAX={}; witness={}
 for ijk in combinations_with_replacement(CLS,3):
  A,C,E=map(T.__getitem__,ijk)
  B=h(s(a(A,C),E));DD=s(p(A,C),r(B))
  if sg(DD)<=0:continue
  def nrm(x):return a(a(p(A,r(x[0])),p(q(2),p(B,p(x[0],x[1])))),p(C,r(x[1])))
  def dist(x,y):return nrm((s(x[0],y[0]),s(x[1],y[1])))
  P=[(O,O),(U,O),(O,U)]
  for i,j,k in product(CLS,repeat=3):
   g,u,h0=map(T.__getitem__,(i,j,k))
   L,M=h(s(a(A,g),u)),h(s(a(C,g),h0))
   Q=(v(s(p(C,L),p(B,M)),DD),v(s(p(A,M),p(B,L)),DD))
   if nrm(Q)==g:P.append(Q)
  edg={}
  for x,y in combinations(range(len(P)),2):
   d0=dist(P[x],P[y])
   if d0 in T:edg[x,y]=T.index(d0)
  def dfs(K,i0,counts):
   k=len(K);hist[k]+=1
   for j,e in enumerate(counts):
    if (k,j) not in VMAX or e>VMAX[k,j]:VMAX[k,j]=e;witness[k,j]=(ijk,K,counts)
   if k>=8:return
   for j in range(i0,len(P)):
    z=[edg.get((x,j)) for x in K]
    if None in z:continue
    dfs(K+[j],j+1,tuple(c+z.count(i) for i,c in enumerate(counts)))
  dfs([0,1,2],3,tuple(ijk.count(i) for i in range(4)))
 assert [hist[k] for k in range(3,9)]==[18,108,280,260,80,16]
 assert [VMAX[k,1] for k in range(3,9)]==[3,4,4,4,2,2]
 print("eight-site exceptional atlas: clique boards by size 3–8 =",*[hist[k] for k in range(3,9)])
 print("radius sqrt(2) multiplicity maxima by size 3–8 =",*[VMAX[k,1] for k in range(3,9)])

