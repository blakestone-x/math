from fractions import Fraction as F
q=F
D=q("1.109")
assert q(256,231)<D
assert (20*q(".28")**2/(1-q(".28")**2))**2<3
assert q("2.828")**2<8
for upper,r in ((".420",".280"),(".363",".297"),(".360",".2985")):
    z,r=q(upper),q(r)
    assert 4*z*z>2*r*r
    assert 4*z+2*r*r/z+4*r*(1+r*r/6)>q(22,7)
assert 1-(D*q(".42"))**2/4>q(".972")**2
assert q(".0972")/(1+q(".0972"))>q(".297")**2
assert 1-(D*q(".363"))**2/4>q(".979")**2
assert q(".0979")/(1+q(".0979"))>q(".2985")**2
assert (16*q(25,231))**2<3
print("strict occupied-wrap and turn bounds: PASS")
R=q(".2985")
assert 1-R*R/2+R**4/24<q(".956")
assert 1-q(".36")**2/2>q(".935")
assert R/2-(R/2)**3/6>q(".148")
assert q("2.058")/(8*D*D*q(".18")*q(".956"))>q("1.215")
assert 21/(8*q("1.0979")**2*q(".935"))<q("1.53")**2
assert q(".181")**2*(1-(q(".125")*q(".18"))**2)>q(".18")**2
assert q("1.003")**2*(1-(q(".125")/2)**2)>1
assert q("1.017")**2*(1-q(".18")**2)>1
assert 2*q("1.215")-2*q(".181")>2*q("1.003")
assert 2*q("1.53")*q("1.017")-2*q(".148")<3
assert 3*q(".174")-4*q(".174")**3>q(1,2)
print("strict support arc: two to three minimum sides, neither endpoint: PASS")
for n in (25,26):
    N=n-9
    assert (N-2)+3+8 == n
print("original supported-side and minimum-pair tally: PASS")
