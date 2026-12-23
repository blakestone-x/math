# Derived from Soren Riis, version 1.0.0, Apache-2.0; modified December 2026 by Blake Stone's research project to extend this exact census to lengths 34 and 35 and seven distinct profiles.
"""Meet the common-opponent inequalities and test the six-profile obstruction."""
from gates import T,S,alltypes,triples,profile_counts,Path,keep
from links import components
from polynomial import Test,DEN
from functools import lru_cache,cache
from itertools import combinations

import csv,sys
if not __debug__:raise RuntimeError("Enable assertions")
n=int(sys.argv[1])
assert 27<=n<=35 and T%DEN==0
W=list(alltypes(n))
counts=list(map(dict,W))
@lru_cache(16384)
def masses(x):
    return {}
def endpoint(x,i,j):
    # Floor each h on a 2^-144 grid. All absolute-value signs determined
    # by the one-count (missing = -1); equal entries cancel exactly.
    v=masses(x)
    f=g=y=m=0
    for k in (i,j):
        for b,a in W[k]:
            if (b,a) not in v:
                v[b,a]=(S*T**b)//(x**a*(T-x)**(b-a))
            t=v[b,a]
            if k==i:
                f+=t;m+=t;g+=(n-b)*t
                y+=(n-b)*t*(1 if a>counts[j].get(b,-1) else -1)
            else:
                f-=t;g-=(n-b)*t
                y+=(n-b)*t*(1 if a>=counts[i].get(b,-1) else -1)
    assert m>=S and y>=0
    return f-g*S//(m+S//2),y

def near_fair(v):
    # Work on the entire input interval for each of the three chords.
    a,b,c,l,h=v
    assert 49*T<=100*l and l<h<=T//2
    L,H=l*S//T,h*S//T;w=H-L
    u,vv=L,H
    factor=72*n*(T-l)**(2*n)
    for i,j in combinations((a,b,c),2):
        f,y=endpoint(l,i,j)
        g,_=endpoint(h,i,j)
        rad=(y+10000+100000*w*2**n)*factor//T**(2*n) + 10**8*w*w*2**n//S+100000000
        d=g-f
        if d<0:d=-d;f=-f
        if f>rad or f+d< -rad:return
        if d:
            u=max(u,L+(-rad-f)*w//d)
            vv=min(vv,L+(rad-f)*w//d+1)
            if u>=vv:return
    yield a,b,c,u,vv

bands=(Test(n,0,3),Test(n,3,4))
@cache
def narrow(i,j,band,common):
    return bands[band].restrict(W[i],W[j],common)

def polynomial(v,common):
    a,b,c,l,h=v
    for band in (0,1):
        m,M=l,h
        if band:m=max(m,3*T//8)
        else:M=min(M,3*T//8)
        if m>=M:continue
        assert band or common
        for i,j in combinations(sorted(v[:3]),2):
            x,y=narrow(i,j,band,common)
            m=max(m,x*(T//DEN));M=min(M,y*(T//DEN))
            if m>=M:break
        if m<M:yield a,b,c,m*S//T,M*S//T

def control(r):
    ix={w:i for i,w in enumerate(W)}
    m=(n+2)//6
    from profiles import profile
    v=[ix[profile(w)] for w in words(n)]
    want={tuple(sorted([v[i],v[-2],v[-1]])):[bias(n)] for i in range(m-2)}
    with Path(__file__).with_name('compositions.csv').open() as f:
        from fractions import Fraction
        for N,k,a,b,_ in list(csv.reader(f))[1:]:
            if int(N)!=n:continue
            t=tuple(sorted(ix[((4+i,3-i),(n,int(k)))] for i in range(3)))
            want.setdefault(t,[]).append(Fraction(int(a),int(b)))
    seen=0
    for t in r:
        for p in want.get(t[:3],[]):
            assert t[3]<T*p<t[4]
            assert any(l<S*p<h for a,b,c,l,h in polynomial(t,True))
            seen+=1
    assert seen==sum(map(len,want.values()))
    print('positive triangle tunings',seen)

def span(r):
    return len({i for x in r for i in x[:3]})

def main():
    rows=list(triples(n,W))
    print('initial',len(rows),profile_counts(rows,W),flush=True)
    keepers=keep(rows,7)
    print('linked',len(keepers),profile_counts(keepers,W),flush=True)
    del rows
    high=[];other=[]
    for v in keepers:
        kinds=len({W[i][-1][1] for i in v[:3]})
        if kinds==3 and v[3]*100>=49*T:
            high.extend(near_fair(v))
        else:
            other.extend(polynomial(v,kinds==1))
    print('refined',len(high),'chord',len(other),'polynomial',flush=True)
    rows=high+other
    with open(f"fine{n}.txt","w") as out:
        for row in sorted(rows): print(*row,file=out)
    active=list(components(rows,7))
    print('components on at least seven profiles',len(active),'intervals',sum(map(len,active)))
    print('largest union after filtering',max(map(span,components(rows,3)),default=0))
    for v in active: print('COMPONENT',sorted(set(i for r in v for i in r[:3])),len(v),min(r[3] for r in v),max(r[4] for r in v),flush=True)
if __name__=='__main__':main()

