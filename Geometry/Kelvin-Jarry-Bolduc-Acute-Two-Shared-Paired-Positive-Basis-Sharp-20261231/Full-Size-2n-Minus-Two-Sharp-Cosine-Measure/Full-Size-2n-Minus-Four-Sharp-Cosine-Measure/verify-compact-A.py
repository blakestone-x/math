import numpy as np,sys,time,math
from scipy.optimize import linprog
from fractions import Fraction as F
from itertools import product
DEN=100000
N=4;KDIM=15;AIDX=10;MIDX=14
pairs=[(i,i) for i in range(4)]+[(i,j) for i in range(4) for j in range(i+1,4)]
def make(box,cuts,extra=None,bad=None,bad2=None,exact=False,phase=False,only=None):
    conv=F if exact else float
    lo=[conv(l) for l,h in box];hi=[conv(h) for l,h in box]
    tau=min(conv(1),1/sum(1/(l+1) for l in lo));o=1-2*tau
    # bad = (row index or 5 new, lower T threshold)
    m=max([5]+([1+bad[0]] if bad is not None else [])+([1+bad2[0]] if bad2 is not None else []))
    nk=6+len(extra or []);stride=5+nk;n=KDIM+stride*m+1;S=n-1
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
            ss,L=extra[k-6];L=conv(L)
            return [conv(i not in ss) for i in range(4)],[[L if i in ss and j in ss else conv(0) for j in range(4)] for i in range(4)]
        raise ValueError(k)
    for k in range(nk):
        if k==0:z={j:1 if i==h else 2 for j,(i,h) in enumerate(pairs)}
        if k==1:z={j:(tau*(lo[i]+1)+o if i==h else 2*o) for j,(i,h) in enumerate(pairs)}
        if 2<=k<6:
            ii=k-2
            z={j:(lo[ii] if i==h==ii else 0 if ii in (i,h) else 1 if i==h else 2) for j,(i,h) in enumerate(pairs)}
        if k>=6:
            ss,L=extra[k-6];L=conv(L);z={j:(1 if i==h else 2)*(L if i in ss and h in ss else 1 if i not in ss and h not in ss else 0) for j,(i,h) in enumerate(pairs)}
        for i in range(m):z[KDIM+stride*i+5+k]=1
        shift=conv(0)
        if k==1:
            for jj in range(4):z[AIDX+jj]=tau;shift+=tau*lo[jj]
        if 2<=k<6:z[AIDX+k-2]=1;shift+=lo[k-2]
        if k==6 and bad is not None:
            z[MIDX]=Rlo*Mtan_slope;shift-=Rlo*Mtan_const
        z[S]=-1;add(z,(12 if phase else 0)+shift)
    for h in range(3):add({AIDX+h:1,AIDX+h+1:-1},0)
    add({j:-(1 if i==h else 2) for j,(i,h) in enumerate(pairs)},-Rlo)
    add({j:1 if i==h else 2 for j,(i,h) in enumerate(pairs)},rhi)
    for j in range(4):add({j:1},U[j])
    for i in range(m):
        j=KDIM+stride*i
        for h in range(4):
            mn=1/hi[h] if i==h else conv(0)
            # product lower envelopes, both necessary for all-row upper constraint
            z={j+l:lo[h] if l==h else -1 for l in range(4)};z[AIDX+h]=mn;add(z,1+mn*lo[h])
            z={j+l:hi[h] if l==h else -1 for l in range(4)};z[AIDX+h]=maxa;add(z,1+maxa*hi[h])
            if i==h:
                # product upper envelopes, both necessary for selected equality
                z={j+l:-hi[h] if l==h else 1 for l in range(4)};z[AIDX+h]=-mn;add(z,-1-mn*hi[h])
                z={j+l:-lo[h] if l==h else 1 for l in range(4)};z[AIDX+h]=-maxa;add(z,-1-maxa*lo[h])
        if i<4:
            rr=(lo[i]+hi[i])/2;coef=2/(rr-1)**2
            add({j+5:-1,AIDX+i:-coef},-2/(rr-1)-coef*rr)
        if i==4:
            # cutter sum actual A_j a_j >=1; each sum of upper envelopes >= actual
            for bits in product((0,1),repeat=4):
                z={};shift=conv(0)
                for h,v in enumerate(bits):
                    if v==0:z[j+h]=-hi[h]
                    else:z[j+h]=-lo[h];z[AIDX+h]=-maxa;shift+=maxa*lo[h]
                add(z,-1-shift)
    if bad is not None:
        for i in range(m):
            j=KDIM+stride*i;z={j+l:1 for l in range(4)};z[MIDX]=-1;add(z,0)
        j=KDIM+stride*bad[0];z={j+l:-1 for l in range(4)};z[MIDX]=1;add(z,0)
    if bad2 is not None:
        j=KDIM+stride*bad2[0];ss,L=bad2[1:];L=conv(L)
        add({j+l:-L if l in ss else 1 for l in range(4)},-1)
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
                coef=(tau if k==1 else 1)/hi[i]**2;z[AIDX+i]=coef;shift=coef*lo[i]
            if k==6 and bad is not None:
                tmin=1/hi[i] if i<4 else tc if i==4 else conv(0)
                if i==bad[0]:tmin=max(tmin,conv(bad[1]))
                z[MIDX]=tmin*tmin*Mtan_slope;shift-=tmin*tmin*Mtan_const
            add(z,1-2*w+q+shift,cut)
    bounds=[(1,12)]*4+[(-12,12)]*6+list(box)+([(bad[1],bad[2])] if bad is not None else [(0,0)])+([(0,3)]*4+[(0,F(12,13))]+[(0,12)]*nk)*m+[(0,100)]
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
    return list(dict.fromkeys(cuts))
def exact_lower(box,cuts,extra,bad,bad2,phase,y):
    yd={j:F(int(round(float(v)*10**10)),10**10) for j,v in enumerate(y) if v < -1e-12}
    yd={j:min(F(0),v) for j,v in yd.items() if v}
    rows,rhs,bounds,meta,_=make(box,cuts,extra,bad,bad2,exact=True,phase=phase,only=yd)
    assert len(rows)==len(yd)
    c=[F(0)]*len(bounds);c[-1]=F(1);value=F(0)
    for yy,z,bb in zip(yd.values(),rows,rhs):
        value+=yy*bb
        for j,v in z.items():c[j]-=yy*v
    for v,(lo,hi) in zip(c,bounds):value+=v*(lo if v>=0 else hi)
    return value
def solve(box,cuts=None,niter=20,extra=None,bad=None,bad2=None,stop=F(12)):
    m=max([5]+([1+bad[0]] if bad is not None else [])+([1+bad2[0]] if bad2 is not None else []))
    nk=6+len(extra or []);stride=5+nk
    cuts=list(cuts if cuts is not None else starter(m,nk));seen=set(cuts)
    phase=False;res=None
    def append(c):
        if c in seen:return False
        seen.add(c);cuts.append(c);return True
    def rounded(v):return tuple(int(round(float(t)*DEN)) for t in np.minimum(np.maximum(v,-1000),1000))
    for it in range(niter+1):
        rows,rhs,bounds,meta,law=make(box,cuts,extra,bad,bad2,phase=phase)
        n=len(bounds);c=np.zeros(n);c[-1]=1
        res=linprog(c,A_ub=np.array(rows),b_ub=np.array(rhs),bounds=[tuple(map(float,b)) for b in bounds],method="highs")
        if res.status==2 and not phase:phase=True;continue
        if not res.success:return(False,-1e6,it,cuts,None)
        target=0 if phase else float(stop)
        if res.fun>target+1e-7:
            val=exact_lower(box,cuts,extra,bad,bad2,phase,res.ineqlin.marginals)
            if val>(0 if phase else stop):
                keep=[tag for tag,y in zip(meta,res.ineqlin.marginals) if tag is not None and y < -1e-12]
                return(True,float(val),it,keep+cuts[-16:],res.x)
        if it==niter:break
        q=res.x;K=np.zeros((4,4))
        for j,(i,h) in enumerate(pairs):K[i,h]=K[h,i]=q[j]
        nc=0
        for i in range(4):
            kk=K.copy();kk[i,i]-=1;e,v=np.linalg.eigh(kk)
            if e[0]<-1e-7:nc+=append((0,rounded(v[:,0]),i,0))
        for i in range(m):
            j=KDIM+stride*i;x=q[j:j+4];C=q[j+4]
            kk=np.zeros((5,5));kk[:4,:4]=K;kk[4,:4]=kk[:4,4]=x;kk[4,4]=C
            e,v=np.linalg.eigh(kk)
            if e[0]<-1e-7 and abs(v[4,0])>1e-8:nc+=append((1,rounded(-v[:4,0]/v[4,0]),i,0))
            for k in range(nk):
                l,M=law(k);l=np.array(l);M=np.array(M);g=1+l@x
                val=(g*g+x@M@x)/(1-C)-1
                if val>q[j+5+k]+1e-7:
                    vv=np.concatenate(([g],x))/(1-C);nc+=append((2,rounded(vv),i,k))
        if nc==0:break
    if res and res.success:
        keep=[tag for tag,y in zip(meta,res.ineqlin.marginals) if tag is not None and y < -1e-12]
        return(False,res.fun,it,keep+cuts[-24:],res.x)
    return(False,-1e6,it,cuts,None)
def tighten(box):
    lo=[x[0] for x in box];hi=[x[1] for x in box]
    for j in range(1,4):lo[j]=max(lo[j],lo[j-1])
    for j in range(2,-1,-1):hi[j]=min(hi[j],hi[j+1])
    if any(l>h for l,h in zip(lo,hi)):return None
    return tuple(zip(lo,hi))
def simple(box):
    lo=[l for l,h in box];hi=[h for l,h in box]
    ms=[2/(h-1) for h in hi];tc=1/hi[-1];mc=2*tc+tc*tc
    rhi=12-sum(ms)-mc
    if rhi<1:return True
    tau=min(F(1),1/sum(1/(l+1) for l in lo));o=1-2*tau
    pp=[1/(h+1) for h in hi]
    rs=[(1-tau*x)/(1-x)**2-1 for x in pp]
    tr=tau*sum(l+1 for l in lo)+o*(rhi if o<0 else 1)+sum(rs)+(1+(1-tau)*tc)**2-1
    if tr>12:return True
    for j in range(4):
        z=lo[j]+1+1/hi[j]+sum(2/hi[i]+1/hi[i]**2 for i in range(4) if i!=j)
        if z>12:return True
    return False
def probe(width=.1,maxnodes=50000):
    root=tuple((F(7,6),F(12)) for _ in range(4));stack=[(root,starter(5,6),0)];n=0;done=0;geo=0;bad=[];start=time.time();maxdep=0
    while stack and n<maxnodes:
        bx,cuts,dep=stack.pop();n+=1;maxdep=max(maxdep,dep);bx=tighten(bx)
        if bx is None or simple(bx):geo+=1;continue
        ok,v,it,keep,x=solve(bx,cuts,niter=8)
        if ok:done+=1;continue
        widths=[float(h-l) for l,h in bx];j=max(range(4),key=lambda i:widths[i])
        if widths[j]<=width:
            bad.append((bx,v));continue
        l,u=bx[j];mid=(l+u)/2
        stack.append((bx[:j]+((mid,u),)+bx[j+1:],keep,dep+1));stack.append((bx[:j]+((l,mid),)+bx[j+1:],keep,dep+1))
        if n%100==0:print('prog',n,done,geo,len(bad),len(stack),dep,round(time.time()-start,1),flush=True)
    assert not stack and n==2*(done+geo+len(bad))-1
    wanted=((F(708,384),F(1098,384)),(F(773,384),F(1163,384)),(F(773,384),F(1163,384)),(F(838,384),F(1228,384)))
    assert all(all(wanted[i][0]<=b[0][i][0]<=b[0][i][1]<=wanted[i][1] for i in range(4)) for b in bad)
    print('PROBE',n,done,geo,len(bad),len(stack),maxdep,time.time()-start,flush=True)
    if bad:
        print('range',[(float(min(b[0][i][0] for b in bad)),float(max(b[0][i][1] for b in bad))) for i in range(4)],'min',min(v for b,v in bad),flush=True)

if __name__=='__main__':probe(.25,50000)
