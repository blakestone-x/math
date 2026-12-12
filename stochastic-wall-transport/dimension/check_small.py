"""Exact certification by rank-one reduction. Python 3, standard library only."""
if not __debug__: raise RuntimeError("Verification requires assertions")
from fractions import Fraction as Q

def arctan_inv(n):
    # lower and upper by alternating series
    s = sum(Q((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(10))
    return s, s + Q(1,21*n**21)
a,b = arctan_inv(5)
c,d = arctan_inv(239)
p,q = Q(9869604401,10**9),Q(9869604402,10**9)
assert p < (16*a-4*d)**2 < (16*b-4*c)**2 < q

N=255
M=10**15
def cert(t,L):
    # returns a pair of rational bounds for the secular function
    assert 1<=t<=69 and 0<L<70
    def diag(n,x): return (n*n*x+t)**2/t-L
    if diag(1,p)>=0: return 1,1
    assert diag(1,q)<0
    lo=hi=0
    for n in range(3,N+1,2):
        lo += n*n*M//diag(n,q)
        hi += n*n*M//diag(n,p)+1
    # tail comparison to sum 1/(n^2-1)
    n=N+2
    low=Q(lo,M)+t/q**2/(2*(N+1))*(1-Q(1,n*n))/(1+Q(t,n*n)/q)**2
    high=Q(hi,M)+t/p**2/(2*(N+1))
    return 1+diag(1,p)*high,1+diag(1,q)*low

for t, upper, other, forbidden, B, k in [
    (25,'69.027','69.132',{21,22,23,24},Q(1,6),Q(5)),
    (22,'68.8163','68.8802',{23},Q(1,8),Q('4.69')),
    (23,'68.8069','68.8162',set(),Q(1,20),Q('4.79')),
]:
    upper,other=Q(upper),Q(other)
    assert k*k<=t
    assert upper*(1+B*B/(8*k))**2<other
    assert cert(t,upper)[1]<0
    least,j=min((cert(i,other)[0],i) for i in range(1,70) if i!=t and i not in forbidden)
    assert least>0
    print('winner', t, 'B <=',B, 'upper', upper,'others >',other, 'min sign bound at',j,'>=',least.numerator*10**9//least.denominator,'x 10^-9')
