"""Independent floating-point free-heat dual and primal. No price tables.
Find all positive direct intervals on a dense energy sample, refine their
boundaries and use Gauss-Legendre rules. No interval claim.
"""
import numpy as np
from scipy.special import expit
from scipy.optimize import brentq, root, least_squares
from scipy.special import roots_legendre

nodes,weights=roots_legendre(56)
def panel(l,r):
    return (l+r+(r-l)*nodes)/2, (r-l)*weights/2

def quadrature(ends):
    return [np.concatenate(t) for t in zip(*(panel(x,y) for x,y in zip(ends,ends[1:])))]

xall,wall=quadrature([0,3,8,16,32,64,110,190])
yscan=np.unique(np.r_[0,np.geomspace(1e-9,.5,91),np.arange(.005,25,.02),np.arange(25,180,.2)])

def occ(x):
    return expit(-x)

def shift(x,t,d):
    w=t*x+d
    a=occ(x)
    # Positive physical logits. Use symmetry to cover x<0 separately.
    z=np.where(w>=0,np.log1p(np.abs(w)),.85*w)
    for _ in range(13):
        e=np.exp(z)
        dz=((z-w)+(1-a)*np.expm1(z)-a*np.expm1(-z))/(1+(1-a)*e+a/e)
        z=z-dz
        if np.max(np.abs(dz))<4e-14:
            break
    else:
        raise ValueError("Newton shift failed")
    j=a-occ(x+z)
    H=(w-z)*j
    Hx=(1+t)*j-(w-z)*a*(1-a)
    return H,j,x*j,z*j,Hx

def full(t,d):
    pos=np.array(shift(xall,t,d)[:4])@wall
    neg=np.array(shift(xall,t,-d)[:4])@wall
    neg[1]*=-1
    return pos+neg

def evaluate(params,grid=yscan):
    v,s,d,e=params
    t=1+2*s
    beta=1+s+(d-e)/v
    b=(t-s)*v+d-e
    A=full(t,d)
    C=full(s,e)
    def excess(y):
        x=v+y
        z=x+y
        return b*(occ(x)-occ(z))-shift(x,t,d)[0]-shift(z,s,e)[0]
    yvalues=excess(grid)
    hits=np.flatnonzero(np.signbit(yvalues[1:])!=np.signbit(yvalues[:-1]))
    roots=[brentq(excess,grid[i],grid[i+1],xtol=2e-14) for i in hits]
    bounds=[0.]+roots+[grid[-1]]
    direct=[]
    D=Dv=jd=qd=sd=0.
    for l,h in zip(bounds,bounds[1:]):
        if excess((l+h)/2)<=0:continue
        direct.append((l,h))
        y,w=quadrature(np.linspace(l,h,max(2,1+int((h-l)/6))))
        x=v+y
        z=x+y
        ah=np.array(shift(x,t,d)); ac=np.array(shift(z,s,e))
        A-=ah[:4]@w
        C-=ac[:4]@(2*w)
        j=occ(x)-occ(z)
        jp=-occ(x)*occ(-x)+occ(z)*occ(-z)
        jd+=2*w@j
        qd+=4*w@(x*j)
        sd+=2*w@(y*j)
        D+=2*w@(b*j-ah[0]-ac[0])
        Dv+=2*w@((t-s)*j+b*jp-ah[-1]-ac[-1])
    ih,ic=2*A[1]+jd,C[1]-jd
    qh,qc=4*A[2]+qd,C[2]-qd+v*jd
    pdual=(2*A[0]+C[0]+b*jd)/beta
    p=v*ih
    entropy=2*A[3]+C[3]+sd
    reserve=qh/2-p-entropy
    residuals=np.array([qh+qc-pdual,ih-pdual/v,ic+pdual/v,Dv+pdual*(d-e)/v**2])
    return pdual,p,qh,reserve,direct,residuals

def solve_free():
    sol=root(lambda p:evaluate(p)[-1],(2,-.35,.16,-.27),tol=1e-11)
    assert sol.success,sol
    params=sol.x
    print("Free optimum V,s,d,e",*[f"{x:.15f}" for x in params])
    fine=np.linspace(0,180,180001)
    for y in (yscan,fine):
        du,p,q,r,bands,res=evaluate(params,y)
        print("Bound, feasible limit, heat, reserve",*[f"{x:.15g}" for x in (du,p,q,r)])
        print("Direct intervals",bands,"stationarity",np.max(abs(res)))
        assert abs(du-p)<2e-12 and abs(r)<2e-12
        assert .438541827<du<.438541860 and len(bands)==1
    return params

def scan(params):
    downs=np.linspace(1.80,.1,35)
    ups=np.r_[np.linspace(1.85,3.8,40),np.linspace(4,6,11),7,8,10,16,24,35,50]
    data=[]
    for vv in (downs,ups):
        guess=params[1:].copy()
        for v in vv:
            def fun(y):
                return evaluate(np.r_[v,y])[-1][:3]
            z=least_squares(fun,guess,bounds=([-.49,0.,-.8],[-.1,.8,0.]),gtol=5e-12,ftol=1e-12,xtol=1e-12)
            if np.max(abs(z.fun))>1e-8:
                print("Boundary or unresolved stationarity at V",v,"residual",np.max(abs(z.fun)))
            guess=z.x
            dd,p,q,r,bands,res=evaluate(np.r_[v,guess])
            data.append((v,dd,p,q,res[-1],len(bands)))
    data=np.array(sorted(data))
    print("Voltage samples",len(data),"largest sampled dual",np.max(data[:,1]))
    print("Stationary branches by derivative sign changes",data[1:,0][np.diff(np.signbit(data[:,-2]))])
    print("Direct interval counts",np.unique(data[:,-1],return_counts=True))
    print("Examples V, optimized dual, power, heat, unscaled derivative, interval count")
    for row in data[::8]: print(*(f"{x:.10g}" for x in row))
    np.savetxt("scan.dat",data)

if __name__=="__main__":
    scan(solve_free())
