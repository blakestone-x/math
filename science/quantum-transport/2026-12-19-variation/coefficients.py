"""Numerical diagnostic of the gamma-to-two asymptotics. Requires mpmath."""
from examples import mp,D,L,f
def diagnostic(r):
    r=mp.mpf(r)
    s=1-r
    def fun(v,c):
        m=(s/c-1)/(1+r)
        alpha=s/c
        beta=1+(alpha-1)/r
        j=c*(D(alpha*v)-r*r*D(beta*v))
        g=c*(1-r*r)*(m*v*L(v)-D(v))
        return g+j,j
    def derivative(i,v,c,multi):
        return mp.diff(lambda z,p:fun(z,p)[i],(v,c),multi)
    def equation(v,c):
        F,J=fun(v,c)
        return derivative(0,v,c,(1,0)),F/2-J
    v,c=mp.findroot(equation,(2.1,s/(1+(1+r)*.58)))
    A=-derivative(0,v,c,(2,0))
    C=-derivative(0,v,c,(1,1))
    H=derivative(0,v,c,(0,2))
    k=-derivative(1,v,c,(1,0))/A
    lam=derivative(1,v,c,(0,1))-derivative(0,v,c,(0,1))/2+C*k
    h=A*k*k
    p=lam*lam/(H+C*C/A)
    print(' '.join(mp.nstr(t,11)for t in (r,v,c,k,lam,h,p,min(h,p)/8)))
    return A,C,H,k,lam
if __name__=='__main__':
    print('r v c kappa Lambda first second midpoint')
    for r in ['.1','.5','.9']:
        diagnostic(r)
