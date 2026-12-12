"""A positive complement to fixture_gap.py.

Checks the finite inputs to the counting argument in Audit.md.
Does NOT search 2^(2a) seeds, enumerate all irregular records or encode.
"""
from functools import reduce
from operator import xor

def ceil2(n): return (n-1).bit_length()
def pow2ceil(n): return 1<<ceil2(n)
def ceildiv(a,b): return (a+b-1)//b

def dbpairs(m):
    # De Bruijn order two by concatenating length-one and length-two Lyndon words.
    s=[]
    for i in range(m):
        s.append(i)
        for j in range(i+1,m):s.extend((i,j))
    assert len(s)==m*m
    return bytes(s)

def grams(x,L):
    a={x[i:i+L] for i in range(len(x)-L+1)}
    assert len(a)==len(x)-L+1
    return a

def check():
    N,h,q,t,b=9000,22,256,2,1
    k=2*ceildiv(h,8)+3
    L=3*(k+2); D=8*(L+2)
    R=1+12*ceildiv(h,ceil2(h))
    w=ceil2(64*(q+1)**2*(L+4+4*(1+12*h)+4)**2)
    r=3*h+1536*w
    a0=pow2ceil(8*L)
    p=a0*8*(L+1)*R
    B=r*R
    a=pow2ceil(B+ceil2(B)+ceil2(p))
    S=2*a
    g=ceil2(2*S+1)
    M=ceildiv(2*S+g+r+2,8)
    def vol(j):return 5*((j+5)*4*q)**4
    e=ceil2(q+1+M*vol(M))
    j=1
    while q**j<2**(2*e)*vol(j):j+=1
    n=N+M+j
    assert ceil2(n)==h and q**2<n<=q**3 and (2*S)%8==0
    x=dbpairs(100)[:N]
    assert x[0]==0 and min(x)==0 and max(x)<100
    grams(x,2)
    # Prefix with at least two assigned target letters is inconsistent.
    # Remaining conditional repeat probability is <1/2 at every proper prefix.
    assert 2*N*N < q**(k-1) and 2*max(x)<q-1
    A=grams(x,L)
    edits=[1100+1000*i for i in range(6)]
    margin=k+5
    assert min(edits)>D+margin and max(edits)<N-D-margin
    assert min(b-a for a,b in zip(edits,edits[1:]))>D+2*margin
    def changed(I):
        y=bytearray(x)
        for i in I:y[edits[i]]=200+i
        y=bytes(y)
        grams(y,2)
        return A^grams(y,L)
    singles=[changed([i]) for i in range(6)]
    assert len(set.union(*singles))==12*L
    rules=[]
    for I in ((0,1,2,3),(0,1,4,5),(2,3,4,5)):
        f=changed(I)
        assert len(f)==8*L and f==reduce(xor,(singles[i] for i in I))
        rules.append(f)
    assert rules[0]^rules[1]==rules[2] and rules[2]
    assert len(rules[0]|rules[1])+8*(L+1) <= p//a0
    # Joint bad probability < 2^(-1) + 2^(-1).
    assert vol(N)*2 < 1<<r
    assert a > ceil2(vol(N))+1+3*r+ceil2(p)
    p1=a0*8*(L+1)
    e1=pow2ceil(ceil2(h*p1))
    J=1
    while h**J<(vol(N)+1)**2+1:J+=1
    assert 2*e1*J <=S
    print('n q t b N k L D =',n,q,t,b,N,k,L,D)
    print('K R* w r a0 p a S M j =',ceildiv(h,ceil2(h)),R,w,r,a0,p,a,S,M,j)
    print('six sites =',edits,'three support sizes =',list(map(len,rules)))
    print('log2 volume upper bound =',ceil2(vol(N)))
    print('failure probability < 2^%d + 2^%d'%(ceil2(vol(N))-r,ceil2(vol(N))+3*r+ceil2(p)-a))
    print('terminal bits upper bound =',2*e1*J)
    print('Checked payload geometry, trigger identity, rank-count bounds and framing parameters.')
    print('The existence proof for a suitable seed is in Audit.md. No actual seed search.')
if __name__=='__main__':check()
