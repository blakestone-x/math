"""Binary dimension computation for the second cover with additional w.

Eliminate y by A=1+(z+x)y. Its quotient imposes y=(z+x)^(-1),
so C=z+x is a unit and C^L=1. Multiplying B by C^t leaves
w C^t+zx+x^(-1). All arithmetic after this step uses cyclic tuples
of orders t,2,h, over the binary field. No Fourier argument is used.
"""
def check(s,h,large_period=False):
    assert s%2 and h>0 and h&(h-1)==0
    q=2**s
    t=q+1
    L=3*(2*(q*q-1)**2+1) if large_period else 3*(q*(q*q-1)+1)
    def tr(v,i,j,k):
        return {((a+i)%t,b^j,(c+k)%h) for a,b,c in v}
    C={(1,0,0),(0,1,0)}
    def power(a,n):
        p={(0,0,0)}
        while n:
            if n%2:
                u=set()
                for i,j,k in a:
                    u ^= tr(p,i,j,k)
                p=u
            n//=2
            u=set()
            for i,j,k in a:
                u^={((2*i)%t,0,(2*k)%h)}
            a=u
        return p
    checks=[power(C,L)^{(0,0,0)},tr(power(C,t),0,0,1)^{(1,1,0),(t-1,0,0)}]
    basis={}
    for mask in checks:
        for i in range(t):
            for j in range(2):
                for k in range(h):
                    v=sum(1<<(a+t*(b+2*c)) for a,b,c in tr(mask,i,j,k))
                    while v:
                        b=v.bit_length()
                        if b not in basis:
                            basis[b]=v
                            break
                        v ^=basis[b]
    dim=2*t*h-len(basis)
    print(f's={s} L={L} h={h} quotient={dim} k={2*dim}',flush=True)
    assert dim==2
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions for checks')
    for large_period in (False,True):
        for s,h in ((3,1),(3,2),(3,4),(3,8),(3,16),(5,2),(5,4),(5,8),(7,2),(9,2)):
            check(s,h,large_period)
