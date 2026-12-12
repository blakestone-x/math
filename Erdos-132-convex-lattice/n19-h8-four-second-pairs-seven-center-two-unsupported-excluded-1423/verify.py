"""Fully occupied seven-center row with two unsupported site. Python 3."""
from itertools import combinations
from collections import Counter
H=range(8)
edges=list(combinations(H,2))
def pair(i,j):return min(i,j),max(i,j)
def graphs(G,tail):
 N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
 if all(N):
  if all(x not in C for i in H for x in sorted(N[i],key=lambda v:(v-i)%8)[1:-1]):
   yield G,N
 for k,(i,j) in enumerate(tail):
  if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2: continue
  after=[(u,v) for u,v in tail[k+1:] if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
  yield from graphs(G+((i,j),),after)
C=set(range(1,8));J0={pair(i,i+1) for i in range(1,7)}|{(1,7)}


def diagonal(e,f,G,need):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 diag={(a,c),(b,d)}
 return e in diag or len(diag&G)>=need
def quadruples(G):
 for E in combinations([e for e in edges if e not in G],4):
  if not all(diagonal(e,f,G,2) for e in E for f in G):continue
  if not all(diagonal(e,f,G,1) for e,f in combinations(E,2)):continue
  yield set(E)



def run():
 global G,N
 for G0,N in graphs((),edges):
   G=set(G0)
   if not all(x&C for x in N):continue
   counts["pre"]+=1
   assert any(len(set(e+f+g))==6 for e,f,g in combinations(G,3))
   if any(len(N[v]&C)<2 for v in N[0]):continue
   assert len(N[0])==1 and not G&J0
   assert all(not N[x]&N[y] for x,y in G)
   assert all(len(N[x]&N[y])<=1 for x,y in edges)
   assert any(len(set(t))==6 and sum(set(h)<=set(t) for h in G)<=4
              for e,f,g in combinations(G,3) for t in [e+f+g])
   p=next(iter(N[0]))
   assert 0 in sorted(N[p],key=lambda i:(i-p)%8)[1:-1]
   C0=set(C);b=[]
   while C0:
    s={C0.pop()}
    while True:
     new=set.union(*(N[v] for v in s))&C0
     if not new:break
     C0-=new;s|=new
    b.append(len(s))
   k=''.join(map(str,sorted(b)))+('c' if len(G)==8 else '')
   yield k

from itertools import combinations_with_replacement as rep

def rows():
 for k in range(len(M0)+1):
  for Mt in combinations(M0,k):
   M=set(Mt)
   for r in range(k+4):
    for U0 in combinations(H,r):
     U=set(U0)
     mixed=piv-U
     if M&B and any(tuple(sorted(N[c]&C)) not in M for c in mixed):continue
     # too short flank h≤2m cannot occur with adjacent ordinary pivots
     if len(M)==2 and any(a in mixed and b in mixed for a,b in G):continue
     rem=list(set(H)-U-piv)
     if len(rem)>4:continue
     for S in rep(sorted(C),2):
      L={c for c in C if (not S.count(c) and (N[c]-piv or (c in piv and N[c]&mixed))) or (S.count(c)<=1 and c in piv and (N[c]&C)-piv and (len(N[c]-piv)>=2 or N[c]&mixed))}
      if r+len(L)>4+k:continue
      def rec(j,out):
        if j<len(rem):
         i=rem[j]
         for q,t in enumerate(S+(10,11)):
          if q<2 and t not in N[i]:continue
          if q in out.values() or q==3 and 2 not in out.values():continue
          yield from rec(j+1,out|{i:q})
         return
        eps=len(set(out.values())&{2,3})
        Loss=L|{next(iter(N[i])) for i,q in out.items() if q>=2}
        add=int(kind=='34' and not any(i in Loss for i in piv if N[i]&piv) and not any(S.count(i)==2 for i in piv if N[i]&piv))
        slack=4+k-r-max(1,len(Loss)+add)-eps
        if slack>=0:
           assert not add
           yield M,U,S,Loss,{i:(S+(10,11))[q] for i,q in out.items()},slack
      yield from rec(0,{})
counts=Counter(); final=Counter()
for kind in run():
 counts[kind]+=1
 M0={e for e in edges if N[e[0]]==N[e[1]] and len(N[e[0]])==1 and e[1]-e[0] in (1,7)}
 B={tuple(sorted(x&C)) for x in N if len(x&C)==2}
 piv={i for i in C if len(N[i]&C)==2}
 assert B<=J0 and len(M0)<=2
 assert all(len(N[i])==1 for i in set(H)-piv)
 assert all(B-E for E in quadruples(G))

 assert all(b not in N[a] for a,b in J0)
 if len(M0)==2 and not M0&B:
    assert M0=={(0,1),(0,7)} and N[0]==N[1]==N[7]
 z=list(rows())
 print(kind,' '.join('%d%d'%e for e in sorted(G)),len(z))
 for M,U,S,L,out,sl in z:
    mixed=piv-U
    assert not sl and kind in ('7','34') and len(L)>=1
    # two singles in a hinge with w(m)<m
    if any(tuple(sorted(N[i]&C)) not in M for i in mixed) and any(
      out.get(a,-1)==out.get(b,-2) and out[a] in C-L for a,b in M):
      final['hinge']+=1;continue
    assert kind=='34'
    p=next(i for i in piv if not N[i]&piv)
    if len(M)==1:
      assert mixed==piv and S==(p,p) and p not in L
      final['large']+=1;continue
    assert M=={(0,1),(0,7)} and N[p]=={0,1,7} and p in mixed and len(mixed)==2
    if S==(p,p):
      assert out[1]==out[7]==p and p not in L
      final['outer']+=1;continue
    i=next(iter(mixed-{p}))
    assert i not in L and len(L)==2 and S.count(i)==1 and any(out.get(v)==i for v in N[i]-piv)
    final['split']+=1
print(sorted(counts.items()),sorted(final.items()))

assert final=={'hinge':160,'large':120,'outer':32,'split':112}
from fractions import Fraction as F
from math import isqrt
def sqlo(x):
    return F(isqrt((x*10**24).numerator//(x*10**24).denominator),10**12)
def sqhi(x):return sqlo(x)+F(1,10**12)
def wcoef(d,h):
    return (d+1)/(sqlo(d*d-h*h/4)+sqlo(1-h*h/4))
def margin(e):return F('.577')+F('.096')*e+F('.064')*e*e
for j in range(1024):
    a,b=[F('.19656')*k/1024 for k in (j,j+1)]
    d=1+a;D=1+b
    h=F('.47'); r=wcoef(d,h)
    # two leaves
    assert 2*margin(a)>r*(2+F('.086')*(b*r)**2-1/D)
    # large h, at h=.47
    assert h/D+min(a*(margin(a)-F('.578')/d),b*(margin(a)-F('.578')/d))>F('2.02')*b*r
    x=b/D;u=wcoef(d,F(1))
    offset=1/sqlo(F(3))+d/(2*sqlo(d*d-F('.25')))
    assert sqhi(x)*(D*u*(1+F('.043')*(b*u)**2)+offset)<1+a/(24*d)
def coslo(x):
    t=F(x)
    return 1-t*t/2+t**4/24-t**6/720
for d,a,b in [(F('1.15'),'.361','.516'),(F('1.17'),'.38','.54')]:
    assert coslo(a)>(d+1)/(2*d) and coslo(b)>1/d
    assert 2*F(a)+4*F(b)+(F(a) if d==F("1.15") else 2*(d-1)/d)>F('3.14160')
assert F('1.19656')+F('.22107')/sqlo(F('1.19656'))<sqlo(F(2))
assert F('.19656')/sqlo(F('1.19656'))<F('.18')
print('scalar inequalities PASS')
