"""Exact CDF rank, first-difference order, and tail-bound arithmetic."""
from math import factorial,gcd,lcm

m=13
den=factorial(m)**3
period=[1]
for j in range(1,m+1):period.append(lcm(period[-1],j))
L=period[m]
w=[den//(j*j*factorial(j)) for j in range(1,m+1)]
assert all(a*j*j*factorial(j)==den for j,a in enumerate(w,1))
def image_minus_common(n):
    return -sum(w[j-1]*(n%j) for j in range(2,m+1))
def exact_scaled_rank(n):
    out=0
    for j in range(2,m+1):
        g=gcd(period[j-1],j)
        out+=(j//g-1-(n%j)//g)*(L//period[j])
    return out
assert L==360360
order=sorted(range(L),key=image_minus_common)
for i,n in enumerate(order):
    assert exact_scaled_rank(n)==i
    if i:
        prev=order[i-1]
        first=next(j for j in range(2,m+1) if n%j!=prev%j)
        assert n%first<prev%first
assert (order[0],order[-1])==(L-1,0)
for q in range(2,5001):
    assert (q+1)**3-q*q*(q+2)==q*q+3*q+1>q*q
    assert q+2<=(q+1)**2
    if q>=5: assert q*(q-1)*(q-2)>(q-3)**2
print(f'PASS: {L} exact ranks, {L-1} adjacent first differences, 4999 exact symbolic arithmetic checks.')
