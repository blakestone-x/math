"""Run every stage in order, checking all interfaces."""
from weighted import *
if not __debug__:
    raise SystemExit("Run without -O.")
def dominates(smaller,bigger):
    x,*rest=smaller
    y,*other=bigger
    assert len(x)==len(y) and len(rest)==len(other)
    for i,(c,d)in enumerate(zip(x+rest,y+other)):
        assert c.b<=d.b,(i,c,d)
        assert c.a>=0 and d.a>=0

def finish(s):
    x,T,W,l,h,P=s
    below(T,1082,10**9)
    below(W,12625,10**8)
    below(l,16,1000)
    below(h,3068,10**5)
    for v,n in zip(x[1:6],(72,353,485,618,2625)):
        below(v,n,10**6)
    M=1+(3-2*h)*W/(1-h)**2
    above(1/((1+l)*M.sqrt()),984,1000)
    below(1/(1-h),1032,1000)
    v=4*W/(1-h)**6
    below(v,61,100000)
    gap=I(518)/10**8
    below(k+gap,3831717424,10**9)
    slope=2*J(1)/k-gap-(k+gap)*v/4
    above(slope,209,1000)
    below(T-slope*gap,0)
    print("Squared radial variance at most",v)
    print("Lower bound on negative angular-mean slope",slope)
    print("At k plus 0.00000518, angular mean at most",T-slope*gap)
    print("Universal upper bound on first zero",k+gap)

if __name__=="__main__":
    root()
    u=localize()
    assert u[0]>=927000 and u[1]<=1153000 and u[2]<=3700
    s=refine()
    dominates(s,initial())
    t=tighten()
    finish(t)
    print("PASS")
