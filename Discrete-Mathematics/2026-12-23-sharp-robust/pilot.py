"""Exhaustive finite stress tests of the two carry equations and the jumps.
Small moduli here test the algebra and may use narrower windows than the proof.
"""
from collections import defaultdict
from itertools import product

def run(n,q,p,H,d):
    xs=[x for x in range(-n//2+1,n//2) if x]
    jumps={(x% n,u%q,(x*x*u+x**d)%p):(x,u) for x in xs for u in range(-H,H+1)}
    assert all(((-a)%n,(-b)%q,(-c)%p) in jumps for a,b,c in jumps)
    out=defaultdict(set)
    for (a,b,c),(x,u) in jumps.items():
        for (e,f,g),(y,v) in jumps.items():
            if abs(x)!=abs(y):
                out[(a+e)%n,(b+f)%q,(c+g)%p].add((a,b,c))
    gaps=0;worst=0;checked=0
    for z,s,t in product(range(n),range(q),range(p)):
        if 2*z%n==0:continue
        target=z,s,t
        S=out[target]
        labels={a for a,b,c in S}
        gaps+=len(labels)<n-6
        group=defaultdict(set)
        for a,b,c in S:
            if (-a%n,-b%q,-c%p) not in S:continue
            x,u=jumps[a,b,c]
            y,v=jumps[(z-a)%n,(s-b)%q,(t-c)%p]
            h,w=jumps[(z+a)%n,(s+b)%q,(t+c)%p]
            A=x+y;B=h-x;U=u+v;V=w-u
            assert A*B*(A+B)%p
            group[A,B,U,V].add(x)
            lhs=(2*B*x+B**2)*(t-x**d-(A-x)**d-(A-x)**2*U)
            rhs=(2*A*x-A**2)*(t+x**d-(B+x)**d-(B+x)**2*V)
            assert (lhs-rhs)%p==0
            checked+=1
        worst=max(worst,max(map(len,group.values()),default=0))
        if d==5:assert worst<=4
    print(n,q,p,H,d,'coverage shortfalls',gaps,'collisions checked',checked,'max group',worst)
if __name__=='__main__':
    for d in (1,3,5):
        for case in [(8,19,43,18),(10,23,53,22),(12,31,67,30)]:
            run(*case,d)
