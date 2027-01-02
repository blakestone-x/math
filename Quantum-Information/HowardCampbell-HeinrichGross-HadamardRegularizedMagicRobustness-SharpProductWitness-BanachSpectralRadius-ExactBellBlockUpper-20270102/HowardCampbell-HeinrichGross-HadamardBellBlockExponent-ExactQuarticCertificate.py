from fractions import Fraction as Q
sl = Q(1414213562373095,10**15)
sh = Q(1414213562373096,10**15)
assert sl*sl < 2 < sh*sh
L = Q(1647733515,10**9)
U = Q(1647733516,10**9)

def G(z,s):
    d = z-1/z
    b = 3*(z+1/z)+2*s*d-8
    assert b > 0
    return d*d+b*b-4

assert G(L,sh) < 0 < G(U,sl)
ul = Q(1283640726,10**9)
uh = Q(1283640727,10**9)
assert ul*ul < L < U < uh*uh
p2l,p2h = (3+2*sl)/8,(3+2*sh)/8
q2l,q2h = (3-2*sh)/8,(3-2*sl)/8
kl = 4*(1-p2h*U-q2h/L)
kh = 4*(1-p2l*L-q2l/U)
assert -1 < kl < kh < 0
assert Q(164,100) < L < U < Q(166,100)
assert p2l*Q(164,100) > 1
print("PASS: exact root and feasible complex character enclosure")
