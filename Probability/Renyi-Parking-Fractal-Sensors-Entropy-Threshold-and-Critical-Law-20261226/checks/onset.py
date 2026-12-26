"""High-precision numerical check of the two overshoot bounds, fair digits."""
from decimal import Decimal as D, getcontext
getcontext().prec = 65
step = D(2).ln()/4
variance = 3*step**2
print("delta root lower/prediction upper/prediction")
for e in (2,3,4,6,8,10,12):
    delta = D(10)**(-e)
    u = -delta.ln()
    def mgf(t):
        return (3*((step-delta)*t).exp()+((-3*step-delta)*t).exp())/4
    pred = 2*delta/variance
    a, b = pred/4, pred*4
    assert mgf(a)<1<mgf(b)
    for k in range(104):
        t = (a+b)/2
        if mgf(t)>1: b=t
        else: a=t
    lo = (1-(-a*u).exp())/(pred*u)
    hi = (1-(-b*(u+step)).exp())/(pred*u)
    print(f"{delta:.0E} {a:.11E} {lo:.10f} {hi:.10f}")
