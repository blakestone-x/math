"""Independent symbolic exponent identities and explicit 60-degree frames.
Python 3.10+, stdlib. The finite data test incidence bookkeeping only.
"""
from collections import Counter, defaultdict
from itertools import product
from fractions import Fraction as F
if not __debug__:raise RuntimeError("assertions disabled")

def ledger(A,E,T,U,t,a,c,eps):
    # All affine identities tested at 0 and on the full rational basis.
    L=A-2*E
    B=A-T
    d=a-L-2*U
    X=L-T
    h=t-T
    j=B-(a-c)
    def inc(p,w,R,y):
        return (2*p+2*w+R-3*y,
                6*p+9*w+2*R+33*eps-11*y,
                p+R-y,w-y)
    assert inc(1+U,a+1-t,B,a+1)==(
        1+2*E-3*T-d-2*h,
        4+2*U+4*E-11*T+33*eps-2*d-9*h,
        B-L-U-d,-T-h)
    assert inc(F(1),2*a+1-t,c+4*(a-c)/3,2*a+1-U)==(
        1+5*E/3-3*T-((E-U)+2*X/3+2*h+d+j/3),
        4+23*E/6-11*T+33*eps-((5*E/2-7*U+9*h)+4*X/3+2*d+2*j/3),
        -L-U+B/3-d-j/3, U-T-h)
    assert t-a+U==-(L+U-t)-d
for k in range(-1,8):
    ledger(*(F(i==k) for i in range(8)))
print("9 affine exponent gaps: constant and all 8 basis coefficients")

# Eisenstein-plane coordinates a+b exp(i*pi/3). Six rotations plus
# translations; ordered center pair fixes the first frame. Enumerate
# assignments, then pull back each image intersection separately.
def norm(z):
    a,b=z
    return a*a+a*b+b*b
def minus(p,q):return p[0]-q[0],p[1]-q[1]
def rot(z,k):
    a,b=z
    for _ in range(k%6):a,b=-b,a+b
    return a,b
def fwd(i,p):
    k,(a,b)=i
    x,y=rot(p,k)
    return x+a,y+b
def inv(i,y):return rot(minus(y,i[1]),-i[0])

totals=Counter()
def check(P,C,frames,H,seed):
    classes=defaultdict(set)
    for v in C:
        for i in frames:classes[v,fwd(i,v)].add(i)
    frozen={b:D for b,D in classes.items() if len(D)>=3}
    occ={v:Counter(norm(minus(y,v)) for y in P if y!=v) for v in C}
    rows=defaultdict(set)
    for i in frames:
        for p in P:
            if (sum(p)+i[0]+seed)%7==0:continue
            labels=[v for v in C if (v,fwd(i,v)) in frozen and H<=occ[v][norm(minus(p,v))]<2*H]
            if not labels:continue
            v=labels[(seed+3*p[0]+p[1]+2*i[0])%len(labels)]
            rows[(i,v)].add(fwd(i,p))
    if not rows:return
    # Aggregate multiplicities via cross-check from frames, not row scores.
    allpre=defaultdict(set)
    for (i,v),Y in rows.items():
        p={inv(i,y) for y in Y}
        assert allpre[i].isdisjoint(p)
        allpre[i]|=p
    cnt=Counter(p for C0 in allpre.values() for p in C0)
    mass=sum(cnt.values())
    refs=[]
    for (index,u),Y in rows.items():
        X={inv(index,y) for y in Y}
        if sum(cnt[p] for p in X)*len(rows)*len(P)>=mass*mass:
            refs.append((u,X))
    assert refs
    totals["qualified reference rows"]+=len(refs)
    # Test 3 representatives per fixture; witness choice need not be unique.
    for u,X in (refs[0],refs[len(refs)//2],refs[-1]):
        radii={q for q,m in occ[u].items() if H<=m<2*H}
        branches=[defaultdict(set),defaultdict(set)]
        for (i,v),Y in rows.items():
            Y1={y for y in Y if inv(i,y) in X}
            if not Y1:continue
            B=branches[int(u==v)]
            if i in B:totals["same-frame row unions"]+=1
            assert B[i].isdisjoint(Y1)
            B[i]|=Y1
        assert sum(len(Y) for B in branches for Y in B.values())==sum(cnt[p] for p in X)
        for flag,D in enumerate(branches):
            if not D:continue
            totals["few" if flag else "low"]+=1
            images=Counter(y for Y in D.values() for y in Y)
            pin=max(images,key=images.get)
            for D0 in (D,{i:Y for i,Y in D.items() if pin in Y}):
                centers=Counter(fwd(i,u) for i in D0)
                assert (len(centers) if flag else max(centers.values()))<=len(frozen)
                byzy=Counter((fwd(i,u),y) for i,Y in D0.items() for y in Y)
                assert all(norm(minus(z,y)) in radii and z!=y for z,y in byzy)
                assert max(byzy.values())<2*H
                lift=defaultdict(set)
                weights=Counter()
                incidences=Counter()
                actual=0
                for i,j in product(D0,repeat=2):
                    z,z1=fwd(i,u),fwd(j,u)
                    if z==z1:continue
                    b=inv(i,z1)
                    assert b!=u and norm(minus(b,u))==norm(minus(z,z1))
                    assert not lift[b,z,z1] or i in lift[b,z,z1]
                    lift[b,z,z1].add(i)
                    for q in radii:weights[b,q]+=1
                    for y in D0[i]&D0[j]:
                        p=inv(i,y)
                        assert p in P
                        q=norm(minus(p,b))
                        assert q in radii
                        incidences[p,b,q]+=1
                        actual+=1
                assert all(num<=weights[b,q] for (p,b,q),num in incidences.items())
                assert sum(weights.values())*H<=len(D0)**2*len(P)
                paircnt=Counter(norm(minus(z,z1)) for z,z1 in product(centers,repeat=2) if z!=z1)
                assert all(w<=paircnt[norm(minus(b,u))]*max(centers.values())
                           for (b,q),w in weights.items())
                totals['projected opposite incidences']+=actual
                totals['distinct weighted circles']+=len(weights)
                totals['same-center ordered overlaps']+=sum(i*i for i in byzy.values())
C=sorted(p for p in product(range(-2,3),repeat=2) if norm(p)<=3)
frames=list(product(range(6),C))
for seed in (0,2,5):
    P={p for p in product(range(-4,5),repeat=2) if norm(p)<=12 and (p[0]-2*p[1])%11!=seed}
    for H in (2,4,8):check(P,C,frames,H,seed)
assert all(totals[s] for s in ('same-frame row unions','low','few','projected opposite incidences'))
for a,b in sorted(totals.items()):print(a,b)
print('PASS')
