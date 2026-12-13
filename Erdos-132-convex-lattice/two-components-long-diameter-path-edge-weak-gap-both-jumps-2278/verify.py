"""Supplementary exact checks only; no use of rounded trigonometry."""
from fractions import Fraction as Q
from itertools import combinations, product


def guards():
    # Half-angle and aperture guards, D < 6/5, sigma < 1/5.
    assert Q(7,18)**2 < Q(23,144)
    D = Q(6,5)
    p = D*D-1
    assert 1-p == Q(56,100) and D*D < 2-p
    assert 12*(2-D)**2 > (D+1)**2
    assert D > 2*(D-1) and D*D < 2
    assert Q(9,10)**2*D < 1
    assert 1+Q(81,100)*(D-1) < Q(117,100)
    assert Q(117,100)**2-Q(9,10)**2 < 1
    assert D*Q(117,100) < 2*Q(9,10)*Q(8,10)
    assert (3-D)/D > Q(122,100)**2
    assert 2-D*D > Q(74,100)**2 and D+Q(74,100)==Q(194,100)
    assert (D+1)/Q(194,100) < Q(114,100)
    assert Q(3,4) < Q(87,100)**2
    print("rational guards OK")


def five():
    def unit(t):
        return ((1-t*t)/(1+t*t),2*t/(1+t*t))

    def mul(a,b):
        return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])

    def alt2(seq):
        return sum(sum((-1)**i*x for i,x in enumerate(c))**2
                   for c in zip(*seq))

    count=0
    for i,j in product(range(1,16),repeat=2):
        a,b=unit(Q(i,40)),unit(Q(j,40))
        ab=mul(a,b)
        seq=[(1,0),a,ab,mul(a,ab),mul(ab,ab)]
        s=alt2(seq[:3])
        assert s==alt2(seq[1:4])
        assert alt2(seq)==s-2*(1-s)*ab[0]
        count+=1
    print("five-step identities",count)


def test(r,p,q):
    R,L=(r-1,r) if r%2==0 else (r,r-1)
    def stair(w,U,V):
        a,b=[U+"0"],[V+"0"]
        cells=[(a[0],b[0])]
        for t in w:
            v,k=(a,U) if t else (b,V)
            v.append(k+str(len(v)))
            cells.append((a[-1],b[-1]))
        return a,b,cells
    x,y,c=stair(p,"X","Y")
    z,t,d=stair(q,"Z","T")
    H=list(range(1,r+1,2))+x+["A"]+z+list(range(2,r+1,2))+y+["V"]+t
    hi={v:set() for v in H}
    def join(a,b):
        hi[a].add(b)
        hi[b].add(a)
    for i in range(1,r+1):
        for gap in (1,3):
            if i+gap<=r:
                join(i,i+gap)
    join("A","V")
    jumps=[(R,x,"A",L,y,"V",c),("A",z,2,"V",t,1,d)]
    inside=[]
    for a,g,b,l,f,m,cells in jumps:
        for v,w in cells:
            join(v,w)
        join(a,f[0])
        join(l,g[0])
        join(b,f[-1])
        join(m,g[-1])
        inside.append({frozenset((i,j)) for i in [a]+g+[b]
                       for j in [l]+f+[m]})
    adj={v:{H[i-1],H[(i+1)%len(H)]} for i,v in enumerate(H)}
    flank={v:set.union(*(adj[w] for w in hi[v]))-hi[v]-{v} for v in H}
    assert all(len(f)<=2 for f in flank.values())
    pairs={frozenset((a,b)) for a,b in combinations(H,2)
           if b in flank[a] and a in flank[b]}
    for area,h in zip(inside,(len(c),len(d))):
        assert len(pairs&area)<=h+(h==1)
    ext=pairs-inside[0]-inside[1]
    possible=[(i,i+5) for i in range(1,r-4)]
    possible.extend([(3,z[-1]),(4,t[-1]),(R-2,y[0]),(L-2,x[0]),
                     (x[-1],t[0]),(y[-1],z[0])])
    assert ext<={frozenset(u) for u in possible}
    return len(pairs),len(ext)


guards()
five()
words=[w for n in range(5) for w in product((0,1),repeat=n)]
cases=total=exterior=0
for r in range(6,13):
    for p,q in product(words,repeat=2):
        a,b=test(r,p,q)
        cases+=1
        total+=a
        exterior+=b
print("path/staircase cases",cases,"mutual flanks",total,"external",exterior)
