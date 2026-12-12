"""Integer arithmetic only. Run python3 bounds.py with assertions enabled."""
from math import comb

def bounds(n):
    N=2**n
    assert n>=8 and not n%2
    D=n*n-5*n+9 if n%4 else n-5
    # Compare spectral inequality after multiplying both sides by D.
    for j in range(1,n+1):
        t=(-1)**j*(n+1-2*j)
        if n%4:
            c=2*(D+n-9)
            a=D+n+c
            residual=D*t*t-a-t*t*(t*t-n-1)-c*t
            assert residual==(t+1)*(t-3)*(n-3-t)*(n-1+t)
        else:
            c=2*(n-2)
            a=D+c
            residual=D*t*t-a-(t**3-t)+c*t
            assert residual==(t-1)*(t+3)*(n-3-t)
        assert residual>=0
    yang=(6*N+3*n+1)//(3*n+2)
    def gap(m, old=False):
        E=(n+1)*m-2*N
        q,r=divmod((3*E-m)//2,n-2)
        r-=r%2
        U=E+q*(n-1)*(n-2)+r*(r+1)
        base=a*m*(N-m)+D*E*E
        if n%4:
            O=(m-E)//2
            L=base-n*(n+1)*E*E-c*E*m+N*((n+1)*O-m)
        elif old:
            L=D*(3*m*N-2*(2*m+E)*N+n*(n+4)*m*m-4*E*N-4*N*N)
            assert L==D*(3*m*(N-m)+E*E-2*(E*N-E*m))
        else:
            L=base-((n+1)*E-m)*E-c*E*(N-m)
        return L-D*N*U
    def run(old):
        lo,hi=yang-1,N
        while hi-lo>1:
            mid=(lo+hi)//2
            if gap(mid,old)>0:lo=mid
            else:hi=mid
        # Only this exact witness matters, irrespective of monotonicity.
        if lo<yang:return yang
        assert lo>=yang and gap(lo,old)>0
        return lo+1
    value=run(False)
    return n,yang,run(True) if not n%4 else '-',value,gap(value-1)
if __name__=='__main__':
    print('n Yang quadratic_if_4_divides_n proved DN_times_gap')
    for n in range(8,41,2):
        print(*bounds(n))
