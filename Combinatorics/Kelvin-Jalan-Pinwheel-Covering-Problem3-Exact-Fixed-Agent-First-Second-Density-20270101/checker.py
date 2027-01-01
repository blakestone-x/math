from fractions import Fraction as F
S=lambda k:sum((F(1,2**j+1) for j in range(k)),F(0))
C=lambda q:S(q-1)+F(1,2**(q-1))
H=lambda s:sum((F(1,j) for j in range(3,s+3)),F(0))
der=sum((F(4*(2**j-2),(2**j+1)**2) for j in range(2,7)),F(0))
assert der==F(156206168,159563547)<1
print('derivative endpoint sum:',der)
for s in range(1,8):
    print('S',s,S(s))
assert F(1,3)<S(1) and F(2,3)<S(2) and F(1)<S(3)
for s in (4,5,6):
    e=S(s)-max(H(s),C(s-1))
    assert e>F(1,4**(s-1)) and e*2**s>F(1,4)
    print('s,H,C,epsilon:',s,H(s),C(s-1),e)
e7=S(7)-C(6)
assert C(6)==F(30221,24480) and e7==F(991,68640)
assert e7>F(1,4**6) and e7*2**7>F(1,4)
assert F(1,6)*4>F(1,4) and F(1,30)*8>F(1,4)
print('C(6), epsilon_7:',C(6),e7)
# Supplemental exact grid, not used to prove continuum inequalities.
checks=0
for r in range(31):
    t=F(1,2**r)
    for s in range(1,21):
        R=(2+t)*sum((1/(F(2**j)+t) for j in range(s)),F(0))
        assert R>=3*S(min(s,7))
        checks+=1
print('dyadic R_s grid checks:', checks)
print('PASS')
