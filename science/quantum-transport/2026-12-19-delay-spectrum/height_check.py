"""Rigorous enclosures for the limiting heights from inverse power sums.
Uses Python integers, the odd-moment theorem and monotonicity of the heights.
"""
from math import comb, factorial, isqrt

if not __debug__:
    raise RuntimeError("Enable assertions.")

N=70              # highest moment 2N+1
S=10**320          # fixed-point interval scale
ZERO=(0,0)
ONE=(S,S)


def up(a,b):
    return -((-a)//b)


def scale(x,k=1,d=1):
    """Multiply by k/d with d positive."""
    assert d>0
    u,v=x if k>=0 else x[::-1]
    return (u*k//d,up(v*k,d))


def add(x,y):
    return x[0]+y[0],x[1]+y[1]


def total(vals):
    l=h=0
    for a,b in vals:
        l+=a
        h+=b
    return l,h


def mul(x,y):
    m=[a*b for a in x for b in y]
    return min(m)//S,up(max(m),S)


def positive_power(x,p):
    """Outward floor on a positive scaled input. Used only as lower bound."""
    y=S
    while p:
        if p%2:
            y=y*x//S
        p//=2
        x=x*x//S
    return y


def atan(q):
    a=ZERO
    j=0
    while True:
        d=(2*j+1)*q**(2*j+1)
        if d>S:
            return a[0]-1,a[1]+1
        a=add(a,scale(ONE,(-1)**j,d))
        j+=1


def inverse_moments():
    pi=add(scale(atan(5),16),scale(atan(239),-4))
    p=2*S*S//pi[1],up(2*S*S,pi[0])
    # A(z)=z a(z^2), cos(A(z))=b(z^2). Power tables for a,b.
    def table():
        t=[[ZERO]*(N+1) for _ in range(2*N+2)]
        t[0][0]=ONE
        return t
    A,B=table(),table()
    def fill(t,j,value):
        t[1][j]=value
        for k in range(2,2*(N-j)+2):
            t[k][j]=total(mul(t[1][r],t[k-1][j-r]) for r in range(j+1))
    # Taylor coefficient of the integral of cos^(2k), times binom(2k,k)/4^k.
    def weight(k,l):
        s=sum(comb(2*k,u)*(2*k-2*u)**(2*l) for u in range(2*k+1))
        return (-1)**l*s*comb(2*k,k),16**k*factorial(2*l+1)
    odds,evens=[],[]
    for j in range(N+1):
        # (2j)!!/(2j+1)!!=4^j/((2j+1) binom(2j,j)).
        h=scale(p,16**j,((2*j+1)*comb(2*j,j))**2)
        x=total(scale(A[2*l+1][j-k-l],*weight(k,l))
                for k in range(1,j+1) for l in range(j-k+1))
        a=add(h,scale(x,-1))
        fill(A,j,a)
        b=total(scale(A[2*l][j-l],(-1)**l,factorial(2*l)) for l in range(j+1))
        fill(B,j,b)
        t=total(scale(B[2*l+1][j-l],comb(2*l,l),4**l*(2*l+1)) for l in range(j+1))
        odds.append(scale(add(t,a),(-1)**j*(2*j+1),4))
        evens.append(scale(add(t,scale(a,-1)),(-1)**j*(2*j+1),4))
    return odds,evens


def extract(moments):
    lo,hi=0,S
    for j in range(1,N+1):
        # u is the greatest remaining reciprocal.
        # u^2 >= m_(2j+1)/m_(2j-1), u <= m_(2j+1)/lo^(2j).
        m,M=moments[j]
        assert m<=M and M>0 and moments[j-1][1]>0
        if m>0:
            lo=max(lo,isqrt(S*S*m//moments[j-1][1]))
        power=positive_power(lo,2*j)
        if power:
            hi=min(hi,up(M*S,power))
    assert 0<lo<=hi<S
    u=(lo,hi)
    power=u
    square=mul(u,u)
    for j in range(N+1):
        moments[j]=add(moments[j],scale(power,-1))
        power=mul(power,square)
    return S*S//hi,up(S*S,lo)


def show(height,places):
    a,b=height
    s=10**places
    l,h=a*s//S,up(b*s,S)
    assert h==l+1,(places,l,h)
    def fmt(x):
        return f'{x//s}.{x%s:0{places}d}'
    return fmt(l),fmt(h)


if __name__=='__main__':
    moments=inverse_moments()
    print('Maximum moment',2*N+1)
    for j,places in enumerate([36,36,36,36,15,10,1,1],1):
        y=extract(moments[(j-1)%2])
        a,b=show(y,places)
        print(f'{a} < Y_{j} < {b}')
