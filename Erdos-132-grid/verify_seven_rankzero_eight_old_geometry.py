from collections import Counter
from itertools import combinations,permutations
from sympy import QQ,Poly,Symbol,cyclotomic_poly
from sympy.polys.rings import ring
x=Symbol('x');R,y=ring('y',QQ)
T=[2*R.one,y]
for j in range(2,50):T.append(y*T[-1]-T[-2])
def field(m):
 cyclo=Poly(cyclotomic_poly(m,x),x,domain=QQ)
 h=cyclo.degree()//2
 P=cyclo.nth(h)*R.one+sum(cyclo.nth(h+j)*T[j] for j in range(1,h+1))
 return QQ.algebraic_field((Poly(P.as_expr(x),x,domain=QQ),x))
def offaxis(m,omits):
 K=field(m);O,Z=K.one,K.zero;t=K.unit
 S=O-t*t/4
 C=[2*O,t];U=[Z,O]
 for j in range(2,m):C.append(t*C[-1]-C[-2]);U.append(t*U[-1]-U[-2])
 D=[2*O-C[j] for j in range(1,1+m//2)]
 pals=[set(d for j,d in enumerate(D,1) if j not in miss) for miss in omits]
 assert all(len(p)==8 for p in pals)
 Ds=set().union(*pals)
 triples=tuple((A,A-B,A-C) for A,B,C in permutations(Ds,3))
 tested=intercepts=0; possibles=set()
 for G1 in range(1,m//3+1):
  for G2 in range(G1,(m-G1)//2+1):
   j,l=G1,G1+G2
   aj,bj=C[j]-2*O,2*S*U[j]
   ak,bk=C[l]-2*O,2*S*U[l]
   den=aj*bk-ak*bj
   d2=den*den;assert den
   for d0,A,B in triples:
    tested+=1
    X=A*bk-B*bj;Y=aj*B-ak*A
    if (O-d0)*d2+X*X+S*Y*Y-2*X*den:continue
    intercepts+=1
    X/=den;Y/=den
    if not X and not Y:continue
    vals={d0+2*X-X*C[j]-2*S*Y*U[j] for j in range(m)}
    if len(vals)!=m:continue
    if any(len(p&vals)>=7 for p in pals):possibles.add((X,Y))
 return tested,intercepts,len(possibles)
def axes(m,omits):
 K=field(2*m);O,Z=K.one,K.zero;u=K.unit
 C=[2*O,u]
 for j in range(2,2*m+1):C.append(u*C[-1]-C[-2])
 D=[2*O-C[2*j] for j in range(1,m//2+1)]
 pals=[set(d for j,d in enumerate(D,1) if j not in miss) for miss in omits]
 Ds=set().union(*pals)
 aa=[]
 for k in [0,1]:
  H=Counter(C[abs(2*j-k)] for j in range(m))
  tests=0;qs=set();bad=set()
  for a,b in combinations(H,2):
   Q=b-a
   for d,e in permutations(Ds,2):
    tests+=1
    r=(d-e)/Q
    if r in [O,-O,Z] or O+r*r-r*a!=d:continue
    qs.add(r)
  for r in qs:
   vals={O+r*r-r*c:cnt for c,cnt in H.items()}
   if any(sum(vals.get(d,0) for d in p)>=7 for p in pals):bad.add(r)
  aa.append((tests,len(qs),len(bad)))
 return aa

from collections import defaultdict
groups=defaultdict(list)
for line in open('seven-cyclic-64-rank0.log'):
 bits=line.split()
 if not bits or bits[0]!='P':continue
 m=int(bits[1]);P=set(map(int,bits[2:]))
 groups[m].append(set(range(1,1+m//2))-P)

assert {m:len(v) for m,v in groups.items()}=={16:1,17:1,18:8,19:9,20:21,21:27,22:5,24:2}
for m,L in groups.items():
 B=offaxis(m,L); C=axes(m,L)
 print(m,len(L),B,C,flush=True)
 assert B[2]==0
 assert [row[2] for row in C]==([2,4] if m==24 else [0,0])

def supports_r24(omits):
 m=24;K=field(48);O,Z=K.one,K.zero;v=K.unit
 C=[2*O,v]
 for j in range(2,2*m):C.append(v*C[-1]-C[-2])
 D=[2*O-C[2*j] for j in range(1,m//2+1)]
 for omit in omits:
  P=set(range(1,1+m//2))-omit
  pal={D[j-1] for j in P}
  support=[]
  axis_info=[]
  def add(S):support.append(sum(1<<j for j in S))
  if O in pal:add(range(m))
  for k in [0,1]:
   H=set(C[abs(2*j-k)] for j in range(m))
   Q=set()
   for a,b in combinations(H,2):
    for d,e in permutations(pal,2):
     q=(d-e)/(b-a)
     if q in [Z,O,-O] or O+q*q-q*a!=d:continue
     hit=sum(O+q*q-q*C[abs(2*j-k)] in pal for j in range(m))
     if hit>=7:Q.add(q)
   axis_info.append(len(Q))
   for q in Q:
    for l in range(m):
     hits=[]
     for j in range(m):
      if O+q*q-q*C[(2*(j-l)-k)%(2*m)] in pal:hits.append(j)
     add(hits)
  ns,ma,ct,mw=0,0,Counter(),0
  Cmask=[sum(1<<i for i in range(m) if min(abs(i-j),m-abs(i-j)) in P) for j in range(m)]
  def dfs(a,request,used):
   nonlocal ns,ma,mw
   if not request:
    ns+=1
    n=sum(s&used==used for s in support)
    ct[n]+=1;ma=max(n,ma)
    return
   while a.bit_count()>=request:
    bit=a&-a;a^=bit
    j=bit.bit_length()-1
    dfs(a&Cmask[j],request-1,used|bit)
  dfs((1<<m)-1,7,0)
  print("SUPPORT",P,axis_info,ns,len(support),ma,ct,flush=True)
  assert (ns,ma,ct)==(24,1,Counter({1:24}))
supports_r24(groups[24])
