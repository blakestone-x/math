"""Independent original occupancy/reversal roster and exact scalar guards."""
from fractions import Fraction as Q
from itertools import product


def reverse(s):
    return tuple(sorted(6-j for j in s))


roles = [(2,4),(1,3),(1,5),(1,3,5)]
assert all(t <= reverse(t) for t in roles)
assert set(roles[:3]) == {(2,4),(1,3),(1,5)}
assert reverse((1,5)) == (1,5)
assert reverse((0,6)) == (0,6) and reverse((1,5)) == (1,5)
assert reverse((0,5)) == (1,6)

classes = {1:{},2:{}}
for i,b,o,c,k in product((1,2),range(1,5),range(3),range(3),range(5)):
    e=c+k; J=b+o
    if e+J<8+i:
        continue
    if b==4:
        key='four'
    elif i==1 and e==6:
        key='saturated'
        if b==1:
            assert o==2
    elif b==3 and c==2:
        key='three both'
        assert o>=1
    elif b==3 and c==1:
        key='three one'
        assert o>=1 and k>=3 and (i==1 or k==4)
    elif b==3:
        assert i==1 and o==2 and k==4 and c==0
        key='alternate three'
    elif b==2 and c==2:
        assert o==2 and k>=3 and (i==1 or k==4)
        key='two both'
    else:
        assert (i,b,o,c,k)==(1,2,2,1,4)
        key='alternate two'
    classes[i][key]=classes[i].get(key,0)+1
assert set(classes[1])=={'four','saturated','three both','three one','alternate three','two both','alternate two'}
assert set(classes[2])=={'four','three both','three one','two both'}
for missing in range(-1,4):
    paint={0,1,2,3}-{missing}
    assert any({k for k in range(4) if k not in (h-1,h)}<=paint for h in range(5))
    assert {0,1}<=paint or {2,3}<=paint
print('original bare one-/two-pin occupancy and direction:', sorted(classes[1].items()), sorted(classes[2].items()))

high=[(u,i,8+u+i) for u in range(6) for i in (4,5) if u+i<=5]
assert high==[(0,4,12),(0,5,13),(1,4,13)]
r3=Q('1.732')
assert r3*r3<3 and Q('1.194')+2*Q('.219')<r3
D=Q('1.194')
assert (D*D-1)/(2*D)<Q('.179')
x=Q('.18'); assert x-x**3/6>Q('.179')
x=Q('.9'); assert x-x**3/6+x**5/120<Q(500,597)
for n in (21,22):
    assert 6+10*(n+1)>n*(n-1)//2
print('original short high-pin scores, saturated angular and order-21/22 palette guards: pass')
