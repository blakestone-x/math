"""Certificate for the heat equation and individual probe balances at adjustable bias."""
from integrate import (load, certify, integrate, F, CUR, DER, S, EPS,
                       fermi, isqrt, scaled)
from heat_intervals import box, Box, benchmark
from collections import Counter

if not __debug__:
    raise RuntimeError("Run without -O")
Z=10**18
E=F(1,10**12)       # mean over a panel
IE=F(2,10**10)       # whole-line moments
DIFF=F(1,10**7)      # tail allowance for center and derivative tests
RANGE=(0,1,1,2,2,3) # H, A first, A rest, B first, B rest, C
ZERO=F(0),F(0)


def rad(x):
    return max(abs(x.lo),abs(x.hi))


def ceil(x):
    return (x*Z).__ceil__()


def rnd(x):
    return F(ceil(x),Z)


def root(x):
    assert x>=0
    return F(1+isqrt((x*Z*Z).__floor__()),Z)


def delta(p,q):
    return tuple(x-y for x,y in zip(p,q))


def dot(p,q):
    return sum(x*y for x,y in zip(p,q))


def make(d):
    m=d['m']
    v=d['v']
    assert m in (2,3,6) and 1<v<2
    a,b,c,e=d['center']
    ra,rb,rc,re,rv=d['radius']
    sa,sb,sc,se=d['shear']
    ra+=rv*abs(sa)
    rb+=rv*abs(sb)
    rc+=rv*abs(sc)
    re+=rv*abs(se)
    assert max(ra,rb,rc,re)<F(1,20) and v+rv<2 and v-rv>1
    assert all(0<t<F(1,20) for t in d['radius'])
    assert max(a+ra,c+rc)<2 and min(a-ra,c-rc)>0
    assert F(1,2)<e-re<e+re<b-rb<b+rb<1
    assert 0<d['rho']<=F(1,1000) and 0<d['phase']<=F(1,1000)
    assert 0<d['mix']<F(1,100) and 0<d['common']<F(1,10)
    assert 0<d['att']<F(1,10) and 0<d['extra']<F(1,1000)
    assert 0<d['K']<=F(1,20)
    st=[(v,F(1,2)),(a,b),(c,e),(v,F(1))]
    radius=[(rv,0),(ra,rb),(rc,re),(rv,0)]
    rel=rnd(2*root(m)*d['mix']+m*d['mix']**2)
    k=d['K']/(1-d['common'])/(2*m)
    # Symmetry classes of edges relative to one fixed probe index.
    labels=[0,1]+[2]*(m-1)+[3]+[4]*(m-1)+[5]
    edges=Counter()
    for i,s0 in enumerate(labels):
        for j in range(i+1,len(labels)):
            s1=labels[j]
            A,B=RANGE[s0],RANGE[s1]
            cl={(0,1):-1,(0,2):0,(0,3):1,(1,3):2,(2,3):3,
                (1,1):6,(2,2):7,(1,2):5 if j-i==m else 4}[A,B]
            edges[s0,s1,cl]+=1
    prices=[]
    assert len(d['yc'])==5 and len(d['yd'])==4
    for r,(y,t) in enumerate(zip(d['yc']+[d['yo']],d['yd']+[[0]*4,[0]*4],strict=True)):
        assert len(y)==5 and len(t)==4
        x=[p+(m-1)*q for p,q in zip(y[:4],t)]
        w=[p-q for p,q in zip(y[:4],t)]
        q=y[-1]
        h=((2*q+(r==5))*v,q)
        prices.append([h,x[:2],w[:2],x[2:],w[2:],ZERO])
    yn=d['yn']
    prices.append([(1,0),yn[:2],yn[:2],yn[2:],yn[2:],ZERO])
    assert len(prices)==7 and all(r[4]==0 for r in d['yc'][:4])
    assert F('1.43')<d['yc'][4][4]<F('1.50') and abs(d['yo'][4])<F('.062')
    assert d['common']<=F('.002')
    assert 2*d['radius'][-1]<=F('.024')
    assert all(len(t)==2 and max(map(abs,t))<100 for p in prices for t in p)
    assert max(abs(c) for p in prices for i in p for j in p for c in delta(i,j))<100
    return st,radius,rel,k,edges,prices


def nominal(d,T,meta):
    st,rad0,rel,k,edges,prices=meta
    m=d['m']
    temp=[1/b for _,b in st]
    def pad(row):
        return [Box(x-IE,x+IE) for x in row]
    I={a:pad(T[i]) for i,(a,b,c) in enumerate(CUR)}
    D={p:pad(T[i]) for i,p in enumerate(DER,len(CUR))}
    # Sensitivity at the center to unequal bright-coordinate weights.
    M=[m*(i+(m-1)*j-h) for i,j,h in zip(I[5],I[4],I[9])]
    MA=[x+y for x,y in zip(I[2],M)]
    MB=[z-x-y for x,y,z in zip(I[0],M,I[3])]
    out=[]
    for r in [6,0,1,2,3,4,5]:
        p=prices[r]
        value=box(0)
        grad=[[box(0),box(0)] for _ in RANGE]
        leak=drift=0
        mixer=rel/m*(rad(dot(delta(p[1],p[2]),MA))+rad(dot(delta(p[3],p[4]),MB)))
        for (i,j,a),n in edges.items():
            if a<0:continue
            dp=delta(p[i],p[j])
            A,B=RANGE[i],RANGE[j]
            b=n*F(1,m if a in (0,2,3) else 1)
            if a in I:
                value+=b*dot(dp,I[a])
            for u,sgn in ((i,1),(j,-1)):
                h=RANGE[u]
                for l in (0,1):
                    grad[u][l]+=b*sgn*dot(dp,D[a,h][l:l+2])
            if a in (0,2,5):
                x=n*k*dp[1]
                value+=x*(temp[A]-temp[B])
                leak+=abs(x)*abs(temp[A]-temp[B])
                for u,sgn in ((i,1),(j,-1)):
                    h=RANGE[u]
                    if h in (1,2):
                        grad[u][1]+=sgn*x*temp[h]**2
                        drift+=abs(x)*rad0[h][1]*(2/(st[h][1]-rad0[h][1])**2-temp[h]**2)
        q=p[0][1]
        rv=d['radius'][-1]
        f=2*q+(r==5)
        e=F('.0002')/(1-d['common'])
        value+=q*(e-benchmark()[1]/(1-d['common']))
        leak+=abs(q)*e
        if r==6:saved=value
        g=grad[0][0]+grad[5][0]-f*saved
        for label,(t,h) in enumerate(zip(grad[1:5],RANGE[1:5]),1):
            g+=dot(t,d['shear'][2*h-2:2*h])
            if label==1 and r<2:t[r]-=1
            if label==3 and 2<=r<4:t[r-2]-=1
        if r==4:g-=1
        lin=rad(g)*rv+sum(rad(x)*h for t,v in zip(grad[1:5],RANGE[1:5]) for x,h in zip(t,d['radius'][2*v-2:2*v]))
        out.append((value,mixer+leak+DIFF,lin+drift+DIFF))
    return out[1:]+out[:1],D


def angles(d,l,h):
    p=d['rho']
    values=[]
    for group in d['roots']:
        val=d['phase']
        for a,b in group:
            x,y=F(a),abs(F(b))
            u=max(l-x-EPS,x-h-EPS,F(0))/(y+EPS)
            v=max(h-x,x-l,0)+EPS
            v/=y-EPS
            if u>=F('.415'):
                z=(1+u)/(1+u*u)
            elif v<=F('.414'):
                z=(1+v)/(1+v*v)
            else:
                z=F('1.208')
            val+=rnd(z*p+p*p/((1+u*u)*(1-F('1.415')*p)))
        values.append(val)
    return values


def envelopes(d,l,h,W,rel):
    m=d['m']
    # Panel means of s, 1-s, sw, BC, off AB, diagonal AB, off AA, off BB, w, u.
    L=[max(0,F(x,S)-E) for x in W]
    U=[min(1,F(x,S)+E) for x in W]
    assert all(0<=a<=b<=1 for a,b in zip(L,U))
    xs,xw,xu=angles(d,l,h)
    cs,cw,cu=[2*x-d['phase'] for x in (xs,xw,xu)]
    ds=2*root(U[0]*U[1])*xs+xs*xs
    dw=2*root(U[8]*(1-L[8]))*xw+xw*xw
    du=2*root(U[9]*(1-L[9]))*xu+xu*xu
    # Products sw and (1-s)w. The subtracted means use lower endpoints.
    def product(s,b,prod):
        return (2*root(prod*b)*xs+U[8]*xs*xs+
                2*root(prod*max(0,s-max(0,prod-4*E)))*xw+s*xw*xw+xs*xw)
    bw=U[8]-L[2]
    dAC=product(U[0],bw,U[2])
    dAB=product(U[1],U[2],bw)
    dBC=ds+dw/4
    gates={0:(1+rel)*ds/m,1:ds,2:(1+rel)*dAC/m,3:(1+rel)*dBC/m}
    scale=(1+rel)/m
    orth=1-(1-rel)/m
    ab=rel*root(U[4])+2*d['mix']*root(U[9])+scale*(cs+cw)+orth*cu
    amplitude={6:rel*root(U[6])+scale*cw+orth*cu,
               7:rel*root(U[7])+scale*(cw+2*cs)+orth*cu,4:ab,5:ab}
    # Nominal upper, perturbed upper before attenuation, total absolute change.
    limits={-1:(0,0,d['extra'])}
    for a in range(8):
        if a in gates:
            t=U[a] if a==1 else U[a]/m
            v=gates[a]+(0 if a==1 else rel*t)
        else:
            t=U[a]
            v=2*root(t)*amplitude[a]+amplitude[a]**2
        limits[a]=t,t+v,v+d['att']*(t+v)+d['extra']
    return limits,gates,dAB,du


def endpoint(s,x):
    t=s[0]+s[1]*x
    return F(fermi(t.numerator,t.denominator),S)


def envelope(st,radius,l,h):
    d=h-l
    f0=[endpoint(s,l) for s in st]
    f1=[endpoint(s,h) for s in st]
    G=[]
    for a,b in zip(f0,f1):
        y=min(a,max(b,F(1,2)))
        G.append(rnd(y*(1-y)+F(1,10**25)))
    H=[a+max(-l,h)*b for a,b in radius]
    assert max(H)<1
    gap={}
    for i in range(4):
        for j in range(i,4):
            y=max(abs(f[i]-f[j]) for f in (f0,f1))
            e=d*d*(st[i][1]**2*G[i]+st[j][1]**2*G[j])/8
            gap[i,j]=0 if i==j else rnd(y+e+F(1,10**25))
    return G,H,gap,[min(F(1),max(abs(1-2*a),abs(1-2*b))+F(1,10**25)) for a,b in zip(f0,f1)]


def price(t,u,p):
    return max(abs(p[0]+p[1]*x) for x in (t,u))


def stability(d,D,stab):
    st,rad0,rel,k,edges,prices=make(d)
    m=d['m']
    Temp=[1/b for _,b in st]
    dx=[k*(2/(st[j][1]-rad0[j][1])**2-Temp[j]**2) for j in range(4)]
    # Pay for thermal perturbations and subtract 0.01 times identity.
    for i in (1,2):
        stab[i-1][1][1]+=F(5,2)*dx[i]+dx[3-i]/2
        for j in (0,1):
            stab[i-1][j][j]+=F(1,10**8)+F('.01')
    # Check the common and zero-sum subspaces of the nominal derivative.
    for flag in (0,1):
        J=[[box(0) for _ in range(4)] for _ in range(4)]
        for i in (1,2):
            j=3-i
            for r in (0,1):
                for s in (0,1):
                    t=r+s
                    inf=2*(i-1)+r
                    own=2*(i-1)+s
                    across=2*(j-1)+s
                    lead=D[2,1][t] if i==1 else D[0,2][t]+D[3,2][t]
                    thermal=k*Temp[i]**2 if t==2 else 0
                    J[inf][own]=(lead/m+D[5,i][t]+(m-1)*D[4,i][t]+flag*m*D[5+i,i][t]
                                 +2*thermal-stab[i-1][r][s])
                    J[across][inf]=-(D[5,i][t]+(m-1-flag*m)*D[4,i][t]+thermal)
        X=[[(a+b)/2 for a,b in zip(row,col)] for row,col in zip(J,zip(*J))]
        piv=[]
        while X:
            h=X[0][0]
            piv.append(float(h.lo))
            assert h.lo>0,piv
            X=[[u-v*y/h for u,v in zip(q[1:],X[0][1:])] for q,y in zip(X[1:],(a[0] for a in X[1:]))]
        print('positive pivots',flag,*[round(z,6) for z in piv],flush=True)


def run(case,log=True):
    d=load(case)
    # Divide all balances by the midpoint surviving fraction.
    d['common']=d['suppression']/2
    d['att']=d['common']/(1-d['common'])
    d['extra']/=1-d['common']
    low=certify(d)
    m=d['m']
    meta=make(d)
    st,radius,rel,k,edges,prices=meta
    panels,T=integrate(d)
    nominal_rows,D=nominal(d,T,meta)
    if log:
        print(d['name'],'min width',float(low),'panels',len(panels),flush=True)
        print('row, center lower, center error, derivative allowance, total bound',flush=True)
    proj=[]
    for (i,j,t),n in edges.items():
        if i==j:continue
        proj.append((RANGE[i],RANGE[j],t,n,[delta(p[i],p[j]) for p in prices]))
    cross=[]
    for p in prices:
        a=delta(p[1],p[2])
        b=delta(p[3],p[4])
        c=delta(p[2],p[4])
        r=tuple(v+(w-z)*F(1,m) for v,w,z in zip(c,a,b))
        cross.append((a,b,c,r))
    centers=[0]*7
    linear=[0]*7
    stab=[[[F(0),F(0)],[F(0),F(0)]] for i in (0,1)]
    for l,h,W in panels:
        L,gates,ab,du=envelopes(d,l,h,W,rel)
        G,H,gap,G1=envelope(st,radius,l,h)
        z={}
        cost={}
        for (i,j,t),n in edges.items():
            a0,a1=RANGE[i],RANGE[j]
            T0,T1,eps=L[t]
            t1=(T0+eps)
            for u in (a0,a1):
                z[t,u]=rnd(G[u]*(eps+t1*H[u]/(1-H[u])))
                cost[t,u]=rnd(G[u]*(eps+t1*(G1[u]+H[u]/(2*(1-H[u])))*H[u]))
        for i,j,t,n,P in proj:
            T0,T1,eps=L[t]
            scale=n*(h-l)
            add=gates.get(t,0)+d['att']*T1+d['extra']
            ce=ceil(scale*gap[i,j]*add)
            di=ceil(scale*(H[i]*cost[t,i]+H[j]*cost[t,j]))
            for o,p in enumerate(P):
                if any(p):
                    coef=ceil(price(l,h,p))
                    centers[o]+=coef*ce
                    linear[o]+=coef*di
        for o,(a,b,c,r) in enumerate(cross):
            q=price(l,h,a)+price(l,h,b)
            logit=price(l,h,r)+rel*q/m
            dark=(m-1)*price(l,h,c)+(1-(1-rel)/m)*q
            centers[o]+=ceil((h-l)*gap[1,2]*(logit*ab+dark*du))*Z
        # Uniform quadratic correction for the symmetric Jacobian.
        for group,pairs in ((1,[(0,-1,1),(3,2,1),(1,6,m-1),(2,5,1),(2,4,m-1)]),
                            (2,[(0,0,1),(3,3,1),(2,7,m-1),(1,5,1),(1,4,m-1)])):
            w=0
            for j,t,count in pairs:
                cost=z[t,group]
                if j in (1,2):
                    cost+=(z[t,j]+z[t,group])/2
                w+=count*cost
            c=(l+h)/2
            u=(h-l)/2
            mat=stab[group-1]
            w=rnd(w)*(h-l)
            mat[0][0]+=w*F('1.05')
            mat[0][1]+=w*c*F('1.05')
            mat[1][0]=mat[0][1]
            mat[1][1]+=w*(c*c*F('1.05')+21*u*u)
    result=[]
    for j,(v,z,r) in enumerate(nominal_rows):
        a=z+F(centers[j],Z**2)
        b=r+F(linear[j],Z**2)
        result.append((v,a,b))
    for j,(v,a,b) in enumerate(result):
        if j<6:
            f=2*prices[j][0][1]+(j==5)
            b+=d['radius'][-1]*abs(f)*(result[6][1]+2*result[6][2])
            result[j]=v,a,b
        if log:print(j,*[f'{float(t):.10g}' for t in (v.lo,a,b,rad(v)+a+b)],flush=True)
    v,a,b=result[5]
    net=(v.lo-a-b)*(1-d['common'])*F('.999')-F('.0001')
    gain=100*(net/benchmark()[0]-1)
    if log:print('net lower',float(net),'gain % lower',float(gain.lo),flush=True)
    stability(d,D,stab)
    for (v,z,r),t in zip(result,d['radius']):
        assert rad(v)+z+r<t and 3*r<2*t
    v,z,r=result[4]
    c=1-d['common']
    sec=c/d['yc'][4][4]
    margin=sec*(d['radius'][-1]-rad(v)-z-r)
    print('endpoint heat margin',float(margin))
    assert margin>F('.0002') and sec/3>F('.22') and 5*sec/3<F('1.17')
    lo,g=[list(map(F,row)) for row in [('.37589','18.82'),('.37738','19.29'),('.37585','18.81')]][case]
    assert net>lo and gain.lo>g
    assert net-F('.0007')*abs(d['yo'][4])>F('.37580')
    print("power, gain, stability, monotonicity and calibration tests passed",flush=True)
    return result


if __name__=='__main__':
    from math import factorial
    from integrate import N
    assert 160*E+F(1,10**12)+F(50000,S)<IE
    exp38=sum(F(38**i,factorial(i)) for i in range(100))
    assert 2*(2*81**2+8*81+16)/exp38<F(1,10**12)
    assert F(8,3)*9**6*2*81**2/4**N<F(1,10**15)
    for case in (0,1,2):
        run(case)
