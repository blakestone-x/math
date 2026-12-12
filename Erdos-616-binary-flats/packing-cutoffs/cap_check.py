"""Verify the finite counts and examples in capped.md using exact arithmetic."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb, prod
from check import check, f, line, span

def estimates(n):
    N = prod(Q(2**n-2**i,16-2**i) for i in range(4))
    D = 15*(2**(n-3)-2)
    P = (2**n-1)*(2**n-2)//6
    good = prod(Q(2**i-31,2**i-1) for i in range(5,n+1))
    check(100*good > 1)
    M = 40000
    conflict = comb(M,2)*(D+1)/N + comb(M,5)*35**5/Q(P)**4
    check(conflict < 58)
    print(f"n={n}, N={N}, D={D}, P={P}, floor(1000 E[conflicts])={int(1000*conflict)}")

def examples(n):
    b = [1<<i for i in range(n)]
    common = 2 if n==14 else 1
    H = [b[:common]+b[common+j*(4-common):common+(j+1)*(4-common)]
         for j in range(2)]
    H += [b[:1]+b[7:10], b[:1]+b[10:13]] if n==13 else [b[6:10], b[10:14]]
    mats = list(map(span,H))
    check(all(len(A)==16 for A in mats))
    check(all(len(A & B)<=4 for A,B in combinations(mats,2)))
    edges = [{x for x in range(2**n) if all((x & w).bit_count()%2==0 for w in B)} for B in H]
    size = len(set.union(*edges))
    check(set.intersection(*edges)=={0})
    check(size=={13:1695,14:3559}[n])
    print(f"n={n}, witness vectors={size}, points={size-1}, cutoff={size-2}")

if __name__ == "__main__":
    for n in (13,14):
        estimates(n)
        examples(n)
    ratio = 120**40000 // (comb(16383,30)*6**63*119**40000)
    check(ratio==224)
    print("Floor of inverse union bound", ratio)
    check(1024*(Q(101,32)+Q(11,24)*Q(11,16))+17==Q(10715,3)>3559)
    check(1024*(Q(105,32)+Q(11,24)*Q(3,8)+Q(71,1024))>3559)
    check(1024*8*(f(4)-Q(13,160)*Q(3,8))>3559)
    check(1024*9*f(5)>3559)
    print("All checks passed.")
