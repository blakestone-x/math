from fractions import Fraction as F
def coslo(x):return 1-x*x/2+x**4/24-x**6/720
for D, f, g, z in [(F(10745,10000),F(968,1000),F(537,1000),F(263,1000)),(F(10673,10000),F(866,1000),F(511,1000),F(251,1000))]:
 assert f*f <= (F(15,16) if D==F(10745,10000) else F(3,4))
 assert D*D<1+2*f/13+F(1,169)
 assert coslo(g)>(3-D*D)/(2*D)
 assert 1-1/D>z*z
 print(D, "guards pass")
D=F(10673,10000)
assert F(1,4)>D*(D-1)
assert F(1,2)/D+2*(D-1)>F(603,1000)
assert 4*(F(537,1000)+F(263,1000))>F(22,7)
assert 4*F(511,1000)+2*F(251,1000)+F(603,1000)>F(22,7)
