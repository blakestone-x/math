"""Exact finite arithmetic diagnostic, not the geometric or maximality proof."""
from fractions import Fraction as F
from itertools import combinations
rows = [(6,-5,F(-4),-3),(4,5,F(2),-1),(6,-3,F(3),5)]
delta=F(1,100)
eps=F(1,10**6)
def pair(x,y):
    a,b,p,w=x
    A,B,P,W=y
    return -(a+A)*(p+P)+(w-W)*(B-b)
assert [pair(x,y) for x,y in combinations(rows,2)] == [0,-4,-2]
rows_s=rows.copy()
a,b,p,w=rows_s[1]
rows_s[1]=(a,b,p+delta,w)
vals=[pair(x,y) for x,y in combinations(rows_s,2)]
assert vals==[-10*delta,-4,-2-10*delta]
assert max(vals)+5400*eps<0
def coeff(row,same):
    a,b,p,w=row
    return (1,p-a if same else a-p,w-b,-a*p-b*w)
trip=[coeff(row,i==0) for i,row in enumerate(rows)]
assert trip==[(1,-10,2,9),(1,2,-6,-3),(1,3,8,-3)]
def combine(c):
    return tuple(sum(w*r[j] for w,r in zip((2,2,1),c)) for j in range(4))
assert combine(trip)==(5,-13,0,9)
assert F(9)-F(13)**2/20==F(11,20)
assert coeff(rows[0],False)==(1,10,2,9)
assert 6**2+5**2+4**2+3**2==86
assert 16*21/F(2*4)==42
assert 16*21*16/2==2688
assert 30+2688==2718
assert 4*(3+16*42)==2700
assert 2718+2700<6000
assert 8-6000*eps>0
smooth=[coeff(row,i==0) for i,row in enumerate(rows_s)]
assert combine(smooth)==(5,-13-2*delta,0,9-8*delta)
margin=F(9)-8*delta-(13+2*delta)**2/20
assert margin==F(22199,50000)
assert margin-18000*eps==F(21299,50000)>0
print("Tripod pair sums: 0, -4, -2")
print("Tripod quadratic lower margin: 11/20")
print("Smooth proxy pair sums:", *vals)
print("Smooth monotonicity error:", 5400*eps)
print("Smooth explicit quadratic lower margin:", margin-18000*eps)
print("Exact arithmetic diagnostic: PASS")
