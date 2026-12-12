"""Exact classification of >=13 eight-distance points containing a regular octagon.
Requires SymPy 1.14; all operations are over specified number fields.
"""
from collections import Counter
from itertools import combinations,permutations,product
from sympy import QQ,Poly,Symbol
from sympy.polys.rings import ring

X=Symbol('a')
K=QQ.algebraic_field((Poly(X**4-4*X*X+2,X),X))
a=K.unit
O,Z=K.one,K.zero
s=a*a-2*O
b=(s-O)*a
assert a*a==2*O+s and b*b==2*O-s and s*s==2*O and a*b==s
# Physical embeddings a=2cos(pi/8), s=sqrt(2), b=2cos(3pi/8).
D=[2*O-s,2*O,2*O+s,4*O]
t=s/2
V=[(O,Z),(t,t),(Z,O),(-t,t),(-O,Z),(-t,-t),(Z,-O),(t,-t)]
vertex=[2*O,s,Z,-s,-2*O]
edge=[a,b,-b,-a]
F,r=ring('r',K)
key=lambda p:tuple(sorted(p.items()))
sc=lambda x:F({(0,):x})
old={key(sc(d)) for d in D}


def off_axis():
 def value(q,v):
  x,y=q;u,w=v
  return O+x*x+y*y-2*x*u-2*y*w
 trials=0
 for (x0,y0),(x1,y1),(x2,y2) in combinations(V,3):
  u1,w1=x1-x0,y1-y0
  u2,w2=x2-x0,y2-y0
  det=u1*w2-u2*w1
  assert det
  for A,B,C in permutations(D,3):
   trials+=1
   p1=(A-B)/2
   p2=(A-C)/2
   q=((p1*w2-p2*w1)/det,(u1*p2-u2*p1)/det)
   if q in V or q==(Z,Z) or value(q,(x0,y0))!=A:continue
   assert len({value(q,v) for v in V}-set(D))>4
 assert trials==1344
 print("1,344 three-old-radius assignments: no off-axis attachment.")


def minimal(y,g):
 # Monic minimal polynomial of a reduced squared radius y in K[r]/(g).
 if y.is_ground:return r-y
 y0,y1=y.get((0,),Z),y[1,]
 return sum(c*(r-sc(y0))**j*y1**(g.degree()-j) for (j,),c in g.items())


def anchored_factors(C,typ):
 G={}
 for c in C:
  for d in D:
   p=r*r-c*r+sc(O-d)
   for g,e in p.factor_list()[1]:
    g=g.monic()
    assert g!=r
    if typ=='V' and g in [r-sc(O),r+sc(O)]:continue
    G[key(g)]=g
 rows=[]
 for g in G.values():
  ys=[(F.one+r*r-r*c).rem(g) for c in C]
  ys=[y for y in ys if key(y) not in old]
  assert len(set(map(key,ys)))==len(ys)
  ps=[minimal(y,g) for y in ys]
  rows.append((typ,g,ys,ps,Counter(map(key,ps))))
 assert len(rows)==(21 if typ=='V' else 16)
 stats=Counter((g.degree(),len(ys),len(sig)) for typ,g,ys,ps,sig in rows)
 assert stats==({(1,4,4):10,(1,3,3):4,(2,4,4):4,(2,4,2):3}
                if typ=='V' else {(2,3,3):16})
 return rows


def reflected(g):
 return (-1)**g.degree()*g.compose(r,-r)


def orbit_key(g):
 return frozenset([key(g),key(reflected(g))])


def verify_one_anchored_orbit(rows):
 for typ,g,yy,ps,sig in rows:
  if g.degree()==2 and reflected(g)!=g:
   # Both conjugate roots cannot coexist: each needs at least three
   # distinct quadratic minimal polynomials, and gives distinct
   # radii on the two roots for every nonconstant linear radius.
   assert len(sig)==len(yy)>=3 and all(p.degree()==2 for p in ps)
  assert 3<=len(yy)<=4
 possible=[]
 for (T,g,ys,ps,S),(U,h,zs,qs,W) in combinations(rows,2):
  if sum((S|W).values())>4:continue
  if T==U and h==reflected(g):continue
  assert T==U=='E'
  possible.append(frozenset([orbit_key(g),orbit_key(h)]))
 gA=r*r-a*r+sc(a*a-3*O)
 gB=r*r-b*r+sc(O-a*a)
 assert len(possible)==4 and set(possible)=={frozenset([orbit_key(gA),orbit_key(gB)])}
 # The sole possible pair of distinct orbit types is at roots of gA/gB
 # up to sign. Both split in K(v), v^2=3, which is quadratic over K.
 U,v=ring('v',K)
 G=v*v-U.ground_new(3)
 assert G.factor_list()[1]==[(G,1)]
 for e,f in product([-1,1],repeat=2):
  ra=(U.ground_new(a)+e*b*v)/2
  rb=(U.ground_new(b)+f*a*v)/2
  assert not (ra*ra-a*ra+U.ground_new(a*a-3*O)).rem(G)
  assert not (rb*rb-b*rb+U.ground_new(O-a*a)).rem(G)
  n=[{key((U.one+u*u-c*u).rem(G)) for c in edge} for u in [ra,rb]]
  assert len({key(U.ground_new(d)) for d in D}|n[0]|n[1])==9
 print("37 anchored radial factors: no two distinct octagon orbits coexist.")


def verify_no_mixed_anchored_and_unanchored(rows):
 # An unanchored point is necessarily on an edge axis; its four
 # radii are precisely the four new squared distances. An anchored
 # point uses 3 or 4 of these, so any two of its new values determine rho.
 trials=0
 for typ,g,yy,ps,sig in rows:
  for c,d in permutations(edge,2):
   trials+=1
   rho=((yy[0]-yy[1])/(d-c)).rem(g)
   if not rho:continue
   yy_new=[(F.one+rho*rho-e*rho).rem(g) for e in edge]
   if (F.one+rho*rho-c*rho).rem(g)!=yy[0]:continue
   if not set(map(key,yy))<=set(map(key,yy_new)):continue
   assert set(map(key,yy_new))&old
 assert trials==444
 print("444 mixed radius assignments: anchored and unanchored orbits cannot coexist.")


def orbit_cap(g,palette,center):
 if center:
  palette=palette|{key(sc(O)),key((r*r).rem(g))}
 scaled=[key((r*r*d).rem(g)) for d in D]
 for k in range(8,0,-1):
  for J in combinations(range(8),k):
   used={min((u-v)%8,(v-u)%8) for u,v in combinations(J,2)}
   if len(palette|{scaled[j-1] for j in used})<=8:return k
 return 0


def verify_caps(rows):
 anchored_max=max(orbit_cap(g,old|set(map(key,ys)),ct)+ct
                  for typ,g,ys,ps,sig in rows for ct in [0,1])
 assert anchored_max==4
 # An unanchored orbit with two points contains one scaled old chord.
 # Requiring that chord in either the old or new palette gives these
 # roots; a single-point orbit can never see a >=13-point set.
 unanch={}
 for d in D:
  for f in D:
   for g,e in (r*r*d-sc(f)).factor_list()[1]:
    g=g.monic();unanch[key(g)]=g
  for c in edge:
   for g,e in (r*r*(d-O)+r*c-F.one).factor_list()[1]:
    g=g.monic();unanch[key(g)]=g
 assert len(unanch)==42
 bads=0
 survivors={}
 for g in unanch.values():
  N={key((F.one+r*r-r*c).rem(g)) for c in edge}
  if len(N)!=4 or N&old:
   bads+=1
   continue
  for ct in [0,1]:
   cap=orbit_cap(g,old|N,ct)+ct
   if cap>=5:survivors[key(g),ct]=cap
 assert bads==4
 assert survivors=={(key(r-sc(O)),0):8,(key(r+sc(O)),0):8}
 print("42 unanchored radial factors: >=5 additional points only on the complementary unit octagon, with no center.")


if __name__=='__main__':
 off_axis()
 rows=anchored_factors(vertex,'V')+anchored_factors(edge,'E')
 verify_one_anchored_orbit(rows)
 verify_no_mixed_anchored_and_unanchored(rows)
 verify_caps(rows)
 print("Regular-octagon core classification verified.")
