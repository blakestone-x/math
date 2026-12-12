"""Alternate exact tests for the 10^182 six-layer bound, no floating point."""
from fractions import Fraction as F
from itertools import combinations
from random import Random

def cross(a,b):
    return a[0]*b[1]-a[1]*b[0]
def sub(u,v):
    return tuple(x-y for x,y in zip(u,v))
def det(u,v,w):
    return u[2]*cross(v,w)+v[2]*cross(w,u)+w[2]*cross(u,v)

def feasible(C):
    # Strict upper cut ⇔ all oriented comparisons positive at some slope.
    # Obstructions are nonnegative combinations of zero net planar normal
    # and nonpositive constant; normalize mass to 1, extremal support ≤3.
    # The constructed planar segments have distinct unoriented slopes.
    for a,b,c in combinations(C,3):
        u,v,w=cross(b,c),cross(c,a),cross(a,b)
        if (u>0 and v>0 and w>0) or (u<0 and v<0 and w<0):
            if u*(u*a[2]+v*b[2]+w*c[2])<=0:
                return False
    return True

def cases(h,trial):
    rng=Random(89131*h+trial)
    # Planar projections lie on a strict parabola; separate pair slopes.
    T=[2**i for i in range(h)]
    assert len({x+y for x,y in combinations(T,2)})==h*(h-1)//2
    A=[(x,x*x,rng.randrange(-10**9,10**9)) for x in T]
    above=[0]*h
    for u,v,w in combinations(A,3):
        e,f=sub(v,u),sub(w,u)
        assert cross(e,f)>0
        signs=[det(e,f,sub(z,u)) for z in A if z not in (u,v,w)]
        assert all(signs)
        above[sum(z>0 for z in signs)]+=1
    assert above[:3]==[h-2,2*(h-3),3*(h-4)]
    upper=[]
    for mask in range(1<<h):
        C=[sub(p,q) for i,p in enumerate(A) if (mask>>i)&1
                    for j,q in enumerate(A) if not ((mask>>j)&1)]
        if feasible(C):
            upper.append(mask)
    top=[M for M in upper if M.bit_count()==3]
    assert len(top)==3*h-8
    for M in upper:
        rows=[r for r in top if (r&M)==r]
        if M.bit_count()>=3:
            assert len(rows)>=M.bit_count()-2
            # Stronger direct check: from one triple we can reach a family
            # covering M by walks which replace one site at a time.
            reached={rows[0]}
            while True:
                more={c for c in rows if any((c^r).bit_count()==2 for r in reached)}-reached
                if not more: break
                reached.update(more)
            union=0
            for r in reached: union|=r
            assert union==M
    return len(upper),len(top)

ans=[cases(h,t) for h in range(4,10) for t in range(4)]
print('generic lifts',len(ans),'strict upper cuts',sum(c[0] for c in ans),'selectable triples',sum(c[1] for c in ans))

# Variable anchors and frame constants.
assert F(1,2)-F(3*5,60)==F(1,4)
assert (F(1,4)**2)**2==F(1,256)
assert F(1,256)-F(16,2**13)==2*F(1,32)**2
assert 120*32 <= 2**12
# Numerical thresholds independently assembled, K=b=1.
n=10**182
J=6
h=F(1,6000)
q=7200
q0=6*J/h
R=4*(2*16)*16*J**9
assert q0.denominator==1 and R==20639121408
s0=2**96*(2**12*int(q0)**3)**6
s1=2**96*(2**12*R*q**3)**6
assert 128 < 2**96*(2*J)**6 < s0 < s1 < n
assert n>q*2**26*(128*R*q*q)**4
print('largest imported size input, as fraction of threshold × 10^6 rounded up:',-(-s1*10**6//n))
# Ordered-edge accounting, direct without the W label.
deg=sum(2+4*(j-1) for j in range(1,J+1))
boundaries=J*36*2*J
cost=boundaries*4*deg
I=2
skip=(2*J-2)*deg
repeats=2*(2*J-1)*I
cuts=F(6*I,q)
slope=(6+2*I)*(F(2,3)+h)+(skip+repeats)*cuts
surplus=J-2-deg*h-slope/2
assert surplus==F(103,6000) and surplus*n>cost==746496
print('ordered skipped cost',skip,'ordered repeat cost',repeats,'cut density',cuts)
print('unordered surplus',surplus,'boundary cost',cost)
