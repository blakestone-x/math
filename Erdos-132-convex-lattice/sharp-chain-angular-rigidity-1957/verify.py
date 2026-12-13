"""Auxiliary exact checks of angular arithmetic, folded ranks, and thresholds."""
from fractions import Fraction as F
from itertools import product

def mul(v,w):
    x,y=v
    X,Y=w
    return (x*X-y*Y,x*Y+y*X)

def conj(v): return v[0],-v[1]
def arg(t): return ((1-t*t)/(1+t*t),2*t/(1+t*t))

signed=fold=drop=0
for j in range(1,12):
    step=arg(F(j,7))
    c,s=step
    for e in range(-10,11):
        if not e: continue
        jump=(1,0)
        for _ in range(abs(e)):
            jump=mul(jump,step if e>0 else conj(step))
        C,T=jump
        if C==1: continue
        for b in (F(1,4),F(99,100),F(101,100),F(9,4)):
            a=(1-b*b)/2
            if T:
                # Affine norm is not identically one; for |e|=1
                # the nonconstant second-harmonic coefficients vanish.
                d=a*(C-1)/T
                h=b*(C-c)/T
                k=b*s/T
                assert (a*b+d*h,d*k)!=(0,0)
                if abs(e)==1:
                    assert b*b+h*h==k*k and h*k==0
                    drop+=1
            else:
                assert C==-1 and b*s
            for t,v in product((arg(F(-2,3)),arg(F(3,2))),((F(0),F(-1)),arg(F(3,5)))):
                A=mul(t,step)
                B=mul(v,jump)
                r=(v[0]-a-b*t[0],B[0]-a-b*A[0])
                t1,v1=conj(A),conj(B)
                assert r[::-1]==(v1[0]-a-b*t1[0],mul(v1,jump)[0]-a-b*mul(t1,step)[0])
                signed+=1
print("signed companion and first-harmonic special cases:",signed,drop)

# Every chord-index pair in a valid positive integer phase model.
# Measured in steps of length d, two half-periods have 2H ticks.
for M,d in product(range(8,38),range(1,6)):
    for H in range((M*d)//2+1,(M+2)*d+1):
        allowed={m*d for m in range(1,M) if m*d<H and m*d+M*d<2*H}
        allowed.add(M*d)
        for u,v in product(allowed,repeat=2):
            if u==v: continue
            assert 2*H-u not in allowed or 2*H-v not in allowed
            fold+=1
print("no admissible reflected output pair:",fold)

# Exhaust angular starts on half-integral ticks; for each folded order,
# maximize variation over *all* increasing injections of matched levels
# into [1,M] by assigning any excess to the most crossed level cut.
tests=border=0
for u,d in product(range(15,27),(2,4)):
    M=u-1
    for H in range(((2*M-1)*d)//2+1,(M+4)*d+1):
        for pin in range(2*H):
            z=[min((j*d-pin)%(2*H),(pin-j*d)%(2*H)) for j in range(u)]
            for omit in (None,max(z)):
                levels=sorted(set(z)-{omit})
                if len(levels)>M: continue
                used=[(a,b) for a,b in zip(z,z[1:]) if a!=b and omit not in (a,b)]
                N=len(used)
                assert N>=u-4
                times=[sum(min(a,b)<=c<max(a,b) for a,b in used) for c in levels[:-1]]
                assert max(times)<=2
                Vmax=sum(times)+(M-len(levels))*max(times)
                assert Vmax<=2*(M-1)
                if u==15 and N==11:
                    assert z[0]!=z[-1] and Vmax<26
                    border+=1
                tests+=1
assert border
print("boundary rank orders, including decisive odd-cardinality cases:",tests,border)

# Enumerate signed capacity and verify exact endpoint formulae.
jumps=[1,1]+[v for v in range(2,1000) for _ in range(4)]
for N in range(1,2001):
    assert 8*sum(jumps[:N])>=(N+2)*(N+6)-16>=N*(N+4)
assert sum(jumps[:11])==26 and sum(jumps[:12])>28

tests=0
for S in range(101):
    for u in range(16*S+15,16*S+19):
        assert min(u//2,u-u//2-1)>=8*S+7
        for c in range(S+1):
            N=u-2-4*(S-c)-2*c
            assert N>0 and N*(N+4)>16*(u-2+2*c)
            tests+=1
for W in range(2,202):
    f=W//2
    for n in range(W+32*f-3,W+32*f+1):
        u=(n-W+1)//2
        assert n//2-u<=f
        for c in range(f):
            assert min(u//2,u-u//2-1)>=8*c+7
            N=u-2-4*(f-c)-2*c
            if f>=2: assert N>0 and N*(N+4)>16*(u-2+2*c)
            tests+=1
print("integer polarities, losses and thresholds:",tests)
