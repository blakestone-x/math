"""Differentiate the polygon of junctions and the circular segments independently."""
import sympy as s
F=s.Rational
h=F(1,2)
rt=s.sqrt(3)
x=s.symbols("x",real=True)
v=s.Matrix
def rot(w):
    return v([-w[1], w[0]])
def det(a,b):
    return a[0]*b[1]-a[1]*b[0]
def simp(z):
    return s.factor(s.expand(z))
def zero(z):
    assert simp(z)==0, simp(z)
def solve(a,b,c,d):
    return (-c*rot(b)+d*rot(a))/det(a,b)

def calc(pair):
    P={'i':v([0,0]),'j':v([1,0]),'a':v([h,h*rt])}
    if pair:
        P.update(l=v([-h,h*rt]),b=v([3*h,h*rt]),k=v([2,0]))
        joins=['aij','lia','bja','kjb']
        runs={'i':'jal','j':'kbai'} # ccw
    else:
        P.update(e=v([h,-h*rt]))
        joins=['aij','eij']
        runs={'i':'eja','j':'aie','a':'ij','e':'ji'}
    D={q:(1+2*x if (pair and q=='a') else s.S.One) for q in P}
    rho={q:s.Symbol('r'+q) for q in P}
    V={'i':v([0,0]),'j':v([h*(rho['i']+rho['j']),0])}
    for q,l,r in joins:
        def rhs(p):
            return (P[q]-P[p]).dot(V[p])+h*(rho[q]+rho[p]+(rho[q]-rho[p])*(D[q]-D[p]))
        V[q]=solve(P[q]-P[l],P[q]-P[r],rhs(l),rhs(r)).applyfunc(simp)
    def E(q,Z):
        d=Z-P[q]
        return h*(d.dot(d)+D[q])*rho[q]+d.dot(V[q])
    def mark(u,l,r):
        if l==None or r==None:
            o=l or r
            Z=h*(P[u]+P[o])+(1 if r==None else -1)*h*rt*rot(P[o]-P[u])
            vel=solve(Z-P[u],Z-P[o],E(u,Z),E(o,Z))
        else:
            def rhs(q):
                return h*((P[q]-P[u]).dot(P[q]-P[u])+D[u]-D[q])
            Z=P[u]+solve(P[l]-P[u],P[r]-P[u],rhs(l),rhs(r))
            vel=solve(P[l]-P[u],P[r]-P[u],E(u,Z)-E(l,Z),E(u,Z)-E(r,Z))
        return Z.applyfunc(simp),vel.applyfunc(simp)
    def one(u):
        adj=runs[u]
        marks=[mark(u,l,r) for l,r in zip([None]+list(adj),list(adj)+[None])]
        poly=0
        for (q,dq),(w,dw) in zip(marks,marks[1:]+marks[:1]):
            poly+=h*(det(q,dw)+det(dq,w))
        # Derivative of signed arc segments. k*d^3/12 to first order.
        omega=(5-len(adj))*s.pi/3
        inner=0
        domega=0
        for j,t in enumerate(adj):
            dz=marks[j+1][0]-marks[j][0]
            length=simp(dz.dot(rot(P[t]-P[u])))
            zero(length**2-dz.dot(dz))
            assert length.subs(x,F(1,4))>0
            inner+=(rho[t]-rho[u])*length**3/12
            domega-=(rho[t]-rho[u])*length
        outer=rho[u]*(omega-s.sin(omega))+h*(1-s.cos(omega))*domega
        return s.expand(rt*(poly+inner+outer))
    vals={u:one(u) for u in runs}
    if pair:
        z=4*x**3-30*x**2-33*x
        expected={'i':(z+59)/9+2*s.pi*rt/3,
                  'j':-(z+70)/9-s.pi*rt/3,
                  'a':0,'l':-2*(x-1)**2*(4*x+5)/9,
                  'b':(2*x-1)*(8*x*x-2*x-13)/18,'k':F(10,9)}
        for q,c in expected.items():
            zero((vals['i']-vals['j']).coeff(rho[q])-c)
        print("Six-junction-site slope identity: PASS for symbolic x")
    else:
        delta=h*(vals['a']+vals['e']-vals['i']-vals['j'])
        K=s.pi*rt+F(58,9)
        for q in 'ijae':
            expected=K/2 if q in 'ae' else s.pi*rt/6-F(1,4)-K/2
            zero(delta.coeff(rho[q])-expected)
            zero(sum(vals[q].coeff(rho[k]) for k in 'ae')-(s.pi*rt+F(38,9) if q in 'ae' else -F(20,9)))
        print("Four-site box gradients and ear/spine response: PASS")
calc(True)
calc(False)
r=s.symbols('r',positive=True)
a=s.sqrt(r*r-r+F(3,4))
T=r*r-r+1
u=(2-r-2*rt*a*r)/(4*T)
v1=(2*(2-r)*a+rt*r)/(4*T)
w=(3-r)/(4*a+2*rt*r)
for eq in [u*u+v1*v1-1,(u-h)**2+(v1-a)**2-r*r,
           (w-a)**2-r*r-r*(w*w-F(3,4))]:
    assert s.simplify(eq)==0
print("Rhombus two circle equations and interior seam: PASS")
