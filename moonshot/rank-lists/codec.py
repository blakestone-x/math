"""Literal systematic binary list-two code. Python 3.10+. Bitstrings are str."""
from itertools import pairwise, accumulate
from operator import xor
from math import isqrt
from bisect import insort

def ranks(x):
    R=0
    a=[]
    for u,v in pairwise('0'+x+'1'):
        if u==v:a.append(R)
        else:R+=1
    return R,a

def literals(a,R):
    t=bytearray([1])*(R+len(a))
    for i,u in enumerate(a):t[i+u]=0
    return ''.join(map(str,accumulate(t,xor)))[:-1]

def layout(n):
    N=n+1
    P,Q=8*N,16*N*N
    return P,Q,(P-1).bit_length()+3,(Q-1).bit_length()+3

def encode(x):
    P,Q,l,r=layout(len(x))
    R,a=ranks(x)
    def field(z,w):
        return format(z*8+R%5,'0%db'%w)
    return x+'000111'+field(sum(a)%P,l)+'000111'+field(sum(u*u for u in a)%Q,r)

def decode(y,n):
    """Input must actually be produced by deleting 0,1 or 2 bits. Return exactly consistent parents."""
    P,Q,l,r=layout(n)
    c=n+3
    d=n+9+l
    t=n+12+l+r-len(y)
    b=y.index('1',c-2)
    e=y.index('1',d-2)
    loss=c-b
    if loss==0:return [y[:n]]
    trace=y[:n-loss]
    R,a=ranks(trace)
    k=len(a)
    A=B=None
    if d-e==loss:
        v=int(y[b+3:b+3+l],2)
        tag=v%8
        A=(v//8-sum(a)+2*(n+1))%P-2*(n+1)
    if d-e==t:
        v=int(y[e+3:e+3+r],2)
        tag=v%8
        B=(v//8-sum(u*u for u in a)+2*(n+1)**2)%Q-2*(n+1)**2
    expansions=(3*(tag-R))%5
    assert 0<=expansions<=loss
    newR=R+2*expansions
    h=[u+2*(i+1) for i,u in enumerate(a)]
    f=[0]*k
    s=0
    for i in range(k-1,-1,-1):
        f[i]=4*s-a[i]**2
        s+=a[i]+1
    def possibilities():
        if expansions==0:
            row=a[:]
            if loss==1:insort(row,A if A is not None else isqrt(B))
            else:
                delta=isqrt(2*B-A*A)
                insort(row,(A-delta)//2)
                insort(row,(A+delta)//2)
            yield row
        elif expansions==2:
            i,j=0,k-1
            while i<j:
                z=4*k-2-h[i]-h[j]
                if z>A:i+=1
                elif z<A:j-=1
                else:
                    if f[i]+f[j]-4*h[j]+8*k-4==B:
                        yield a[:i]+[x+2 for x in a[i+1:j]]+[x+4 for x in a[j+1:]]
                        return
                    i+=1
                    j-=1
        elif loss==1:
            for i in range(k):
                if (A is None or A==2*k-h[i]) and (B is None or B==f[i]):
                    yield a[:i]+[x+2 for x in a[i+1:]]
                    return
        elif k==0:yield []
        else:
            for i in range(k):
                u=A-2*k+h[i]
                if 0<=u<=newR and B==f[i]+u*u:
                    row=a[:i]+[x+2 for x in a[i+1:]]
                    insort(row,u)
                    yield row
    out=set()
    for row in possibilities():
        x=literals(row,newR)
        it=iter(encode(x))
        if all(z in it for z in y):out.add(x)
    assert 1<=len(out)<=2
    return sorted(out)
