"""Exact sparse binary checks of the h-sheet degradation witnesses."""
from math import gcd

def test(s,h):
    assert s>=3 and s%2 and h>=2 and h&(h-1)==0
    q=1<<s
    t=q+1
    n=q*q-1
    L=3*(q*n+1)
    # CRT embedding of the y and w factors in a single cyclic axis.
    a=h*pow(h,-1,L)
    assert a%L==1 and gcd(a,h*L)==h and gcd(h,L)==1
    def mul(P,Q):
        out=set()
        for i,j,k,l in P:
            for b,c,d,e in Q:
                v=((i+b)%t,(j+c)%L,k^d,(l+e)%h)
                if v in out:out.remove(v)
                else:out.add(v)
        return out
    def square(P):
        out=set()
        for m in P:out^=mul({m},{m})
        return out
    def power(P,k):
        out=one
        while k:
            if k%2:out=mul(out,P)
            P=square(P)
            k//=2
        return out
    def evaluate(P): # x=y=omega, z=1 in F4[w]/(w^h-1)
        d=[0]*h
        for i,j,_,l in P:d[l]^=(1,2,3)[(i+j)%3]
        return d
    one={(0,0,0,0)}
    x={(1,0,0,0)}
    y={(0,1,0,0)}
    z={(0,0,1,0)}
    w={(0,0,0,1)}
    yt=power(y,t)
    A=one^mul(z^x,y)
    B=w^mul(mul(z,x)^power(x,t-1),yt)
    assert len(A)==len(B)==3
    F=set()
    term=one
    for _ in range(t):
        F^=term
        term=mul(term,mul(one^x,y))
    assert len(F)==3**s+2
    H=B^mul(A,F)
    P=mul(x,yt)^mul(y,F)
    assert H==one^w^mul(one^z,P) and not power(H,h)
    v=power(H,h-1)
    # u=Fv using the square identity instead of dense multiplication.
    u=mul(F,power(one^w,h-1))^mul(mul(one^z,power(one^w,h-2)),
        mul(mul(x,yt),F)^mul(y,square(F)))
    if s<=5:assert u==mul(F,v)
    assert mul(A,u)==mul(B,v)
    assert evaluate(A)==[0]*h and evaluate(v)==[1]*h
    assert len(u)+len(v)<=h*(4*len(F)+2)
    print(f's={s} h={h} w(u)={len(u)} w(v)={len(v)} bound={h*(4*len(F)+2)}')
if __name__=='__main__':
    for s,h in ((3,2),(3,4),(3,8),(3,16),(5,2),(5,4),(5,8),(7,2),(9,2)):
        test(s,h)
