from fractions import Fraction as F

assert (67 * 121)**2 < 3 * 4779**2
assert (1 + F(121, 4779))**2 < 2
assert 10 + 12 * 26 > 300
assert 10 + 12 * 27 > 325

A=F(7071,5000)
E=F(539,500)
P=F(22,7)
Q=F(5,64)
w=1-1/E
assert A*A<2
assert w*(6+4*A+(F(1,4)+A/3)*w)**2>P*P
assert 4*F(27,400)**2<3*Q*Q
for Dmin,Dmax,g,span in (
    (F(427,400),F(537,500),F(1,4),F(616231,2500000)),
    (F(537,500),E,F(131,500),F(29906261,312500000)),
):
    assert g*g<1-1/Dmin
    assert 0<E*(P-(6+4*A)*g)==span<1
    assert Q*Q*(1-span*span/4)>(Dmax-1)**2
print("exact angular and radial constants checked")
