#!/usr/bin/env python3
"""Exact rational certificate builder/verifier for signed and PSD tree domination.

Implements the finite extended LP in theorem 1218. Input trees are explicit edge
lists in JSON, with integer or string vertices. No graph library necessary.
The builder and certificate verifier use only the Python standard library.
SciPy/HiGHS is optional and is used ONLY to propose rational certificates;
every reported LP decision is checked with fractions.Fraction independently.
A numerical solver result for which reconstruction fails is UNVERIFIED.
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

def lp_system(H,J,psd=False):
    """Return gate or sparse rational infeasibility LP A x<=b; all x free."""
    gh,gj=adjacency(H),adjacency(J)
    E,m=len(H),len(J)
    # Deterministic leaf selection based on input order; any rooting valid.
    h=rooted_code(gh,next(v for v in gh if len(gh[v])==1))
    j=rooted_code(gj,next(v for v in gj if len(gj[v])==1))
    if unroot(h)==unroot(j):return {"gate":True,"reason":"isomorphic"}
    if E<m:return {"gate":False,"reason":"source-smaller"}
    if not positive(gh,psd):return {"gate":False,"reason":"nonpositive-strict-source"}
    it=set()
    for t in h+j:collect(t,it)
    I=sorted(it);r=len(I);lookup={t:i for i,t in enumerate(I)}
    def ex(t):
        c=Counter(t)
        return tuple(c.get(i,0) for i in I)
    F=[ex(t) for t in I];h_exp,j_exp=ex(h),ex(j);zero=(0,)*r
    glue={}
    for i in range(r):
        for k in range(r):
            z=list(F[i]);z[k]+=1
            glue[i,k]=tuple(z)
    D=sorted(set([zero,h_exp,j_exp,*glue.values()]))
    even=[z for z in D if not any(v%2 for v in z)]
    def code(z):return unroot(tuple(t for t,c in zip(I,z) for _ in range(c)))
    classes={z:code(z) for z in D}
    unique=sorted(set(classes.values())); cidx={t:i for i,t in enumerate(unique)}
    xidx={z:cidx[t] for z,t in classes.items()}
    # per-alpha affine supporting function (r slope variables plus intercept)
    blocks={z:len(unique)+ii*(r+1) for ii,z in enumerate(D)}
    nvar=len(unique)+len(D)*(r+1)
    rows=[];rhs=[]
    def emit(d,b=0):
        rows.append({i:Q(v) for i,v in d.items() if v});rhs.append(Q(b))
    emit({xidx[zero]:1});emit({xidx[zero]:-1})
    for alpha in D:
        k=blocks[alpha]
        for beta in even:
            d={}
            for i,v in enumerate(beta):add(d,k+i,v)
            add(d,k+r,1);add(d,xidx[beta],-1)
            emit(d)
        d={}
        for i,v in enumerate(alpha):add(d,k+i,-v)
        add(d,k+r,-1);add(d,xidx[alpha],1)
        emit(d)
    if psd:
        for i in range(r):
            for k in range(i):
                d={}
                add(d,xidx[glue[i,k]],2)
                add(d,xidx[glue[i,i]],-1);add(d,xidx[glue[k,k]],-1)
                # The two orientations must give exactly the same free class.
                assert xidx[glue[i,k]]==xidx[glue[k,i]]
                emit(d)
    # A homogeneous strict counterexample normalized to gap <= -1.
    d={};add(d,xidx[h_exp],1);add(d,xidx[j_exp],-Q(E,m))
    emit(d,-1)
    return {"rows":rows,"rhs":rhs,"nvar":nvar,"classes":unique,"nroot":r,
            "nmonomials":len(D),"neven":len(even),"hidx":xidx[h_exp],"jidx":xidx[j_exp]}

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

def tests():
    return [
      ("P4 vs P3",path(4),path(3),False,True),
      ("P3 vs P2 signed",path(3),path(2),False,False),
      ("P3 vs P2 PSD",path(3),path(2),True,True),
      ("P2 vs P3",path(2),path(3),True,False),
      ("star4 vs star3",spider([1]*4),spider([1]*3),True,True),
      ("star4 vs path4",spider([1]*4),path(4),False,False),
      ("even arms 2 vs path4",spider([2]*4),path(4),False,True),
      ("even arms 2 vs path5",spider([2]*4),path(5),True,False),
      ("two lengths odd-sum signed",spider([2,2,1,1]),path(2),False,False),
      ("two lengths odd-sum PSD",spider([2,2,1,1]),path(2),True,True),
      ("two lengths even-sum",spider([3,3,1,1]),path(4),False,True),
      ("two lengths residual-long",spider([3]*4+[1]*2),spider([3]*3+[1]),True,False),
      ("positive equal-size different",path(6),spider([1]*6),True,False),
      ("one-unary symmetric tree half",[[0,1],[0,2],[1,3],[1,4],[2,5],[2,6]],spider([1]*3),False,True),
      ("odd branch five star",spider([1]*5),path(2),True,False),
      ("even branch six star",spider([1]*6),spider([1]*5),True,True),
      ("even branch mixed spider",spider([1]*6+[2]*2),path(3),True,False),
      ("even branching crown vs two branches",crown(4,2),crown(2,2),False,True),
      ("even branching crown vs three branches",crown(4,2),crown(3,2),True,True),
      ("even branching crown vs path",crown(4,2),path(2),True,False),
      ("even-degree hub double-star vs edge",double_star(4),path(1),True,True),
      ("even-degree hub double-star vs path2",double_star(4),path(2),True,True),
      ("even-degree hub double-star signed",double_star(4),path(1),False,False),
      ("odd arity crown vs star4",crown(4,3),spider([1]*4),False,True),
      ("odd arity crown vs star5",crown(4,3),spider([1]*5),True,False),
    ]

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--input",help="JSON file with H,J edge lists and optional psd boolean")
    p.add_argument("--verify",help="JSON certificate file, requires --input; standard library only")
    p.add_argument("--dump-lp",action="store_true",help="emit sparse rational LP matrix, standard library only")
    p.add_argument("--selftest",action="store_true")
    p.add_argument("--verify-suite",help="JSON list of input/certificate cases; standard library only")
    args=p.parse_args()
    if args.verify_suite:
        with open(args.verify_suite) as f:cases=json.load(f)
        for case in cases:
            sys=lp_system(case["H"],case["J"],bool(case.get("psd",False)))
            cert=case["certificate"]
            if not verify(sys,cert):raise SystemExit("invalid certificate: "+case.get("name","unnamed"))
            value=cert["dominates"] if cert["status"]=="gate" else cert["status"]=="farkas"
            if "expected" in case and value!=case["expected"]:raise SystemExit("unexpected result: "+case.get("name","unnamed"))
        print("exact verified supplied cases:",len(cases));return
    if args.selftest:
        good=0
        for name,H,J,psd,expected in tests():
            sys=lp_system(H,J,psd); cert=propose(sys)
            ok=verify(sys,cert)
            value=cert["dominates"] if cert["status"]=="gate" else cert["status"]=="farkas"
            print(json.dumps({"case":name,"domain":"PSD" if psd else "signed","expected":expected,
                 "result":value if ok else None,"certificate":cert["status"],"exact_verified":ok,
                 "rows":len(sys.get("rows",[])),"variables":sys.get("nvar",0)}))
            if not ok or value!=expected:raise SystemExit("selftest failure: "+name)
            good+=1
        print("exact verified cases:",good);return
    if not args.input:p.error("use --selftest or --input")
    with open(args.input) as f:data=json.load(f)
    sys=lp_system(data["H"],data["J"],bool(data.get("psd",False)))
    if args.dump_lp:
        if "gate" in sys:print(json.dumps(sys,indent=2));return
        print(json.dumps({"nvar":sys["nvar"],"rows":[[[i,str(v)] for i,v in sorted(row.items())] for row in sys["rows"]],"rhs":[str(v) for v in sys["rhs"]],"classes":sys["classes"],"hidx":sys["hidx"],"jidx":sys["jidx"]},indent=2));return
    if args.verify:
        with open(args.verify) as f:cert=json.load(f)
        print("VERIFIED" if verify(sys,cert) else "INVALID")
        raise SystemExit(0 if verify(sys,cert) else 1)
    cert=propose(sys)
    if cert["status"]!="unverified" and not verify(sys,cert):raise SystemExit("internal certificate error")
    print(json.dumps(cert,indent=2))
    if cert["status"]=="unverified":raise SystemExit(2)
if __name__=="__main__":main()
