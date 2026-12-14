from fractions import Fraction as Q
def low_cos(x):
    return 1-x*x/2+x**4/24-x**6/720
D=Q(133,125)
t,g=Q(1229,5000),Q(1743,5000)
assert low_cos(t)>(D+1)/(2*D)
assert low_cos(g)>1/D
assert 10*t+2*g>Q(22,7)
assert Q(433,250)**2<3
assert D*D-1==Q(132096,10**6)<Q(1,169)+Q(433,250)/13
print("strict angular budget failed at D=133/125; w*(133/125)<1/13")
