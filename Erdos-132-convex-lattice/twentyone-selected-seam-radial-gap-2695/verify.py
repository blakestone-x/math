"""Exact ten-rank seam word capacity, Erdős–Pach 132, batch 2695."""
from collections import Counter
from fractions import Fraction as F

assert __debug__
R, K, N = 18, 1024000, 10
assert K % 1000 == 0 and K % 100 == 0 and K % 10 == 0
assert F(1932, 1000)**2 > 2 + F(17321, 10000)
assert F(17321, 10000)**2 > 3

# q <= 1/18: numerical guards in the theorem.
q = F(1, R)
assert F(94, 100)**2 < 1 - 2*q - q*q
assert (2+q)/(1+F(94,100)) < F(11,10)
assert F(2,5)-q*q/F(16,5) > F(39,100)
assert F(31,5)**2 < 39
assert F(31,40)-q/F(8,5) > F(74,100)
assert F(86,100)**2 < F(3,4)

# h >= 5: exact initial guard at q=1/19 and x=0.
p19 = F(39, 361)
z = F(41,125)
assert z*z < p19
assert 10*(z-z**3/3) > F(22,7)
assert p19 < 2*F(86,100)/16 + F(1,256)
assert 25 < 128*F(86,100)**3

stats, histogram = Counter(), Counter()

def inspect(e, A):
    stats['words'] += 1
    if sum(i-e[i] for i in range(N)) < 10:
        return
    stats['enough_pairs'] += 1
    C = [0]*7 + [169*(K//10), 18*K, 1886*(K//100)]
    for i in range(9,0,-1):
        C[i-1] = max(C[i-1], C[i]//2)
        if e[i]<i:
            C[e[i]] = max(C[e[i]], C[i]-K)
    for i in range(1,N):
        C[i] = max(C[i], C[i-1])
    if any(c>a for c,a in zip(C,A)):
        return
    stats['intervals'] += 1

    # cap[i+1] bounds the prefix with U-radius at most rank i.
    cap = [0]
    for i in range(N):
        v = cap[i] + 2*(i-e[i])
        for j in range(i):
            if 5*C[j] >= 4*(R+1)*K:
                crossing = sum(max(0,j-e[k]) for k in range(j,i+1))
                v = min(v, cap[j] + 2*crossing + (i+1-j)**2//2)
        if 20*A[i] < 17*R*K:
            k = sum(a+A[i] >= (100*R+86)*(K//100) for a in A)
            assert k >= 2
            v = min(v, k*k-2)
        cap.append(v)
    histogram[cap[N]] += 1

def generate(e,A):
    i = len(e)
    if i == N:
        inspect(e,A)
        return
    for j in range(e[-1], min(i,8)+1):
        # At i=1 alone use the slightly tighter first ratio.
        a = A[-1]*1932//1000 if i==1 else 2*A[-1]
        if j<i:
            a = min(a, A[j]+K)
        generate(e+[j], A+[a])

generate([0],[K])
assert stats == dict(words=11934,enough_pairs=10283,intervals=43)
assert max(histogram)==18
print("words",stats["words"],"enough radial pairs",stats["enough_pairs"],
      "interval-feasible",stats["intervals"],"max population",max(histogram))
print("population histogram",*sorted(histogram.items()))
print("angle and contraction guard checks passed")
