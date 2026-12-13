"""Independent: no project headers or table data. Uses Python 3 + SymPy.
Both rings by cosine recurrence and polynomial normal forms. Signed circumcenters
and anchor cases via exhaustive small integer trials with exact unscaled dot products.
"""
import sympy as S
from fractions import Fraction as F
from itertools import combinations,product,permutations
from collections import Counter
d,t=S.symbols("d t")
def rings(N):
    hept=N==7
    if hept:
        # d = 2 cos(2pi/7), t = inner/outer ratio; unit attained at
        # index stride one. Both roots restricted by small rational boxes.
        f=d**3+d**2-2*d-1
        g=t**2+(d**2+d-1)*t+d**2-3
        c=(1-d**2-d)/2
        R2=S.invert(4-d*d,f,d)
        dl,du=S.Rational(12469796,10**7),S.Rational(12469797,10**7)
        tl,tu=S.Rational(600,1000),S.Rational(603,1000)
        assert f.subs(d,dl)<0<f.subs(d,du)
        assert g.subs({d:du,t:tl})<0<g.subs({d:dl,t:tu})
        assert dl>1 and tl>0 and tl<tu<1
        scales=[1]*N+[t]*N
        phases=list(range(N))*2
    else:
        # d=sqrt(3), t is absolute inner radius. Use 12 directions.
        f=d*d-3
        g=t*t+t-S.Rational(2,3)
        c=d/2
        R2=1
        dl,du=S.Rational(17320507,10**7),S.Rational(17320509,10**7)
        tl,tu=S.Rational(4574,10000),S.Rational(4575,10000)
        assert f.subs(d,dl)<0<f.subs(d,du)
        assert g.subs(t,tl)<0<g.subs(t,tu)
        scales=[d/3]*N+[t]*N+[0]
        phases=list(range(0,12,2))+list(range(1,13,2))+[0]
    def reduce(z):
        return S.expand(S.rem(S.rem(z,g,t),f,d))
    def lo(z):
        return sum(min(coef*dl**i*tl**j,coef*du**i*tu**j)
                   for (i,j),coef in S.Poly(z,d,t).terms())
    cos=[S.Integer(1),c]
    for _ in range(max(phases)):cos.append(reduce(2*c*cos[-1]-cos[-2]))
    assert cos[N if hept else 2*N]==1
    sites=set(range(len(scales)))
    p={}
    for i,j in combinations(sites,2):
        x,y=scales[i],scales[j]
        z=reduce(R2*(x*x+y*y-2*x*y*cos[abs(phases[i]-phases[j])]))
        assert lo(z)>0
        p[i,j]=p[j,i]=z
    zset=set(p.values())
    if not hept:
        assert S.Rational(1,4) not in zset
        zset.add(S.Rational(1,4))
    labels=sorted(zset,key=lo)
    assert len(labels)==9 and labels[-2]==1
    for u,v in zip(labels,labels[1:]):
        assert lo(v-u)>0 and lo(4*u-v)>0
    L=labels[-1]
    assert (lo(L-S.Rational(36,25))>0 if hept else lo(S.Rational(36,25)-L)>0)
    print(N,labels,[list(p.values()).count(z)//2 for z in labels])
    outer=list(range(N))
    if hept:outer.sort(key=lambda x:3*x%7)
    hit=Counter()
    for raw in combinations(outer,6):
        for a in (raw,raw[::-1]):
            for k in range(6):
                B,P,K,G,Q,O=L6=a[k:]+a[:k]
                if any(p[u,v]!=L for u,v in ((B,G),(P,Q),(K,O))):continue
                if any(p[u,v] in (1,L) for u,v in ((B,P),(P,K),(G,Q))):continue
                if 1 not in (p[B,Q],p[P,G]):continue
                def support(h,j):
                    return [x for x in sites-set(a) if {y for y in a if p[x,y]==1}=={h,j}
                            and not any(p[x,y]==L for y in a)]
                for x,y,w in product(support(B,P),support(G,Q),support(P,K)):
                    if any(p[i,j] in (1,L) for i,j in combinations((x,y,w),2)): continue
                    hit[labels.index(p[B,Q]),labels.index(p[P,G])]+=1
    assert hit and all((set(k)=={7,8} if hept else k==(7,7)) for k in hit)
    print("cyclic reading / support witnesses:",dict(hit))
rings(6)
rings(7)

def sub(p,q): return tuple(x-y for x,y in zip(p,q))
def dot(p,q): return sum(x*y for x,y in zip(p,q))
def norm(x):return dot(x,x)
def rot(x):return (-x[1],x[0])
def det(u,v):return dot(rot(u),v)
G=list(product((-2,0,2),(-2,0,2)))
sg=Counter()
modes=Counter()
for A,B,C in permutations(G,3):
    u,v=sub(B,A),sub(C,A)
    den=2*det(u,v)
    sg[(den>0)-(den<0)]+=1
    if den:
        W=tuple(F(norm(v)*j-norm(u)*k,den) for j,k in zip(rot(u),rot(v)))
        assert norm(W)==norm(sub(W,u))==norm(sub(W,v))
    for Z in product(range(-3,4),repeat=2):
        if Z in (A,B,C):continue
        s,t,q=(norm(sub(Z,V)) for V in (A,B,C))
        # For each possible missing level (including none), solve the
        # resulting coordinate identities with no interval approximations.
        for level in {s,t,q,None}:
            flag=[D==level for D in (s,t,q)]
            n=sum(flag)
            if n==3:
                assert den and W==sub(Z,A)
                modes[3]+=1
                continue
            if n==2 and not(flag[0] and flag[1]):continue
            if n<2 and (flag[0] or flag[1]):continue
            if n==2:
                z0=sub(Z,C)
                h=F(norm(u),2)-dot(v,u)
                r=q
            else:
                z0=sub(Z,A)
                h=F(norm(u)+s-t,2)
                r=s
            assert dot(z0,u)==h
            assert det(u,z0)**2==r*norm(u)-h*h
            modes[n]+=1
print("signed determinant, exact witness reconstruction:",dict(sg),dict(modes))
assert set(sg)=={-1,0,1} and set(modes)=={0,1,2,3}
