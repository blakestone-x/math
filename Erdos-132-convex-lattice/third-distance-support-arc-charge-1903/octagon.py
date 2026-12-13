"""Independent exact isolations for the octagon examples in 1903."""
from fractions import Fraction as F
q = lambda n: F(n, 100000)
a,b=q(141421),q(141422)         # sqrt(2)
c,C=q(92387),q(92389)            # cos(pi/8)
u,U=q(54118),q(54121)            # active radius
v,V=q(47830),q(47834)            # junction radius
w,W=1-U,1-u                     # single radius
s,S=q(38267),q(38270)            # cos(3pi/8)
assert a*a<2<b*b
assert c*c<(2+a)/4<(2+b)/4<C*C
assert s*s<(2-b)/4<(2-a)/4<S*S
assert 2*C*u<1<2*c*U
assert v*v+v+U*U<1<V*V+V+u*u
m=u*u+w*w+a*u*w                  # lower bound for M²
M=U*U+W*W+b*U*W
assert C*C<m<M<1
assert 1<4*u*u<4*U*U<1+m        # D²
bounds = {
   "subunit active chord": 2*U*U,
   "junction to active": U*U+V*V+2*U*V*S,
   "single to single": 4*W*W,
   "single to junction": W*W+V*V+2*W*V*C,
   "adjacent junctions": 2*V*V*(1-a/2),
   "origin to site": U*U,
   "two junctions, angular separation at most 3pi/4": 4*V*V*C*C,
}
assert all(z<m for z in bounds.values())
print("M² lies strictly between",m,"and",M)
for what,z in bounds.items():
    print(what, "has squared gap >",m-z)
for j,t in [(1,0),(2,1)]:
    for extra in [0,8,99]:
        A=8
        n=A+j+t+A+extra
        N=A+2*j+A+extra
        assert N==n+1
        assert (n>=2*A+j+t+A*(t>0)) == (not t or extra>=8)
print("PASS")
