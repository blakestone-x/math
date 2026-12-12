"""Generate optional replacement witnesses in the current directory."""
import fit as f, json
from fit import np
def grid(n):
    dyadic=2.**np.arange(-8.,-1.)
    return np.r_[0,(dyadic[:,None]*(1+np.arange(n)/n)).ravel(),.5]
def make(ks,name,p=12,n=2,squared=False,scale=10**18):
    z=grid(n);f.setup(p,z)
    ms=ks if squared else [k*k for k in ks]
    X,a,H,l=f.newton(ms)
    assert min(a)>0
    data=[]
    for x,m,r in zip(X,ms,a):
        y=f.basis(m)[1]@x*np.sqrt(r)
        data.append([round(float(v)*scale) for v in y])
    # H expanded in shifted Legendre basis and quantized
    h=H.reshape(len(z)-1,-1)
    xs,rs=np.polynomial.legendre.leggauss(h.shape[1])
    c=np.array([((2*i+1)/2*rs*np.polynomial.Legendre.basis(i)(xs)) for i in range(p+1)])
    HC=(c@h.T).T
    J=[[round(float(v)*scale) for v in row] for row in HC]
    dat={'p':p,'ks':ks,'scale':scale,'mesh':[round(t*256*n) for t in z],'h':J,'u':data,'l':round(float(l)*scale)}
    with open(name+'.json','w') as out:json.dump(dat,out)
if __name__=='__main__':
    make([6,22,50,51],'main')
    make([22,51],'6')
    make([6,50],'22')
    make([6,22,51],'50')
    make([6,22,50],'51')
