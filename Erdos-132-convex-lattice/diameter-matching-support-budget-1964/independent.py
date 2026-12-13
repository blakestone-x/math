"""Independent diagnostics for the matching/support charge, no realizability assumptions.
Enumerate jump words first, not subsets of edges or geometric realizations.
"""
from itertools import product,combinations
from collections import Counter

def pair(i,j): return (i,j) if i<j else (j,i)
def matches(graph):
    # Safe greedy step: a maximum matching may match any leaf to its sole neighbor.
    G={i: set(js) for i,js in enumerate(graph)}
    ans=0
    while G:
        q=next((v for v,w in G.items() if len(w)<=1),None)
        if q is None: # remaining vertices are on a single cycle
            assert all(len(w)==2 for w in G.values())
            return ans+len(G)//2
        tail={q}|G[q]; ans+=len(tail)-1
        for v in tail:
            for w in G[v]-tail:G[w].remove(v)
            del G[v]
    return ans

def check(s,c):
    d=len(s); z=s.count('Z'); a=d+z
    if not 3<=a<=13: return
    start=s.count('X')+z
    x,y=0,start
    edges=[]; slots=[]
    for j in s:
        if not x<y<x+a: return
        edges.append(pair(x%a,y%a))
        if j=='Z':
            slots.append({pair(x%a,(y+1)%a),pair((x+1)%a,y%a)})
        x+=j!='Y'; y+=j!='X'
    E=set(edges)
    assert (x,y)==(start,a) and len(E)==d
    G=[[] for _ in range(a)]
    for i,j in E:
        G[i].append(j);G[j].append(i)
    for i,w in enumerate(G):
        assert w
        w.sort(key=lambda j:(j-i)%a)
        assert all((l-j)%a==1 for j,l in zip(w,w[1:]))
    deleted=[v for w in G for v in w[1:-1]]
    assert all(len(G[v])==1 for v in deleted)
    assert len(set(deleted))==len(deleted)
    prev={'X':'Y','Y':'X','Z':'Z'}[s[-1]]
    u=beta=0
    for j in s:
        if j!='Z':
            beta+=prev=='Z'; u+=prev==j
        prev=j
    h=a-u
    assert len(deleted)==u
    assert all(1<=len(set(G[v])-set(deleted))<=2 for v in range(a) if v not in deleted)
    sizes=[]; seen=set()
    for i in range(a):
        if i in seen:continue
        part={i}
        for _ in range(a):
            part.update(w for v in tuple(part) for w in G[v])
        assert not (seen&part)
        seen|=part; sizes.append(len(part-set(deleted)))
    assert len(sizes)==max(1,z)
    if z: assert beta==sum(m>=3 for m in sizes)
    nu=matches(G); assert nu>=sum(m//2 for m in sizes)
    if any(len(w)>2 for w in G):c['large fan']+=1
    if a!=3 or d!=3: assert 2*h-beta<=5*nu
    if 2*h-beta==5*nu: c['tight']+=1

    # Count the candidate active marks directly by diagonals of disjoint quadrilaterals.
    cand=set()
    for i,j in combinations(range(a),2):
        if (i,j) in E:continue
        for p,q in E:
            if i in (p,q) or j in (p,q) or (i<p<j)!=(i<q<j):continue
            w,x,y,z0=sorted([i,j,p,q])
            if (w,y) not in E or (x,z0) not in E:break
        else: cand.add((i,j))
    assert len(cand)<=h-beta
    assert not any(set(e)&set(deleted) for slot in slots for e in slot)
    # Each Z jump uses its two nominal slots, including impossible loops.
    # All subsets get the same two-slot charge by summing these losses.
    assert sum(len(slot&cand) for slot in slots)==len(cand&set.union(set(),*slots))
    assert len(cand-set.union(set(),*slots))<=h-beta-2*z
    c['word']+=1;c['sizes']+=len(sizes);c['vertex']+=a
    c['deleted']+=u; c['candidate']+=len(cand)
    c['cyclic']+=not z; c['triangle']+=not z and h==3
    c['star seam']+=any(i==j for slot in slots for i,j in slot)
    c['cut choices']+=2**z-1

c=Counter()
for d in range(2,14):
    for s in product('XY',repeat=d):check(s,c)
    if d<13:
        for s in product('XYZ',repeat=d-1):check(s+('Z',),c)
for k,v in sorted(c.items()):print(k,v)
print('PASS')
