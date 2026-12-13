"""Independent audit of the angular boxes via a one-radical comparison."""
from itertools import product


def larger(x,y):
    return x[0]*y[1]>y[0]*x[1]


def upper(x,y):
    return x if larger(x,y) else y


def cos0(r,h,v,t):
    return (v*v-2*h*r-h*h+2*r*v-t*t, 2*t*(r+h))


def check(m,n,cc):
    # m = cos(first), n = cos(second), 2*cos(cap) = cc.
    a,b=m
    u,v=n
    assert 0<=abs(a)<b and 0<=abs(u)<v
    if not larger(m,n):
        return 'order'
    if 2*a<=-cc*b:
        return 'straight'
    z=2*b*u-cc*a*v
    if z>=0:
        return 'positive'
    assert z*z < v*v*(b*b-a*a)*(4-cc*cc)
    return 'squared'


def run():
    d0=(1000,)
    cases=[(d0,d0,0)]
    for d in range(1000,2000,20):
        d1=(d,d+20)
        cases.extend([(d1,d1,1 if d>=1300 else 0),
                      (d1,d0,1 if d>=1300 else 0),
                      (d0,d1,-1 if d>=1300 else 0)])
    counts={}
    for r in range(1060,3250,50):
        for h in range(0,867,40):
            corners=list(product((r,min(r+50,3250)),(h,min(h+40,867))))
            for p,q,k in cases:
                A=(-1,1)
                B=(1,1)
                for r0,h0 in corners:
                    for v in p:
                        A=upper(A,cos0(r0,h0,867,v))
                    for v in q:
                        Z=cos0(r0,h0,0,v)
                        if larger(B,Z):
                            B=Z
                key=check(A,B,k)
                counts[key]=counts.get(key,0)+1
    print(counts)
    assert sum(counts.values())==146168
    print('PASS',sum(counts.values()))


if __name__=='__main__':
    run()
