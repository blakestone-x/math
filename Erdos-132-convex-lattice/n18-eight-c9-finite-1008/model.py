from sympy import *
import json,itertools
c,d,s=symbols('c d s');C=json.load(open('finite-classes.json'));E=list(itertools.combinations(range(9),2))
def rot(v):x,y=v;return (-(x+y)/2,(3*x-y)/2)
def dd(a,b):return expand((a[0]-b[0])**2+(a[1]-b[1])**2/3)
for ix in [59,134,293,291,343,344]:
 if ix in [59,134,293]:V=[(c,d),(s,0),(c,-d)]
 else:V=[(c,d),(c,-d),rot(rot((s,0)))]
 V=V+[rot(v) for v in V]+[rot(rot(v)) for v in V]
 groups={}
 for edge,r in zip(E,C[str(ix)]['word']):groups.setdefault(r,[]).append(dd(V[edge[0]],V[edge[1]]))
 eq=[c*c+d*d/3-1]
 for g in groups.values():eq.extend(g[j]-g[0] for j in range(1,len(g)))
 eq=list(set(expand(p) for p in eq)-{0});G=groebner(eq,s,d,c);print('CLASS',ix,'eq',len(eq),'G',list(G),flush=True)
 print('ranks',[g[0] for r,g in sorted(groups.items())],flush=True)
