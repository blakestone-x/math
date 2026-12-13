"""Integer/rational diagnostics, not a substitute for the proof."""
from fractions import Fraction as F
from itertools import combinations, product, chain
from collections import Counter
from functools import cmp_to_key

def scalars():
    n=10**24
    q=290
    y=F('.659')
    assert F(2,3)-F(2,q)-F(4,n)>y
    assert F(49,3)>16 and 16**4>(F(45,2))**3
    assert F(24*100,10**6)/y+F(32,n)/y**2<F('.005')
    assert 72*q<10**6
    lo=F(3,512)*F('.995')**4*(2*y)**3
    p=1/(q*y)
    r=F(200,99)*p**2+F(50,8*10**11)
    assert (8*10**11)**2<y*n
    assert lo>F('.0131')>F('.0127')>p
    assert (F('.0127')-p)**2>r
    print('frame lower, radical squared slack:',lo,(F('.0127')-p)**2-r)
    assert 17*F('.945')*n/2>8*n+31
    assert 2*(n-1)**2>F('1.99')*n*(n+2)
    assert 8<F('.001')*16*10**16
    assert 1<F('.01')*10**16
    assert 4*F('4.001')<F('16.01')
    assert 2*F('1.001')**8*F('4.001')**3<F('3.4')**4
    for inv,c,aa,bb,one,two,x in (
        (290,16,'.216','.425','1.307','1.223',F('.01')),
        (100,16,'.026','.425','1.347','1.279',F(1,15)),
        (15,256,'.010','.054','1.897','1.819',1/F('1.65'))):
        a,b,w,z=map(F,(aa,bb,one,two))
        assert (c+F('.01'))*inv/(F('.65')*10**8)<F('.001')
        assert F('16.01')*(c+F('.01'))*inv**2/10**8<a
        assert F('3.4')**4<=b**4*c**3
        assert 2*(F('.65')+F('.35')*(x if c==16 else F('.8')))<=w
        if c==256:
            assert 2*(F('.945')+F('.055')**2/F('.945'))<w
        assert 2/F('1.65')+x<=z
        s=F('1.99')-w-a-b
        t=F('1.99')-z-4*a/F('1.65')**2-b
        assert min(s,t)>0
        print('reciprocal endpoint, one/two-shell slacks:',inv,s,t)

def sub(a,b): return a[0]-b[0],a[1]-b[1]
def det(a,b): return a[0]*b[1]-a[1]*b[0]
def dot(a,b): return a[0]*b[0]+a[1]*b[1]
def dist(a,b):
    u=sub(a,b)
    return dot(u,u)
def cyclic(cls):
    m=len(cls)
    total=tuple(map(sum,zip(*cls)))
    def centered(x): return sub((m*x[0],m*x[1]),total)
    def compare(x,y):
        a,b=centered(x),centered(y)
        def half(z): return int(z[1]<0 or (z[1]==0 and z[0]<0))
        if half(a)!=half(b): return half(a)-half(b)
        return -det(a,b)
    return sorted(cls,key=cmp_to_key(compare))

def panels():
    cases=pins=triples=mixed=0
    grid=list(product(range(4),repeat=2))
    square=[(500,0),(-500,0),(0,500),(0,-500)]
    arc=[(500+i,j) for i in range(-900,-750) for j in range(-390,391) if i*i+j*j==900**2]
    assert len(arc)>=3
    ring=[(i,j) for i,j in product(range(-65,66),repeat=2) if i*i+j*j==65**2]
    extras=[square+arc]+[[x for i,x in enumerate(ring) if i%k!=l]
                       for k in range(3,11) for l in range(k)]
    for S in chain(combinations(grid,7),extras):
        lengths=sorted({dist(x,y) for x,y in combinations(S,2)})
        L=len(lengths)
        ranks={d:j+1 for j,d in enumerate(lengths)}
        D,U=lengths[-1],lengths[-2]
        ecc={x:max(dist(x,y) for y in S) for x in S}
        classes=[cyclic([x for x in S if ecc[x]==d]) for d in (D,U)
                 if sum(e==d for e in ecc.values())>=3]
        if not classes: continue
        sites=sum(classes,[])
        for pick in (min,max):
            P={x:pick(y for y in S if dist(x,y)==ecc[x]) for x in sites}
            cases+=1
            for x in sites:
                pins+=1
                p=P[x]
                total=0
                for cls in classes:
                    m=len(cls)
                    good={}
                    for y in cls:
                        w=P[y]
                        if x==y or dist(x,y)>=U or D in (dist(p,w),dist(x,w),dist(p,y)):
                            continue
                        side=det(sub(p,x),sub(y,x))
                        assert side and dot(sub(p,x),sub(y,x))>0
                        good[y]=1 if side>0 else -1
                    for y,z in combinations(good,2):
                        if good[y]!=good[z]: continue
                        turn=det(sub(y,x),sub(z,x))
                        assert turn*good[y]*(dist(x,y)-dist(x,z))>0
                    used=0
                    for j in range(m):
                        t=[cls[(j+d)%m] for d in range(3)]
                        if not all(y in good for y in t): continue
                        if len({good[y] for y in t})>1: continue
                        # Use only triples read forward from the ray at x:
                        # every adjacent pair must advance counterclockwise.
                        if any(det(sub(y,x),sub(z,x))<=0 for y,z in zip(t,t[1:])): continue
                        a,b,c=[ranks[dist(x,y)] for y in t]
                        assert a<b<c or c<b<a
                        total+=abs(a-c)
                        used+=1
                        triples+=1
                        mixed+=int(x not in cls)
                    assert m-used<=3*(m-len(good))+4
                assert total<=8*L
    assert mixed>0
    print('integer witness fixtures, pins, retained triples, mixed:',cases,pins,triples,mixed)

if __name__=='__main__':
    scalars()
    panels()
