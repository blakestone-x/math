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
    m=max([5]+([1+bad[0]] if bad is not None else [])+[1+bb[0] for bb in (bad2 or [])])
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
    for h in range(3):
        add({AIDX+h:1,AIDX+h+1:-1},0);add({AIDX+h:-1,AIDX+h+1:1},0)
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
    for bb in (bad2 or []):
        j=KDIM+stride*bb[0];ss,L=bb[1:];L=conv(L)
        add({j+l:-L if l in ss else 1 for l in range(4)},-1)
    # Average the actual cap-feasible point over coordinate permutations preserving every retained marker and witness.
    fixed=set()
    if bad is not None and bad[0]<4:fixed.add(bad[0])
    for bb in (bad2 or []):
        if bb[0]<4:fixed.add(bb[0])
        fixed.update(set(range(4))-set(bb[1]))
    for ss,L in (extra or []):
        if len(ss)<4:fixed.update(set(range(4))-set(ss))
    free=[i for i in range(4) if i not in fixed]
    def eq(i,j):
        if i==j:return
        add({i:1,j:-1},0);add({i:-1,j:1},0)
    for u,v in zip(free[:-1],free[1:]):
        pi=list(range(4));pi[u],pi[v]=pi[v],pi[u]
        for j,(a0,b0) in enumerate(pairs):eq(j,pairs.index(tuple(sorted((pi[a0],pi[b0])))))
        for r in range(m):
            r0=pi[r] if r<4 else r;j=KDIM+stride*r;j0=KDIM+stride*r0
            for l in range(4):eq(j+l,j0+pi[l])
            eq(j+4,j0+4)
            for k in range(nk):
                k0=2+pi[k-2] if 2<=k<6 else k
                eq(j+5+k,j0+5+k0)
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
def make_band(box,cuts,extra=None,bad=None,bad2=None,exact=False,phase=False,only=None):
    conv=F if exact else float
    lo=[conv(l) for l,h in box];hi=[conv(h) for l,h in box]
    tau=min(conv(1),1/sum(1/(l+1) for l in lo));o=1-2*tau
    # bad = (row index or 5 new, lower T threshold)
    m=max([5]+([1+bad[0]] if bad is not None else [])+[1+bb[0] for bb in (bad2 or [])])
    nk=6+len(extra or []);stride=5+nk;n=KDIM+stride*m+1;S=n-1
    rows=[];rhs=[];meta=[];nrows=0
    maxa=conv(bad[2]) if bad is not None else conv(3)
    delta=conv(DELTA)
    # scalar necessary lower/upper R and U from positive/triangle budgets
    ms=[2/(h+delta-1) for h in hi];tc=1/(hi[-1]+delta);mc=2*tc+tc*tc;rhi=12-sum(ms)-mc
    base=tau*sum(l+1 for l in lo)+o*(rhi if o<0 else 1);pp=[1/(h+delta+1) for h in hi]
    rr=[(1-tau*x)/(1-x)**2-1 for x in pp];rc=(1+(1-tau)*tc)**2-1
    U=[conv(12)]*4
    for _ in range(3):
        W=12-base-sum(rr)-rc
        if W<0:break
        U=[min(u,1+W/(tau*(l+1))) for u,l in zip(U,lo)]
        cc=[1/((h+delta)**2*u) for h,u in zip(hi,U)]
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
    for h in range(3):
        add({AIDX+h:1,AIDX+h+1:-1},0);add({AIDX+h:-1,AIDX+h+1:1},0)
    add({j:-(1 if i==h else 2) for j,(i,h) in enumerate(pairs)},-Rlo)
    add({j:1 if i==h else 2 for j,(i,h) in enumerate(pairs)},rhi)
    for j in range(4):add({j:1},U[j])
    for i in range(m):
        j=KDIM+stride*i
        for h in range(4):
            mn=1/(hi[h]+delta) if i==h else conv(0)
            # product lower envelopes, both necessary for all-row upper constraint
            z={j+l:lo[h] if l==h else -1 for l in range(4)};z[AIDX+h]=mn;add(z,1+mn*lo[h])
            z={j+l:hi[h] if l==h else -1 for l in range(4)};z[AIDX+h]=maxa;add(z,1+maxa*hi[h])
            if i==h:
                # product upper envelopes, both necessary for selected equality
                z={j+l:-hi[h]-delta if l==h else 1 for l in range(4)};z[AIDX+h]=-mn;add(z,-1-mn*hi[h])
                z={j+l:-lo[h]-delta if l==h else 1 for l in range(4)};z[AIDX+h]=-maxa;add(z,-1-maxa*lo[h])
        if i<4:
            rr=(lo[i]+hi[i])/2;coef=2/(rr+delta-1)**2
            add({j+5:-1,AIDX+i:-coef},-2/(rr+delta-1)-coef*rr)
        if i==4:
            # cutter sum actual A_j a_j >=1; each sum of upper envelopes >= actual
            for bits in product((0,1),repeat=4):
                z={};shift=conv(0)
                for h,v in enumerate(bits):
                    if v==0:z[j+h]=-hi[h]-delta
                    else:z[j+h]=-lo[h]-delta;z[AIDX+h]=-maxa;shift+=maxa*lo[h]
                add(z,-1-shift)
    if bad is not None:
        for i in range(m):
            j=KDIM+stride*i;z={j+l:1 for l in range(4)};z[MIDX]=-1;add(z,0)
        j=KDIM+stride*bad[0];z={j+l:-1 for l in range(4)};z[MIDX]=1;add(z,0)
    for bb in (bad2 or []):
        j=KDIM+stride*bb[0];ss,L=bb[1:];L=conv(L)
        add({j+l:-L if l in ss else 1 for l in range(4)},-1)
    # Average the actual cap-feasible point over coordinate permutations preserving every retained marker and witness.
    fixed=set()
    if bad is not None and bad[0]<4:fixed.add(bad[0])
    for bb in (bad2 or []):
        if bb[0]<4:fixed.add(bb[0])
        fixed.update(set(range(4))-set(bb[1]))
    for ss,L in (extra or []):
        if len(ss)<4:fixed.update(set(range(4))-set(ss))
    free=[i for i in range(4) if i not in fixed]
    def eq(i,j):
        if i==j:return
        add({i:1,j:-1},0);add({i:-1,j:1},0)
    for u,v in zip(free[:-1],free[1:]):
        pi=list(range(4));pi[u],pi[v]=pi[v],pi[u]
        for j,(a0,b0) in enumerate(pairs):eq(j,pairs.index(tuple(sorted((pi[a0],pi[b0])))))
        for r in range(m):
            r0=pi[r] if r<4 else r;j=KDIM+stride*r;j0=KDIM+stride*r0
            for l in range(4):eq(j+l,j0+pi[l])
            eq(j+4,j0+4)
            for k in range(nk):
                k0=2+pi[k-2] if 2<=k<6 else k
                eq(j+5+k,j0+5+k0)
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
                coef=(tau if k==1 else 1)/(hi[i]+delta)**2;z[AIDX+i]=coef;shift=coef*lo[i]
            if k==6 and bad is not None:
                tmin=1/(hi[i]+delta) if i<4 else tc if i==4 else conv(0)
                if i==bad[0]:tmin=max(tmin,conv(bad[1]))
                z[MIDX]=tmin*tmin*Mtan_slope;shift-=tmin*tmin*Mtan_const
            add(z,1-2*w+q+shift,cut)
    bounds=[(1,12)]*4+[(-12,12)]*6+list(box)+([(bad[1],bad[2])] if bad is not None else [(0,0)])+([(0,3)]*4+[(0,F(12,13))]+[(0,12)]*nk)*m+[(0,100)]
    return(rows,rhs,bounds,meta,law)
def exact_lower_band(box,cuts,extra,bad,bad2,phase,y):
    yd={j:F(int(round(float(v)*10**10)),10**10) for j,v in enumerate(y) if v < -1e-12}
    yd={j:min(F(0),v) for j,v in yd.items() if v}
    rows,rhs,bounds,meta,_=make_band(box,cuts,extra,bad,bad2,exact=True,phase=phase,only=yd)
    assert len(rows)==len(yd)
    c=[F(0)]*len(bounds);c[-1]=F(1);value=F(0)
    for yy,z,bb in zip(yd.values(),rows,rhs):
        value+=yy*bb
        for j,v in z.items():c[j]-=yy*v
    for v,(lo,hi) in zip(c,bounds):value+=v*(lo if v>=0 else hi)
    return value
def solve_band(box,cuts=None,niter=20,extra=None,bad=None,bad2=None,stop=F(12)):
    m=max([5]+([1+bad[0]] if bad is not None else [])+[1+bb[0] for bb in (bad2 or [])])
    nk=6+len(extra or []);stride=5+nk
    cuts=list(cuts if cuts is not None else starter(m,nk));seen=set(cuts)
    phase=False;res=None
    def append(c):
        if c in seen:return False
        seen.add(c);cuts.append(c);return True
    def rounded(v):return tuple(int(round(float(t)*DEN)) for t in np.minimum(np.maximum(v,-1000),1000))
    for it in range(niter+1):
        rows,rhs,bounds,meta,law=make_band(box,cuts,extra,bad,bad2,phase=phase)
        n=len(bounds);c=np.zeros(n);c[-1]=1
        res=linprog(c,A_ub=np.array(rows),b_ub=np.array(rhs),bounds=[tuple(map(float,b)) for b in bounds],method="highs")
        if res.status==2 and not phase:phase=True;continue
        if not res.success:return(False,-1e6,it,cuts,None)
        target=0 if phase else float(stop)
        if res.fun>target+1e-7:
            val=exact_lower_band(box,cuts,extra,bad,bad2,phase,res.ineqlin.marginals)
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
DELTA=F(0)
active=[F(1,10**k) for k in [3,4,5,6,7]]
accepted=0
dropped=[]
last_cert=None
def transport(box,cuts,extra,bad,bad2,phase,y):
    global DELTA,accepted,active
    accepted+=1
    for dd in active[:]:
        DELTA=dd
        v=exact_lower_band(box,cuts,extra,bad,bad2,phase,y)
        if v<=(0 if phase else 12):
            ok,vl,ii,kk,xx=solve_band(box,cuts,niter=35,extra=extra,bad=bad,bad2=bad2)
            if ok:continue
            active.remove(dd);dropped.append((str(dd),accepted,float(v)))
            print('BAND drop',str(dd),accepted,float(v),flush=True)
    DELTA=F(0)
def transport_geo(A,M,cat):
    global DELTA,active
    for dd in active[:]:
        l,h=A;ml,mh=M
        m=2/(h+dd-1);tc=1/(h+dd);mc=2*tc+tc*tc;extra=2*ml+ml*ml
        cost=(1+3*m+mc+max(m,extra)) if cat==0 else (1+4*m+max(mc,extra)) if cat==4 else (1+4*m+mc+extra)
        if not (mh*(h+dd)<1 or cost>12):
            active.remove(dd);dropped.append((str(dd),accepted,'geo'))
            print('BAND drop geometry',str(dd),accepted,flush=True)
def solve(box,cuts=None,niter=20,extra=None,bad=None,bad2=None,stop=F(12)):
    global last_cert
    last_cert=None
    m=max([5]+([1+bad[0]] if bad is not None else [])+[1+bb[0] for bb in (bad2 or [])])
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
                last_cert=(box,cuts.copy(),extra,bad,bad2,phase,res.ineqlin.marginals.copy())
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
def eqsimple(A,M,cat):
    l,h=A;ml,mh=M
    if mh*h<1:return True
    m=2/(h-1);tc=1/h;mc=2*tc+tc*tc
    extra=2*ml+ml*ml
    if cat==0:cost=1+3*m+mc+max(m,extra)
    elif cat==4:cost=1+4*m+max(mc,extra)
    else:cost=1+4*m+mc+extra
    return cost>12
def eqenhance(bx,M,cat,keep):
    ml,mh=M;allS=(0,1,2,3);base=[(allS,1/mh)]
    def rec(bad2,keep,depth,omit):
        m=max([5,cat+1]+[bb[0]+1 for bb in bad2]);ss=tuple(i for i in range(4) if i!=omit)
        st=list(dict.fromkeys(keep+[c for c in starter(m,8) if c[0]==2 and c[3]==7]))
        def good(L,st):
            return solve(bx,st,niter=30,extra=base+[(ss,L)],bad=(cat,ml,mh),bad2=bad2)
        l=1/mh;h=max(l,bx[0][1]);ok,v,it,gkeep,x=good(h,st)
        if not ok:return None
        gc=last_cert
        for _ in range(7):
            md=(l+h)/2;ok1,v1,i1,k1,x1=good(md,gkeep)
            if ok1:h=md;gkeep=k1;gc=last_cert
            else:l=md
        certs=[gc]
        fixed={omit}
        if cat<4:fixed.add(cat)
        for ii,S0,L0 in bad2:
            if ii<4:fixed.add(ii)
            fixed.update(set(range(4))-set(S0))
        free=[i for i in range(4) if i not in fixed]
        ids=sorted(fixed)+free[:1]+list(range(4,m+1))
        for i in ids:
            st=keep if i<m else list(dict.fromkeys(keep+[c for c in starter(m+1,7) if c[0]!=0 and c[2]==m]))
            nextbad=bad2+[(i,ss,h)]
            ok1,v1,it1,k1,x1=solve(bx,st,niter=30,extra=base,bad=(cat,ml,mh),bad2=nextbad)
            if ok1:certs.append(last_cert)
            else:
                if depth>=2:return None
                nxt=i if i<4 and i!=omit else next((q for q in range(4) if q!=omit),0)
                cc=rec(nextbad,k1,depth+1,nxt)
                if cc is None:return None
                certs.extend(cc)
        return certs
    ans=rec([],keep,0,0)
    if ans is None:return False
    for cc in ans:transport(*cc)
    return True
def eqrun(cat,maxnodes=30000):
    A=(F(7,6),F(12));M=(F(1,12),F(3));stack=[(A,M,starter(6 if cat==5 else 5,7),0)];n=0;done=0;geo=0;enh=0;maxdep=0;start=time.time()
    while stack and n<maxnodes:
        A,M,cuts,d=stack.pop();n+=1;maxdep=max(maxdep,d)
        if eqsimple(A,M,cat):transport_geo(A,M,cat);geo+=1;continue
        bx=(A,)*4;ok,v,it,keep,x=solve(bx,cuts,niter=10,extra=[((0,1,2,3),1/M[1])],bad=(cat,M[0],M[1]))
        if ok:transport(*last_cert);done+=1;continue
        widths=[float((A[1]-A[0])/(1+A[0])),float((M[1]-M[0])/(1+M[0]))]
        if max(widths)<.07 and v>11.6:
            if eqenhance(bx,M,cat,keep):enh+=1;continue
        if max(widths)<1e-7:raise RuntimeError(('UNRESOLVED',cat,A,M,v))
        if widths[0]>widths[1]:
            l,h=A;md=(l+h)/2;stack.append(((md,h),M,keep,d+1));stack.append(((l,md),M,keep,d+1))
        else:
            l,h=M;md=(l+h)/2;stack.append((A,(md,h),keep,d+1));stack.append((A,(l,md),keep,d+1))
        if n%100==0:print("EQ",cat,n,done,geo,enh,len(stack),d,maxdep,v,float(sum(A)/2),float(sum(M)/2),round(time.time()-start,1),flush=True)
    if stack:raise RuntimeError(('NODE BUDGET',cat,n,len(stack),maxdep))
    assert n==2*(done+geo+enh)-1
    ans={"Tmax_category":cat,"nodes":n,"leaves":done+geo+enh,"ordinary":done,"geometry":geo,"enhanced":enh,"max_depth":maxdep,"status":"PASS"}
    print(ans,flush=True);return ans

if __name__=="__main__":
    import scipy,json
    cats=list(map(int,sys.argv[1:])) if len(sys.argv)>1 else [0,4,5]
    assert len(set(cats))==len(cats) and all(i in [0,4,5] for i in cats)
    print({"scipy":scipy.__version__,"Tmax_categories":cats},flush=True)
    ans=[eqrun(i) for i in cats]
    if set(cats)=={0,4,5}:
        assert F(1,10**6) in active, "Required 10^-6 band failed"
        print("BAND_1E_6_PASS",flush=True)
    print("TRANSPORT",{"delta_survived":[str(d) for d in active],"dropped":dropped,"exact_checks":accepted},flush=True)
    print(json.dumps({"categories":len(ans),"nodes":sum(a["nodes"] for a in ans),"leaves":sum(a["leaves"] for a in ans),"ordinary":sum(a["ordinary"] for a in ans),"geometry":sum(a["geometry"] for a in ans),"enhanced":sum(a["enhanced"] for a in ans),"status":"PASS"}),flush=True)
