from fractions import Fraction as Q
from math import isqrt

def c(n):
    if n == 0:
        return 0
    s = 12*n-3
    a = isqrt(s)
    return 3*n-a-(a*a<s)

def proper(total, cap):
    if total == 0:
        yield ()
    else:
        for k in range(min(total, cap),0,-1):
            for tail in proper(total-k,k):
                yield (k,)+tail

assert max(11-j+c(j) for j in range(12)) == 21
assert max(u+c(12-u) for u in range(2,6)) == 21
pairs=list(proper(12,11))
m=max(sum(c(x) for x in p) for p in pairs)
assert m == 21
print("contact capacities", [c(n) for n in range(14)])
print("proper 12 partitions",len(pairs),"maximum",m)

D=Q(223,200); s=Q(161,500); t=Q(229,500); r3=Q(433,250)
def coslo(x):
    return 1-x*x/2+x**4/24-x**6/720
assert coslo(s)>(1+1/D)/2 and coslo(t)>1/D
assert (2*r3)**2<12 and 2*(2*r3)*s+2*t>Q(22,7)
assert Q(131,1000)**2+r3*Q(131,1000)>D*D-1
assert D+3*(D-1)<r3
assert D+(2+Q(1733,1000))*(D-1)<r3
assert Q(1733,1000)**2>3>r3*r3
assert 11*(D-1)<2*(1-2*Q(131,1000))
print("rational angular, support and perimeter bounds verified")
