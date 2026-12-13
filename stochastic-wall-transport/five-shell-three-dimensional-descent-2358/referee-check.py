"""Independent referee census for 2358; Python 3.9+, assertions enabled.

Form allowed axes from actual signed chords. In every off-axis fibre check
all nonempty subsets of the three translated supports, preserving the
conjugate signs. Count, but do not discard, on-axis collisions.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, product

def dot(p,q):
    a,b,c=p
    d,e,f=q
    return a*d+b*e+c*f

def sq(p):
    return dot(p,p)

def plus(p,q):
    return tuple(a+b for a,b in zip(p,q))

def minus(p,q):
    return tuple(a-b for a,b in zip(p,q))

def neg(p):
    return tuple(-a for a in p)

T=(32,33,441,2466,2467)
rows=[
   ((32,33,441),441,2467,2466),
   ((32,33,2466),2466,2467,441),
   ((32,33,2467),32,441,2466),
   ((32,441,2466),32,33,2467),
   ((32,441,2467),32,33,2466),
   ((32,2466,2467),32,33,441)]
R=range(-50,51)
squares=defaultdict(list)
for x,y in product(R,repeat=2):
    squares[x*x+y*y].append((x,y))

@lru_cache(None)
def shell(t):
    assert t<51*51
    return frozenset((x,y,z) for z in R for x,y in squares[t-z*z])

@lru_cache(None)
def tr(p,t):
    return frozenset(q for q in shell(t) if not dot(p,q))

def height_profile(v,b,t):
    # Secondary comparator injective over all possible coordinates.
    rank={q:(dot(q,b),dot(q,(1,101,10201))) for q in shell(t)}
    assert len(set(rank.values()))==len(rank)
    h=sq(b)
    assert rank[plus(v,b)][0]==rank[minus(b,v)][0]==h
    assert rank[minus(v,b)][0]==-h
    return (sum(z[0]==h for z in rank.values()),sum(z[0]>h for z in rank.values()))

@lru_cache(None)
def chords(v,t):
    d=plus(v,v)
    actual={minus(q,v) for q in shell(t) if minus(d,q) in shell(t)}
    assert actual==tr(v,t-sq(v))
    return actual

@lru_cache(None)
def off_test(B,group):
    # Tagged terms keep distinct factors even with the same input exponent.
    for mask in range(1,1<<len(group)):
        terms=Counter()
        for i,(color,u) in enumerate(group):
            if mask>>i & 1:
                terms[u-B]+=1
                terms[u+B]+=1
        top=max(map(abs,terms))
        assert any(abs(k)==top and n==1 for k,n in terms.items())
    return (1<<len(group))-1

def fibres(p,v,b,m):
    stats=Counter()
    B=sq(v)
    S=sq(b)
    by_axis=defaultdict(list)
    for color,inputs in enumerate(([minus(q,b) for q in shell(m)],
                                    [plus(q,b) for q in shell(m)],tr(p,m-S))):
        for q in inputs:
            u=dot(q,v)
            L=tuple(B*x-u*y for x,y in zip(q,v))
            assert not dot(L,v)
            by_axis[L].append((color,u))
            if not dot(L,b):
                assert not dot(q,b) and sq(q)==m-S
    for L,G in by_axis.items():
        if dot(L,b):
            # Every choice of the actual support in this fibre is covered.
            stats['off groups']+=1
            stats['off subsets']+=off_test(B,tuple(sorted(G)))
        else:
            stats['on groups']+=1
            events=Counter(x for _,u in G for x in (u+B,u-B))
            stats['on colliding outputs']+=sum(n>1 for n in events.values())
    return stats

links={(s,t):[(p,v) for p in shell(s) for v in tr(p,t-s)] for s,t in combinations(T,2)}
assert {k for k,v in links.items() if not v}=={(32,2467),(33,441),(33,2467)}
assert {C for C,s,t,m in rows}=={c for c in combinations(T,3) if 32 in c}
print('signed transverse counts',[(k,len(L)) for k,L in links.items()])
tot=Counter()
for C,s,t,m in rows:
    assert set(C)|{t,m}==set(T)
    assert [a for a in C if links.get((a,t))]==[s]
    others=[a for a in C if a!=s]
    shifts=[m,m-s,m-t]+[m-a for a in others]
    assert 0 not in shifts and len(set(shifts))==5
    if m<s:
        assert not shell(m-s) and not shell(m-t)
    ties=Counter()
    offp=0
    cnt=0
    local=Counter()
    for p,v in links[s,t]:
        for b in chords(v,t):
            cnt+=1
            offp+=b not in (p,neg(p))
            assert all(dot(w,b)==0 for w in tr(p,t-s))
            if t-s==1:
                assert tr(p,t-s)=={v,neg(v)}
            else:
                assert b in (p,neg(p))
            ties[height_profile(v,b,t)]+=1
            local.update(fibres(p,v,b,m))
    print('row',C,'axes',cnt,'nonparallel',offp,'(ties,higher)',sorted(ties.items()),
          'K,R,f,others',shifts)
    tot.update(local)
    tot['axes']+=cnt
    tot['nonparallel']+=offp
print('all rows',sorted(tot.items()))
