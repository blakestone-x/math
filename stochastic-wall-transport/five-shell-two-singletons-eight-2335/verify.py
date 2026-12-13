"""Five-shell singleton reduction in eight coordinates: exact lattice census."""
from functools import cache
from itertools import combinations
from math import isqrt

T=(32,33,441,2466,2467)
@cache
def sphere(n):
    if n<0:return ()
    r=isqrt(n)
    out=[]
    for x in range(-r,r+1):
        ry=isqrt(n-x*x)
        for y in range(-ry,ry+1):
            zz=n-x*x-y*y
            z=isqrt(zz)
            if z*z==zz:
                out.append((x,y,z))
                if z:out.append((x,y,-z))
    return tuple(out)
def dot(p,q):return sum(a*b for a,b in zip(p,q))
def norm(q):return dot(q,q)
def neg(p):return tuple(-a for a in p)
def add(p,q):return tuple(a+b for a,b in zip(p,q))
@cache
def tr(p,n):return tuple(q for q in sphere(n) if dot(p,q)==0)
def possible(s,t):return any(tr(p,t-s) for p in sphere(s))

assert all(norm(p)==t for t in T for p in sphere(t))
print('shell sizes',*[len(sphere(t)) for t in T])
assert (not possible(33,441) and not possible(32,2467)
        and not possible(33,2467))
assert all(sorted(map(abs,p))==[0,4,4] for p in sphere(32))
assert {tuple(sorted(map(abs,p))) for p in sphere(2466) if 0 in p} == {(0,21,45)}
assert {tuple(sorted(map(abs,v))) for p in sphere(32) for v in tr(p,409)}=={(11,12,12)}
table={(32,33,441):(441,2467,2466),(32,33,2466):(2466,2467,441),
       (32,33,2467):(32,441,2466), (32,441,2466):(32,33,2467),
       (32,441,2467):(32,33,2466),(32,2466,2467):(32,33,441)}
assert set(table)=={r for r in combinations(T,3) if 32 in r}
for singles,(s,t,m) in table.items():
    assert set(T)-set(singles)=={t,m} and s in singles
    assert [a for a in singles if possible(a,t)]==[s]
    counts=[0,0,0,0]
    vertical=set()
    for p in sphere(s):
        for v in tr(p,t-s):
            counts[0]+=1
            carriers=tr(v,s)
            if (s,t) in {(32,441),(441,2467)}:
                assert set(carriers)=={p,neg(p)}
            else:
                assert t-s==1
            for b in carriers:
                counts[1]+=1
                if b not in (p,neg(p)):
                    counts[2]+=1
                    if m>=s:
                        assert (s,t)==(32,33) and dot(b,p)==0
                        for q in tr(p,m-s):
                            j=dot(q,v)
                            k=tuple(x-j*y for x,y in zip(q,v))
                            assert dot(k,v)==0 and dot(k,p)==0
                            L=tuple(sorted(m-norm(add(b,z)) for z in (k,neg(k))))
                            vertical.add((abs(j),L))
                # Uniform transverse list: no two translated modes collide
                # after multiplying by exponentials at +v and -v.
                G=set(tr(b,m-s))
                counts[3]+=len(G)
                for q in G:assert add(add(q,v),v) not in G
                if m<s:assert not G
    if (s,t)==(32,33):
        assert vertical=={441:{(11,(-71,313))},2466:{(16,(-272,784))},
                          2467:set()}[m]
    else:assert not vertical
    # Ordinary integral-sphere scans also include 0-coordinates and both signs.
    print(s,t,m,'pairs,carriers,off-axis,total G',*counts,
          'off-axis fiber squares',sorted(vertical))
for n,want in [(409,[(12,11)]),(2434,[(33,16)]),(2435,[])]:
    got=sorted({(abs(x),abs(z)) for x,y,z in sphere(n) if x==y})
    assert got==want
    print('2k^2+j^2 =',n,got)
assert 17!=29 and 28*28==784 and isqrt(313)**2!=313
print('All exact tests passed.')
