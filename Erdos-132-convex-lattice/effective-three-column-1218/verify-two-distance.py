from fractions import Fraction as F
J=10000
q=10**49
n=10**5357
h=F(1,10000*J)
assert max(10*J*J,12*J/h)<=q
assert max(128,2**64*q**8,2**864*q**104)<n
assert n>2*J*J+2 and 2*J<=h*n/2
assert (J-1)*(F(1,3)-h-8*J*h)>3320
assert 2400*(2*(F(2,3)+h)+F(288*J,n))<3210
assert F(144,10)<15
bad=F(72*16*8196*J**11,q)
assert bad==F(9441792,100000)
assert bad<95
assert 15+3210+95==3320
print("PASS: n >= 10^5357; bad-cell coefficient",bad)
