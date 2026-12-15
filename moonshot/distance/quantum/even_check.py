"""Exact checks for the strict binary double-cover construction.

Uses sparse polynomials with x^t=z^2=1 and ordinary nonnegative y degree.
No simulation or exhaustive distance claim. To get the dimension, quotient
by the first check 1+Cy, eliminate y as C^(-1), and impose C^L=1.
This produces a binary linear system on t or 2t coordinates.
"""
from math import gcd

def verify(s):
    q=2**s
    t=q+1
    L=3*(q*(q*q-1)+1)
    assert s>=3 and s%2==1 and gcd(L,q*q-1)==3 and L%2
    one={(0,0,0)}
    x={(1,0,0)}
    z={(0,1,0)}
    y={(0,0,1)}
    yt={(0,0,t)}
    xi={(t-1,0,0)}
    def prod(a,b):
        if len(a)>len(b): a,b=b,a
        r=set()
        for i,j,k in a:
            r.symmetric_difference_update({((u+i)%t,v^j,w+k) for u,v,w in b})
        return r
    def power(a,m):
        r=one
        while m:
            if m%2:r=prod(r,a)
            m//=2
            a=prod(a,a)
        return r
    def geom(a):
        r=set()
        for _ in range(t):
            r=one^prod(a,r)
        return r
    def value(a):
        # x=y=omega primitive cube root, z=1.  1,omega,omega^2 use
        # coordinate pairs 01,10,11 over the binary field.
        r=0
        for i,j,k in a:
            r^=(1,2,3)[(i+k)%3]
        return r
    def dimension(c,b,layers):
        # In the quotient y=C^(-1), multiplying B by C^t gives
        # C^t+b, where B=1+b*y^t. Both residuals have y degree 0.
        pivots={}
        for check in (one^power(c,L),power(c,t)^b):
            assert all(k==0 for i,j,k in check)
            for i in range(t):
                for j in range(layers):
                    v=sum(1<<(u+t*w) for u,w,_ in prod(check,{(i,j,0)}))
                    while v:
                        label=v.bit_length()
                        if label not in pivots:
                            pivots[label]=v
                            break
                        v^=pivots[label]
        return 2*(t*layers-len(pivots))
    c=one^x
    C=z^x
    a=one^prod(c,y)
    A=one^prod(C,y)
    b0=x^xi
    B0=prod(z,x)^xi
    b=one^prod(b0,yt)
    B=one^prod(B0,yt)
    D=one^x^xi
    f=geom(prod(c,y))
    F=geom(prod(C,y))
    assert len(a)==len(b)==len(A)==len(B)==3
    assert prod(a,f)==b
    assert prod(A,F)^B==prod(prod(one^z,D),yt)
    assert prod(prod(xi,{(0,0,t-2)}),power(a,2))^b==one^prod(xi,{(0,0,t-2)})
    h={(3*i+j,0,0) for i in range(t//3) for j in range(2)}
    assert not prod(D,h)
    assert value(a)==value(b)==value(A)==value(B)==0
    assert value(one) and value(h)
    u=set()
    row=h
    for i in range(t):
        u.update(row)
        row=prod(prod(C,y),row)
    assert prod(A,u)==prod(B,h)
    assert all(k<L for i,j,k in u|f)
    assert len(f)+1==3**s+3
    assert len(u)+len(h)==t*t+t//3
    assert dimension(c,b0,1)==dimension(C,B0,2)==4
    print(f"s={s} n={2*t*L} k=k2=4 base witness={len(f)+1} "
          f"cover witness={len(u)+len(h)} theorem lower bound={t*(t-2)//3}", flush=True)
if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Run with Python assertions enabled")
    for s in (3,5,7,9):verify(s)
