"""Produce the TikZ data in the manuscript using only elementary formulas."""
import math

def curve(name, xs, f):
    print("\\def\\"+name+"{")
    for j,x in enumerate(xs):
        print(f"({x:.5f},{f(x):.6f})",end="\n" if j%5==4 else "")
    print("}")

def Phi(x): return math.erfc(-x/math.sqrt(2))/2
for name,k in (("ProfileDown",-1),("ProfileCenter",0),("ProfileUp",1)):
    def prob(x):
        return Phi(x+k)-math.exp(-2*k*x)*Phi(k-x)
    curve(name, [i/32 for i in range(113)],prob)

# w = n log(B P), p = 0.36, confidence 0.05.
p=.36
A=-math.log(1-3*p*(1-p))
C=-math.log(p*(1-p))
u=.05/.95
alpha=(C-A)/(2*A)
t=math.log(alpha*(1+u)/(u*(1+alpha)))
def cost(w,v):
    return C*(1-v)+v*A+2*A*(math.log1p(-u*math.expm1(-w*v))/w if w else u*v)
def v(w):
    return min(1,t/(-w)) if w<0 else 1
curve("OptimalCost", [i/40 for i in range(-160,161)], lambda w: cost(w,v(w)))
curve("PureCost", [i/40 for i in range(-63,161)],lambda w: cost(w,1))
