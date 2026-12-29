from fractions import Fraction as F
rows = [
 (2,"2.04","2.286",".582","3.7576","0",-16459),
 (3,"2.058","2.199",".582","3.7578","0",-4373),
 (4,"2.02","2.292",".575","3.758","0",-9743),
 (2,"2.04","2.286",".582","3.75706",".00036",-3123),
 (3,"2.058","2.199",".582","3.75706",".00051",-680),
 (4,"2.02","2.292",".575","3.75706",".00067",-7323),
]
for d,p,q,mu,s,T,L in rows:
    p,q,mu,s,T = map(F,(p,q,mu,s,T))
    def K(x,y):
        r = x+y
        a = x*y/(r-1)
        c = a*(1+(3-2*T)*(x-1)*(y-1)/(r-3))
        return c+(2*mu-s)*a+mu*mu-s*mu
    rho = (4*p*q/(p+q)**2)**d
    delta = K(p,p)*K(q,q)-rho*K(p,q)**2
    assert F(L,10**9)<delta<F(L+1,10**9)<0
eta = F(1,10**7)
assert 2*eta*(2+4*eta)<F(99,100)*F(1,1000)**2

print("Six exact determinant certificates and uniform eta inequality: PASS")
