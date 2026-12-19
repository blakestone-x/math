"""Enclose the exact return threshold of each fixed-device branch.
Python 3, standard library. Use both sibling checkers on the same integer data.
"""
from exact import *
import certify as cert

# Same moments as exact.moments with the gradient of power returned as well.
def fullmom(T,terms,state,anchor=None):
    v,a,b,c,d=state
    s=[C(Q(1,2)),b,d,C(1)]
    v_ref=v if anchor is None else anchor
    h=[v_ref,a,c,2*v_ref-v] if anchor is not None else [v,a,c,v]
    # row integrals relative to a filled sea, then their derivatives
    H=[[C(int(j==k)) for k in range(5)] for j in [0,1,3,0]]
    if anchor is not None:
        H[0]=[C() for j in range(5)]
        H[3][0]=C(-1)
    R=[[C(int(j==k)) for k in range(5)] for j in [-1,2,4,-1]]
    M=[];W=[]
    for i in range(4):
        x,y=h[i],s[i]
        q=-x/y
        r=(x*x+pi*pi/3)/(2*y*y)
        M.append([q]+[-(j+q*k)/y for j,k in zip(H[i],R[i])])
        W.append([r]+[(x/y*j-2*r*k)/y for j,k in zip(H[i],R[i])])
    D=mat(4,lambda i,j:int(i==j)-T[i][j])
    U,V=mul(D,M),mul(D,W)
    logs=[log_near(y) for y in s]
    for z,B in terms:
        L=[];L1=[]
        for i in range(4):
            y=s[i]
            f,g=psi(Q(1,2)+tau*(h[i]+z*y))
            line=[f-logs[i]]+[g*tau*(j+z*k)-k/y for j,k in zip(H[i],R[i])]
            L.append(line)
            L1.append([u+z*w for u,w in zip(M[i],line)])
        for out,part in [(U,L),(V,L1)]:
            tmp=mul(B,part)
            for i,row in enumerate(tmp):
                for j,x in enumerate(row):
                    out[i][j]=out[i][j]-2*x.re()
    heat=[x+2*v_ref*y for x,y in zip(V[0],U[0])]
    heat[0]=heat[0]-target
    if anchor is None: heat[1]=heat[1]+2*U[0][0]
    data=[U[1],V[1],U[2],V[2],heat]
    return [[v[0]] for v in data],[v[1:] for v in data],v*U[0][0],[v*t + int(i==0)*U[0][0] for i,t in enumerate(U[0][1:])]

# The precise reciprocal maximum-power certificate.
prec=C(Q('0.3703807740615309427130741356157655')).pad(Q(1,10**33),False)
I=mat(5,lambda i,j:int(i==j))
w=cert.W
outer=Q(18,1000)
step=Q(2,1000)
radius=Q(3,1000)
assert max(w[0],w[1]+128*w[2],w[3]+128*w[4])*outer<Q(39,100)
assert 1/(1-Q(39,100))<Q(7,5)*Q(6,5)

def mid(x):
    a=(x.l+x.h)//2
    return C.raw(a,a,0,0)
def wnorm(y):
    return max(u.norm()/v for u,v in zip(y,w))
def dist(y,z):
    return wnorm([u-v for u,v in zip(y,z)])
def wrange(g):
    return sum(a.norm()*b for a,b in zip(g,w))
def upper(x):
    return Q(x.h,S)
def go(path):
    T,terms,base,_=unpack(path)
    a=base[0]
    cfg=json.loads(path.read_text())
    degree=len(terms)
    assert min(Q(t,cfg['scale']) for t in cfg['width'])>Q(1,16)
    assert cert.prod((16*t+cfg['scale'])/Q(16*t-cfg['scale']) for t in cfg['width'])<30
    box=[t.pad(outer*v,False) for t,v in zip(base,w)]
    assert all(0<t.l and t.h<2*S for t in (box[1],box[3],2*a-box[0]))
    assert 0<a.l and box[0].h<8*S//5
    assert all(S//2<t.l and t.h<S for t in (box[2],box[4]))
    _,_,hf,hp=cert.integrate(cfg)
    HF=[Q(6,5)*x for x in hf]
    HP=Q(6,5)*hp
    assert min(HF+[HP])>0
    def center(y,t):
        f,J,p,g=fullmom(T,terms,y,a)
        f[4][0]=f[4][0]-t
        A=solve(J,I)
        diff=[x[0] for x in mul(A,f)]
        return A,diff,p,g
    y=base
    low={9:167267760649,11:7032599448021,13:8806597464907}[degree]
    n={9:1,11:6,13:7}[degree]
    worst=rate=0
    last=None
    for j in range(n):
        t=step*j
        A,diff,p,g=center(y,t)
        H=max(sum(x.norm()*k for x,k in zip(row,HF))/wi for row,wi in zip(A,w))
        contraction=H*radius
        assert contraction<Q(1,3)
        H5=wnorm([row[4] for row in A])
        err=wnorm(diff)
        assert err+H5*step+contraction*radius<radius
        assert dist(y,base)+radius<outer
        if last is not None:
            assert dist(y,last)+err/(1-contraction)<radius
        lam=mul([g],A)[0]
        HB=HP+sum(x.norm()*k for x,k in zip(lam,HF))
        upper_derivative=upper(lam[4])+HB*radius*H5/(1-contraction)
        assert upper_derivative<Q(1,5)<Q(prec.l*1,target.h)
        worst=max(worst,upper_derivative)
        rate=max(rate,contraction)
        last=y
        y=[mid(x-z+step*row[4]) for x,z,row in zip(y,diff,A)]
    for idx in (0,1):
        z=Q(low+idx,10**15)
        shift=target*z/(1-z)
        assert shift.l>S*(n-1)*step and shift.h<S*n*step
        y=last
        for k in range(5):
            A,diff,p,g=center(y,shift)
            if k<4: y=[mid(x-z0) for x,z0 in zip(y,diff)]
        assert dist(y,last)<radius/2+Q(14,10000)
        H=max(sum(x.norm()*k for x,k in zip(row,HF))/wi for row,wi in zip(A,w))
        tiny=Q(1,10**22)
        assert H*tiny<Q(1,2) and wnorm(diff)<tiny/2
        loss=wrange(g)*tiny+HP*tiny*tiny/2
        gap=((1-z)*p-prec).pad(loss,False)
        if idx==0: assert gap.l>0
        else: assert gap.h<0
    print('degree',degree,'panels',n,'rate <=',int(rate*1000)+1,'/1000',
          'derivative <=',int(worst*1000)+1,'/1000','return x 10^15 in',low,low+1,flush=True)
if __name__=='__main__':
    for name in sys.argv[1:] or ('degree9.json','degree11.json','degree13.json'):
        go(Path(name))
