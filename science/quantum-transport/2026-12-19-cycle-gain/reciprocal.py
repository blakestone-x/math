"""Numerical replay of the optimized reciprocal fourth term.
Requires quartic.py, mpmath. Tests both shapes using physical swap bands.
"""
from quartic import mp,v,g,g0,f,r,rules

def fourth(H,sgn):
    h=1/(H-1)
    F=sgn*f/h
    u=1+sgn*r
    w=1-sgn*r
    q=[u,w,sgn*r]
    z=[F/u,-F/w,F/(sgn*r)]
    gap=[-u/F,-w/F,2*sgn*r/F]
    h1=[-h*mp.tanh((v+h*x)/2) for x in z]
    def Rv(y):
        return [mp.sqrt(abs(t)*g(y)/g(y+h*x))*abs(p)**mp.mpf("1.5")
                for x,p,t in zip(z,q,gap)]
    a=Rv(v)
    b=[mp.sign(p/t)*mp.sqrt(g0*abs(p)/(g(v+h*x)*abs(t))) for x,p,t in zip(z,q,gap)]
    m=[2*x/(3*y) for x,y in zip(b,z)]
    def shift(x,y):
        p,l=mp.lu_solve(mp.matrix([[1/u-1/q[2],1],[-1/w-1/q[2],-1]]),
                   mp.matrix([m[2]-m[0]-x/u,m[2]-m[1]-y/w]))
        return sum(c*(3*j/(2*n)-k*d/2-k*length/4)
              for c,j,n,k,d,length in zip(a,[x+p,y-p,p],q,h1,[l*z[0],-l*z[1],0],b))
    c0=shift(0,0)
    A=shift(1,0)-c0
    B=shift(0,1)-c0
    R=sum(a)
    L=3*v/(2*h)
    slope=mp.diff(lambda y: mp.sqrt(y/v)*sum(Rv(y)),v)
    curvature=mp.diff(lambda y: y**3*g(y)/(v**3*g0),v,2)
    V2=2*slope/(3*curvature)
    J=B-A
    widths=[-(15*J+4*R)/144,(9*J-32*R)/72,-(3*J+76*R)/144]
    spacing=(9*J+52*R)/144
    quartic=(6/L+3*curvature*V2**2/2-2*V2*slope
             +3*mp.diff(g,v)/g0*(h/2+mp.mpf(".25"))-2/F
             +(21*J**2+260*R**2)/144)
    return quartic,V2,widths,R,spacing,q,F

def trial(H,t,sgn):
    coefficient,V2,widths,R,spacing,initial,F=fourth(H,sgn)
    bias=v+V2*t*t
    h=1/(H-1)
    eta=t**4*bias/v
    J0=g(bias)*eta**2/2
    d=1-spacing*t**2
    a=[mp.mpf(0),-d*initial[0]/F,-d*initial[1]/F]
    beta=[h+eta*x for x in a]+[h+1]

    def residual(p1,p2,p3,l,s,n=10,replay=False):
        b=[0,d+l,-d+l]
        alpha=[bias+eta*x for x in b]+[bias]
        bands=[]
        for i,j,p in ((0,1,p1),(0,2,p2),(1,2,p3)):
            gap=a[j]-a[i]
            Z=-(b[j]-b[i])/gap
            end=Z+mp.sign(p/gap)*mp.sqrt(eta*g(bias)*abs(p)/(g(bias+h*Z)*abs(gap)))
            bands.append((min(Z,end),max(Z,end),((i,j),(j,i))))
        left=[eta*b[i]/(1-eta*a[i]) for i in range(3)]
        right=[eta*(b[i]+s+t*t*widths[i])/(1-eta*a[i]) for i in range(3)]
        for i,j in ((2,0),(0,1)):
            assert right[i]>left[j]
            left[j]=right[i]
        for i in range(3):
            bands.append((left[i],right[i],((i,3),(3,i))))
        bands.sort()
        assert all(lo<hi for lo,hi,_ in bands)
        assert all(a1<=b0 for (_,a1,_),(b0,_,_) in zip(bands,bands[1:]))
        current=[mp.mpf(0)]*4
        moment=[mp.mpf(0)]*4
        entropy=0
        for lo,hi,rows in bands:
            for p,weight in rules[n]:
                z=(lo+hi+(hi-lo)*p)/2
                x=[y+c*z for y,c in zip(alpha,beta)]
                occ=[1/(1+mp.exp(y)) for y in x]
                for i,j in rows:
                    dj=(occ[i]-occ[j])*(hi-lo)*weight/(2*J0)
                    current[i]+=dj
                    moment[i]+=dj*z
                    entropy+=(bias+h*z-x[i])*dj*3/(2*eta)
        result=(current[1],current[2],moment[1],moment[2],entropy+current[3])
        if not replay:
            return result
        assert max(map(abs,result))<mp.mpf('1e-36')
        N=current[0]*bias**3*g(bias)/(v**3*g0)*(1+2*h*t**4/(3*v))**2
        return (N-3+2*R*t*t)/t**4

    root=mp.findroot(residual,(*initial,t*t*(R/3-widths[1]+widths[2]),1),tol=mp.mpf('1e-54'))
    return coefficient,residual(*root,n=21,replay=True)

if __name__=='__main__':
    print('TH/TC    f sign      t      predicted       integrated       absolute difference')
    for H in map(mp.mpf,('1.25','2','4')):
        for sign in (1,-1):
            for t in map(mp.mpf,('1e-3','1e-4','1e-5')):
                pred,val=trial(H,t,sign)
                print(mp.nstr(H,4),sign,mp.nstr(t,3),mp.nstr(pred,15),
                      mp.nstr(val,15),mp.nstr(abs(pred-val),6),flush=True)
            assert abs(pred-val)<mp.mpf('0.0001')
