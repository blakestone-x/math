from fractions import Fraction as F
Q=F
def f(z):return z-z**3/6+z**5/120
assert f(Q('.149'))**2<1/(16*Q('1.30')*Q('2.167'))
assert f(Q('.2265'))**2 < min(1/(4*Q('2.167')**2), (1-Q('.527')**2)/(4*Q('2.167')*Q('1.641')))
assert Q('1.640')**2<Q('2.69')<Q('1.641')**2
assert Q('1.73205')**2<3<Q('1.73206')**2
x,y=Q('1.515'),Q('1.516')
assert x**4-(1+Q('1.73205'))*x**2+1<0
assert y**4-(1+Q('1.73206'))*y**2+1>0
assert y*y<Q('2.30')
assert x*x-Q('.25')>((Q('1.95')**2-1)/2)**2
assert 4-1/y**2 < Q('3.57') <Q('1.95')**2
assert f(Q('.335'))<1/(2*y)
assert Q('.4')**2*Q('2.3')**2 < 1-Q('.35')**2
assert Q('.335')**2*Q('1.516')*2 < 1-Q('.5')**2
assert Q('.3495')*18==Q('6.291')>Q('6.29')==14*Q('.335')+4*Q('.40')
assert Q('6.29')>Q(44,7)
print('Exact rational angular and polynomial guards PASS')
