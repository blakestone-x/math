"""Finite diagnostic only; the manuscript proves every odd n analytically."""
from fractions import Fraction

def g(n,k):
    keys = [(Fraction(2*i+1,2*k),i) for i in range(k)]
    keys += [(Fraction(2*j+1,2*(n-k)),k+j) for j in range(n-k)]
    keys.sort()
    assert len(set(key for key,_ in keys))==n
    output=[0]*n
    for rank,(_,old) in enumerate(keys):
        output[old]=rank
    return output

def mul(a,b):return [a[i] for i in b]
def inv(a):
    b=[0]*len(a)
    for i,j in enumerate(a):b[j]=i
    return b
def comm(a,b):return mul(mul(mul(a,b),inv(a)),inv(b))
def shift(n,t):return [(i+t)%n for i in range(n)]
def support(a):return {i for i,j in enumerate(a) if i!=j}
def odd(a):
    return sum(a[i]>a[j] for i in range(len(a)) for j in range(i+1,len(a)))%2
def swap(n,a,b):
    p=list(range(n));p[a],p[b]=p[b],p[a];return p

def check(n):
    m=(n-1)//2
    for k in sorted({0,1,m-1,m,m+1,m+2,n-1,n}):
        assert mul(inv(g(n,k)),g(n,n-k))==shift(n,k)
    left,right=g(n,1),g(n,n-1)
    assert support(left)==set(range(m+1))
    assert support(right)==set(range(m,n))
    assert len(support(comm(left,right)))==3
    assert odd(left) or odd(g(n,2))
    if n<13:return
    a=(n+5)//6
    b=(2*n+2)//6
    s=b+1-a
    assert 2<=s and 2*s<m+1
    C=mul(inv(g(n,m)),g(n,m-1))
    expect=[]
    for i in range(1,n+1):
        d=0 if i<a else m+1 if i<b else 1 if i<m+a else -m if i<m+b+1 else 0
        expect.append((i-1+d)%n)
    assert C==expect and odd(C)
    H=comm(C,shift(n,1))
    assert H==mul(swap(n,a-1,a+m),swap(n,b,m+b))
    shifted=mul(mul(shift(n,s),H),shift(n,-s))
    triple=comm(H,shifted)
    assert support(triple)=={b,(b+m)%n,(b-m)%n}
    assert mul(mul(triple,triple),triple)==list(range(n))

if __name__=="__main__":
    for n in range(3,402,2):check(n)
    print("PASS: 200 odd sizes n=3,...,401; exact Fraction midpoint keys; complementary rotations, extreme cycles, parity, five-piece central permutation, double and triple commutators.")
