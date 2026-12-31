import numpy as np, sys,time,math
from scipy.optimize import linprog
from fractions import Fraction as F
from itertools import product
DEN=100000
# Marker IDs A,B,D,positive gamma,negative gamma,optional bad positive/negative signed endpoint.
def partitions(xs):
    if not xs: yield []
    else:
        a,*tail=xs
        for p in partitions(tail):
            yield [[a]]+p
            for j in range(len(p)): yield p[:j]+[[a]+p[j]]+p[j+1:]
P=[p for p in partitions([0,1,3,4]) if all(not (3 in s and 4 in s) for s in p)]
LAM=F(17,20); TH=F(17,20)
def make(box,parts,cuts,extra=False,bad=0,exact=False,phase=False,only=None):
    conv=F if exact else float
    (al,ah),(bl,bh),(dl,dh),(pl,ph)=[tuple(map(conv,x)) for x in box]
    LAM0=conv(LAM);TH0=conv(TH)
    m=len(parts);nk=5 if extra else 4;stride=4+nk;n=7+stride*m;S=n-1
    rows=[];rhs=[];meta=[];nrows=0
    def add(dic,b,tag=None):
        nonlocal nrows
        jj=nrows;nrows+=1
        if only is not None and jj not in only:return
        if phase:dic[S]=-1 # phase minimax violation: original s retained? replaced below by fixed cap
        if exact:
            rows.append({j:conv(v) for j,v in dic.items() if v!=0});rhs.append(conv(b));meta.append(tag)
        else:
            z=np.zeros(n)
            for j,v in dic.items():z[j]+=v
            rows.append(z);rhs.append(b);meta.append(tag)
    def ki(v):
        a,b,c=v
        return {0:a*a,1:b*b,2:c*c,3:2*a*b,4:2*a*c,5:2*b*c}
    def law(k):
        if k==0:return [(1,1,1,0,1),(0,0,0,1,1)]
        if k==1:return [(1,0,1,0,1),(0,1,0,0,ah),(0,0,0,1,1+ah)]
        if k==2:return [(1,1,0,0,1),(0,0,1,0,bh),(0,0,0,1,1+bh)]
        if k==3:return [(1,0,0,0,1),(0,1,1,0,dh),(0,0,0,1,1+dh)]
        if k==4:return [(1,0,1,0,1),(0,1,0,0,ah/LAM0),(0,0,0,1,(LAM0+ah)/(LAM0+TH0*TH0*ah))]
        raise ValueError(k)
    # phase mode compares all laws to cap11, relax every inequality by S
    for k in range(nk):
        if k==3:continue
        if k==0:z={0:1,1:1,2:1,3:2}
        if k==1:z={0:1/ah,1:1,2:1/(1+ah)}
        if k==2:z={0:1,1:1/bh,2:1/(1+bh)}
        if k==3:z={0:1/dh,1:1/dh,3:2/dh,2:1/(1+dh)}
        if k==4:z={0:LAM0/ah,1:1,2:(LAM0+TH0*TH0*ah)/(LAM0+ah)}
        for i in range(m):z[6+stride*i+4+k]=1
        z[S]=-1;add(z,11 if phase else 0)
    for i,part in enumerate(parts):
        j=6+stride*i
        add({j:1,j+1:-ah},ah);add({j+1:1,j:-bh},bh);add({j:1,j+1:1},dh)
        add({j+2:1,j:-ph,j+1:-ph},ph);add({j+2:-1,j:-1/pl,j+1:-1/pl},1/pl)
        if 0 in part:add({j:-1,j+1:al},-al)
        if 1 in part:add({j+1:-1,j:bl},-bl)
        if 2 in part:add({j:-1,j+1:-1},-dl)
        if 3 in part:add({j+2:-1,j:pl,j+1:pl},-pl)
        if 4 in part:add({j+2:1,j:1/ph,j+1:1/ph},-1/ph)
        if 5 in part:
            if bad==1:
                add({j+2:-1},0);add({j+2:-TH0,j:-LAM0/al,j+1:1},-1)
            elif bad==-1:
                add({j+2:1},0);add({j+2:TH0,j:-LAM0/al,j+1:1},-1)
            else:raise ValueError("bad")
    jp=6+stride*next(i for i,g in enumerate(parts) if 3 in g)
    jm=6+stride*next(i for i,g in enumerate(parts) if 4 in g)
    for nw in range(10,161,2):
        ww=conv(nw)/40
        add({jp+2:-ww,jm+2:1/ww,jp:conv(F(82,100)),jp+1:conv(F(82,100)),jm:conv(F(82,100)),jm+1:conv(F(82,100))},-2)
    for cut in cuts:
        typ,vi,i,k=cut;v=tuple(conv(z)/DEN for z in vi)
        if typ==0:
            z=ki(v);add({j:-a for j,a in z.items()},-v[i]**2,cut)
        if typ==1:
            j=6+stride*i;z={k:-a for k,a in ki(v).items()}
            for k0 in range(3):z[j+k0]=2*v[k0]
            z[j+3]=-1;add(z,0,cut)
        if typ==2:
            j=6+stride*i;z={j+h:conv(0) for h in range(4)};const=conv(0)
            for wi,(cc,a,b,g,dd) in zip(v,law(k)):
                const+=2*wi*cc-dd*wi*wi
                for h,t in enumerate((a,b,g)):z[j+h]+=2*wi*t
                z[j+3]+=dd*wi*wi
            z[j+4+k]=-1;add(z,1-const,cut)
    bounds=[(1,11),(1,11),(1,11),(-11,11),(-11,11),(-11,11)]+([(0,1),(0,1),(-4,4),(0,F(11,12))]+[(0,11)]*nk)*m+[(0,100)]
    return (rows,rhs,bounds,meta,law)
def starter(m,nk):
    cuts=[]
    for v in product(range(-1,2),repeat=3):
        if v==(0,0,0):continue
        # avoid exact duplicate opposite for PSD only
        for i in range(2):cuts.append((0,tuple(DEN*x for x in v),i,0))
        for i in range(m):cuts.append((1,tuple(DEN*x for x in v),i,0))
    for i in range(m):
        for k in range(nk):
            length=2 if k==0 else 3
            for w in product([0,1,2],repeat=length):
                cuts.append((2,tuple(DEN*x for x in w),i,k))
    return cuts
def exact_lower(box,parts,cuts,extra,bad,phase,y):
    # Note: all y <=0 for Ax<=b, so round toward zero and enforce sign.
    yd={j:F(int(round(float(v)*10**10)),10**10) for j,v in enumerate(y) if v < -1e-12}
    yd={j:min(F(0),v) for j,v in yd.items() if v}
    rows,rhs,bounds,meta,_=make(box,parts,cuts,extra,bad,exact=True,phase=phase,only=yd)
    if len(rows)!=len(yd):raise AssertionError((len(rows),len(yd)))
    c=[F(0)]*len(bounds);c[-1]=F(1)
    value=F(0)
    for yy,z,bb in zip(yd.values(),rows,rhs):
        value+=yy*bb
        for j,v in z.items():c[j]-=yy*v
    for v,(lo,hi) in zip(c,bounds):value+=v*(lo if v>=0 else hi)
    return value
def solve(box,parts,cuts=None,niter=15,extra=False,bad=0,stop=F(11),progress=False):
    m=len(parts);nk=5 if extra else 4;stride=4+nk
    cuts=list(cuts if cuts is not None else starter(m,nk));seen=set(cuts)
    phase=False;res=None
    def append(c):
        if c in seen:return False
        seen.add(c);cuts.append(c);return True
    def rounded(v):return tuple(int(round(float(t)*DEN)) for t in np.minimum(np.maximum(v,-1000),1000))
    (al,ah),(bl,bh),(dl,dh),(pl,ph)=[tuple(map(float,x)) for x in box]
    for it in range(niter+1):
        rows,rhs,bounds,meta,law=make(box,parts,cuts,extra,bad,phase=phase)
        n=len(bounds);c=np.zeros(n);c[-1]=1
        res=linprog(c,A_ub=np.array(rows),b_ub=np.array(rhs),bounds=[tuple(map(float,b)) for b in bounds],method="highs")
        if res.status==2 and not phase:
            phase=True;continue
        if not res.success:return (False,-1e6,it,cuts,None)
        target=0 if phase else float(stop)
        if res.fun>target+1e-7:
            val=exact_lower(box,parts,cuts,extra,bad,phase,res.ineqlin.marginals)
            if val>(0 if phase else stop):
                # return active cuts plus recently appended; used cut values valid globally.
                keep=[tag for tag,y in zip(meta,res.ineqlin.marginals) if tag is not None and y < -1e-12]
                return (True,float(val),it,keep+cuts[-16:],res.x)
        if it==niter:break
        q=res.x;K=np.array([[q[0],q[3],q[4]],[q[3],q[1],q[5]],[q[4],q[5],q[2]]]);nc=0
        for i in range(2):
            kk=K.copy();kk[i,i]-=1;e,v=np.linalg.eigh(kk)
            if e[0]<-1e-7:nc+=append((0,rounded(v[:,0]),i,0))
        for i in range(m):
            j=6+stride*i;x=q[j:j+3];C=q[j+3]
            kk=np.zeros((4,4));kk[:3,:3]=K;kk[3,:3]=kk[:3,3]=x;kk[3,3]=C
            e,v=np.linalg.eigh(kk)
            if e[0]<-1e-7 and abs(v[3,0])>1e-8:nc+=append((1,rounded(-v[:3,0]/v[3,0]),i,0))
            a,b,g=x
            for k in range(nk):
                L=[(cc+aa*a+bb*b+gg*g,dd) for cc,aa,bb,gg,dd in law(k)]
                vv=sum(l*l/d for l,d in L)/(1-C)-1
                if vv>q[j+4+k]+1e-7:
                    w=rounded(np.array([l/d/(1-C) for l,d in L]));nc+=append((2,w,i,k))
        if nc==0:break
    # trim inherited cuts using active marginals, plus recent cuts
    if res and res.success:
        keep=[tag for tag,y in zip(meta,res.ineqlin.marginals) if tag is not None and y < -1e-12]
        return (False,res.fun,it,keep+cuts[-24:],res.x)
    return (False,-1e6,it,cuts,None)
def compat(box,part):
    (al,ah),(bl,bh),(dl,dh),(pl,ph)=box
    if al>bh or al>dh or bl>dh:return False
    if any(0 in g and 1 in g for g in part):
        if al*bl>=1:return False
        if (al+bl+2*al*bl)/(1-al*bl)>dh:return False
    return True
def enhance(box,part,keep):
    ecuts=list(dict.fromkeys(keep+starter(len(part),5)[-60:]))
    ok,val,it,kp,x=solve(box,part,ecuts,niter=16,extra=True)
    calls=1
    if not ok:return False,calls
    indices=sorted(range(len(part)),key=lambda j: (0 if 0 in part[j] else 1 if 3 in part[j] or 4 in part[j] else 2,j))+[len(part)]
    for j in indices:
        for sg in (1,-1):
            if j<len(part) and ((sg==1 and 4 in part[j]) or (sg==-1 and 3 in part[j])):continue
            q=[list(x) for x in part]
            if j<len(part):q[j].append(5);bcuts=keep
            else:q.append([5]);bcuts=list(dict.fromkeys(keep+[c for c in starter(len(q),4) if c[0]!=0 and c[2]==j]))
            ok1,v1,i1,kp1,x1=solve(box,q,bcuts,niter=16,bad=sg);calls+=1
            if not ok1:return False,calls
    return True,calls
def run(part,maxnodes=10000,box=None,quiet=False,enhanced=True):
    if box is None:box=((F(239,1000),F(1)),(F(239,1000),F(1)),(F(1),F(1)),(F(1),F(8,5)))
    start=time.time();stack=[(box,starter(len(part),4),0)];n=0;done=0;geocuts=0;maxdep=0;minval=100.;iters=0;enh=0;calls=0
    while stack and n<maxnodes:
        box,cuts,dep=stack.pop();n+=1;maxdep=max(dep,maxdep)
        if not compat(box,part):geocuts+=1;continue
        ok,val,it,keep,x=solve(box,part,cuts,niter=10);iters+=it
        if ok:done+=1;minval=min(minval,val);continue
        widths=[float((u-l)/(1+l)) if i<2 else 0. for i,(l,u) in enumerate(box)];j=max(range(4),key=lambda i:widths[i])
        if enhanced and val>10.45 and widths[j]<.08:
            ee,cc=enhance(box,part,keep);calls+=cc
            if ee:enh+=1;continue
        if n%100==0 and not quiet:print("prog",n,done,geocuts,enh,calls,len(stack),dep,maxdep,round(val,5),"mid",[round(float((l+u)/2),5) for l,u in box],"elapsed",round(time.time()-start,1),flush=True)
        if widths[j]<1e-5:
            raise RuntimeError(('UNRESOLVED',part,box,val,x))
        l,u=box[j];mid=(l+u)/2
        left=box[:j]+((l,mid),)+box[j+1:];right=box[:j]+((mid,u),)+box[j+1:]
        stack.append((right,keep,dep+1));stack.append((left,keep,dep+1))
    if stack:raise RuntimeError(("NODE BUDGET",part,n,len(stack),maxdep))
    assert n==2*(done+geocuts+enh)-1
    out={"partition":part,"nodes":n,"ordinary":done,"geometry":geocuts,"enhanced":enh,"enhanced_calls":calls,"leaves":done+geocuts+enh,"depth":maxdep,"iterations":iters,"smallest_ordinary_bound":minval,"status":"PASS"}
    print(out,flush=True);return out

if __name__=="__main__":
    import scipy,json
    assert F(239,1000)>0
    A0=F(239,1000);v0=1/(1+A0);rhs0=11-(1+1/A0+3*v0)
    assert rhs0>0 and 8*v0*(1+v0)>rhs0*rhs0
    p0=F(8,5);t0=p0*p0;u0=1/t0
    assert t0*(1+t0)>9 and u0*(1+u0)>F(73,100)**2 and F(141,100)**2<2
    assert 1+F(3,2)*(t0+u0)+F(141,100)*(3+F(73,100))+2*A0+A0*A0>11
    # Bound for geometric mean: (1+t+)(1+t-) >= [1+.41(t++t-)]²,
    # for 0<=t+,t-<=1: verify the two concave polynomial endpoint minima.
    c=F(41,100)
    assert 1-2*c-c*c>0 and 2*(1-2*c)+1-4*c*c>0
    assert len(P)==10 and len({tuple(sorted(tuple(sorted(g)) for g in p)) for p in P})==10
    ids=[int(s) for s in sys.argv[1:]] if len(sys.argv)>1 else list(range(len(P)))
    assert all(0<=i<len(P) for i in ids) and len(set(ids))==len(ids)
    print({"scipy":scipy.__version__,"partitions":ids},flush=True)
    ans=[run(P[i],maxnodes=100000) for i in ids]
    print(json.dumps({"partitions":len(ans),"nodes":sum(a["nodes"] for a in ans),"leaves":sum(a["leaves"] for a in ans),"ordinary":sum(a["ordinary"] for a in ans),"geometry":sum(a["geometry"] for a in ans),"enhanced":sum(a["enhanced"] for a in ans),"enhanced_calls":sum(a["enhanced_calls"] for a in ans),"status":"PASS"},separators=(",",":")),flush=True)
