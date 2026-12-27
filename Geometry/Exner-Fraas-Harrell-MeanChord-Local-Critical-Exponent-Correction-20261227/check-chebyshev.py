"""Exact finite corroboration of the alternating coefficient identity."""
from fractions import Fraction
for n in range(3,101):
    N=n*n
    c=[Fraction(1)]
    for j in range(1,n+1):
        c.append(c[-1]*Fraction(-4*(N-(j-1)**2),2*j*(2*j-1)))
    s=[Fraction(0)]*(n+2)
    s[0]-=12
    s[1]-=16*(N-1)
    s[2]+=8*N*(N-1)
    for j,a in enumerate(c):
        s[j]+=12*a-24*j*a
        s[j+1]+=(-8*(N+2)+24*j)*a
    for j,z in enumerate(s):
        expected=Fraction(0) if j<4 else -Fraction(8*(j-3)*(N-1),j)*c[j-1]
        assert z==expected,(n,j,z,expected)
print('PASS n=3..100 exact Chebyshev coefficient identities')
