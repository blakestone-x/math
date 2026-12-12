import sympy as sp
from itertools import combinations,product,combinations_with_replacement
from collections import defaultdict,Counter
x=sp.symbols("x")
def fiber(q,z,f):
 
 sqroots={i*i%q:i for i in range(q)}; db=next(a for a in range(2,q) if a not in sqroots)
 # Elements represented by integer encoding a+q*b, b the coefficient of sqrt(db)
 def elem(a,b=0):return (a%q)+q*(b%q)
 def pair(a):return (a%q,a//q)
 def add(a,b):x,y=pair(a);X,Y=pair(b);return elem(x+X,y+Y)
 def sub(a,b):x,y=pair(a);X,Y=pair(b);return elem(x-X,y-Y)
 def mul(a,b):x,y=pair(a);X,Y=pair(b);return elem(x*X+y*Y*db,x*Y+y*X)
 def sc(a,b):x,y=pair(b);return elem(a*x,a*y)
 def sq(a):return mul(a,a)
 def dist(P,Q):return add(sq(sub(P[0],Q[0])),sq(sub(P[1],Q[1])))
 def roots(A,B,C):
  if not A%q:raise ValueError('isotropic line')
  d=(B*B-4*A*C)%q
  r=elem(sqroots[d]) if d in sqroots else elem(0,sqroots[d*pow(db,-1,q)%q])
  return [sc(pow(2*A,-1,q),add(-B%q,sc(s,r))) for s in [-1,1]]
 c=(z+pow(z,-1,q))*pow(2,-1,q)%q;s=(z-pow(z,-1,q))*pow(2*sqroots[q-1],-1,q)%q
 t=(0,0);P=[t];step=(1,0)
 for k in range(5):
  t=((t[0]+step[0])%q,(t[1]+step[1])%q);P.append(t)
  step=((-c*step[0]+s*step[1])%q,(-s*step[0]-c*step[1])%q)
 S=sorted({dist(a,b) for a,b in combinations(P,2)});assert len(S)==5
 pool=set()
 def dot(U,V):return sum(i*j for i,j in zip(U,V))%q
 def minus(A,B):return tuple((a-b)%q for a,b in zip(A,B))
 for a,b,c in combinations(P,3):
  U=minus(b,a);V=minus(c,a);D=2*(U[0]*V[1]-U[1]*V[0]);idx=pow(D,-1,q)
  for A,B,C in product(S,repeat=3):
   L=A-B+dot(U,U);M=A-C+dot(V,V);Y=((L*V[1]-M*U[1])*idx%q,(U[0]*M-V[0]*L)*idx%q)
   if dot(Y,Y)==A:pool.add(((Y[0]+a[0])%q,(Y[1]+a[1])%q))
  # The transversality of all bisector-circle intersections at anchors is also checked below.
  if (a,b,c)==tuple(P[:3]):
   L=dot(U,U);M=dot(V,V);center=((a[0]+(L*V[1]-M*U[1])*idx)%q,(a[1]+(U[0]*M-V[0]*L)*idx)%q);pool.add(center)
 for a,b in combinations(P,2):
  m=tuple((x+y)*pow(2,-1,q)%q for x,y in zip(a,b));u=minus(b,a);v=(-u[1],u[0])
  for c,R in product(P,S):
   o=minus(m,c)
   A,B,C=dot(v,v),2*dot(v,o),dot(o,o)-R
   if (B*B-4*A*C)%q==0:
    # A repeated root coinciding with an anchor would need extra multiplicity.
    l=(-B*pow(2*A,-1,q))%q; assert tuple((t+l*e)%q for t,e in zip(m,v)) not in P
   for l in roots(A,B,C):
    pool.add(tuple(add(t,sc(e,l)) for t,e in zip(m,v)))
 Ps=defaultdict(list)
 for p in pool:
  pat=tuple(dist(p,x) for x in P); unknown=frozenset(set(pat)-set(S))
  if len(unknown)<=2:Ps[unknown].append((p,pat))
 
 single={a for s in Ps if len(s)==1 for a in s}
 Ufrom={s for s in Ps if len(s)==2}|{frozenset([a,b]) for a,b in combinations(single,2)}|set(Ps)
 from itertools import combinations_with_replacement
 records=[(p,s,pat) for s,ps in Ps.items() for p,pat in ps if p not in P]
 GHOST=q*q
 val=sorted(set(S)|{v for _,s,_ in records for v in s}|{GHOST})
 radius=dist(center,P[0]);assert all(dist(center,p)==radius for p in P)
 CC=[sp.Poly(2,x),sp.Poly(x,x)]
 for _ in range(4):CC.append(sp.Poly(x,x)*CC[-1]-CC[-2])
 # Test each possible exceptional equality in the number field Q[x]/(f).
 for a in range(6):
  for b in range(a+1,6):
   assert (dist(P[a],P[b])==radius) == (CC[b-a]-1).rem(f).is_zero
   if radius not in S:continue
   assert not (CC[b-a]+2).rem(f).is_zero
   # Radius lines P[a]+P[b]-2O and the bisector are parallel (no antipodal pair).
   V0=minus(P[a],center);V1=minus(P[b],center);Z0=tuple((s+t)%q for s,t in zip(V0,V1));assert Z0!=(0,0)
   for j in range(6):
    perp=dot(Z0,minus(P[j],center))==0
    assert perp==(CC[abs(j-a)]+CC[abs(j-b)]).rem(f).is_zero
 hi=0
 for L,M in combinations_with_replacement(val,2):
  labels=S+[L,M]; count=Counter(labels); pools=[(p,pat) for p,_,pat in records if all(count[u] for u in pat)]
  total=0
  for p,pat in pools:
   # Every noncenter candidate cover uses at least one known distance; at this fiber the center has none.
   ms=sorted(count[v] for v in pat); total+=1 if p==center else ms[0]*ms[1]*ms[2]
  hi=max(hi,total)
 return hi

# Fixed witness certificates: cosine irreducible factor -> (prime, auxiliary unit-step root, cap).
W=dict([((2, 1, -5),(1021, 828, 4)),
((2, 2, -3),(1009, 402, 4)),
((1, -1, -4, 3),(1009, 409, 4)),
((1, 0, -4, -1),(1021, 904, 4)),
((1, 1, -1, 1),(1021, 46, 4)),
((1, 0, -6, -2, 5),(1013, 67, 4)),
((1, 0, -4, 0, 2),(1009, 826, 4)),
((1, 1, -3, -3, -1),(1021, 790, 4)),
((1, 2, 0, -2, -3),(1009, 359, 4)),
((2, 1, -6, -1, 2),(1021, 871, 4)),
((2, 2, -9, -8, 5),(1049, 986, 4)),
((2, 2, -5, -2, 1),(1049, 436, 4)),
((2, 4, -2, -4, 1),(1009, 159, 4)),
((1, 1, -5, -5, 4, 3),(1013, 409, 4)),
((1, 1, -4, -3, 2, -1),(1009, 92, 4)),
((1, 1, -3, 0, 3, -3),(1033, 998, 4)),
((1, 3, -2, -9, -2, 1),(1009, 280, 4)),
((1, 5, 4, -5, -2, 1),(1021, 136, 4)),
((1, 0, -6, 1, 8, -4, 1),(1009, 792, 4)),
((1, 0, -4, 2, 2, -5, 2),(1009, 249, 4)),
((1, 1, -7, -4, 11, -2, -1),(1021, 622, 4)),
((1, 1, -5, -5, 4, 4, 1),(1033, 411, 4)),
((1, 1, -5, -4, 4, 0, 1),(1009, 987, 4)),
((1, 2, -1, -5, -4, 3, 2),(1093, 58, 4)),
((1, 3, 0, -10, -15, -7, -1),(1021, 197, 4)),
((1, 3, 1, -4, -5, -2, 1),(1009, 139, 4)),
((1, 3, 2, -1, -3, -2, 1),(1009, 513, 4)),
((1, 4, 2, -10, -10, 6, 5),(1009, 356, 4)),
((1, 4, 3, -6, -7, 2, 1),(1009, 422, 4)),
((1, 4, 4, -5, -16, -14, -3),(1009, 65, 4)),
((1, 5, 7, -2, -8, 0, 1),(1009, 622, 4)),
((1, 5, 9, 4, -7, -6, 1),(1009, 733, 4)),
((2, 2, -10, -6, 11, -2, 1),(1009, 317, 4)),
((2, 5, -5, -20, -12, 0, 1),(1049, 570, 4)),
((2, 6, -1, -16, -13, -2, 1),(1013, 597, 4)),
((2, 8, 6, -10, -11, 2, 1),(1009, 289, 4)),
((1, 1, -6, -2, 12, -2, -4, 1),(1061, 120, 4)),
((1, 2, -3, -7, -1, 1, 1, 3),(1009, 837, 4)),
((1, 3, -5, -16, 6, 16, -8, 1),(1009, 175, 4)),
((1, 4, 0, -16, -17, 0, 4, 1),(1021, 490, 4)),
((1, 4, 3, -4, -6, -3, 2, 1),(1009, 271, 4)),
((1, 5, 4, -13, -22, -7, 2, 1),(1013, 2, 4)),
((2, 5, -6, -21, -2, 19, 7, -1),(1061, 850, 4)),
((1, 2, -4, -9, 1, 8, 2, -4, 1),(1009, 955, 4)),
((1, 2, -4, -8, 1, 0, -1, 6, 1),(1013, 624, 4)),
((1, 3, -1, -9, -7, -3, 1, 6, 1),(1009, 646, 4)),
((1, 3, -1, -9, -3, 7, 0, -4, 1),(1033, 214, 4)),
((1, 4, 2, -12, -20, 0, 22, 8, -7),(1009, 523, 4)),
((1, 4, 2, -10, -14, -5, -4, -4, 1),(1013, 698, 4)),
((1, 4, 2, -8, -7, 1, -2, 0, 1),(1021, 692, 4)),
((1, 5, 6, -6, -14, -3, 1, -2, 1),(1013, 26, 4)),
((2, 5, -8, -25, 0, 21, 0, -4, 1),(1009, 697, 4)),
((1, 4, -2, -22, -11, 27, 12, -12, 0, 1),(1021, 962, 4)),
((1, 4, 0, -16, -14, 9, 10, 0, 0, 1),(1009, 544, 4)),
((1, 4, 1, -12, -13, -4, -6, -3, 2, 1),(1021, 148, 4)),
((1, 5, 2, -22, -26, 18, 27, -4, -4, 1),(1097, 980, 4)),
((1, 4, 0, -19, -21, 18, 35, -2, -15, 2, 1),(1009, 632, 4)),
((1, 4, 0, -16, -10, 19, 4, -20, 9, 16, -3),(1013, 912, 4)),
((1,0,-4,0,1),(1009,559,5)),
((1,1,-4,-4,1),(1021,300,5))])
def main():
 import ast
 from pathlib import Path
 # The independent first checker produces the 118 primitive factors in this replay.
 rows=Path(__file__).with_name('root-replay.txt').read_text().splitlines()
 F=[ast.literal_eval(s[:s.index(')')+1]) for s in rows if s.startswith('(')]
 assert len(F)==118 and len(set(F))==118
 needed={f for f in F if sp.Poly.from_list(f,gens=x).count_roots(-2,sp.Rational(-9,5))}
 assert len(W)==60 and set(W)==needed
 hist=Counter()
 for k,(q,z,cap) in sorted(W.items()):
  f=sp.Poly.from_list(k,gens=x,domain=sp.ZZ)
  assert f.is_irreducible and sp.isprime(q) and 2<q and q%4==1 and 1<z<q-1
  x0=(-z-pow(z,-1,q))%q; assert f.eval(x0)%q==0
  h=fiber(q,z,f);assert h==cap and h<7;hist[h]+=1
 print('eligible irreducibles:',len(needed),'; certified cap histogram:',sorted(hist.items()))
if __name__=='__main__':main()
