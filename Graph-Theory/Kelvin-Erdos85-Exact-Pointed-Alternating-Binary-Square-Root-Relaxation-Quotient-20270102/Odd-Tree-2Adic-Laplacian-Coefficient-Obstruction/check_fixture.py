#!/usr/bin/env python3
"""Exact finite diagnostic; not a proof of Erdős #85 or an enumeration."""
from fractions import Fraction

E = [(3,13),(6,8),(9,1),(8,0),(9,14),(7,4),(3,4),(13,15),(14,4),
     (2,11),(12,10),(8,14),(0,1),(5,10),(6,13),(2,5),(15,6),(0,12),
     (1,7),(7,10),(2,15),(11,3),(5,11),(9,12)]
n = 16
B = [[0]*n for _ in range(n)]
for i, j in E:
    assert i != j and B[i][j] == 0
    B[i][j] = B[j][i] = 1
assert all(sum(r) == 3 for r in B)
tri = [sum(B[i][j]*B[i][k]*B[j][k] for j in range(n)
           for k in range(j+1,n)) for i in range(n)]
assert min(tri) == 0 and max(tri) == 1
L = [[3*(i == j)-B[i][j] for j in range(n)] for i in range(n)]
D = [[int(i == j)^B[i][j]^1 for j in range(n)] for i in range(n)]

def bareiss(a):
    a = [r[:] for r in a]
    prev = sign = 1
    for i in range(len(a)-1):
        if not a[i][i]:
            j = next((j for j in range(i+1,len(a)) if a[j][i]),None)
            if j is None:
                return 0
            a[i],a[j] = a[j],a[i]
            sign = -sign
        p = a[i][i]
        for j in range(i+1,len(a)):
            for k in range(i+1,len(a)):
                num = p*a[j][k]-a[j][i]*a[i][k]
                assert num%prev == 0
                a[j][k] = num//prev
        for j in range(i+1,len(a)):
            a[j][i] = 0
        prev = p
    return sign*a[-1][-1]

def principal_minor(a, removed):
    keep = [i for i in range(len(a)) if i not in removed]
    return bareiss([[a[i][j] for j in keep] for i in keep])

tau = principal_minor(L,{15})
f1 = sum(principal_minor(L,{i,j}) for i in range(n) for j in range(i+1,n))
assert tau == 148225 == 385**2 and f1 == 17819725
assert (f1-tau)%16 == 12

def rank(a):
    a = [sum(v<<j for j,v in enumerate(r)) for r in a]
    r = 0
    for j in range(n):
        k = next((k for k in range(r,n) if (a[k]>>j)&1),None)
        if k is None:
            continue
        a[r],a[k] = a[k],a[r]
        for k in range(r+1,n):
            if (a[k]>>j)&1:
                a[k] ^= a[r]
        r += 1
    return r

def mul(a,b):
    return [[sum(a[i][k]*b[k][j] for k in range(n))%2
             for j in range(n)] for i in range(n)]

I = [[int(i==j) for j in range(n)] for i in range(n)]

def peval(p):
    a = [[0]*n for _ in range(n)]
    for bit in reversed(range(p.bit_length())):
        a = mul(a,D)
        if (p>>bit)&1:
            a = [[a[i][j]^I[i][j] for j in range(n)] for i in range(n)]
    return a

ps = [0b10,0b11,0b111,0b10011]
vals = [(rank(peval(p)),rank(mul(peval(p),peval(p)))) for p in ps]
assert vals == [(14,14),(14,14),(12,12),(8,8)]
# The four irreducibles have stabilized kernel dimensions 2,2,4,8,
# summing to 16. Thus their primary spaces are semisimple and exhaust
# the space. Verify the binary root directly as well.
D2 = mul(D,D)
D4 = mul(D2,D2)
R = mul(D4,D4)
assert mul(R,R) == D
assert all(R[i][j] == R[j][i] for i in range(n) for j in range(n))
assert all(R[i][i] == 0 and sum(R[i])%2 == 0 for i in range(n))

# This fixture additionally fails the existing rational Gram criterion.
# Exact positive leading pivots diagonalize M=L+J over Q.
M = [[L[i][j]+1 for j in range(n)] for i in range(n)]
pivs = [1] + [bareiss([row[:k] for row in M[:k]]) for k in range(1,n+1)]
assert all(p > 0 for p in pivs)
d = [Fraction(pivs[i+1],pivs[i]) for i in range(n)]

def strip(a,p):
    v = 0
    while a % p == 0:
        a //= p
        v += 1
    return v,a

def unit(a,p):
    u,v = strip(a.numerator,p),strip(a.denominator,p)
    m = 8 if p==2 else p
    return u[0]-v[0],(u[1]*pow(v[1],-1,m))%m

def sign(e):
    return -1 if e%2 else 1

def hilbert(a,b,p):
    alpha,u = unit(a,p)
    beta,v = unit(b,p)
    if p==2:
        return sign(((u-1)//2)*((v-1)//2)
                    +alpha*((v*v-1)//8)+beta*((u*u-1)//8))
    Lu = 1 if pow(u,(p-1)//2,p)==1 else -1
    Lv = 1 if pow(v,(p-1)//2,p)==1 else -1
    return sign(alpha*beta*((p-1)//2)) * (Lu if beta%2 else 1) * (Lv if alpha%2 else 1)

def hasse(p):
    c=1
    for i in range(n):
        for j in range(i+1,n):
            c *= hilbert(d[i],d[j],p)
    return c

assert hasse(2) == -1 and hasse(7) == -1
print({"tau":tau, "Fprime":f1, "residue_mod16":(f1-tau)%16,
       "binary_primary_ranks":vals, "explicit_binary_root": True,
       "gram_hasse_p2":hasse(2),"gram_hasse_p7":hasse(7)})

