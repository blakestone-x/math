"""Outward integer bounds on the scalar wall constant. Standard Python verifier.
NumPy generates a candidate; passing its integer list bypasses generation.
Use assertions enabled. The computed enclosure uses integer operations only.
"""
from math import isqrt
import sys
P=12
D=1<<P
S=10**20
Q=10**36
def mesh():
    return [1]*D+[1<<j for j in range(16) for i in range(D)]
def candidate(dx):
    import numpy as np
    h=np.array(dx)/D
    x=np.r_[0,h.cumsum()]
    def rev(a):return np.cumsum(a[::-1])[::-1]
    g=1/(1+x[:-1])
    for _ in range(75):
        g/=np.sqrt(sum_array(g*g*h))
        v=np.cumsum(g*h)
        f=np.r_[0,np.cumsum(h*(v-.5*h*g))]
        w=h*f[1:]/(1+f[:-1]**2/2)**2
        a=rev(w*(x[:-1]+.5*h))-x[:-1]*rev(w)
        g=.7*g+.3*a/np.sqrt(sum_array(a*a*h))
    return [max(1,round(float(z)*S)) for z in g]
def sum_array(a):return a.sum()
def up(a,b):return (a+b-1)//b
def certify(dx,g):
    if len(dx)!=len(g) or min(g)<=0:raise ValueError("bad witness")
    cost=sum(h*y*y for h,y in zip(dx,g))
    # Normalize downward, to make the rigorous upper bound feasible.
    den=max(S,1+isqrt(cost//D))
    if cost>D*den**2:raise ArithmeticError()
    F=2*den*D**2
    # On each cell integrate constant curvature exactly. Store f as f/F,
    # slope as v/(den*D), and position as x/D.
    f=v=x=0
    U=L=0
    coeff=[]
    for h,y in zip(dx,g):
        n=f+2*h*v+h*h*y
        a=2*F**2+f*f
        b=2*F**2+n*n
        U+=up(Q*h*2*F**2,D*a)
        L+=Q*h*4*F**2*(F**2+n*n)//(D*b*b)
        # f(t)/(2(1+f(t)^2/2)^2) <= n/F divided by left denominator
        coeff.append(up(Q*2*n*F**3,a*a))
        f=n
        v+=h*y
        x+=h
    # Linear extension beyond the final gridpoint, bounded by 2/f(t)^2.
    U+=up(Q*2*F*den*D,f*v)
    mass=moment=loss=0
    for i in reversed(range(len(dx))):
        h=dx[i]
        moment+=2*h*mass+h*h*coeff[i]
        mass+=h*coeff[i]
        loss=max(loss,up(moment*den,2*D*D*g[i]))
    if L<=loss:raise ArithmeticError("nonpositive lower bound")
    return L-loss,U
def main():
    dx=mesh()
    if len(sys.argv)>1:
        g=[int(z) for z in open(sys.argv[1])]
    else:
        g=candidate(dx)
        with open('J-witness.txt','w') as fp:
            fp.writelines(str(z)+'\n' for z in g)
    lo,hi=certify(dx,g)
    print("cells",len(dx),"T",sum(dx)//D)
    print("lower numerator",lo,"upper numerator",hi,"denominator",Q)
    print("outward interval in millionths", lo*10**6//Q,up(hi*10**6,Q))
    print("relative width, estimate", (hi-lo)/lo)
if __name__=='__main__':main()
