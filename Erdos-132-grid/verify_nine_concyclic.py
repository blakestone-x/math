"""Exact certification for >=9 concyclic vertices of an eight-distance set.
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
 D=[2*O-C[2*j] for j in range(1,min(m//2,8)+1)]
 add=8-len(D)
 key=lambda p:tuple(sorted(p.items()))
 S=Counter(key(C[abs(2*j-k)]) for j in range(m))
 assert n-2*add>=3
 counts=Counter();hits=Counter();bad=0
 for a,b in combinations(S.keys(),2):
  Q=R(dict(b))-R(dict(a));assert Q
  Q2=(Q*Q).rem(F)
  colors={key((r*Q2).rem(F)) for r in D}
  for d,e in permutations(D,2):
   P=d-e;P2=(P*P).rem(F);PQ=(P*Q).rem(F)
   R0=P2+Q2
   levels=[(c,w) for c,w in S.items() if key((R0-PQ*R(dict(c))).rem(F)) in colors]
   nv=sum(w for c,w in levels)
   counts[nv]+=1
   if nv>=n-2*add:
    if P==Q:
     assert k==0;hits['+1']+=1
    elif P==-Q:
     assert k==0 and m%2==0;hits['-1']+=1
    else:
     assert (m,k,n,nv) in {(10,0,9,3),(12,1,9,6)}
     bad+=1
 return sum(counts.values()),sum(hits.values()),bad



def regular_screen():
 expected = [
     (10,0,300,36,60), (10,1,200,0,0), (11,0,300,10,0),
     (12,0,630,74,0), (12,1,450,0,100), (13,0,630,15,0),
     (14,0,1176,78,0), (14,1,882,0,0), (15,0,1176,21,0),
     (16,0,2016,106,0), (16,1,1568,0,0), (17,0,2016,28,0),
     (18,0,2520,104,0), (18,1,2016,0,0),
 ]
 assert sum(row[2] for row in expected)==15880
 for m,k,trials,vertices,nonvertices in expected:
  assert run(m,k,9)==(trials,vertices,nonvertices)
 print("Regular screen: 15,880 assignments, nonvertices only on decagon vertex and dodecagon edge axes.")
 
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
   need=6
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
     for c,d in zip([c0]+cs,[d0]+ds):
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
  assert count==({0:208,2:42,4:59,6:40,8:1} if typ=='cross' else {-1:7,0:269,2:12,4:72,6:7,8:13,10:4,12:8})
 assert len(rows)==29
 zz=Symbol('z')
 bucket=defaultdict(list)
 for key, profiles in rows.items():
  g=gcds[key]
  f=sum(sum(a*w0**k for k,a in enumerate(reversed(c.to_list())))*zz**j for (j,),c in g.items())
  norm=Poly(resultant(cyclo,f,w0),zz,domain=QQ)
  assert norm
  for h,m in norm.factor_list()[1]:
   bucket[h.monic()].extend((g,row) for row in profiles)
 assert len(bucket)==7
 # Since s=2cos(theta/2) lies in (19/10,2), an exact Sturm count
 # on this larger interval suffices. All even factors turn out reciprocal.
 ss=Symbol('s')
 T=[Poly(2,ss,domain=QQ), Poly(ss,ss,domain=QQ)]
 for j in range(2,1+max(p.degree() for p in bucket)//2):T.append(T[1]*T[-1]-T[-2])
 C30=Poly(cyclotomic_poly(30,zz),zz,domain=QQ)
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

 C20=Poly(cyclotomic_poly(20,zz),zz,domain=QQ)
 assert catches=={C20:1,C30:1}
 print("Nine of two pentagons: 742 assignments, 29 gcds; only the regular decagon boundary and R15 roots survive.")


def decagon_missing_vertex():
 # Normalize the sole missing vertex to 1, so the admissible axis is the real line.
 x=Symbol('x')
 K=QQ.algebraic_field((Poly(x**4-5*x*x+5,x),x))
 u=K.unit
 O=K.one
 T=[2*O,u]
 for j in range(2,22):T.append(T[-1]*u-T[-2])
 D={2*O-T[2*j] for j in range(1,6)}
 C=list(dict.fromkeys(T[2*j] for j in range(1,10)))
 assert len(D)==5 and len(C)==5
 choices={}
 for a,b in combinations(C,2):
  for d,e in permutations(D,2):
   r=(d-e)/(b-a)
   if r in [O,-O]:continue
   new=frozenset(O+r*r-r*c for c in C)-D
   if len(new)<=3:
    assert r and len(new)==3
    choices[r]=new
 assert len(choices)==len(set(choices.values()))==4
 print("Decagon: four nonzero nonvertex radii on the missing-vertex axis, with distinct three-color palettes.")


def nonagon():
 # s=2cos(2*pi/9), with minimal polynomial x^3-3*x+1.
 x=Symbol('x')
 K=QQ.algebraic_field((Poly(x**3-3*x+1,x),x))
 F,r=ring('r',K)
 u=K.unit;O=K.one
 T=[2*O,u]
 for j in range(2,5):T.append(T[-1]*u-T[-2])
 C=T
 D={2*O-c for c in C[1:]}
 key=lambda p:tuple(sorted(p.items()))
 scalar=lambda d:F({(0,):d})
 factors={}
 for c in C:
  for d in D:
   f=r*r-c*r+scalar(O-d)
   for g,m in f.factor_list()[1]:
    g=g.monic()
    if g!=r-F.one:factors[key(g)]=g
 assert Counter(g.degree() for g in factors.values())=={1:7,2:13}
 assert all(g!=r for g in factors.values())
 signatures=[]
 counts=Counter()
 for g in factors.values():
  old={key(scalar(d)) for d in D}
  dots=[(F.one+r*r-r*c).rem(g) for c in C]
  new=[y for y in dots if key(y) not in old]
  ps=[]
  for y in new:
   if y.is_ground:
    ps.append(r-y)
   else:
    c0,c1=y.get((0,),K.zero),y[1,]
    f=sum(a*(r-scalar(c0))**j*c1**(g.degree()-j) for (j,),a in g.items())
    assert f.is_monic
    ps.append(f)
  signature=frozenset(map(key,ps))
  assert len(signature)==len(new)
  if g.degree()==2:
   assert len(new)==4 and all(p.degree()==2 for p in ps)
  signatures.append(signature)
  counts[len(new)]+=1
  # Five points in a single orbit of size nine realize every scaled chord.
  palette=old|set(map(key,new))
  scaled={key((r*r*d).rem(g)) for d in D}
  assert len(scaled)==4 and len(new)+len(scaled-palette)>4
 assert counts=={3:3,4:17}
 assert all(len(a|b)>4 for a,b in combinations(signatures,2))
 print("Nonagon: 20 radial factors, no two distinct signed radii coexist; single-orbit additions cap at four.")


if __name__=='__main__':
 regular_screen()
 decagon_missing_vertex()
 dodecagon_missing_pair()
 nonagon()
 double_pentagon()
 print("All nine-concyclic finite cores and double-pentagon certifications verified.")
