"""Exact length and budget checks. No floating-point logarithms.
The tests check finite parameter choices and do not execute the whole code.
"""
def lg(x):
    return (x-1).bit_length()

def ceildiv(a,b):
    return (a+b-1)//b

def logq(x,q):
    a,b=0,lg(x)
    while a<b:
        m=(a+b)//2
        if q**m>=x:
            b=m
        else:
            a=m+1
    return a

def compact(h,emit=False):
    k=2*h+3
    L=3*(k+2)
    Rmax=1+12*h
    V=4*Rmax
    C=lg(12*(k+2)**2*((1+2*V*L)**3+4*V**2*(2*L-k)**2))
    D=8*(L+2)
    r=max(3*h+17+lg(2*D+1),7+4*C+3*max(0,h+2-C))
    assert 3*h+16+lg(2*D+1) <= r-1
    for R in range(2,Rmax+1):
        # The cost is affine in the number of roots.
        for c in (1,3*R+(R>h)):
            assert 5*R+c*(h+2)+(4*R-c)*C<=r*R-1
    if emit:
        S=r*L*8*(L+1)*Rmax
        M=S+r+2
        def B(j):
            return 5*(16*(j+5))**4
        e=lg(3+M*B(M))
        j=1
        while (1<<j)<(1<<(2*e))*B(j):
            j+=1
        assert 2**h-M-j>2*D+L
        print(f'compact h={h}, C={C}, r={r}, S={S}, j={j}, redundancy={r+j+4}')
    return Rmax-1

def check(t,q,b,n):
    # Range of both the main theorem and the growing-length supplement.
    assert q**b<=n
    h=lg(n)
    k=2*logq(n,q)+b+2
    L=3*(k+b+1)
    Rmax=1+6*t*h
    W=4*t*(L+b)*Rmax
    a=lg(q**L)
    m=L-1
    assert q**L<=n**27 and q**(2*m+b)<=n**55
    assert k>b and m-2*b>=3*k and n*n*2<=q**k
    assert ceildiv(L+b-2,2)<L-k
    base=64*(L+2*t*b+2*t*Rmax+t+2)**2
    w=lg(base*(q+1)**(b+1))
    r=(2*t-1)*h+512*(t+1)*w
    S=r*a*W
    assert S.bit_length()<h-3
    # No need to form a 2^S-bit integer. Bound M by S+r+2.
    def volume(j):
        return (2*t+1)*((j+2*t*b+1)*(b+1)*2*q**b)**(2*t)
    Mmax=S+r+2
    e=lg(q+1+Mmax*volume(Mmax))
    j0=logq(2**(3*e),q)
    assert j0<=Mmax and q**j0>=2**(2*e)*volume(j0)
    assert 2**(r+2)>q**(2*t*b)
    assert n>Mmax+j0+16*(L+t*b)
    assert 1+(2*t-1)*h+(10*(t+1)+1)*w<=r-1
    for rank in (2,h,h+1,Rmax):
        c=(2*t-1)*rank+(rank>h)
        assert 1+c*h+(3+90*t*rank)*w<=r*rank-1

    # Growing-length supplement, using a safe upper bound on the seed length.
    rw=(2*t-1)*h+2*t*lg(q**b)+512*(t+1)*lg(base)
    R=logq(2**(rw+1),q)+100*(t+1)*logq(h+1,q)+10
    D=2*t*b
    J=20*R
    B=J+R
    Mmax=rw*a*W+1
    assert R>=D and n>Mmax+B+16*(L+t*b)
    assert 16*(1<<(rw+1))<=q**R
    assert 2**lg(q+1+Mmax*volume(Mmax))<=q**R
    special=(2*t+1)*2*t*(Mmax+B+(4*t+1)*b+1)*(n+D+1)**(2*t-1)*((b+1)*2*q**b)**(2*t)
    assert 16*special<=q**R
    assert R>=1 and q>=2  # Then q**(8*R) >= 256.

if __name__=='__main__':
    cnt=0
    for t in (2,3,5):
        for h in (96,128,192):
            n=2**h
            for q in [2,3,4,6,7,16,33,2**(h//4),2**(h//12)-1,n]:
                for b in sorted(set([1,max(1,logq(n+1,q)-1)])):
                    check(t,q,b,n)
                    cnt+=1
    print('uniform main and growing-span parameter checks:',cnt)
    records=sum(compact(h,h in (64,128,256,1024)) for h in list(range(1,301))+[512,700,1024,2304])
    print('compact rank lengths checked:',records)
    print('All arithmetic checks passed.')
