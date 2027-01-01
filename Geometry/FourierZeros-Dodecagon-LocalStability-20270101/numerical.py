"""Optional high-precision cross-check using triangle integrals, finite
differences and diagonalization. The proof only needs check.py."""
import mpmath as m
m.mp.dps=105
cs=m.cos
sn=m.sin
pi=m.pi
V=[t for j in range(6) for t in (cs(j*pi/6),sn(j*pi/6))]
W=[t for x,y in zip(V[::2],V[1::2])for t in (-y,x)]
def F(z,k):
    a=z[12]
    u,v=cs(a),sn(a)
    x=z[:12]+[-z[0],-z[1]]
    d=[x[i]*x[i+3]-x[i+1]*x[i+2] for i in range(0,12,2)]
    t=k*m.sqrt(pi/sum(d))
    yy=[t*(x[i]*u+x[i+1]*v) for i in range(0,14,2)]
    def q(y):
        return 2*sn(y/2)**2/y if y else 0
    def diff(r,s):
        if abs(r-s)<m.mpf('1e-63'):
            y=(r+s)/2
            return (sn(y)-q(y))/y if y else m.mpf('0.5')
        return (q(r)-q(s))/(r-s)
    return 2*sum(c*diff(r,s) for c,r,s in zip(d,yy,yy[1:]))*pi/sum(d)
k=m.findroot(lambda t:F(V+[pi/12],t),(3.7,3.9))
print("First normal root near 3.83",m.nstr(k,60))
assert m.floor(k*10**48)==3831712243963647954070004891209693730744409640128
h=m.mpf('1e-17')
def dd(z):
    def offset(i,si,j=0,sj=0):
        y=z[:]
        y[i]+=si*h
        y[j]+=sj*h
        return F(y,k)
    L=m.matrix(1,12)
    T=m.matrix(13)
    for i in range(13):
        if i<12:
            L[i]=(offset(i,1)-offset(i,-1))/(2*h)
        for j in range(i+1):
            T[i,j]=T[j,i]=(offset(i,1,j,1)-offset(i,-1,j,1)-offset(i,1,j,-1)+offset(i,-1,j,-1))/(4*h*h)
    return L,T
H=m.matrix(12)
L2=m.matrix(12)
scale=lambda v:m.matrix(v)*m.matrix(v).T
for j in range(6):
    L,T=dd(V+[(2*j+1)*pi/12])
    assert m.mpf('.00005024')<T[12,12]<m.mpf('.00005025')
    H+=(T[:12,:12]-T[:12,12]*T[:12,12].T/T[12,12])/6
    L2+=L.T*L
print('Curvature',m.nstr(T[12,12],23))
A=L2+scale(V)+scale(W)
D,Q=m.eigsy(A)
r=sum(abs(z)<m.mpf('1e-24') for z in D)
U=Q[:,:r]
roots=list(m.eigsy(U.T*H*U,eigvals_only=True))
least=min(m.eigsy(-H+100000*L2+scale(V)+scale(W)-m.eye(12)/1000,eigvals_only=True))
print('Projected dimension',r,'eigenvalues',*[m.nstr(v,13) for v in roots])
print('Penalty matrix least eigenvalue',m.nstr(least,20))
assert max(roots)<-m.mpf('0.001') and least>0
print("Independent numerical check passed")

