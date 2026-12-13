"""Independent checks for the static rank-slot bound; no volume derivative recurrence.
Run: python3 -IB audit.py.
"""
from fractions import Fraction as Q
from itertools import combinations_with_replacement
from functools import cache

if not __debug__: raise RuntimeError("assertions disabled")
T=lambda n:n*(n+1)//2
def fund(x):
    # Run independent continuous offer clocks per rank interval.
    # At live slots R wait mean 1/x_max; the first hit deletes one live slot.
    # Differentiate this first-step recurrence, not the ordered volumes.
    n=len(x)
    @cache
    def F(R):
        if not R: return Q(0),(Q(0),)*n
        val=Q(1); deriv=[Q(0)]*n
        prev=None
        for i in R:
            width=x[i]-(0 if prev is None else x[prev])
            c,v=F(tuple(j for j in R if j!=i))
            val+=width*c
            deriv[i]+=c
            if prev is not None: deriv[prev]-=c
            for l,t in enumerate(v): deriv[l]+=width*t
            prev=i
        hi=R[-1]
        val/=x[hi]
        deriv[hi]-=val
        return val,tuple(t/x[hi] for t in deriv)
    f,g=F(tuple(range(n)))
    assert sum(a*b for a,b in zip(x,g))==-f
    return f,tuple(-t for t in g)

def profile(n):
    if n==5:return tuple(Q(y,10**4) for y in (16821,23194,29500,36261,44224))
    if n==6:return tuple(Q(y,10**12) for y in
        (1818748209875,2479091041953,3116443352617,
         3773853974301,4486509022774,5325354398480))
    a=Q(1) if n<=4 else Q(7,4)
    return tuple((j+a)*Q(n+1,n+1+2*a) for j in range(1,n+1))

def floor(y):return y*10**14//1
bounds=[]
for n in (1,2,3,4,5,7):
    x=profile(n)
    assert sum(x)==T(n) and all(sum(x[:j])>T(j) for j in range(1,n))
    f,_=fund(x)
    assert f<Q("1.303")
    bounds.append(floor(f))
print("competing scaled floors",bounds)
assert bounds==[100000000000000,120370370370370,127083333333333,
                129811111111111,130282315097927,130282355657830]
x=profile(6)
assert all(x[j]<x[j+1] for j in range(5)) and sum(x)==21
H,D=fund(x)
c=min(D)
assert all(d>0 for d in D)
cert=[21*c,H]
for j in range(1,6):
    p=sum(x[:j])
    assert p>T(j)
    # Algebraically equivalent to weighted two-block Cauchy.
    reject=21*c*(1+(p-T(j))**2/(T(j)*(21-T(j))))
    assert reject>H
    cert.append(reject)
assert Q("1.3037406288")<21*c<=H<Q("1.3037406289")
floors=list(map(floor,cert))
assert floors==[130374062883455,130374062883633,134743866613178,
                134440735857914,133271547171194,132047198898626,131033388693198]
print("six scaled floors",floors)
a=Q(7,4)
tail=2*a*sum((a+j)**-2 for j in range(1,8))
assert floor(tail)==115348805009304 and tail>Q(9,8)
assert 353**2>1728*72 and 64*27==1728
print("tail floor",floor(tail))

# Exhaustive, arbitrary-length automata on ranks in five test intervals:
# track full set of all reachable remaining-slot masks compared with greedy.
# Intervals numbered 1,...,5; threshold 4 includes intervals 1,...,4.
profiles=states=arcs=0
for n in range(1,7):
    for q in combinations_with_replacement(range(1,5),n):
        profiles+=1
        # Canonicalize equal slots by representing only sorted remaining thresholds.
        start=(q,frozenset([q]))
        seen={start}
        stack=[start]
        while stack:
            g,masks=stack.pop()
            states+=1
            assert g in masks and (not g)==(() in masks)
            if not g: continue
            for j in range(1,6):
                arcs+=1
                hit=next((i for i,t in enumerate(g) if j<=t),None)
                gg=g if hit is None else g[:hit]+g[hit+1:]
                nxt=set(masks)
                for m in masks:
                    for i,t in enumerate(m):
                        if j<=t:nxt.add(m[:i]+m[i+1:])
                after=(gg,frozenset(nxt))
                if after not in seen:
                    seen.add(after)
                    stack.append(after)
print("discrete matching automata profiles, states, transitions",profiles,states,arcs)
