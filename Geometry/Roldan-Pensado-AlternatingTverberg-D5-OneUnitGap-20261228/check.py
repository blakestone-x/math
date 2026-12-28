from fractions import Fraction as Q
P=[
[1656,-6865,-12796,7994,6956,-2165],
[2697,-10042,-26218,1600,14541,2698],
[12134,-66543,-15376,76534,938,-16923],
[-25578,-8813,73796,24714,-25906,-5865],
[-14990,76662,48620,-66360,-18454,8754],
[24081,15601,-68026,-44482,21925,13501]]
U=[-4786,-1938,-1346,-1040,-640,181,635,1302,1676,3626,4128]
G=['1234','56123','45612','345','61234','56123','456','12345','61234','561','2']
S=['++++--','+++-++','++-+++','--+++-','++++-+','+++-++','---+++','+++++-','++++-+','++--++','-+--++']
assert all(sum(row[j] for row in P)==0 for j in range(6))
assert U==sorted(set(U))
assert ''.join(G)==''.join(str(i%6+1) for i in range(44))
values=[]
for n,g,s in zip(U,G,S):
    u=Q(n,1000)
    v=[sum(a*u**k for k,a in enumerate(row)) for row in P]
    assert ''.join('+' if z>0 else '-' if z<0 else '0' for z in v)==s
    values.extend(v[int(c)-1] for c in g)
assert min(values)==Q(37529867445038377,1000000000000000)>37
assert S[7]=='+++++-'
print('exact 44-point witness; all assigned signs strict, 5-positive row')

