"""Certificate for the grouped renewal estimate. Python 3.9+, standard library.

Run without arguments for the additive base 3/2. Optionally provide
    python renew_three_halves.py PREFIX_LENGTH TAIL_LENGTH BASE_NUMERATOR BASE_DENOMINATOR
All displayed decimal bounds are rounded upwards from exact rational arithmetic.
"""
from itertools import product
from math import comb, factorial
from fractions import Fraction
from sys import argv

def grouped_cost(N=18,M=10,p=3,q=2):
    assert N>=2 and M>=2 and q<p<2*q
    z=Fraction(2*q,p)
    J=N+M
    C=[[comb(j,i)*(10*(j-i)-7)*7**(j-i-1) for i in range(j)] for j in range(J+1)]
    totals=[0]*(J+1)
    for rest in product((0,1),repeat=N-1):
        word=(0,)+rest   # complement symmetry
        # H[t] records i and signed 10^i i! G_{7/10}(prefix of length i) for
        # indices for which the next bit equals t.
        H=[[],[]]
        scaled=parity=1
        for i,t in enumerate(word):
            H[t].append((i,scaled*parity*(-1)**(t*i)))
            parity*=1-2*t
            j=i+1
            scaled=parity*(-1)**(t*j)*sum(C[j][a]*v for a,v in H[t])
        totals[N]+=2*abs(scaled)
        for j in range(N+1,J+1):
            for group in H:
                totals[j]+=abs(sum(C[j][i]*v for i,v in group))
    exact=sum(totals[j]*z**j/(2**N*factorial(j)*10**j) for j in range(N,J+1))
    # For j>N+M and i<N we have k=j-i>=M+2.
    # h_k <= (7/10)^(k-1)/(k-1)!. Geometric control of the factorial tail.
    tail=(sum(z**i for i in range(N))/2)*z*(z*Fraction(7,10))**(M+1)/factorial(M+1)/(1-z*Fraction(7,10)/(M+2))
    print('N, M, b =',N,M,Fraction(p,q))
    print('Integer totals =',totals[N:])
    for label,val in [('Finite sum',exact),('Tail',tail),('Total',exact+tail)]:
        print(label,'<=',-((-val.numerator*10**12)//val.denominator),'/ 10^12')
    if exact+tail>=1: raise ValueError('Certificate did not pass')
    print('PASS')
    return totals,exact,tail

if __name__=='__main__':
    grouped_cost(*(int(arg) for arg in argv[1:]))
