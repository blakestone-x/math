"""Supplementary rational guards and hinge orders. Use python3 -IB verify.py."""
from fractions import Fraction as F
from itertools import product
from math import factorial


if not __debug__:
    raise RuntimeError('Assertions required')


def lower_cos(x):
    assert 0 <= x <= 1
    return sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(4))


def scale(D,t,g):
    assert lower_cos(t) > (D+1)/(2*D)
    assert lower_cos(g) > (3-D*D)/(2*D)
    return 4*t+2*g


U=F(22,7)
R,P,C,Z=map(F,['1.18','1.156','1.14','1.155'])
assert scale(R,F('.39'),F('.82')) > U
assert (R + 2*F('.18'))**2 < 3
assert scale(P,F('.369'),F('.767'))+(P-1)/P>U
assert P*P-1<F('.337')
assert (P+2*F('.18'))**2<3
assert P*P-1 < F('.18')**2+F('1.732')*F('.18')
assert F('1.732')**2 < 3
assert F('1.414')**2 < 2
assert scale(C,F('.352'),F('.728'))+2*(F('1.414')-1)*F('.352')>U
assert C*C-1<F('.30')
assert C*C-1 < F(1,36)+F('1.732')/6
assert scale(Z,F('.368'),F('.765'))+1/(6*P)>U
D0=F('1.145')
assert (D0**2-1-F(1,36))**2 < F(1,12)
assert lower_cos(F('.74')) > (3-D0**2)/(2*D0)
assert lower_cos(F('.345')) > (Z**2-1+F(1,36))*3/Z
assert 1-1/(4*Z**2)<F('.902')**2
assert D0**2-1>2*Z*F('.902')*F('.149')
assert 2*(F('.69')+F('.149')+F('.74'))>U
print('Turn bounds, forced short level and strict 1/6 guards: pass')

assert F('.619')**2+F('.619')>1
assert 1-F('.619')**2/4>F('.95')**2
assert F('.30')/(1+F('.30'))/F('.90')<F('.26')
assert F(35,36)/C**2>F('.74')
assert F(4,3)*(C-1)/(C+1)<F('.10')
assert F(4,3)<(1+1/C)**2
assert 1/(4*F('.95')**2) < F('.74')**2
assert F('.74')**3>F('.26')
assert F('.74')*(1-F('.26')-F('.1'))>F('.1')
print('Central split guards: pass')

p=F('.337')
for r,s in [(F('.70'),F('.456')),(F('.88'),F('.40'))]:
    assert (1/(2*r)+p)**2 < 4*(1+p)*s**2
    assert 1-s**2 > (F('.88') if r==F('.70') else F('.91'))**2
assert 1/(2*F('.91')) < F('.55')
assert F('.53')**2*(4-F('.55')**2)>1
assert 1-2*F('.53')*F('.40')>F('.57')
assert F('.53')*(1+2*F('.40'))<1
assert 4*F('.57')*F('.91')**2>1
assert (P**2-1)*(2+1/P)<1
assert (F(35,36)/P)**2>2*p
assert 1/(12*F('.91'))<F('.10')
print('Terminal split guards: pass')

# The retained turn word is (s,a,b,c) for the terminal split
# and (a,s,b,c) for the central one, where s = u+v.
# Only s > max(u,v) and monotonicity of the actual hinge pairs are used.
for split in ('terminal','central'):
    labels=set()
    for u,v,s,a,b,c in product(range(6),repeat=6):
        levels={u,v,s,a,b,c}
        if levels!=set(range(len(levels))) or s<=max(u,v):
            continue
        if split=='terminal':
            turns=s,a,b,c
            hinges=(v,a),(a,b),(b,c)
        else:
            turns=a,s,b,c
            hinges=(a,u),(v,b),(b,c)
        H=[sorted(q) for q in hinges]
        for j in (3,4):
            for omit in (range(4) if j==3 else [-1]):
                chosen={q for k,q in enumerate(turns) if k!=omit}
                if len(chosen)!=1:
                    continue
                x=next(iter(chosen))
                if split=='central' and j==3 and turns[omit]>=x:
                    continue
                for missing in ([-1] if j==3 else range(-1,3)):
                    if any(A[0]<=B[0] and A[1]<=B[1]
                           and (A!=B or r==missing)
                           for r,A in enumerate(H) for k,B in enumerate(H)
                           if k!=missing):
                        continue
                    if split=='terminal':
                        assert j==3 and missing==-1 and v==b and a==c==x
                        assert omit in (0,2)
                        assert (b==x and omit==0) or (b<x and omit==2)
                        labels.add('constant' if b==x else 'alternating')
                    else:
                        assert a==s==b==x and u==v
                        assert omit in (-1,3)
                        labels.add('bisected')
    print(split,'survivors:',sorted(labels))
    assert len(labels)==(2 if split=='terminal' else 1)
