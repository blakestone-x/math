from fractions import Fraction as Q
def partial(x, trig, n):
    from math import factorial
    s=Q(0)
    for j in range(n):
        m=2*j+(trig=='sin')
        s+=(-1)**j*x**m/factorial(m)
    return s
def trig(xl,xh,t):
    # sin increases, cos decreases on [0,10*pi/22]; alternating series.
    lo,hi=(xl,xh) if t=='sin' else (xh,xl)
    return partial(lo,t,8),partial(hi,t,9)
def atan_lh(d):
    x=Q(1,d); r=sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(12))
    return r,r+x**25/25
l,u=atan_lh(5); v,w=atan_lh(239)
al,ah=(16*l-4*w)/22,(16*u-4*v)/22
a1,a2=trig(2*al,2*ah,'cos')
Dl,Dh=1/(2*a2-1),1/(2*a1-1)
a1,a2=trig(al,ah,'cos')
Rl,Rh=Dl/(2*a2),Dh/(2*a1)
s1,s2=trig(al,ah,'sin')
# q=D*cos(a)-sqrt(1-D^2*sin(a)^2); verify explicit square-root squeeze
rootl,rooth=Q('0.9879'), Q('0.9880')
assert 0<rootl**2 <1-(Dh*s2)**2<1-(Dl*s1)**2<rooth**2
assert Dl*a1+rootl>Dh
ql,qh=Dl*a1-rooth,Dh*a2-rootl
assert 0<ql<qh<Rl
A=[(2*Rl*trig(2*k*al,2*k*ah,'sin')[0],2*Rh*trig(2*k*al,2*k*ah,'sin')[1]) for k in range(1,6)]
B=[(ql**2+4*Rl*(Rl-qh)*trig(2*k*al,2*k*ah,'sin')[0]**2,qh**2+4*Rh*(Rh-ql)*trig(2*k*al,2*k*ah,'sin')[1]**2) for k in range(6)]
A=[(l*l,h*h) for l,h in A]
def less(x,y): return x[1]<y[0]
order=[B[0],B[1],A[0],B[2],A[1],B[3],A[2],B[4],(Q(1),Q(1)),A[4]]
assert all(less(x,y) for x,y in zip(order,order[1:]))
s1,s2=trig(2*al,2*ah,'sin')
IL,IH=2*(Rl-qh)*s1,2*(Rh-ql)*s2
assert 0 < ql <= qh < IL < IH and IH**2 < B[1][0]
print("P10: exact eleven-label ordering, including the adjacent inner chord")
from itertools import combinations
pivots={6*j%11 for j in range(1,9)}
def independent(U): return all((a+1)%11 not in U for a in U)
assert pivots=={1,2,3,4,6,7,8,9}
assert any(independent(c) for c in combinations(pivots,4))
assert not any(independent(c) for c in combinations(pivots,5))
print("P10: five of the eight original internal pivots include cyclic neighbors")
for r in (9,10):
    rows=[c for c in combinations(range(1,r-1),6) if not any(set(range(j,j+4))<=set(c) for j in range(1,r-4))]
    holes=[tuple(j for j in range(1,r-1) if j not in c) for c in rows]
    if r==9: assert holes==[(4,)]
    else:
        assert len(holes)==10
        assert set(holes)=={(a,b) for a in range(1,5) for b in range(5,9) if b-a<=4}
    print("P"+str(r)+": saturation selector masks",len(holes))
