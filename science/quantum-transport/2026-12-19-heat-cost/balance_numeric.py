"""Independent numerical integration of perturbed ideal moments. Requires mpmath."""
import mpmath as m
from pathlib import Path
m.mp.dps=55
root=Path(__file__).with_name('root.txt')
if not root.exists():root=root.parent.parent/'2026-12-19-local'/'root.txt'
v,a,b,d,e,A,B,C,D,L,z,t=map(m.mpf,root.read_text().split())
x=[(C-v*(1-2*L))/(-L-D),(d-v)/(m.mpf('.5')-e),-A/B,(v-a)/(b-1),z,(a-d)/(e-b),(A-C)/(D-B),t]
# Explicit nine consecutive routing patterns. Order H,A,B,C.
routes=[[(0,2),(1,3)],[(1,3)],[(0,2),(1,3)],[(0,2)],[(0,2),(1,3)],[(0,3)],[(0,3),(2,1)],[(0,3)],[(0,2),(1,3)]]
def current(u,k):
    f=[1/(1+m.exp(y)) for y in (v+u/2,a+b*u,d+e*u,v+u)]
    h=[m.mpf(0)]*4
    for i,j in routes[k]:
        h[i]+=f[i]-f[j]
        h[j]+=f[j]-f[i]
    return [h[1],u*h[1],h[2],u*h[2],(2*v+u)*h[0]]
eps=m.mpf('1e-17')
J=m.matrix(5,8)
for j,p in enumerate(x):
    for i in range(5):
        J[i,j]=m.quad(lambda u:current(u,j)[i]-current(u,j+1)[i],[p-eps,p+eps])/(2*eps)
minor=m.matrix([[J[i,j] for j in (0,2,4,6,7)]for i in range(5)])
print('Centered interval determinant',m.nstr(m.det(minor),23))
print('Inverse max row sum',m.nstr(m.mnorm(minor**-1,m.inf),17))
print('Largest omitted-column magnitude',m.nstr(max(abs(J[i,j]) for i in range(5)for j in [1,3,5]),6))
