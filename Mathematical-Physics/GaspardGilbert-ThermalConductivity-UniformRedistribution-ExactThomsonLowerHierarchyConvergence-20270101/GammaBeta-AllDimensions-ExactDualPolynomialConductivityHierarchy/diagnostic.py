from fractions import Fraction as F
from itertools import product, combinations_with_replacement
from collections import defaultdict, deque, Counter
from math import factorial, comb
import random
random.seed(42)
def unit(d,i):return tuple(int(j==i) for j in range(d))
def add(x,y):return tuple(a+b for a,b in zip(x,y))
def sub(x,y):return tuple(a-b for a,b in zip(x,y))
def orb(x):
    a=min(x)
    return tuple(sorted(sub(y,a) for y in x))
def rising(k,n):
    z=F(1)
    for j in range(n):z*=k+j
    return z
def rn(k,n):return rising(k,n)/factorial(n)
def lag_scaled(k,n):
    return [F((-1)**j)*factorial(n)*rising(k+j,n-j)/(factorial(j)*factorial(n-j)*rising(k,n)) for j in range(n+1)]
# Scaled polynomial L_n / r_n. Conditional pair product has coefficient
# of E^s given by summing the beta moments of monomials.
def pair_average(k,p,q):
    c=[F(0)]*(p+q+1)
    for i,a in enumerate(lag_scaled(k,p)):
        for j,b in enumerate(lag_scaled(k,q)):
            c[i+j]+=a*b*rising(k,i)*rising(k,j)/rising(2*k,i+j)
    return c
def graph(d,m,R):
    pts=list(product(range(-R,R+1),repeat=d));zero=(0,)*d
    edges=[]
    for i in range(d):
        e=unit(d,i)
        for part in combinations_with_replacement(pts,m):
            if zero not in part and e not in part:continue
            out=tuple(x for x in part if x not in (zero,e));r=m-len(out)
            edges.append((orb(part),(i,out,r),i,part))
    return edges
def forest_cycles(edges):
    adj=defaultdict(list);parent={}
    def root(x):
        while x in parent:x=parent[x]
        return x
    cycles=[]
    for j,(u,w,*_) in enumerate(edges):
        u=('L',u);w=('R',w)
        a,b=root(u),root(w)
        if a!=b:
            parent[a]=b
            adj[u].append((w,j,1));adj[w].append((u,j,-1))
            continue
        # circulate along u→w on new edge, then forest w→u.
        todo=deque([w]);prev={w:None}
        while todo and u not in prev:
            x=todo.popleft()
            for y,id,s in adj[x]:
                if y not in prev:prev[y]=(x,id,s);todo.append(y)
        assert u in prev
        c={j:1};x=u
        while x!=w:
            y,id,s=prev[x];c[id]=s;x=y
        cycles.append(c)
    return cycles
checks=Counter()
for k in [F(1,5),F(1,2),F(1),F(3,2),F(4)]:
    for p in range(9):
        for q in range(9-p):
            assert pair_average(k,p,q)==lag_scaled(2*k,p+q)
            checks['exact_beta_polynomial_identity']+=1
for d,maxm in [(1,6),(2,4),(3,3)]:
    zero=(0,)*d
    for m in range(1,maxm+1):
        edges=graph(d,m,1)
        cycs=forest_cycles(edges)
        # Exact finite divergence constraints after rescaling, tested for 
        # every fundamental cycle and multiple k, without irrational arithmetic.
        for c in cycs:
            left=Counter();right=defaultdict(list)
            for id,s in c.items():
                o,r,i,part=edges[id]
                left[o]+=s;right[r].append((part,s))
            assert not any(left.values())
            for (i,out,n),terms in right.items():
                for k in [F(1,5),F(1),F(3,2)]:
                    total=[F(0)]*(n+1)
                    e=unit(d,i)
                    for part,s in terms:
                        a=part.count(zero);b=part.count(e)
                        p=pair_average(k,a,b)
                        for j,z in enumerate(p):total[j]+=s*z
                    assert not any(total)
                    checks['exact_cycle_conditional_zero']+=1
            checks['exact_cycle_orbit_zero']+=1
        # Each edge redirection is at most m particle nearest-neighbor moves.
        right_parts=defaultdict(list)
        for o,r,i,part in edges:right_parts[r].append(part)
        for (i,out,n),parts in right_parts.items():
            ref=parts[0]
            e=unit(d,i)
            for x in parts:
                a=ref.count(zero);b=x.count(zero)
                moved=list(ref)
                for _ in range(abs(a-b)):
                    dep,arr=(zero,e) if a>b else (e,zero)
                    moved.remove(dep);moved.append(arr)
                assert tuple(sorted(moved))==x
                checks['bounded_particle_move_path']+=1
        print(f'd={d} degree={m}: edges={len(edges)} cycles={len(cycs)}')
print('PASS',dict(checks))
