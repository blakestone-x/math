"""Exact certification for >=10 concyclic vertices of an eight-distance set.
Requires SymPy 1.14 or compatible. No floating-point computations.
"""
from collections import Counter,defaultdict
from itertools import combinations, permutations
from sympy import QQ, ZZ, Symbol, Poly, cyclotomic_poly, resultant
from sympy.polys.rings import ring
R,s=ring("s",ZZ)
O=R.one
raw=[2*O,s]
for j in range(2,36):raw.append(s*raw[-1]-raw[-2])

def mod_poly(m):
 x=Symbol('z');cy=Poly(cyclotomic_poly(2*m,x),x,domain=ZZ);d=cy.degree()//2
 F=cy.nth(d)*O+sum(cy.nth(d+j)*raw[j] for j in range(1,d+1))
 assert F.degree()==d and F.factor_list()[1]==[(F,1)]
 return F
 
def run(m,k,n):
 F=mod_poly(m)
 C=[x.rem(F) for x in raw]
 D=[2*O-C[2*j] for j in range(1,m//2+1)]
 add=8-len(D)
 # Canonical keys make the comparisons independent of polynomial hashing.
 key=lambda p:tuple(sorted(p.items()))
 S=Counter(key(C[abs(2*j-k)]) for j in range(m))
 assert n-2*add>=4
 counts=Counter();hits=Counter();bad=0
 for a,b in combinations(S.keys(),2):
  Q=R.from_dict(dict(b))-R.from_dict(dict(a));assert Q
  Q2=(Q*Q).rem(F)
  colors={key((r*Q2).rem(F)) for r in D}
  for d,e in permutations(D,2):
   P=d-e;P2=(P*P).rem(F);PQ=(P*Q).rem(F)
   R0=P2+Q2
   levels=[(c,w) for c,w in S.items() if key((R0-PQ*R.from_dict(dict(c))).rem(F)) in colors]
   nv=sum(w for c,w in levels)
   counts[nv]+=1
   if nv>=n-2*add:
    if P==Q:
     assert k==0;hits['+1']+=1
    elif P==-Q:
     assert k==0 and m%2==0;hits['-1']+=1
    else:
     assert (m,k,n,nv)==(12,1,10,6)
     bad+=1
 return sum(counts.values()),sum(hits.values()),bad



def regular_screen():
 expected = [
     (10,0,300,36,0), (10,1,200,0,0), (11,0,300,10,0),
     (12,0,630,74,0), (12,1,450,0,100), (13,0,630,15,0),
     (14,0,1176,78,0), (14,1,882,0,0), (15,0,1176,21,0),
     (16,0,2016,106,0), (16,1,1568,0,0), (17,0,2016,28,0),
 ]
 assert sum(row[2] for row in expected)==11344
 for m,k,trials,vertices,nonvertices in expected:
  assert run(m,k,10)==(trials,vertices,nonvertices)
 print("Regular screen: 11,344 assignments; only nonvertices on a dodecagon edge axis.")
 
def dodecagon_missing_pair():
 x=Symbol('x')
 K=QQ.algebraic_field((Poly(x**4-4*x*x+1,x),x))
 u=K.unit
 O=K.one
 T=[2*O,u]
 for j in range(2,25):T.append(u*T[-1]-T[-2])
 D={2*O-T[2*j] for j in range(1,7)}
 assert len(D)==6 and O in D
 S=tuple(T[abs(2*j-1)] for j in range(12))
 assert sorted(Counter(S).values())==[2]*6
 C=tuple(dict.fromkeys(S))
 for miss in C:
  present=[c for c in C if c!=miss]
  choices={}
  for a,b in combinations(present,2):
   for d,e in permutations(D,2):
    r=(d-e)/(b-a)
    new=frozenset(O+r*r-r*c for c in present)-D
    if len(new)<=2:
     assert r and len(new)==2
     choices[r]=new
  assert len(choices)==len(set(choices.values()))==3
 print("Dodecagon: six missing-pair patterns; three mutually conflicting nonzero radii each.")


def double_pentagon():
 w0=Symbol('w')
 cyclo=w0**4+w0**3+w0**2+w0+1
 K=QQ.algebraic_field((Poly(cyclo,w0),w0))
 w=K.unit
 F,z=ring('z',K)
 W=lambda k:w**(k%5)
 angle=lambda t:abs((t+20)%40-20) # angle units pi/20 at theta=pi/10
 old=[(8*j,(K.convert(2)-W(j)-W(-j))*z**2) for j in [1,2]]
 old += [(8*j+2, 2*z**2-W(j)*z**4-W(-j)*F.one) for j in range(5)]
 old.sort(key=lambda p:angle(p[0]))
 assert [angle(p[0]) for p in old]==[2,6,8,10,14,16,18]
 D=[p for i,p in old]
 rows=defaultdict(list);gcds={}
 for typ in ['cross','within']:
  if typ=='cross':
   G=[(8*j-1,W(j)*z+W(-j)*z**3) for j in range(5)]
   need=4
  else:
   G=[(8*j,(W(j)+W(-j))*z**2) for j in range(3)]
   G += [(8*j+2,W(j)*z**4+W(-j)*F.one) for j in range(5)]
   need=7
  G.sort(key=lambda p:angle(p[0]))
  assert [angle(p[0]) for p in G]==([1,7,9,15,17] if typ=='cross' else [0,2,6,8,10,14,16,18])
  C=[p for i,p in G]
  count=Counter()
  for sign in [-1,1]:
   for A in combinations(C if sign==1 else C[::-1],need):
    for B in combinations(D,need):
     c0,c1,*cs=A;d0,d1,*ds=B
     P=d0-d1;Q=c1-c0
     assert P and Q
     Q2=Q*Q;P2=P*P;PQ=P*Q
     g=F.zero
     for c,d in zip(cs,ds):
      g=g.gcd((z*z-d)*Q2+z*z*P2-PQ*c)
      if g and g.is_ground:break
     if not g:
      assert P==Q and typ=='within' and sign==1
      count[-1]+=1
      continue
     while not g.is_ground and (0,) not in g:g=g.quo(z)
     count[g.degree()]+=1
     if not g.is_ground:
      g=g.monic();key=tuple(sorted(g.items()));gcds[key]=g
      rows[key].append((typ,sign,tuple(C.index(q) for q in A),tuple(D.index(q) for q in B),P,Q))
  assert count==({0:208,2:41,4:58,6:30,8:13} if typ=='cross' else {-1:1,0:13,4:2})
 assert len(rows)==27
 zz=Symbol('z')
 bucket=defaultdict(list)
 for key, profiles in rows.items():
  g=gcds[key]
  f=sum(sum(a*w0**k for k,a in enumerate(reversed(c.to_list())))*zz**j for (j,),c in g.items())
  norm=Poly(resultant(cyclo,f,w0),zz,domain=QQ)
  assert norm
  for h,m in norm.factor_list()[1]:
   bucket[h.monic()].extend((g,row) for row in profiles)
 assert len(bucket)==12
 # Since s=2cos(theta/2) lies in (19/10,2), an exact Sturm count
 # on this larger interval suffices. All even factors turn out reciprocal.
 ss=Symbol('s')
 T=[Poly(2,ss,domain=QQ), Poly(ss,ss,domain=QQ)]
 for j in range(2,13):T.append(T[1]*T[-1]-T[-2])
 C30=Poly(cyclotomic_poly(30,zz),zz,domain=QQ)
 C8=Poly(zz**8-QQ(19,11)*zz**6+QQ(21,11)*zz**4-QQ(19,11)*zz**2+1,zz,domain=QQ)
 C16=Poly(zz**16-QQ(98,31)*zz**14+QQ(213,31)*zz**12-QQ(316,31)*zz**10+QQ(365,31)*zz**8-QQ(316,31)*zz**6+QQ(213,31)*zz**4-QQ(98,31)*zz**2+1,zz,domain=QQ)
 catches={}
 for p,profiles in bucket.items():
  if p.degree()==1:
   assert p in {Poly(zz-1,zz,domain=QQ),Poly(zz+1,zz,domain=QQ)}
   continue
  assert p.degree()%2==0
  mid=p.degree()//2
  assert all(p.nth(mid-j)==p.nth(mid+j) for j in range(1,mid+1))
  trace=Poly(p.nth(mid),ss,domain=QQ)+sum(p.nth(mid+j)*T[j] for j in range(1,mid+1))
  nr=trace.count_roots(QQ(19,10),QQ(2))
  if nr:catches[p]=nr
 assert catches=={C30:1,C8:1,C16:1}
 assert len(bucket[C8])==len(bucket[C16])==1 and len(bucket[C30])==5
 g,(typ,sgn,A,B,P,Q)=bucket[C16][0]
 assert (typ,sgn,A,B)==('within',1,(0,1,3,4,5,6,7),tuple(range(7))) and not (P-Q).rem(g)
 g,(typ,sgn,A,B,P,Q)=bucket[C8][0]
 assert (typ,sgn,A,B)==('cross',-1,(4,2,1,0),(1,2,5,6))
 print("Double pentagons: 366 assignments, 27 gcds, 12 norm factors; at most one radius per cross axis outside R15.")


if __name__=='__main__':
 regular_screen()
 dodecagon_missing_pair()
 double_pentagon()
 print("All ten-concyclic certifications verified.")
