"""Independent finite tests for 2287, using cyclic orders, incidence
comparisons, direct odd-cycle reconstruction, and noninduced local readings.
"""
from itertools import combinations,product
from fractions import Fraction as Q
from collections import Counter
from math import isqrt
assert __debug__

# Use lower bounds through sin(angle/2) and asin(x)>=x+x^3/6.
d=Q('1.09')
def angle_lower(sq):
    v=Q(isqrt((sq*10**18).numerator//(sq*10**18).denominator),10**9)
    return 2*v+v**3/3
assert 4*angle_lower((d-1)/(4*d))+2*angle_lower((d-1)/(2*d))+2*angle_lower(
    (d-1)*(d+3)/(4*d))>Q(22,7)
assert Q('1.732')**2<3 and Q('.103')*(Q('.103')+Q('1.732'))>d*d-1
assert Q('.103')*9<1
print('independent half-angle guards: pass')

V='01234567'
def pair(a,b):
    return ''.join(sorted((a,b)))
def meets(e,f):
    if set(e)&set(f):
        return True
    a,b=sorted(e)
    return sum(a<t<b for t in f)==1
def opposite(e,f):
    a,b,c,d=sorted((*e,*f))
    return {a+c,b+d}
def subsets(a):
    for n in range(len(a)+1):
        yield from map(set,combinations(sorted(a),n))

# Try every 6-edge bipartite graph separated by a fixed initial cut.
def paths(edges):
    adj={x:set() for x in V}
    for a,b in edges:
        adj[a].add(b);adj[b].add(a)
    if sorted(map(len,adj.values()))!=[1]*4+[2]*4:
        return False
    for a in V:
        comp={a}
        for _ in V:
            comp.update(x for y in list(comp) for x in adj[y])
        if len(comp)!=4:
            return False
    return True
graphs=[set(edges) for edges in combinations([a+b for a in V[:4] for b in V[4:]],6)
        if paths(edges) and all(meets(e,f) for e,f in combinations(edges,2))]
assert len(graphs)==4
gaps=[pair(a,V[(j+1)%8]) for j,a in enumerate(V)]

def crosses_gap(e,g,h):
    return sum(g<int(x)<=h for x in e)==1

def cycle(edges,vertices):
    # Produce an actual odd cycle on these labeled sites.
    for length in range(3,len(vertices)+1,2):
        def extend(path):
            if len(path)==length:
                if pair(path[-1],path[0]) in edges:
                    return path
                return
            for v in sorted(vertices-set(path)):
                if v>path[0] and pair(path[-1],v) in edges:
                    c=extend(path+v)
                    if c:
                        return c
        for x in sorted(vertices):
            c=extend(x)
            if c:
                assert len(set(c))==length
                return c
    raise AssertionError('no odd cycle')

# Check all scalar masks and record the possible residuals.
cover=[]
for i in range(4):
    excess=[]
    for edges in subsets(set(combinations(range(i),2))):
        tau=min(len(t) for t in subsets(set(range(i))) if all(t&set(e) for e in edges))
        excess.append(len(edges)-tau)
    cover.append(max(excess))
assert cover==[0,0,0,1]
profiles=set()
for q in (1,2):
    for c in range(2*q,12):
        for g in range(q,c//2+1):
            for i in range(12-c):
                b=11-i
                for s,o in product(range(5),range(5-2*q)):
                    if s+o>b-c:
                        continue
                    for a,e in product(range(4*q+1),range(7-2*q)):
                        if a+e+c-g+b-c+s+o<20:
                            continue
                        assert i<=3
                        for F in range(min(b-c-o,8)+1):
                            # k>=2 when b<=10 because a genuine cut has length 1.
                            k=1+int(b<=10)
                            if F+b-k+3*i+cover[i]>=20:
                                profiles.add((i,q,c,g,s,o,a,e,F))
for i,q,c,g,s,o,a,e,F in profiles:
    if (i,q)==(2,1):
        assert (c,g,s,o,a,e,F)==(2,1,4,0,4,4,7)
    elif (i,q)==(3,2):
        assert (c,g,s,o,a,e,F)==(4,2,4,0,8,2,4)
    else:
        assert (i,q)==(3,1) and c<=3 and s+o>=5+(4-e)
print('unit/minimum profiles',len(profiles))

odd=Counter()
masks=0
for D in graphs:
    possible={''.join(e) for e in combinations(V,2) if ''.join(e) not in D and
              all(meets(e,z) or opposite(e,z)<=D for z in D)}
    choices={(a,b) for a,b in combinations(range(8),2) if
             all(crosses_gap(d,a,b) for d in D)}
    assert choices=={(3,7),(1,5)}
    M={z for z in possible if crosses_gap(z,3,7)}
    assert len(M)==4
    ordered={'XY','0X','7X','3Y','4Y'}
    for x in V:
        result=cycle(D|M|ordered,set(V+'XY')-{x})
        odd[2,len(result)]+=1
    centers={x for x in V if sum(x in d for d in D)==2}
    result=cycle(D|ordered|{'UV','5U','6U','1V','2V'},centers|set('XYUV'))
    odd[3,len(result)]+=1
    # Compute all 1838 implications on the actual contact spans.
    slots={gaps[z] for z in range(8) if z not in (3,7)}
    assert not slots&(D|M)
    readable=[]
    for names in combinations(V,6):
        for seq in (names,names[::-1]):
            for k in range(6):
                p,q,r,s,t,u=seq[k:]+seq[:k]
                if {pair(p,s),pair(q,t),pair(r,u)}<=D:
                    req={pair(p,q),pair(q,r),pair(s,t)}
                    ban={pair(p,t),pair(q,s)}
                    if req<=slots and ban&M:
                        readable.append((req,ban&M))
    for e in subsets(M):
        for j in subsets(slots):
            if len(e)+len(j)>=9:
                assert any(req<=j and e&ban for req,ban in readable)
                masks+=1
assert masks==44 and sum(odd.values())==36
print('odd cycles by (unsupported, length)',sorted(odd.items()))
print('one-jump masks excluded by actual doubles:',masks)
