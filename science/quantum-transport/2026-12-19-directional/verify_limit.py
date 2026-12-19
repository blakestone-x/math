"""Asymptotic directed-probe rate constants. Run with verify_counts.py beside this file."""
from verify_counts import (F, F_HI, F_LO, G, H, K, S, c0, c1, ceil, cell_lengths,
                           floor, odds, rectangle, sqrt_low)

p0 = sqrt_low(4+2*c0)-2
p1 = sqrt_low(4+2*c1)-2+F(1,S)
t = F(3,2)
rects = [rectangle(0,0,2,2), rectangle(2,2,1,1),
         rectangle(-p1/2,-p0/2,t,t),
         rectangle(2+p0/2,2+p1/2,t,t)]
joint = F(sum(d*d for d, _ in cell_lengths(rects)), 2*H*S*S)
deduct = [0,0]
for j in range(4*H,15*H):
    a,b,u,v = [odds(j,r,False) for r in rects]
    left = max(a[1],v[1])
    right = min(b[0],u[0])
    if 0 <= left < right <= K:
        diff = max(0,F_LO[left]-F_HI[right])
        deduct[0] += diff * max(0,u[0]-a[1])
        deduct[1] += diff * max(0,b[0]-v[1])

chain = []
for i,T in enumerate((2,1)):
    base = (p1*p1/8+c1*(t-T)**2)*(F(1,T)+1/t)/2
    chain.append(base-F(deduct[i], 2*H*S*G))
allocation = F(9,20)
low = 3*joint/(2+p1)
high = 3*(chain[0]/allocation+chain[1]/(1-allocation))/(2+p0)
print(floor(10**6*low), ceil(10**6*high), floor(10**6*joint), *[ceil(10**6*b) for b in chain])
assert low > F(8068,10000) and high < F(10623,10000)
assert joint >= F(726199,10**6)
assert chain[0] <= F(195654,10**6) and chain[1] <= F(286659,10**6)
print("PASS asymptotic inverse-gap coefficients in [0.8068, 1.0623]")
