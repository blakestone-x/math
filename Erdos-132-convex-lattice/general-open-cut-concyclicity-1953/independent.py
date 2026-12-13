"""Independent projective and signed-match diagnostics for the angular theorem."""
from fractions import Fraction as F
from itertools import product

def mult(p,q):
    a,b=p
    c,d=q
    return (a*c-b*d,a*d+b*c)

def square(p):
    return [sum(p[i]*p[j] for i,j in product(range(3),repeat=2) if i+j==k)
            for k in range(5)]

# t=2 atan(z); eliminate the output unit-vector coordinate rather than
# solving for it. The resulting homogeneous binary quartic works at z=infinity.
tests=antipodes=0
for t in [F(i,7) for i in range(-12,13) if i]:
    c,s=(1-t*t)/(1+t*t),2*t/(1+t*t)
    for e in set(range(-5,6))-{0}:
        C,S=F(1),F(0)
        for _ in range(abs(e)):
            C,S=mult((C,S),(c,s if e>0 else -s))
        if C==1: continue # equal endpoints excluded
        for b in (F(1,5),F(3,4),F(999,1000),F(1001,1000),F(5)):
            a=(1-b*b)/2
            D=[1,0,1]
            X=[a+b,0,a-b]
            Y=[a+b*c,-2*b*s,a-b*c]
            z=square([C*x-y for x,y in zip(X,Y)])
            P=[v+S*S*(x-y) for v,x,y in zip(z,square(X),square(D))]
            assert P[1]+P[3]==8*a*(C-1)*b*s!=0
            if S==0: antipodes+=1
            tests+=1
print("off-radius binary quartics / antipodal jumps:",tests,antipodes)

# A cyclic grid with angles in half ticks allows turns at sites and in gaps.
# No turn-freedom assumptions about the test lists. Chord matching is modeled
# by an arbitrary offset of increasing folded-angular scores.
tests=skips=0
for n in range(6,12):
    for mask in range(1<<(n-1)):
        Y=[0]+[i+1 for i in range(n-1) if (mask>>i)&1]
        u=len(Y)
        if u<4: continue
        bad={i for i in range(u-1) if Y[i+1]-Y[i]!=1}
        for pin in range(2*n):
            critical={pin,(pin+n)%(2*n)}
            scores=[min((2*y-pin)%(2*n),(pin-2*y)%(2*n)) for y in Y]
            turns=[i for i in range(u-1) if any(2*Y[i]<z<2*Y[i+1] for z in critical)]
            assert len(turns)<=2
            for offset in (-2,0,2):
                J=[x+offset if 1<=x+offset<u else None for x in scores]
                good=0
                use=[0]*(u-1)
                travel=0
                for i,(a,b) in enumerate(zip(J,J[1:])):
                    if i in turns or a==None or b==None: continue
                    assert a!=b
                    travel+=abs(a-b)
                    spans=range(min(a,b),max(a,b))
                    for m in spans: use[m]+=1
                    if i not in bad and abs(b-a)<=5 and bad.isdisjoint(spans): good+=1
                assert max(use)<=3 and travel<=3*(u-2)
                assert good>=(u-1)-2-2*J.count(None)-4*len(bad)-3*(u-2)//6
                tests+=1
                skips+=len(turns)
print("signed folded runs / interior turn strides:",tests,skips)
for d in range(256):
    u=56*d+94
    assert (u-1)-2-4*d-4*(6*d+1)-3*(u-2)//6==41
    assert u-u//2-1>22*d+6
print("loss endpoint and overlapping split sizes: PASS")
