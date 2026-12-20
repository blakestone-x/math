"""Count the growing modes of directed rings by signed polynomial remainders."""
from math import comb, gcd

if not __debug__:
    raise RuntimeError("Enable assertions")


def primitive(p):
    while p and not p[-1]:
        p.pop()
    if not p:
        return []
    g = gcd(*p)
    return [a//g for a in p]


def negrem(a,b):
    # Multiply by positive numbers only, preserving Sturm signs.
    while len(a)>=len(b):
        m = abs(b[-1])
        v = a[-1] if b[-1]>0 else -a[-1]
        c = [0]*(len(a)-len(b))+b
        a = primitive([m*x-v*y for x,y in zip(a,c)])
    return [-x for x in a]


def sequence(a,b):
    seq = [a,b]
    while seq[-1]:
        seq.append(negrem(seq[-2],seq[-1]))
    assert len(seq[-2])==1
    return seq[:-1]


def changes(signs):
    return sum(x*y<0 for x,y in zip(signs,signs[1:]))


def far(seq,side):
    return changes([p[-1]*side**(len(p)-1) for p in seq])


def thermal(n):
    # (2+u-2u^2)^n - (1-u^2)^n
    p = [1]
    for _ in range(n):
        q = [0]*(len(p)+2)
        for i,a in enumerate(p):
            q[i]+=2*a
            q[i+1]+=a
            q[i+2]-=2*a
        p=q
    for j in range(n+1):
        p[2*j]-=(-1)**j*comb(n,j)
    return p


def count(n):
    p = thermal(n)
    re = primitive([a*(-1)**(i//2) if i%2==0 else 0 for i,a in enumerate(p)])
    im = primitive([a*(-1)**(i//2) if i%2 else 0 for i,a in enumerate(p)])
    seq = sequence(re,im)
    # Change of arg P(ix) as x increases, in units of pi.
    up = far(seq,1)-far(seq,-1)
    seq = sequence(p,[i*p[i] for i in range(1,len(p))])
    positive = changes([q[0] for q in seq if q[0]])-far(seq,1)
    assert up==0 and positive==1+(n%2==0)
    return (2*n-up)//2,positive


if __name__=="__main__":
    print("probes  right-half-plane  positive-real  nonreal-growing")
    for n in range(3,41):
        r,p=count(n)
        print(n,r,p,r-p)
