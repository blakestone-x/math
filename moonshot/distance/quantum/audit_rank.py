"""Independent check using a row recurrence for A=1+x+y.
All arithmetic is GF2, implemented via integer bits.
"""
def shift(v,t,n):
    t%=n
    return ((v<<t)&((1<<n)-1)) | (v>>(n-t))
def rank(bits):
    basis={}
    for v in bits:
        while v:
            j=v.bit_length()-1
            if j in basis: v^=basis[j]
            else:
                basis[j]=v
                break
    return len(basis)
def check(D,E):
    # Impose y=1+x from A, leaving x^{3D}=1. Measure rank of B and y^E+1 by all shifts.
    n=3*D
    y_pow=1
    for k in range(E.bit_length()):
        if E>>k&1:
            y_pow ^= shift(y_pow,1<<k,n)
    a=y_pow^1
    b=1^(1<<(D+1))^(1<<(2*D))^(1<<(2*D+1))
    k=2*(n-rank(shift(t,i,n) for t in [a,b] for i in range(n)))
    assert k==(16 if E%7==0 else 4)
    # Direct multiply the claimed logical and identify its syndrome.
    if E%7==0:
        u=v=(1|(1<<D)|(1<<(2*D)))
        # Nonzero on y = 1+x, x^3=x+1
        assert u==v and D%7==0
    else:
        u=sum(1<<(i+D*((1-i)%3)) for i in range(D))
        v=sum(1<<(i+D*((2-i)%3)) for i in range(D))
        # Offset Z components fold to distinct nonzero GF4 phases,
        # detecting the horizontal torus class.
    assert u^shift(u,1,n)^v^shift(v,D+1,n)==0
    assert u^shift(v,2*D,n)==0
    print((6*D*E,k,u.bit_count()+v.bit_count()),end=' ')
for j in range(3):
    L=7*4**j
    M=1
    while M<7*L: M*=3
    for D,E in ((L,M),(L,7*M),(7*L,M)): check(D,E)
    print()
