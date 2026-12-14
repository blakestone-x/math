"""Finite sanity checks for the analytic argument; not a geometric search."""
from collections import Counter
from fractions import Fraction as F
from itertools import product

assert __debug__

def edge(u,v):
    assert u != v
    return tuple(sorted((u,v)))

def stair(steps):
    p,q = 100,200
    cells=[(p,q)]
    for w in steps:
        p += int(w != "Y")
        q += int(w != "X")
        cells.append((p,q))
    return list(range(100,p+1)),list(range(200,q+1)),cells

def test(t,word):
    b = 2-(t%2)
    a = 3-b
    W,R,Z,V,A,B = t,t-1,t-2,t-3,t+1,t+2
    G,L,cuts = stair(word)
    c=len(G)+len(L)
    hull = (list(range(b,t+1,2))+[A]+G+
            list(range(a,t,2))+[B]+L)
    assert len(hull)==t+2+c
    prev={x:hull[i-1] for i,x in enumerate(hull)}
    nxt={x:hull[(i+1)%len(hull)] for i,x in enumerate(hull)}
    fixed={edge(i,i+1) for i in range(1,t)}|{edge(A,B)}|set(cuts)
    legs=[edge(W,B),edge(R,A)]
    arms=[edge(A,L[0]),edge(B,G[0]),edge(a,L[-1]),edge(b,G[-1])]
    switches=[edge(i,i+3) for i in range(1,t-2)]
    variable=set(legs+arms+switches)
    whole=fixed|variable
    inside={edge(x,y) for x in [A,*G,a] for y in [B,*L,b]}
    slots=[(a,a+2,L[-1]),(b,b+2,G[-1]),
           (W,Z,B),(R,V,A),(A,G[0],R),(B,L[0],W)]
    assert len({u for u,v,p in slots})==6
    assert all(v in (prev[u],nxt[u]) for u,v,p in slots)
    for missing in [None]+([] if "D" in word else list(variable)):
        high=whole-{missing}
        nbrs={u:set() for u in hull}
        for u,v in high:
            nbrs[u].add(v)
            nbrs[v].add(u)
        fl={}
        for u,active in nbrs.items():
            assert active and not {prev[u],nxt[u]}&active
            after={nxt[z] for z in active}-active
            before={prev[z] for z in active}-active
            assert len(after)==len(before)==1
            fl[u]=after|before
        mutual={edge(u,v) for u in hull for v in fl[u] if u in fl[v]}
        strip=mutual&inside
        assert len(strip)<=c-1+int(missing in arms or c==2)
        if c==2 and missing in arms:
            assert len({edge(A,b),edge(B,a)}&strip)<=1
        if c>2:
            assert not {edge(A,b),edge(B,a)}&strip
        remaining=mutual-strip
        for i in range(1,t-4):
            e=edge(i,i+5)
            if e not in remaining: continue
            assert edge(i,i+3) in high and edge(i+2,i+5) in high
            if edge(i+1,i+4) not in high:
                assert missing==edge(i+1,i+4)
            remaining.remove(e)
        omitted={missing} if missing in legs+switches else set()
        allowed={edge(v,p) for u,v,p in slots if edge(u,p) in high}
        assert remaining<=allowed|omitted,(t,word,missing,remaining-allowed-omitted)
        yield ("break" if "D" in word else "leg" if missing in legs else
               "arm" if missing in arms else "switch" if missing in switches else "complete")

counts=Counter()
for t in range(5,15):
    for m in range(8):
        for base in product("XY",repeat=m):
            counts.update(test(t,base))
            if m<7:
                for h in range(m+1):
                    counts.update(test(t,base[:h]+("D",)+base[h:]))
print("Mutual-flank checks:",sorted(counts.items()),"total",sum(counts.values()))

# Exact Laurent-polynomial identity for the five-step length.
def square_terms(terms):
    out=Counter()
    for (i,j),x in terms.items():
        for (k,m),y in terms.items():
            out[(i-k,j-m)]+=x*y
    return out
p3={(0,0):1,(1,0):-1,(1,1):1}
p5={**p3,(2,1):-1,(2,2):1}
a3,a5=square_terms(p3),square_terms(p5)
v=a5.copy()
v.subtract(a3)
a3[(0,0)]-=1
for (i,j),z in a3.items():
    for s in (-1,1): v[(i+s,j+s)]-=z
assert not any(v.values())
# Identity (8) after z=F(x)+F(y)-H0, without external libraries.
# Its expanded difference is 1-u^2+1-F(x)^2-F(y)^2+H0^2-xy/2.
for x,y,u in product(range(1,11),repeat=3):
    x,y,u=F(x,10),F(y,10),F(u,10)
    h2=u*u-(x-y)**2/4
    assert 2-u*u-(1-x*x/4)-(1-y*y/4)+h2-x*y/2==0
print("Alternating chord identity and equal-diagonal checks: PASS")

assert F(4,3)<F(6,5)**2
assert 12*F(4,5)**2>F(11,5)**2
assert F(1,4)*(1-1/F(4,3))==F(1,16)
assert F(3,4)-F(1,16)==F(11,16)
assert F(8,11)<F(4,5)
assert F(2,3)<F(4,5)
assert F(1,2)-F(2,36)==F(4,9)
assert F(1,3)<F(1,16)+F(1,4)*F(5,3)  # w<1/4
assert F(5,3)**2<3<F(7,4)**2
assert F(3,20)**2>F(1,48)
assert F(1,4)-F(3,20)-F(3,20)**2>0
assert F(1,4)+F(1,3)-F(6,20)-F(3,20)**2>0
print("Strict angle, defect and arc margins: PASS")

profiles=Counter()
for j in (1,2):
    for l,b,k,e,i in product(range(2),repeat=5):
        if j<=l+b+k+e+i: continue
        for bonus in range(2):
            for large in (False,True):  # delta >= 4p/5
                if bonus and (k or e or not large): continue
                if j==2 and not l and large: continue
                cost=(-1+bonus+k)+(l+2*b-int(j==1 and large))
                cost+=(2 if j==1 else 1+k)+2*i-j-i
                assert cost<=-i
                profiles[(j,)+tuple([l,b,k,e,i])]+=1
assert len(profiles)==7
print("Rich structural profiles:",len(profiles),"boundary splits:",sum(profiles.values()))
