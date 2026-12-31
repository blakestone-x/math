import numpy as np,sys,time,math
from scipy.optimize import linprog
from fractions import Fraction as F
from itertools import product
DEN=100000
N=4;KDIM=30;AIDX=10;MIDX=14;HIDX=15;BIDX=25;A0IDX=29
REPAIR_CUTS=[]
pairs=[(i,i) for i in range(4)]+[(i,j) for i in range(4) for j in range(i+1,4)]
def make(box,cuts,extra=None,bad=None,bad2=None,exact=False,phase=False,only=None):
    conv=F if exact else float
    lo=[conv(l) for l,h in box];hi=[conv(h) for l,h in box]
    tau=min(conv(1),1/sum(1/(l+1) for l in lo));o=1-2*tau
    # bad = (row index or 5 new, lower T threshold)
    m=max([5]+([1+bad[0]] if bad is not None else [])+[1+q[0] for q in (bad2 or [])])
    nk=6+len(extra or []);stride=8+nk;n=KDIM+stride*m+1;S=n-1
    rows=[];rhs=[];meta=[];nrows=0
    maxa=conv(bad[2]) if bad is not None else conv(3)
    # scalar necessary lower/upper R and U from positive/triangle budgets
    ms=[2/(h-1) for h in hi];tc=1/hi[-1];mc=2*tc+tc*tc;rhi=12-sum(ms)-mc
    base=tau*sum(l+1 for l in lo)+o*(rhi if o<0 else 1);pp=[1/(h+1) for h in hi]
    rr=[(1-tau*x)/(1-x)**2-1 for x in pp];rc=(1+(1-tau)*tc)**2-1
    U=[conv(12)]*4
    for _ in range(3):
        W=12-base-sum(rr)-rc
        if W<0:break
        U=[min(u,1+W/(tau*(l+1))) for u,l in zip(U,lo)]
        cc=[1/(h*h*u) for h,u in zip(hi,U)]
        if max(cc)>=1:break
        rr=[(1-tau*x)/((1-x)**2*(1-c))-1 for x,c in zip(pp,cc)]
    Rlo=max(conv(1),(tau*sum(l+1 for l in lo)+sum(rr)+rc-12)/(-o)) if o<0 else conv(1)
    Mmid=(conv(bad[1])+conv(bad[2]))/2 if bad is not None else conv(1)
    Mtan_const=2/Mmid-1/maxa if bad is not None else conv(0)
    Mtan_slope=-1/Mmid**2 if bad is not None else conv(0)
    def add(dic,b,tag=None):
        nonlocal nrows
        jj=nrows;nrows+=1
        if only is not None and jj not in only:return
        if phase:dic[S]=-1
        if exact:rows.append({j:conv(v) for j,v in dic.items() if v!=0});rhs.append(conv(b));meta.append(tag)
        else:
            z=np.zeros(n)
            for j,v in dic.items():z[j]+=v
            rows.append(z);rhs.append(b);meta.append(tag)
    def ki(v):return {j:(1 if i==k else 2)*v[i]*v[k] for j,(i,k) in enumerate(pairs)}
    def law(k):
        if k==0:return [conv(1)]*4,[[conv(0)]*4 for i in range(4)]
        if k==1:return [1-tau]*4,[[tau*(lo[i]+1)*(i==j)-tau*tau for j in range(4)] for i in range(4)]
        if 2<=k<6:
            j=k-2
            return [conv(i!=j) for i in range(4)],[[lo[j] if i==j and l==j else conv(0) for l in range(4)] for i in range(4)]
        if k>=6:
            ell,H,E,typ=extra[k-6]
            return list(map(conv,ell)),[list(map(conv,v)) for v in H]
        raise ValueError(k)
    for k in range(nk):
        if k==0:z={j:1 if i==h else 2 for j,(i,h) in enumerate(pairs)}
        if k==1:z={j:(tau*(lo[i]+1)+o if i==h else 2*o) for j,(i,h) in enumerate(pairs)}
        if 2<=k<6:
            ii=k-2
            z={j:(lo[ii] if i==h==ii else 0 if ii in (i,h) else 1 if i==h else 2) for j,(i,h) in enumerate(pairs)}
        if k>=6:
            ell,H,E,typ=extra[k-6]
            z={j:(1 if i==h else 2)*conv(E[i][h]) for j,(i,h) in enumerate(pairs)}
        zz=dict(z)
        for i in range(m):z[KDIM+stride*i+5+k]=1
        shift=conv(0)
        if k==1:
            for jj in range(4):z[AIDX+jj]=tau;shift+=tau*lo[jj]
        if 2<=k<6:z[AIDX+k-2]=1;shift+=lo[k-2]
        if k==6 and bad is not None and extra and extra[0][3]=='diag':
            z[MIDX]=Rlo*Mtan_slope;shift-=Rlo*Mtan_const
        z[S]=-1;add(z,(12 if phase else 0)+shift)
        # aggregate exact cap, weakened A/M dependence as in per-row plane
        za={HIDX+j:v for j,v in zz.items()};ell,HH=law(k);za[A0IDX]=1
        for j in range(4):za[BIDX+j]=2*ell[j]
        for j in range(4):
            if AIDX+j in z:za[AIDX+j]=z[AIDX+j]
        if MIDX in z:za[MIDX]=z[MIDX]
        za[S]=-1;add(za,(12 if phase else 0)+shift)
    if bad is not None:
        z={j:1 if i==h else 2 for j,(i,h) in enumerate(pairs)}
        for i in range(m):
            j=KDIM+stride*i;u=j+5+nk;vv=u+1;ww=u+2
            z[vv]=1;z[ww]=1
        z[MIDX]=-12
        add(z,0)
    for h in range(3):add({AIDX+h:1,AIDX+h+1:-1},0)
    # Aggregate H=K+sum aa^T/(1-C), B= sum a/(1-C), A0=sum C/(1-C)
    for j,(i,h) in enumerate(pairs):add({j:1,HIDX+j:-1},0)
    for j in range(4):
        z={BIDX+j:-maxa}
        for l,(i,h) in enumerate(pairs):
            if j in (i,h):z[HIDX+l]=1;z[l]=-1
        add(z,0)
    # multiplied aggregate diagonal cap with exact lower product envelopes M*A0.
    if bad is not None:
        ml,mh=map(conv,bad[1:]);umin=conv(0);bmin=conv(0)
        for i in range(5):
            tmin=1/hi[i] if i<4 else tc
            if i==bad[0]:tmin=max(tmin,ml)
            cmin=tmin*tmin/rhi if rhi>tmin*tmin else conv(0)
            umin+=cmin/(1-cmin);bmin+=tmin/(1-cmin)
        amax0=max(conv(0),12-Rlo-2*bmin)
        add({A0IDX:-1},-umin);add({A0IDX:1},min(conv(12),amax0))
        for mm,uu in [(ml,umin),(mh,amax0)]:
            z={HIDX+j:1 if i==h else 2 for j,(i,h) in enumerate(pairs)}
            z[A0IDX]=mm;z[MIDX]=uu-12;add(z,mm*uu)
    add({j:-(1 if i==h else 2) for j,(i,h) in enumerate(pairs)},-Rlo)
    add({j:1 if i==h else 2 for j,(i,h) in enumerate(pairs)},rhi)
    for j in range(4):add({j:1},U[j])
    alow=[];ahigh=[]
    for i in range(m):
        mmn=conv(bad[1]) if bad is not None and i==bad[0] else conv(0)
        if i<4:mmn=max(mmn,1/hi[i])
        ll=[];hh=[]
        for h in range(4):
            mn=(1+mmn)/(hi[h]+1) if i==h else conv(0)
            mx=min(maxa,(1+maxa)/(lo[h]+1))
            if i<4 and h!=i:
                mx=min(mx,(hi[i]*maxa-1)/(hi[i]+1))
            ll.append(mn);hh.append(max(conv(0),mx))
        alow.append(ll);ahigh.append(hh)
    for i in range(m):
        j=KDIM+stride*i
        for h in range(4):
            mn=alow[i][h];mx=ahigh[i][h]
            # product lower envelopes, both necessary for all-row upper constraint
            z={j+l:lo[h] if l==h else -1 for l in range(4)};z[AIDX+h]=mn;add(z,1+mn*lo[h])
            z={j+l:hi[h] if l==h else -1 for l in range(4)};z[AIDX+h]=mx;add(z,1+mx*hi[h])
            if i==h:
                # product upper envelopes, both necessary for selected equality
                z={j+l:-hi[h] if l==h else 1 for l in range(4)};z[AIDX+h]=-mn;add(z,-1-mn*hi[h])
                z={j+l:-lo[h] if l==h else 1 for l in range(4)};z[AIDX+h]=-mx;add(z,-1-mx*lo[h])
        for h in range(4):
            add({j+h:1},ahigh[i][h]);add({j+h:-1},-alow[i][h])
        if i<4:
            rr=(lo[i]+hi[i])/2;coef=2/(rr-1)**2
            add({j+5:-1,AIDX+i:-coef},-2/(rr-1)-coef*rr)
        if i==4 or any(ii==i and yy==() for ii,yy in (bad2 or [])):
            # cutter sum actual A_j a_j >=1; each sum of upper envelopes >= actual
            for bits in product((0,1),repeat=4):
                z={};shift=conv(0)
                for h,v in enumerate(bits):
                    if v==0:z[j+h]=-hi[h]
                    else:z[j+h]=-lo[h];z[AIDX+h]=-ahigh[i][h];shift+=ahigh[i][h]*lo[h]
                add(z,-1-shift)
    if bad is not None:
        for i in range(m):
            j=KDIM+stride*i;z={j+l:1 for l in range(4)};z[MIDX]=-1;add(z,0)
            u=j+5+nk;vv=u+1;ww=u+2
            # u=C/(1-C), vv=T²/(1-C), ww=M*u.
            add({u:1,j+5:-1},0);add({vv:1,j+5:-1},0)
            ml,mh=map(conv,bad[1:])
            tmin=1/hi[i] if i<4 else tc if i==4 else conv(0)
            if i==bad[0]:tmin=max(tmin,ml)
            # u upper from positive budget other rows and Rlo; all actual f0 nonnegative.
            other=sum(ms)-(ms[i] if i<4 else 0)+(mc if i!=4 else 0)
            fup=max(conv(0),12-Rlo-other)
            uhi=max(conv(0),min(conv(12),(1+fup)/(1+tmin)**2-1))
            # u lower from Cauchy along 1, C>=T²/Rhi; use Rhi safe if positive.
            ulo=conv(0)
            if rhi>tmin*tmin:ulo=tmin*tmin/(rhi-tmin*tmin)
            add({u:1},uhi);add({u:-1},-ulo)
            # McCormick lower product envelopes
            add({u:ml,MIDX:ulo,ww:-1},ml*ulo)
            add({u:mh,MIDX:uhi,ww:-1},mh*uhi)
            add({ww:1,u:-mh},0)
        if bad[0]>=0:
            j=KDIM+stride*bad[0];z={j+l:-1 for l in range(4)};z[MIDX]=1;add(z,0)
    for ii,yy in (bad2 or []):
        if yy is None or yy==():continue
        j=KDIM+stride*ii
        if len(yy)==3:
            # Safe raw pair: A_h*a_h+A_k*a_k-sum_other a <=1. Both lower product envelopes necessary.
            h,k,_=yy
            for bh,bk in product((0,1),repeat=2):
                z={j+l:-1 for l in range(4) if l not in (h,k)};shift=conv(0)
                for l,b in [(h,bh),(k,bk)]:
                    AA=lo[l] if b==0 else hi[l];aa=alow[ii][l] if b==0 else ahigh[ii][l]
                    z[j+l]=AA;z[AIDX+l]=aa;shift+=AA*aa
                add(z,1+shift)
        elif len(yy)==2:
            # Actual pair (A_h+1)a_h+(A_k+1)a_k >=1+T; upper product envelopes necessary.
            h,k=yy
            for bh,bk in product((0,1),repeat=2):
                z={j+l:1 for l in range(4) if l not in (h,k)};shift=conv(0)
                for l,b in [(h,bh),(k,bk)]:
                    AA=hi[l] if b==0 else lo[l];aa=alow[ii][l] if b==0 else ahigh[ii][l]
                    z[j+l]=-AA;z[AIDX+l]=-aa;shift+=AA*aa
                add(z,-1-shift)
        else:add({j+l:conv(yy[l]) for l in range(4)},-1)
    # aggregate lower constraints from actual retained rows.
    for h in range(4):
        z={BIDX+h:-1}
        for i in range(m):
            j=KDIM+stride*i;z[j+h]=1;z[j+5+nk]=alow[i][h]
        add(z,0)
    z={A0IDX:-1}
    for i in range(m):z[KDIM+stride*i+5+nk]=1
    add(z,0)
    z={A0IDX:-1}
    for h in range(4):z[BIDX+h]=-2
    for j,(i,h) in enumerate(pairs):z[HIDX+j]=-(1 if i==h else 2);z[j]=(1 if i==h else 2)
    for i in range(m):z[KDIM+stride*i+5]=1
    add(z,0)
    # aggregate V total >= sum T_i²/(1-C_i)
    z={}
    for j,(i,h) in enumerate(pairs):z[HIDX+j]=-(1 if i==h else 2);z[j]=(1 if i==h else 2)
    for i in range(m):z[KDIM+stride*i+6+nk]=1
    add(z,0)
    for hco,aco,const,avar,hoff in REPAIR_CUTS:
        z={A0IDX:1}
        for j in range(4):z[HIDX+j]=conv(hco[j]);z[AIDX+j]=conv(avar[j])
        for j in range(6):z[HIDX+4+j]=conv(hoff[j])
        for j in range(len(aco)):
            for l in range(4):
                z[KDIM+stride*j+l]=conv(aco[j][l])
        add(z,12+conv(const))
    for cut in cuts:
        typ,vi,i,k=cut;v=tuple(conv(z)/DEN for z in vi)
        if typ==0:
            z=ki(v);add({j:-a for j,a in z.items()},-v[i]**2,cut)
        if typ==1:
            j=KDIM+stride*i;z={k:-a for k,a in ki(v).items()}
            for k0 in range(4):z[j+k0]=2*v[k0]
            z[j+4]=-1;add(z,0,cut)
        if typ==2:
            j=KDIM+stride*i;l,M=law(k);w=v[0];u=v[1:]
            Mu=[sum(M[ii][jj]*u[jj] for jj in range(4)) for ii in range(4)]
            q=w*w+sum(u[ii]*Mu[ii] for ii in range(4))
            z={j+h:2*w*l[h]+2*Mu[h] for h in range(4)}
            z[j+4]=q;z[j+5+k]=-1;shift=conv(0)
            if i<4 and (k==1 or k==2+i):
                coef=(tau if k==1 else 1)*alow[i][i]**2;z[AIDX+i]=coef;shift=coef*lo[i]
            if k==6 and bad is not None and extra and extra[0][3]=='diag':
                tmin=1/hi[i] if i<4 else tc if i==4 else conv(0)
                if i==bad[0]:tmin=max(tmin,conv(bad[1]))
                z[MIDX]=tmin*tmin*Mtan_slope;shift-=tmin*tmin*Mtan_const
            add(z,1-2*w+q+shift,cut)
        if typ==3 and bad is not None:
            j=KDIM+stride*i;u=j+5+nk;w=v[0]
            add({u:-1,j+4:w*w},1-2*w+w*w,cut)
        if typ==4 and bad is not None:
            j=KDIM+stride*i;vv=j+6+nk;w=v[0]
            z={j+l:2*w for l in range(4)};z[j+4]=w*w;z[vv]=-1;add(z,w*w,cut)
        if typ==5:
            d=v[:4];ws=v[4:];z={}
            for j,t in ki(d).items():z[j]=t;z[HIDX+j]=-t
            rhs0=conv(0)
            for i,w in enumerate(ws):
                j=KDIM+stride*i;rhs0+=w*w
                for h in range(4):z[j+h]=2*w*d[h]
                z[j+4]=w*w
            add(z,rhs0,cut)
    bounds=[(1,12)]*4+[(-12,12)]*6+list(box)+([(bad[1],bad[2])] if bad is not None else [(0,0)])+[(1,12)]*4+[(-12,12)]*6+[(0,6)]*4+[(0,12)]+([(0,3)]*4+[(0,F(12,13))]+[(0,12)]*nk+[(0,12),(0,12),(0,36)])*m+[(0,100)]
    return(rows,rhs,bounds,meta,law)
def starter(m,nk):
    cuts=[]
    vs=list(product(range(-1,2),repeat=4))
    for v in vs:
        if v==(0,0,0,0):continue
        # fewer initial cuts: norm <=2 or all +/-full
        if sum(x*x for x in v)<=2 or sum(x*x for x in v)==4:
            for i in range(4):cuts.append((0,tuple(DEN*x for x in v),i,0))
        if all(x>=0 for x in v) or sum(x*x for x in v)<=2:
            for i in range(m):cuts.append((1,tuple(DEN*x for x in v),i,0))
    for i in range(m):
        for k in range(nk):
            for w in [1,2]:
                for u in [(0,0,0,0),(1,1,1,1),(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1)]:
                    cuts.append((2,tuple(DEN*x for x in (w,)+u),i,k))
    for i in range(m):
        for w in [1,2,3]:
            cuts.append((3,(DEN*w,),i,0));cuts.append((4,(DEN*w,),i,0))
    for j in range(4):
        v=tuple(DEN*int(h==j) for h in range(4));ws=tuple(DEN*int(i==j) for i in range(m));cuts.append((5,v+ws,0,0))
    return list(dict.fromkeys(cuts))

from scipy.optimize._highspy._core import _Highs,HighsModelStatus
from scipy.sparse import csr_matrix
from itertools import combinations
def law_from(points,weights,typ="generic"):
    assert len(points)==len(weights) and sum(weights)==1 and min(weights)>=0
    ell=tuple(sum(w*y[j] for w,y in zip(weights,points)) for j in range(4));assert min(ell)>=0
    E=tuple(tuple(sum(w*y[i]*y[j] for w,y in zip(weights,points)) for j in range(4)) for i in range(4))
    H=tuple(tuple(E[i][j]-ell[i]*ell[j] for j in range(4)) for i in range(4))
    return (ell,H,E,typ)
def binlaw(y,typ="generic"):
    w=min(F(1),1/max(F(1),1-min(y)))
    return law_from([(F(1),)*4,tuple(y)],[1-w,w],typ)
def diaglaw(L):
    return binlaw((-L,)*4,"diag")
def dims(extra,bad,bad2):
    m=max([5,bad[0]+1]+[1+q[0] for q in (bad2 or [])]);nk=6+len(extra or [])
    return m,nk,8+nk
def cutgen(q,law,m,nk,existing):
    stride=8+nk;K=np.zeros((4,4))
    for j,(i,h) in enumerate(pairs):K[i,h]=K[h,i]=q[j]
    seen=set(existing);out=[]
    def append(c):
        if c not in seen:seen.add(c);out.append(c)
    def rounded(v):return tuple(int(round(float(t)*DEN)) for t in np.minimum(np.maximum(v,-1000),1000))
    for i in range(4):
        kk=K.copy();kk[i,i]-=1;e,v=np.linalg.eigh(kk)
        if e[0]<-1e-7:append((0,rounded(v[:,0]),i,0))
    for i in range(m):
        j=KDIM+stride*i;x=q[j:j+4];C=q[j+4]
        kk=np.zeros((5,5));kk[:4,:4]=K;kk[4,:4]=kk[:4,4]=x;kk[4,4]=C
        e,v=np.linalg.eigh(kk)
        if e[0]<-1e-7 and abs(v[4,0])>1e-8:append((1,rounded(-v[:4,0]/v[4,0]),i,0))
        u=q[j+5+nk];vv=q[j+6+nk];T=float(np.sum(x))
        if C/(1-C)>u+1e-7:append((3,rounded((1/(1-C),)),i,0))
        if T*T/(1-C)>vv+1e-7:append((4,rounded((T/(1-C),)),i,0))
        for k in range(nk):
            ell,H=law(k);ell=np.array(ell);H=np.array(H);g=1+ell@x
            val=(g*g+x@H@x)/(1-C)-1
            if val>q[j+5+k]+1e-7:append((2,rounded(np.concatenate(([g],x))/(1-C)),i,k))
    HH=np.zeros((4,4))
    for j,(i,h) in enumerate(pairs):HH[i,h]=HH[h,i]=q[HIDX+j]
    V=HH-K
    for i in range(m):
        j=KDIM+stride*i;a=q[j:j+4];C=q[j+4];V-=np.outer(a,a)/(1-C)
    e,v=np.linalg.eigh(V)
    if e[0]<-1e-7:
        d=v[:,0];ws=[]
        for i in range(m):
            j=KDIM+stride*i;a=q[j:j+4];C=q[j+4];ws.append(d@a/(1-C))
        append((5,rounded(np.concatenate((d,ws))),0,0))
    return out
def exact_general(box,cuts,extra,bad,bad2,phase,cap,c,y):
    yd={j:F(int(round(float(vv)*10**10)),10**10) for j,vv in enumerate(y) if vv<-1e-12}
    yd={j:min(F(0),vv) for j,vv in yd.items() if vv}
    rows,rhs,bounds,meta,_=make(box,cuts,extra,bad,bad2,exact=True,phase=phase,only=yd)
    assert len(rows)==len(yd)
    bounds=list(bounds)
    if cap:bounds[-1]=(12,12)
    c=list(map(F,c));val=F(0)
    for yy,z,b in zip(yd.values(),rows,rhs):
        val+=yy*b
        for j,v in z.items():c[j]-=yy*v
    for cc,(l,h) in zip(c,bounds):val+=cc*(l if cc>=0 else h)
    return val
class GEngine:
    def __init__(self,box,bad,extra=None,bad2=None,cuts=None,phase=False):
        self.box=box;self.extra=list(extra or [diaglaw(1/bad[2])]);self.bad=bad;self.bad2=list(bad2 or []);self.phase=phase
        self.m,self.nk,self.stride=dims(self.extra,bad,self.bad2)
        if cuts is None:cuts=starter(self.m,self.nk)
        self.cuts=list(cuts);self.cap=None
        rows,rhs,bounds,meta,law=make(box,self.cuts,self.extra,bad,self.bad2,phase=phase)
        self.bounds=list(bounds);self.n=len(bounds);self.law=law;self.meta=meta
        self.basecount=len(rows)-len(cuts)
        self.h=_Highs();self.h.setOptionValue("output_flag",False);self.h.setOptionValue("solver","simplex");self.h.setOptionValue("threads",1);self.h.setOptionValue("time_limit",8.0)
        n=self.n
        self.h.addCols(n,np.zeros(n),np.array([float(l) for l,u in bounds]),np.array([float(u) for l,u in bounds]),0,np.zeros(n+1,dtype=np.int32),np.array([],dtype=np.int32),np.array([]))
        self.addrows(rows,rhs)
    def addrows(self,rows,rhs):
        if not rows:return
        M=csr_matrix(np.array(rows));n=len(rows)
        self.h.addRows(n,np.full(n,-np.inf),np.array(rhs,float),len(M.data),M.indptr.astype(np.int32),M.indices.astype(np.int32),M.data)
    def append(self,ad):
        if not ad:return
        rows,rhs,_,meta,_=make(self.box,ad,self.extra,self.bad,self.bad2,phase=self.phase)
        assert len(rows)-self.basecount==len(ad)
        self.addrows(rows[self.basecount:],rhs[self.basecount:]);self.meta+=meta[self.basecount:];self.cuts+=ad
    def raw(self,c,cap,niter=20,threshold=None):
        n=self.n
        if self.cap!=cap:
            self.h.changeColBounds(n-1,12. if cap else float(self.bounds[-1][0]),12. if cap else float(self.bounds[-1][1]))
            self.cap=cap
        self.h.changeColsCost(n,np.arange(n,dtype=np.int32),np.array([float(v) for v in c]))
        for it in range(niter+1):
            self.h.run();st=self.h.getModelStatus()
            if st!=HighsModelStatus.kOptimal:return None,None,None,it
            sol=self.h.getSolution()
            if not sol.value_valid or not sol.dual_valid:return None,None,None,it
            q=np.array(sol.col_value);y=np.array(sol.row_dual);f=self.h.getObjectiveValue()
            if threshold is not None and f>threshold+1e-7:return f,q,y,it
            if it==niter:return f,q,y,it
            ad=cutgen(q,self.law,self.m,self.nk,self.cuts)
            if not ad:return f,q,y,it
            self.append(ad)
        return f,q,y,it
    def minimax(self,niter=20):
        c=[F(0)]*self.n;c[-1]=F(1);tar=0 if self.phase else 12
        f,q,y,it=self.raw(c,False,niter,tar)
        if f is None and not self.phase:
            ph=GEngine(self.box,self.bad,self.extra,self.bad2,self.cuts,True)
            return ph.minimax(niter)
        if f is None:return False,-1e6,None,self.cuts,it
        if f>tar:
            lb=exact_general(self.box,self.cuts,self.extra,self.bad,self.bad2,self.phase,False,c,y)
            if lb>tar:return True,float(lb),q,self.cuts,it
        if self.phase:return False,-1e6,None,self.cuts,it
        return False,f,q,self.cuts,it
    def linear(self,c,niter=2):
        f,q,y,it=self.raw(c,True,niter)
        if f is None:
            ok,vl,xx,kk,ii=self.minimax(12)
            return None,ok,None
        lb=exact_general(self.box,self.cuts,self.extra,self.bad,self.bad2,False,True,c,y)
        return lb,False,q
    def range(self,j,niter=2):
        c=[F(0)]*self.n;c[j]=F(1);l,empty,_=self.linear(c,niter)
        if empty:return None,True
        c[j]=F(-1);u,empty,_=self.linear(c,niter)
        if empty:return None,True
        return (l,-u if u is not None else None),False

def eng_ratio(E,row,v,niter=8,its=2):
    j=KDIM+E.stride*row
    M=E.bad[2];bound=max(F(0),max(v))*M/(1+M);r=bound
    for _ in range(its):
        c=[F(0)]*E.n
        for h in range(4):c[j+h]=r-v[h]
        lb,empty,q=E.linear(c,niter)
        if empty:return F(0),True
        if lb is None:return bound,False
        ub=-lb;bound=min(bound,max(r,ub))
        if q is None:break
        a=q[j:j+4];rr=float(np.array(list(map(float,v)))@a)/(1+float(np.sum(a)))
        r=min(bound,F(math.ceil(rr*100000)+1,100000))
        if float(bound-r)<1e-5:break
    return bound,False
def round_up(x,den=100000):
    z=x*den;return F(-((-z.numerator)//z.denominator),den)
def round_down(x,den=100000):
    z=x*den;return F(z.numerator//z.denominator,den)




def test_ratio_threshold(E,row,v,r,niter=6):
    j=KDIM+E.stride*row;c=[F(0)]*E.n
    for h in range(4):c[j+h]=r-v[h]
    lb,empty,q=E.linear(c,niter)
    if empty:return True,True
    return lb is not None and lb>=-r,False
def hard_delete_engine(E,niter=4,verbose=False):
    global REPAIR_CUTS
    box,bad,extra,bad2=E.box,E.bad,E.extra,E.bad2
    lo=[l for l,h in box];hi=[h for l,h in box];D=[h+1 for h in hi];pp=[1/(1+l) for l in lo]
    rho=min(F(1),1/max(sum(pp[k] for k in range(4) if k!=j) for j in range(4)))
    empt=1-sum(pp)+rho*sum(pp[j]*pp[k] for j,k in pairs[4:])
    if empt<0:return False,E.cuts
    m=E.m;ml,mh=bad[1],bad[2]
    unsafe=list(MASK)
    if max(D)*max(mh/(1+mh)-1/(h+1) for h in hi)>1:return False,E.cuts
    if verbose:print('PAIR UNSAFE',unsafe,flush=True)
    Hu=[];Hl=[]
    for k in range(10):
        rr,empty=E.range(HIDX+k,niter)
        if empty:return True,E.cuts
        l,u=rr
        Hu.append(round_up(max(F(0),u)) if u is not None else F(12));Hl.append(round_down(l) if l is not None else F(-12))
    Hd=Hu[:4];Hp=[[F(0)]*4 for _ in range(4)];Hn=[[F(0)]*4 for _ in range(4)]
    for k,(j,l) in enumerate(pairs):Hp[j][l]=Hp[l][j]=Hu[k];Hn[j][l]=Hn[l][j]=max(F(0),-Hl[k])
    tmin=[max(1/hi[j],ml if bad[0]==j else F(0)) for j in range(4)]
    c=[F(0)]*E.n;lc=[[F(0)]*4 for _ in range(m)]
    for j in range(4):
        for k in range(4):
            if j==k:continue
            c[KDIM+E.stride*j+k]=-rho*pp[j]/(1+tmin[j])
            lc[j][k]=rho*(D[j]*Hd[j]+2*D[k]*Hp[j][k])/(1+tmin[j])
    lb,empty,_=E.linear(c,niter)
    if empty:return True,E.cuts
    if lb is None:return False,E.cuts
    selprob=-lb;extraprob=rho*sum(pp[j]*pp[k] for j,k in unsafe)
    if selprob+extraprob>empt:
        if verbose:print('PAIR PROB FAIL',float(selprob+extraprob),float(empt),flush=True)
        return False,E.cuts
    Hdiaglow=[max(F(1),Hl[j]) for j in range(4)]
    coeff=[2*rho if (j,k) in unsafe else F(0) for j,k in pairs[4:]]
    const=sum(coeff[k]*Hn[j][l] for k,(j,l) in enumerate(pairs[4:]))
    rc=[]
    for bs in product((0,1),repeat=4):
        rc.append((tuple(hi[j] if bs[j] else lo[j] for j in range(4)),tuple(tuple(-v for v in q) for q in lc),const+sum(hi[j]*Hd[j] if bs[j] else lo[j]*Hdiaglow[j] for j in range(4)),tuple(Hd[j] if bs[j] else Hdiaglow[j] for j in range(4)),tuple(2*(rho-1)-c for c in coeff)))
    REPAIR_CUTS=rc;E1=GEngine(box,bad,extra,bad2,E.cuts);ok,val,q,k1,it=E1.minimax(25);REPAIR_CUTS=[]
    if verbose:print('PAIR DELETE',ok,val,'prob',float(selprob+extraprob),float(empt),flush=True)
    return ok,k1
def hard_delete_prove(box,bad,extra=None,bad2=None,niter=4,verbose=True):
    global REPAIR_CUTS
    REPAIR_CUTS=[];E=GEngine(box,bad,extra,bad2)
    ok,val,q,cut,it=E.minimax(15)
    if ok:return True
    return hard_delete_engine(E,niter,verbose)[0]
def score(q,law,bad,extra,bad2):
    m,nk,stride=dims(extra,bad,bad2);ell,H,E,typ=law
    K=np.zeros((4,4))
    for j,(i,h) in enumerate(pairs):K[i,h]=K[h,i]=q[j]
    ell=np.array(list(map(float,ell)));H=np.array([[float(v) for v in y] for y in H]);E=np.array([[float(v) for v in y] for y in E])
    ans=np.sum(K*E)
    for i in range(m):
        j=KDIM+stride*i;a=q[j:j+4];C=q[j+4]
        ans+=((1+ell@a)**2+a@H@a)/(1-C)-1
    return ans
def witness(q,box,bad,extra,bad2):
    m,nk,stride=dims(extra,bad,bad2);aa=np.array([q[KDIM+stride*i:KDIM+stride*i+4] for i in range(m)])
    # Candidate vertices, and normalized axial triples/pairs. Rational inward trim to avoid repeated equality disjuncts.
    mat=np.vstack((np.eye(4),-aa));ys=[]
    for J in combinations(range(4+m),4):
        try:y=np.linalg.solve(mat[list(J)],np.ones(4))
        except np.linalg.LinAlgError:continue
        if np.max(mat@y-1)>1e-6 or np.max(np.abs(y))>100:continue
        ys.append(y)
    aa0=[float(q[AIDX+i]+1) for i in range(4)]
    for ma in [7,11,13,14,15]:
        ys.append(np.array([1-aa0[i] if ma&(1<<i) else 1 for i in range(4)]))
    best=(-1e6,None,None,None)
    for y in ys:
        for lam in [.99,.98,.96,.94,.92,.9,.85,.8,.75,.7]:
            z=np.minimum(1+lam*(y-1),1)
            yy=tuple(F(int(round(t*10000)),10000) for t in z)
            if any(q==yy for i,q in bad2):continue
            law=binlaw(yy)
            if law in extra:continue
            sc=score(q,law,bad,extra,bad2)
            merit=min(sc-12,3*float(np.min(1+aa@z)))
            if merit>best[0]:best=(merit,yy,law,sc)
    return best
def enhance(box,bad,extra,bad2,cuts,q,depth=0,maxdepth=2,stats=None,niter=12):
    if stats is None:stats=[0,0,0]
    if depth>=maxdepth:return False,stats
    mer,y,law,sc=witness(q,box,bad,extra,bad2)
    if y is None or sc<12.001:return False,stats
    m,nk,stride=dims(extra,bad,bad2);st=[c for c in starter(m,nk+1) if c[0]==2 and c[3]==nk]
    # First good law, then all violating row identities (no symmetry assumed).
    good=GEngine(box,bad,extra+[law],bad2,list(dict.fromkeys(cuts+st)))
    ok,v,q1,k1,it=good.minimax(niter);stats[0]+=1
    if not ok:
        if q1 is None:return False,stats
        ok,stats=enhance(box,bad,extra+[law],bad2,k1,q1,depth+1,maxdepth,stats,niter)
        if not ok:return False,stats
    # all bad branches; each actual row could violate. Prior marker labels retained.
    aa=np.array([q[KDIM+stride*i:KDIM+stride*i+4] for i in range(m)])
    order=sorted(range(m),key=lambda i:float(aa[i]@np.array(list(map(float,y)))))+[m]
    for i in order:
        st=[] if i<m else [c for c in starter(m+1,nk) if c[2]==m and c[0]!=0]
        bb=bad2+[(i,y)]
        eg=GEngine(box,bad,extra,bb,list(dict.fromkeys(cuts+st)))
        ok,v,q1,k1,it=eg.minimax(niter);stats[0]+=1
        if not ok:
            if q1 is None:return False,stats
            ok,stats=enhance(box,bad,extra,bb,k1,q1,depth+1,maxdepth,stats,niter)
            if not ok:return False,stats
    stats[1]+=1;return True,stats
def tighten(box):
    lo=[x[0] for x in box];hi=[x[1] for x in box]
    for j in range(1,4):lo[j]=max(lo[j],lo[j-1])
    for j in range(2,-1,-1):hi[j]=min(hi[j],hi[j+1])
    if any(l>h for l,h in zip(lo,hi)):return None
    return tuple(zip(lo,hi))
def simple(box,M,cat):
    lo=[l for l,h in box];hi=[h for l,h in box]
    ml,mh=M
    if mh*hi[0]<1:return True
    ms=[2/(h-1) for h in hi];tc=1/hi[-1];mc=2*tc+tc*tc;ex=2*ml+ml*ml
    cost=1+sum(ms)+mc
    cost+=max(F(0),ex-(ms[cat] if cat<4 else mc if cat==4 else 0))
    if cost>12:return True
    rhi=12-sum(ms)-mc
    if rhi<1:return True
    tau=min(F(1),1/sum(1/(l+1) for l in lo));o=1-2*tau
    pp=[1/(h+1) for h in hi];rs=[(1-tau*x)/(1-x)**2-1 for x in pp]
    tr=tau*sum(l+1 for l in lo)+o*(rhi if o<0 else 1)+sum(rs)+(1+(1-tau)*tc)**2-1
    if tr>12:return True
    return False
def inward_range(E,box,M,scale=100000):
    # exact cap-derived bounds on A variables and M; outward round for compact rational boxes.
    bb=list(box)+[M];changed=False
    for k,j in enumerate([AIDX+i for i in range(4)]+[MIDX]):
        rr,empty=E.range(j,1)
        if empty:return None,None,True
        l,u=rr
        ll,hh=bb[k]
        if l is not None:
            z=l*scale;ll=max(ll,F(z.numerator//z.denominator,scale))
        if u is not None:
            z=u*scale;hh=min(hh,F(-((-z.numerator)//z.denominator),scale))
        if ll>hh:return None,None,True
        if (hh-ll)<F(19,20)*(bb[k][1]-bb[k][0]):changed=True
        bb[k]=(ll,hh)
    return tuple(bb[:4]),bb[4],False
def run(cat,maxnodes=10000,probe_width=None,do_enh=True):
    root=((F(708,384),F(1098,384)),(F(773,384),F(1163,384)),(F(773,384),F(1163,384)),(F(838,384),F(1228,384)))
    Mr=(F(1,4),F(3));stack=[(root,Mr,None,0)]
    n=done=geo=enh=ob=0;stat=[0,0,0];start=time.time();badcells=[];maxdep=0
    while stack and n<maxnodes:
        bx,M,cuts,dep=stack.pop();n+=1;maxdep=max(maxdep,dep);bx=tighten(bx)
        if bx is None or simple(bx,M,cat):geo+=1;continue
        E=GEngine(bx,(cat,*M),cuts=cuts)
        ok,v,q,keep,it=E.minimax(10)
        if ok:done+=1;continue
        if q is None:
            pass
        elif n%1==0:
            b1,m1,empty=inward_range(E,bx,M)
            if empty:ob+=1;continue
            # accept exact tightening, rebuild if shrunk substantially
            oldw=sum(float(h-l) for l,h in bx)+float(M[1]-M[0]);neww=sum(float(h-l) for l,h in b1)+float(m1[1]-m1[0])
            if neww<.82*oldw:
                bx=tighten(b1);M=m1
                if bx is None or simple(bx,M,cat):geo+=1;continue
                E=GEngine(bx,(cat,*M),cuts=E.cuts)
                ok,v,q,keep,it=E.minimax(10)
                if ok:done+=1;continue
            else:keep=E.cuts
        widths=[float((h-l)/(1+l)) for l,h in bx]+[float((M[1]-M[0])/(1+M[0]))*1.5]
        j=max(range(5),key=lambda i:widths[i])
        if do_enh and q is not None and max(widths)<.035 and v>11.75:
            ee,ss=enhance(bx,(cat,*M),[diaglaw(1/M[1])],[],keep,q,maxdepth=2,niter=12)
            stat=[x+y for x,y in zip(stat,ss)]
            if ee:enh+=1;continue
        if probe_width is not None and max(widths)<probe_width:
            badcells.append((bx,M,v));continue
        if max(widths)<1e-6:
            print('UNRESOLVED',cat,bx,M,v,flush=True);return
        if j<4:
            l,h=bx[j];md=(l+h)/2
            stack.append((bx[:j]+((md,h),)+bx[j+1:],M,keep,dep+1));stack.append((bx[:j]+((l,md),)+bx[j+1:],M,keep,dep+1))
        else:
            l,h=M;md=(l+h)/2
            stack.append((bx,(md,h),keep,dep+1));stack.append((bx,(l,md),keep,dep+1))
        if n%100==0:print('GENERAL',cat,n,done,geo,ob,enh,len(badcells),len(stack),dep,maxdep,round(v,5),[round(float((l+h)/2),4) for l,h in bx],round(float(sum(M)/2),4),stat,round(time.time()-start,1),flush=True)
    print('GENERAL DONE',cat,n,done,geo,ob,enh,len(badcells),len(stack),maxdep,stat,time.time()-start,flush=True)
    if badcells:print('RANGES',[(float(min(b[0][i][0] for b in badcells)),float(max(b[0][i][1] for b in badcells))) for i in range(4)],'M',float(min(b[1][0] for b in badcells)),float(max(b[1][1] for b in badcells)),flush=True)
def run_hard(cat,maxnodes=2000,probe=None,enh=True):
    global REPAIR_CUTS
    REPAIR_CUTS=[]
    root=((F(708,384),F(1098,384)),(F(773,384),F(1163,384)),(F(773,384),F(1163,384)),(F(838,384),F(1228,384)))
    Mr=(F(3,8),F(3,4));stack=[(root,Mr,None,0)]
    n=done=geo=ob=hd=0;tries=0;start=time.time();maxdep=0;un=[]
    while stack and n<maxnodes:
        bx,M,cuts,dep=stack.pop();n+=1;maxdep=max(maxdep,dep);bx=tighten(bx)
        if n%25==0:print('GLOBAL STATUS',cat,n,done,geo,ob,hd,tries,len(un),len(stack),round(time.time()-start,1),flush=True)
        if bx is None:geo+=1;continue
        E=GEngine(bx,(cat,*M),bad2=[(4,p) for p in MASK]+[(4,(j,k,0)) for j,k in pairs[4:] if (j,k) not in MASK],cuts=cuts)
        ok,val,q,keep,it=E.minimax(8)
        if ok:done+=1;continue
        if q is not None:
            # inexpensive exact cap tightening of M, no nonlinear refinements.
            rr,empty=E.range(MIDX,0)
            if empty:ob+=1;continue
            l,u=rr;M1=M
            if l is not None:M1=(max(M1[0],round_down(l)),M1[1])
            if u is not None:M1=(M1[0],min(M1[1],round_up(u)))
            # Under prior sixth-row exclusion actual M is attained among the five retained rows.
            # Each independent exact row upper is valid simultaneously; take their maximum.
            ups=[];badcap=False
            for r in range(5):
                c=[F(0)]*E.n
                for h in range(4):c[KDIM+E.stride*r+h]=-1
                bnd,empty,_=E.linear(c,0)
                if empty:badcap=True;break
                if bnd is None:break
                ups.append(-bnd)
            if badcap:ob+=1;continue
            if len(ups)==5:M1=(M1[0],min(M1[1],round_up(max(ups))))
            if M1[0]>M1[1]:ob+=1;continue
            if M1[1]-M1[0]<F(4,5)*(M[1]-M[0]):
                M=M1
                E=GEngine(bx,(cat,*M),bad2=[(4,p) for p in MASK]+[(4,(j,k,0)) for j,k in pairs[4:] if (j,k) not in MASK],cuts=E.cuts)
                ok,val,q,keep,it=E.minimax(8)
                if ok:done+=1;print('LP CUT',n,bx,M,val,flush=True);continue
            else:keep=E.cuts
        widths=[float((h-l)/(1+l)) for l,h in bx]+[float((M[1]-M[0])/(1+M[0]))*1.5]
        j=max(range(5),key=lambda i:widths[i])
        if enh and q is not None and max(widths)<.12 and val>11.2:
            tries+=1;ee,keep1=hard_delete_engine(E,niter=4,verbose=False);keep=keep1
            if ee:hd+=1;continue
        if probe is not None and max(widths)<probe:un.append((bx,M,val));continue
        if max(widths)<1e-6:raise RuntimeError(('UNRESOLVED',cat,bx,M,val))
        if j<4:
            l,h=bx[j];md=(l+h)/2
            stack.append((bx[:j]+((md,h),)+bx[j+1:],M,keep,dep+1));stack.append((bx[:j]+((l,md),)+bx[j+1:],M,keep,dep+1))
        else:
            l,h=M;md=(l+h)/2
            stack.append((bx,(md,h),keep,dep+1));stack.append((bx,(l,md),keep,dep+1))
        if n%20==0:print('HARD RUN',cat,n,done,geo,ob,hd,tries,len(un),len(stack),dep,maxdep,round(val,5),[round(float((l+h)/2),4) for l,h in bx],round(float(sum(M)/2),4),round(time.time()-start,1),flush=True)
    print('HARD DONE',cat,n,done,geo,ob,hd,tries,len(un),len(stack),maxdep,time.time()-start,flush=True)
    return not stack and not un and n==2*(done+geo+ob+hd)-1
    if un:print('RANGES',[(float(min(b[0][i][0] for b in un)),float(max(b[0][i][1] for b in un))) for i in range(4)],'M',float(min(b[1][0] for b in un)),float(max(b[1][1] for b in un)),flush=True)

# Explicit 27 pairwise-intersecting masks; requires independently established unique-cutter + compact A/M premises.
MASKS=[]
for r in range(4):
 for es in combinations(pairs[4:],r):
  if all(set(e)&set(f) for e,f in combinations(es,2)):MASKS.append(es)
assert len(MASKS)==27
if __name__=='__main__':
    for ii in (list(map(int,sys.argv[1:])) if len(sys.argv)>1 else range(27)):
        MASK=MASKS[ii]
        print('MASK GLOBAL START',ii,MASK,flush=True)
        ok=run_hard(-1,maxnodes=1000,probe=.025,enh=True)
        print('MASK GLOBAL RESULT',ii,ok,flush=True)
        assert ok,ii
