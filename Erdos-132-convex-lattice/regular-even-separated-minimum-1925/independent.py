from fractions import Fraction as F

for C,w in [(".707",".583"),(".866",".5355"),(".923",".520")]:
    c,t=F(C),F(w)
    assert t*t+c*t>F(3,4)

def sine_bound(t,s):
    assert 1-1/((2*t)**2)<s*s

sine_bound(F(".520"),F(".275"))
assert F(10)/(16*(1+F(".923")))<F(".33")
assert F(".33")/(4*(1-F(".520")))<F(".172")
assert F(".275")+F(".172")<F(1,2)

assert F(".5355")/2<F(".268")
assert 6*F(".071")/(4*(1-F(".5355")))<F(".230")
assert F(".268")+F(".230")<F(1,2)
sine_bound(F(".5355"),F(".36"))
assert 8-4*F("1.732")<F("1.036")**2
assert 6*F(".036")/(4*(1-F(".5355")))<F(".117")
assert F(".36")+F(".117")<F(1,2)

sine_bound(F(".583"),F(".52"))
assert 1/(2*F(".583"))>F(".85")
assert F(".166")/(1-F(".583"))<F(".4")
assert 1-F(".4")**2>F(".91")**2
assert F(".85")*F(".91")-F(".52")*F(".4")>F(1,2)
assert F("1.332")**2<3
print("PASS: rational radius, support-normal, and angular margins")
