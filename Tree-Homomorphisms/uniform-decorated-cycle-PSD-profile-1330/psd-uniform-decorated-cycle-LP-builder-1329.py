#!/usr/bin/env python3
"""Exact rational LP certificates for PSD arbitrary uniformly decorated cycle/tree binomial comparisons.
Optional SciPy only proposes certificates; every decision checked with Fraction.
Input trees and decorated_cycles (length, bush edge list, root, left/right multiplicities).
"""
from __future__ import annotations
import argparse, json
from collections import Counter
from functools import lru_cache
from fractions import Fraction as Q

def adjacency(edges):
    if not isinstance(edges,list) or not edges: raise ValueError("nonempty edge list required")
    g={}
    for e in edges:
        if len(e)!=2: raise ValueError("each edge has two endpoints")
        u,v=e
        if type(u) not in (int,str) or type(v) not in (int,str):raise ValueError("vertex labels must be integer or string")
        if u==v: raise ValueError("loops forbidden")
        if v in g.get(u,[]): raise ValueError("duplicate edge")
        g.setdefault(u,[]).append(v);g.setdefault(v,[]).append(u)
    if len(edges)!=len(g)-1: raise ValueError("not a tree (edge count)")
    seen=set(); todo=[next(iter(g))]
    while todo:
        v=todo.pop()
        if v in seen:continue
        seen.add(v);todo.extend(g[v])
    if len(seen)!=len(g):raise ValueError("not a tree (disconnected)")
    return g

def rooted_code(g,v,p=None):
    return tuple(sorted(rooted_code(g,u,v) for u in g[v] if u!=p))

@lru_cache(None)
def weight(t):return 1+sum(map(weight,t))

def parse_rooted(t):
    g=[]
    def visit(x,p=-1):
        v=len(g);g.append([])
        if p>=0:g[v].append(p);g[p].append(v)
        for y in x:visit(y,v)
    visit(t)
    return g

@lru_cache(None)
def unroot(t):
    g=parse_rooted(t)
    return min(rooted_code(g,v) for v in range(len(g)))

def center(g):
    n=len(g); c=[]
    for v in g:
        if max((weight(rooted_code(g,u,v)) for u in g[v]),default=0)<=n//2:c.append(v)
    return c

def positive(g,psd):
    c=center(g)
    if len(c)==1:
        v=c[0]
        return all(q%2==0 for q in Counter(rooted_code(g,u,v) for u in g[v]).values())
    assert len(c)==2
    return psd and rooted_code(g,c[0],c[1])==rooted_code(g,c[1],c[0])

def collect(t,ans):
    if t not in ans:
        ans.add(t)
        for u in t:collect(u,ans)

def add(row,i,v):
    if v:row[i]=row.get(i,Q(0))+Q(v)
    if i in row and not row[i]:del row[i]

def dot(row,x):return sum((v*x[i] for i,v in row.items()),Q(0))


def make_system(data, direction=1):
    ts={}
    for rec in data.get("trees",[]):
        edges=rec["edges"];g=adjacency(edges)
        h=rooted_code(g,next(v for v in g if len(g[v])==1));key=unroot(h)
        if key not in ts:ts[key]=[h,g,0,0]
        for j,name in enumerate(("left","right")):
            n=rec.get(name,0)
            if type(n) is not int or n<0:raise ValueError("multiplicities must be nonnegative integers")
            ts[key][j+2]+=n
    cs={}
    for rec in data.get("decorated_cycles",[]):
        k=rec["length"]
        if type(k) is not int or k<3:raise ValueError("cycle length must be integer >=3")
        bush=rec.get("bush",[])
        if bush:
            g=adjacency(bush);root=rec.get("root",0)
            if root not in g:raise ValueError("bush root missing")
            h=rooted_code(g,root)
        else:h=()
        if (k,h) not in cs:cs[k,h]=[0,0]
        for j,name in enumerate(("left","right")):
            n=rec.get(name,0)
            if type(n) is not int or n<0:raise ValueError("multiplicities must be nonnegative integers")
            cs[k,h][j]+=n
    l=[];r=[]
    for h,g,a,b in ts.values():
        if not positive(g,True):l.append(a%2);r.append(b%2)
    for (k,h),(a,b) in cs.items():
        if k%2 and any(v%2 for v in Counter(h).values()):l.append(a%2);r.append(b%2)
    if any(l) and l!=r:return {"gate":False,"reason":"incompatible-sign-parities","directions":0}
    directions=2 if any(l) else 1
    if direction not in ((1,-1) if directions==2 else (1,)):raise ValueError("invalid direction")
    it=set()
    for h,g,a,b in ts.values():
        for t in h:collect(t,it)
    for k,h in cs:
        for t in h:collect(t,it)
    I=sorted(it);nroot=len(I)
    def ex(t):
        c=Counter(t);return tuple(c.get(i,0) for i in I)
    F=[ex(t) for t in I];zero=(0,)*nroot
    u=[tuple(int(i==j) for i in range(nroot)) for j in range(nroot)]
    plus=lambda a,b:tuple(x+y for x,y in zip(a,b))
    D=set([zero]+[ex(h) for h,g,a,b in ts.values()])
    A={};B={};C={};WC={}
    Beta=sorted(set(ex(h) for k,h in cs));L=sorted(cs)
    E0=[q for q in L if not any(v%2 for v in ex(q[1]))]
    Pos=[q for q in L if q in E0 or q[0]%2==0]
    for i in range(nroot):
        for j in range(nroot):
            A[i,j]=plus(F[i],F[j]);B[i,j]=plus(F[i],u[j]);C[i,j]=plus(u[i],u[j])
            D.update((A[i,j],B[i,j],C[i,j]))
            for beta in Beta:
                WC[beta,i,j]=plus(beta,C[i,j]);D.add(WC[beta,i,j])
    D=sorted(D);even=[z for z in D if not any(v%2 for v in z)]
    def treecode(z):return unroot(tuple(t for t,c in zip(I,z) for _ in range(c)))
    unique=sorted(set(map(treecode,D)));idx={t:i for i,t in enumerate(unique)}
    xidx={z:idx[treecode(z)] for z in D}
    yidx={k:len(unique)+i for i,k in enumerate(L)}
    absidx={k:len(unique)+len(L)+(nroot+2)*i for i,k in enumerate(L)}
    start=len(unique)+(nroot+3)*len(L)
    blocks={z:start+i*(nroot+1) for i,z in enumerate(D)}
    nvar=start+len(D)*(nroot+1)
    rows=[];rhs=[]
    def emit(d,b=0):
        rows.append({i:Q(v) for i,v in d.items() if v});rhs.append(Q(b))
    emit({xidx[zero]:1});emit({xidx[zero]:-1})
    for alpha in D:
        k=blocks[alpha]
        for beta in even:
            d={}
            for i,v in enumerate(beta):add(d,k+i,v)
            add(d,k+nroot,1);add(d,xidx[beta],-1);emit(d)
        d={}
        for i,v in enumerate(alpha):add(d,k+i,-v)
        add(d,k+nroot,-1);add(d,xidx[alpha],1);emit(d)
    for i in range(nroot):
        for j in range(i):
            if xidx[B[i,j]]!=xidx[B[j,i]]:raise RuntimeError("edge join class mismatch")
            d={};add(d,xidx[B[i,j]],2);add(d,xidx[B[i,i]],-1);add(d,xidx[B[j,j]],-1);emit(d)
    for q in L:
        e,bush=q;beta=ex(bush);a=absidx[q];b=a+1;y=yidx[q]
        emit({a:-1})
        d={a:Q(1),b:Q(e),y:Q(-1)}
        for j,v in enumerate(beta):add(d,b+1+j,e*v)
        emit(d);emit({i:-v for i,v in d.items()})
        J=[qp for qp in L if qp in E0 or (q not in E0 and qp[1]==bush and qp[0]%2==0)]
        for qp in J:
            ep,bushp=qp;betap=ex(bushp)
            d={a:Q(1),b:Q(ep),yidx[qp]:Q(-1)}
            for j,v in enumerate(betap):add(d,b+1+j,ep*v)
            emit(d)
    for i in range(nroot):
        for j in range(i+1):
            for q in Pos:
                e,bush=q;beta=ex(bush)
                d={};add(d,xidx[WC[beta,i,j]],2*e)
                add(d,xidx[B[i,i]],-e);add(d,xidx[B[j,j]],-e);add(d,yidx[q],-2);emit(d)
    objective={}
    for h,g,a,b in ts.values():add(objective,xidx[ex(h)],direction*(a-b))
    for k,(a,b) in cs.items():add(objective,yidx[k],direction*(a-b))
    emit(objective,-1)
    return {"rows":rows,"rhs":rhs,"nvar":nvar,"directions":directions,
            "nroot":nroot,"nmonomials":len(D),"neven":len(even),"nclasses":len(unique)+len(L)}

def decide(data):
    s=make_system(data)
    if "gate" in s:return propose(s)
    cs=[propose(s)]
    if s["directions"]==2:cs.append(propose(make_system(data,-1)))
    result={"status":"unverified","certificates":cs}
    if any(c.get("status")=="violation" for c in cs):
        result.update(status="verified",holds=False)
    elif all(c.get("status")=="farkas" for c in cs):
        result.update(status="verified",holds=True)
    assert result["status"]=="unverified" or verify_result(data,result)
    return result

def verify_result(data,result):
    s=make_system(data)
    if "gate" in s:return verify(s,result)
    cs=result.get("certificates",[])
    if len(cs)!=s["directions"]:return False
    if result.get("status")!="verified":return False
    systems=[s]+([make_system(data,-1)] if s["directions"]==2 else [])
    verified=[verify(sys,c) for sys,c in zip(systems,cs)]
    if result.get("holds") is True:return all(v and c["status"]=="farkas" for v,c in zip(verified,cs))
    if result.get("holds") is False:return any(v and c["status"]=="violation" for v,c in zip(verified,cs))
    return False

def verify(sys,cert):
    """Verify one complete certificate with exact rational arithmetic."""
    if "gate" in sys:
        return cert=={"status":"gate","dominates":sys["gate"],"reason":sys["reason"]}
    rows,b,n=sys["rows"],sys["rhs"],sys["nvar"]
    if cert.get("status")=="violation":
        try:x=[Q(v) for v in cert["x"]]
        except Exception:return False
        return len(x)==n and all(dot(row,x)<=y for row,y in zip(rows,b))
    if cert.get("status")=="farkas":
        # A^T y=0, y>=0, b^T y<0 proves infeasibility of A x<=b.
        try:
            pairs=[(int(i),Q(v)) for i,v in cert["y"]]
            if len(dict(pairs))!=len(pairs):return False
            y=dict(pairs)
        except Exception:return False
        if any(i<0 or i>=len(rows) or v<0 for i,v in y.items()):return False
        total={};value=Q(0)
        for i,v in y.items():
            value+=v*b[i]
            for j,a in rows[i].items():add(total,j,v*a)
        return not total and value<0
    return False

def solve_equalities(rows,rhs,n,guess):
    """Exact sparse Gaussian elimination, free variables supplied by guess."""
    piv={}
    for rr,bb in zip(rows,rhs):
        d=dict(rr);b=Q(bb)
        while d:
            j=min(d)
            if j not in piv:
                c=d[j];d={k:v/c for k,v in d.items()};b/=c
                piv[j]=(d,b);break
            a=d[j];p,q=piv[j]
            for k,v in p.items():add(d,k,-a*v)
            b-=a*q
        else:
            if b:return None
    x=list(guess)
    for j,(d,b) in sorted(piv.items(),reverse=True):
        x[j]=b-sum((v*x[k] for k,v in d.items() if k!=j),Q(0))
    return x

def propose(sys):
    """Optional numerical discovery; exact verification is mandatory."""
    if "gate" in sys:return {"status":"gate","dominates":sys["gate"],"reason":sys["reason"]}
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import csr_matrix, vstack
    rows,b,n=sys["rows"],sys["rhs"],sys["nvar"]
    ri=[];ci=[];va=[]
    for i,d in enumerate(rows):
        for j,v in d.items():ri.append(i);ci.append(j);va.append(float(v))
    A=csr_matrix((va,(ri,ci)),shape=(len(rows),n)); bb=np.array(list(map(float,b)))
    p=linprog(np.zeros(n),A_ub=A,b_ub=bb,bounds=(None,None),method="highs")
    if p.status==0:
        for lim in [100,1000,10000,10**6,10**9]:
            x=[Q(float(v)).limit_denominator(lim) for v in p.x]
            cert={"status":"violation","x":[str(v) for v in x]}
            if verify(sys,cert):return cert
        # Project onto exactly active constraints, using approximate free values.
        slack=bb-A@p.x
        for tol in [1e-7,1e-8,1e-9,1e-10,1e-11]:
            active=[i for i,s in enumerate(slack) if abs(s)<tol]
            guess=[Q(float(v)).limit_denominator(10**8) for v in p.x]
            x=solve_equalities([rows[i] for i in active],[b[i] for i in active],n,guess)
            if x is not None:
                cert={"status":"violation","x":[str(v) for v in x]}
                if verify(sys,cert):return cert
        return {"status":"unverified","solver":"numerical feasible, no exact certificate reconstructed"}
    if p.status==2:
        # Find a normalized Farkas vector by a second numerical feasibility LP.
        B=vstack([A.T,csr_matrix(bb.reshape(1,-1))],format="csr")
        target=np.zeros(n+1);target[-1]=-1
        v=linprog(np.ones(len(rows)),A_eq=B,b_eq=target,bounds=(0,None),method="highs")
        if v.status!=0:return {"status":"unverified","solver":"numerical infeasible, no dual candidate"}
        for lim in [100,1000,10000,10**6,10**9]:
            y=[Q(float(t)).limit_denominator(lim) for t in v.x]
            cert={"status":"farkas","y":[[i,str(t)] for i,t in enumerate(y) if t]}
            if verify(sys,cert):return cert
        # Rationally solve the linear equations on the numerical support.
        for tol in [1e-7,1e-9,1e-11,0.0]:
            supp=[i for i,t in enumerate(v.x) if t>tol]
            k=len(supp);er=[{} for _ in range(n+1)]
            for jj,i in enumerate(supp):
                for col,a in rows[i].items():add(er[col],jj,a)
                add(er[-1],jj,b[i])
            h=[Q(0)]*n+[Q(-1)]
            guess=[Q(float(v.x[i])).limit_denominator(10**8) for i in supp]
            for g in [guess,[Q(0)]*k]:
                y=solve_equalities(er,h,k,g)
                if y is not None:
                    cert={"status":"farkas","y":[[i,str(t)] for i,t in zip(supp,y) if t]}
                    if verify(sys,cert):return cert
        return {"status":"unverified","solver":"numerical infeasible, no exact Farkas reconstruction"}
    return {"status":"unverified","solver":"HiGHS status "+str(p.status)}

def path(n):return [[i,i+1] for i in range(n)]
def spider(arms):
    ret=[];j=1
    for m in arms:
        v=0
        for _ in range(m):ret.append([v,j]);v=j;j+=1
    return ret

def crown(w,d):
    # w identical branches, each one hub with d leaf children.
    ret=[];k=1
    for _ in range(w):
        h=k;k+=1;ret.append([0,h])
        for _ in range(d):ret.append([h,k]);k+=1
    return ret

def double_star(d):
    ret=[[0,1]];k=2
    for h in [0,1]:
        for _ in range(d-1):ret.append([h,k]);k+=1
    return ret

def tree(edges,left=0,right=0):return dict(edges=edges,left=left,right=right)
def cyc(k,bush=None,left=0,right=0):return dict(length=k,bush=bush or [],root=0,left=left,right=right)
def tests():
    d2=spider([1,1]);d4=spider([1]*4);b2=spider([2,2])
    return [
      ("plain C4 >= P2^2",[tree(path(2),right=2)],[cyc(4,left=1)],True),
      ("decor3(degree²)*edge^3 >= star4^3",[tree(path(1),left=3),tree(d4,right=3)],[cyc(3,d2,left=1)],True),
      ("reverse coupling",[tree(path(1),right=3),tree(d4,left=3)],[cyc(3,d2,right=1)],False),
      ("decor3(path2²)*P3^3 >= four length2 arms^3",[tree(path(3),left=3),tree(spider([2]*4),right=3)],[cyc(3,b2,left=1)],True),
      ("same decoration cycle length Schatten",[ ],[cyc(3,d2,left=4),cyc(4,d2,right=3)],True),
      ("reverse Schatten",[ ],[cyc(3,d2,right=4),cyc(4,d2,left=3)],False),
      ("same length convex decoration",[ ],[cyc(3,left=1),cyc(3,d4,left=1),cyc(3,d2,right=2)],True),
      ("reverse convex decoration",[ ],[cyc(3,right=1),cyc(3,d4,right=1),cyc(3,d2,left=2)],False),
      ("mixed length and decoration interpolation",[ ],[cyc(3,left=2),cyc(6,d4,left=1),cyc(4,d2,right=3)],True),
      ("reverse mixed length decoration",[ ],[cyc(3,right=2),cyc(6,d4,right=1),cyc(4,d2,left=3)],False),
      ("same total edge but distinct paired bushes",[ ],[cyc(3,d4,left=1),cyc(3,b2,right=1)],False),
      ("reverse distinct paired bushes",[ ],[cyc(3,d4,right=1),cyc(3,b2,left=1)],False),
      ("unrelated dimensions scale",[ ],[cyc(3,left=1),cyc(3,d2,right=1)],False),
      ("nonpositive tree parity gate",[tree(spider([1]*3),left=1)],[cyc(3,d2,right=1)],False),
      ("matching nonpositive parity identity",[tree(spider([1]*3),left=1,right=1)],[cyc(3,d2,left=1,right=1)],True),
      ("matching nonpositive parity unequal",[tree(spider([1]*3),left=1,right=1)],[cyc(3,d2,left=4),cyc(4,d2,right=3)],False),
      ("canonical duplicate decoration merges",[ ],[dict(length=3,bush=[[9,8],[9,7]],root=9,left=1),cyc(3,d2,right=1)],True),
      ("odd-decoration trace interpolation",[ ],[cyc(3,left=1),cyc(3,d2,left=1),cyc(3,spider([1]),right=2)],True),
      ("reverse odd-decoration trace interpolation",[ ],[cyc(3,right=1),cyc(3,d2,right=1),cyc(3,spider([1]),left=2)],False),
      ("odd-decoration even/odd Schatten",[ ],[cyc(4,spider([1]),left=5),cyc(5,spider([1]),right=4)],True),
      ("mixed same odd decoration and even decoration budgets",[ ],[cyc(4,spider([1]),left=2),cyc(6,left=1),cyc(6,d2,left=1),cyc(5,spider([1]),right=4)],True),
      ("reverse mixed odd/even decoration budgets",[ ],[cyc(4,spider([1]),right=2),cyc(6,right=1),cyc(6,d2,right=1),cyc(5,spider([1]),left=4)],False),
      ("independent odd cycle sign parity",[ ],[cyc(3,spider([1]),left=1),cyc(3,spider([1]*3),right=1)],False),
      ("odd deco coupling offdiag",[tree(path(1),left=4),tree(path(3),left=4),tree(spider([1,1,2]),right=8)],[cyc(4,spider([1]),left=2)],True),
      ("reverse odd deco offdiag coupling",[tree(path(1),right=4),tree(path(3),right=4),tree(spider([1,1,2]),left=8)],[cyc(4,spider([1]),right=2)],False),
      ("odd deco independent odd moments sign gate",[ ],[cyc(3,spider([1]),left=1),cyc(5,spider([1]),right=1)],False),
      ("odd deco magnitude C4^3 >= C3^4",[ ],[cyc(4,spider([1]),left=3),cyc(3,spider([1]),right=4)],False),
      ("odd deco magnitude C3^4 >= C4^3",[ ],[cyc(4,spider([1]),right=3),cyc(3,spider([1]),left=4)],False),
      ("odd deco sign parity same identity",[ ],[cyc(3,spider([1]),left=1,right=1)],True),
    ]

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--input");p.add_argument("--verify")
    p.add_argument("--selftest",action="store_true");p.add_argument("--verify-suite")
    p.add_argument("--dump-lp",action="store_true");args=p.parse_args()
    if args.verify_suite:
        with open(args.verify_suite) as f:cases=json.load(f)
        if not all(verify_result(c["input"],c["result"]) for c in cases):raise SystemExit("INVALID suite")
        print("Exact replay PASS",len(cases));return
    if args.selftest:
        out=[]
        for name,ts,cs,expected in tests():
            data=dict(trees=ts,decorated_cycles=cs);res=decide(data)
            value=res.get("holds",res.get("dominates"))
            if not verify_result(data,res):raise RuntimeError((name,res))
            if value!=expected:raise RuntimeError((name,expected,value))
            out.append(dict(name=name,input=data,result=res))
        print(json.dumps(out,separators=(",",":")));return
    if not args.input:raise SystemExit("provide --input FILE or --selftest")
    with open(args.input) as f:data=json.load(f)
    if args.verify:
        with open(args.verify) as f:r=json.load(f)
        if not verify_result(data,r):raise SystemExit("INVALID")
        print("Exact certificate PASS");return
    if args.dump_lp:
        s=make_system(data)
        if "gate" not in s:
            s["rows"]=[{str(i):str(v) for i,v in d.items()} for d in s["rows"]];s["rhs"]=list(map(str,s["rhs"]))
        print(json.dumps(s));return
    result=decide(data);print(json.dumps(result))
    if result.get("status")=="unverified":raise SystemExit(2)
if __name__=="__main__":main()

