#!/usr/bin/env python3
"""Exact rational LP certificates for signed/PSD tree-and-cycle binomial comparisons.
Optional SciPy only proposes certificates; all decisions are checked with Fraction.
Input lists connected tree edge lists or cycle lengths, each with left/right integer multiplicity.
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
    """Construct homogeneous profile LP plus one strict normalized violation."""
    psd=bool(data.get("psd",False))
    ts={}
    for rec in data.get("trees",[]):
        edges=rec["edges"]; g=adjacency(edges); h=rooted_code(g,next(v for v in g if len(g[v])==1))
        key=unroot(h)
        if key not in ts:ts[key]=[h,g,0,0]
        for j,name in enumerate(("left","right")):
            n=rec.get(name,0)
            if type(n) is not int or n<0:raise ValueError("multiplicities must be nonnegative integers")
            ts[key][j+2]+=n
    cs={}
    for rec in data.get("cycles",[]):
        k=rec["length"]
        if type(k) is not int or k<3:raise ValueError("cycle length must be integer >=3")
        if k not in cs:cs[k]=[0,0]
        for j,name in enumerate(("left","right")):
            n=rec.get(name,0)
            if type(n) is not int or n<0:raise ValueError("multiplicities must be nonnegative integers")
            cs[k][j]+=n
    # Independent signs: parity vectors are over nonpositive connected types.
    l=[];r=[]
    for h,g,a,b in ts.values():
        if not positive(g,psd):l.append(a%2);r.append(b%2)
    if not psd:
        for k,(a,b) in cs.items():
            if k%2:l.append(a%2);r.append(b%2)
    if any(l) and l!=r:
        return {"gate":False,"reason":"incompatible-sign-parities","directions":0}
    directions=2 if any(l) else 1
    if direction not in ((1,-1) if directions==2 else (1,)):raise ValueError("invalid direction")
    it=set()
    for h,g,a,b in ts.values():
        for t in h:collect(t,it)
    I=sorted(it);nroot=len(I)
    def ex(t):
        c=Counter(t);return tuple(c.get(i,0) for i in I)
    F=[ex(t) for t in I];zero=(0,)*nroot
    u=[tuple(int(i==j) for i in range(nroot)) for j in range(nroot)]
    plus=lambda a,b:tuple(x+y for x,y in zip(a,b))
    D=set([zero]+[ex(h) for h,g,a,b in ts.values()])
    A={};B={};C={}
    for i in range(nroot):
        for j in range(nroot):
            A[i,j]=plus(F[i],F[j]);B[i,j]=plus(F[i],u[j]);C[i,j]=plus(u[i],u[j])
            D.update((A[i,j],B[i,j],C[i,j]))
    D=sorted(D);even=[z for z in D if not any(v%2 for v in z)]
    def treecode(z):return unroot(tuple(t for t,c in zip(I,z) for _ in range(c)))
    unique=sorted(set(map(treecode,D)));idx={t:i for i,t in enumerate(unique)}
    xidx={z:idx[treecode(z)] for z in D}
    L=sorted(cs);E=[e for e in L if psd or e%2==0]
    yidx={k:len(unique)+i for i,k in enumerate(L)}
    abidx={k:len(unique)+len(L)+2*i for i,k in enumerate(L)}
    start=len(unique)+3*len(L)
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
    if psd:
        for i in range(nroot):
            for j in range(i):
                assert xidx[B[i,j]]==xidx[B[j,i]]
                d={};add(d,xidx[B[i,j]],2);add(d,xidx[B[i,i]],-1);add(d,xidx[B[j,j]],-1);emit(d)
    for k in L:
        a=abidx[k];b=a+1;y=yidx[k]
        emit({a:-1});emit({a:1,b:k,y:-1});emit({a:-1,b:-k,y:1})
        for e in E:emit({a:1,b:e,yidx[e]:-1})
    for i in range(nroot):
        for e in E:
            d={};add(d,xidx[C[i,i]],e)
            add(d,xidx[(B if psd else A)[i,i]],-e)
            add(d,yidx[e],-1 if psd else -2);emit(d)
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
def cyc(k,left=0,right=0):return dict(length=k,left=left,right=right)
def tests():
    T=[[0,1],[1,2],[1,3],[0,4],[4,5],[4,6]]
    return [
      ("C4 >= edge^4",False,[tree(path(1),right=4)],[cyc(4,left=1)],True),
      ("C4 >= P2^2",False,[tree(path(2),right=2)],[cyc(4,left=1)],True),
      ("P2^2 >= C4",False,[tree(path(2),left=2)],[cyc(4,right=1)],False),
      ("C4 >= star4",False,[tree(spider([1]*4),right=1)],[cyc(4,left=1)],False),
      ("C3^2 >= P2^3 PSD",True,[tree(path(2),right=3)],[cyc(3,left=2)],True),
      ("C4^3 >= C3^4",False,[],[cyc(4,left=3),cyc(3,right=4)],False),
      ("C4^5 >= C5^4",False,[],[cyc(4,left=5),cyc(5,right=4)],True),
      ("C3 >= P3 incompatible",False,[tree(path(3),right=1)],[cyc(3,left=1)],False),
      ("same odd parity unequal magnitudes",False,[tree(path(2),right=2)],[cyc(3,left=1,right=1),cyc(4,left=1)],False),
      ("same odd parity identity",False,[tree(path(3),left=1,right=1)],[cyc(3,left=1,right=1)],True),
      ("signed nonpath coupling C4 star4^2 >= T^2",False,[tree(spider([1]*4),left=2),tree(T,right=2)],[cyc(4,left=1)],True),
      ("reverse PSD nonpath coupling",True,[tree(double_star(3),right=3),tree(T,left=3)],[cyc(3,right=1)],False),
      ("PSD nonpath coupling C3 double-star^3 >= T^3",True,[tree(double_star(3),left=3),tree(T,right=3)],[cyc(3,left=1)],True),
      ("C4 C8 >= C6^2",False,[],[cyc(4,left=1),cyc(8,left=1),cyc(6,right=2)],True),
      ("C6^2 >= C4 C8",False,[],[cyc(4,right=1),cyc(8,right=1),cyc(6,left=2)],False),
      ("C3 C5 >= C4^2 PSD",True,[],[cyc(3,left=1),cyc(5,left=1),cyc(4,right=2)],True),
      ("C3 C5 >= C4^2 signed",False,[],[cyc(3,left=1),cyc(5,left=1),cyc(4,right=2)],False),
      ("signed odd left vs zero parity",False,[],[cyc(3,left=1),cyc(4,right=1)],False),
      ("PSD P4 >= P2^2",True,[tree(path(4),left=1),tree(path(2),right=2)],[],True),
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
        for name,psd,ts,cs,expected in tests():
            data=dict(psd=psd,trees=ts,cycles=cs);res=decide(data)
            value=res.get("holds",res.get("dominates"))
            assert verify_result(data,res), (name,res)
            assert value==expected,(name,expected,value)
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
