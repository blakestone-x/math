"""Numerical balancing of trial dual weights. Not used in verification."""
import gen
from gen import np
from verify import F,leg,lin,mul,diff,lcm
import json

def adjust(d,fit_shares=False):
    p=d['p'];ms=d['ks'];scale=d['scale'];z=d['mesh'];n=len(z)-1;D=2*z[-1]
    L=lcm(*range(1,p+1))**2
    P=[leg(i,p) for i in range(p+1)]
    T=[a+[0]*(p-3) for a in ([1,0,-3,2],[0,1,-2,1],[0,0,3,-2],[0,0,-1,1])]
    A=[[v*L for v in t] for t in T]+[[0,0]+[v*L//((i+1)*(i+2)) for i,v in enumerate(a[:-2])] for a in P[2:p-1]]
    M=lcm(*range(1,6*p+2))
    moments=[M//j for j in range(1,6*p+2)]
    def integral(a):return F(sum(x*y for x,y in zip(a,moments)),M)
    def sq(a):return integral(mul(a,a))
    E=[F(0) for m in ms];G=[F(0) for m in ms]
    J=np.zeros((len(ms),n))
    for j,h in enumerate(d['h']):
        H=lin(h,P)
        width=z[j+1]-z[j];w=F(width,D)
        U=[[v*(width if i in (1,3) else D) for v in t] for i,t in enumerate(A)]
        for i,(m,u) in enumerate(zip(ms,d['u'])):
            nodes=[0,0]+u[:2*n-1]+[0]
            indices=nodes[2*j:2*j+4]+u[2*n-1+j*(p-3):2*n-1+(j+1)*(p-3)]
            v=lin(indices,U)
            E[i]+=2*(sq(diff(diff(v)))/(w**3*m)+2*sq(diff(v))/w+sq(v)*w*m)
            G[i]+=2*w*sq(mul(v,H))/scale**2
            J[i,j]=float(4*w*integral(mul(mul(v,v),H))/scale)
    target=sum(G)/sum(E)
    delta=np.array([float(target*e-g) for e,g in zip(E,G)])
    if fit_shares:
        f=gen.f
        f.setup(p,np.array(z)/(2*z[-1]))
        xs,rs=np.polynomial.legendre.leggauss(2*p+2)
        H=np.concatenate([np.polynomial.legendre.legval(xs,np.array(v,dtype=float)/float(scale)) for v in d['h']])
        U=np.array([f.Q@(np.array(u,dtype=float)/float(scale)) for u in d['u']])
        Wts=np.array([float(e)/float(sum(E)) for e in E])
        basis=U*U/Wts[:,None]
        A=-10000*(basis*(f.W*H**3))@basis.T
        K=len(ms)
        a=np.ones((K+1,K+1));a[:K,:K]=A;a[-1,-1]=0
        sol=np.linalg.solve(a,np.r_[delta/np.array(list(map(float,E))),0.])[:-1]
        print('fraction corrections',sol)
        for u,dw in zip(d['u'],sol/Wts):
            for j,c in enumerate(u):u[j]+=round(float(dw/2-dw**2/8)*c)
        dh=-5000*H**2*(sol@basis)
        c=np.array([((2*i+1)/2*rs*np.polynomial.Legendre.basis(i)(xs)) for i in range(p+1)])
        for row,dr in zip(d['h'],(c@dh.reshape(n,-1).T).T):
            for j,v in enumerate(dr):row[j]+=round(float(v)*scale)
        return d
    dx=np.linalg.lstsq(J,delta,rcond=None)[0]
    print('balancing',max(abs(dx)))
    for row,v in zip(d['h'],dx):row[0]+=round(float(v)*scale)
    d['l']=round(target*scale)
    return d

def new(name,ms,p=14,n=3):
    gen.make(ms,name,p,n,squared=True,scale=10**30)
    with open(name+".json") as f:d=json.load(f)
    if name=="D4":d=adjust(d,True)
    for _ in range(2):d=adjust(d)
    with open(name+'.json','w') as f:json.dump(d,f)

if __name__=='__main__':
    new('D3',[32,433,2458,2465])
    new('D4',[32,33,441,2466,2467])
    for j,ms in [(32,[433,2465]),(433,[32,2458]),(2458,[32,433,2465]),(2465,[32,433,2458])]:
        gen.make(ms,'D3omit'+str(j),squared=True)
    for j,ms in [(32,[33,441,2466]),(33,[32,441,2467]),(441,[33,2466]),
                 (2466,[32,33,441,2467]),(2467,[32,33,441,2466])]:
        gen.make(ms,'D4omit'+str(j),squared=True)
