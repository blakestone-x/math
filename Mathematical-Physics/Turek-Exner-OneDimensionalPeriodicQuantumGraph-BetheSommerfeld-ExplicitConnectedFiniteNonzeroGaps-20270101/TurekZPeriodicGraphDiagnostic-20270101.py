import mpmath as mp
mp.mp.dps=65
A=mp.mpf(10)**11
tau=(mp.sqrt(5)-1)/2
H=A+tau
gamma=1+1/H
alpha=mp.mpf(10)**-6
beta=alpha/4
lengths=[mp.mpf(1),gamma,2+3*gamma]
K=20*H+10
C=mp.matrix([[alpha if i==j else beta for j in range(3)] for i in range(3)])
def test(k):
    D=mp.diag([mp.sin(k*a) for a in lengths])
    M=mp.diag([mp.cos(k*a) for a in lengths])+D*C/(2*k)
    vals=mp.eig(M,left=False,right=False)
    disks=[(M[i,i],sum(abs(M[i,j]) for j in range(3) if j!=i)) for i in range(3)]
    return vals,disks
k0=mp.pi/2
ks=mp.pi+alpha/(1000*mp.pi)
v0,d0=test(k0)
vs,ds=test(ks)
assert all(abs(c)+r<1 for c,r in d0)
assert all(c+r<-1 for c,r in ds)
print("gamma-1:",mp.nstr(gamma-1,16))
print("k0 allowed max disk distance from origin:",mp.nstr(max(abs(c)+r for c,r in d0),16))
print("k* forbidden margin past -1:",mp.nstr(min(-1-c-r for c,r in ds),16))
print("k* eigenvalues minus (-1):",[mp.nstr(v+1,16) for v in vs])
print("K high-energy threshold:",mp.nstr(K,20))
print("C eigenvalues:",[mp.nstr(x,8) for x in mp.eigsy(C,eigvals_only=True)])
