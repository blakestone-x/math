"""Frozen synthetic inputs and an independent integer-arithmetic output check."""
import argparse
import json
from pathlib import Path

import numpy as np
from design import through,screen,freq,SEED,TRIALS,LIMIT,optimize

DESIGN=(1,5,35,100)
# Integer frequencies in every evaluated plan.
BASELINES=[(1,2,3,4),(25,50,75,100)]

def dataset(seed):
    g=np.random.Generator(np.random.PCG64(seed))
    shift=g.uniform(-.01,.01,(TRIALS,1))
    scale=g.uniform(.99,1.01,(TRIALS,1))
    e=g.uniform(-.02,.02,(TRIALS,1))
    p=g.uniform(0,1e-7,(TRIALS,1))
    rel=(g.uniform(-.0005,.0005,(TRIALS,1))
         +g.uniform(-.00025,.00025,(TRIALS,1))*np.linspace(-1,1,9)
         +g.uniform(-.00025,.00025,(TRIALS,9)))
    absolute=g.uniform(-5e-10,5e-10,(TRIALS,9))
    q=4*(1-2*p)*e**2*scale**2+p*((-2/3+2*e**2)*scale**2+6*shift**2)
    return np.hstack([p,q]),(shift,scale,e,p),rel,absolute,g

def exact_batch(x,y,C,r,R,decision,dark):
    """Validate every non-abstention certificate over integers.
    Inputs to the checker are exact binary64 values. True coefficient vectors
    obey |W-y| <= (a+1e-3 |y|)/(1-1e-3) on each measured frequency.
    U scales y, C, R, r. M and b both absorb one U. L*U^3 clears denominators.
    """
    U=2**176
    L=999_000_000 if dark else 1_998_000_000
    D=1_000_000 if dark else 2_000_000
    assert np.all(x==x.astype(int))
    X=np.array([[int(t)**i for i in range(5)] for t in x],object)
    K=np.eye(9,dtype=object)*U**2
    def dyad(z):
        # left-shift by 176, rejecting if a value cannot be represented
        w=np.ldexp(z,176)
        assert np.all(np.isfinite(w)) and np.all(np.floor(w)==w)
        return np.frompyfunc(int,1,1)(w)
    count=0
    for i in np.flatnonzero(decision):
        Y=dyad(y[i])
        c=dyad(C[i])
        h=dyad(r[i])
        T=dyad(R[i])
        M=np.column_stack([U*X,-Y[:,None]*X[:,:4]])
        b=Y*X[:,4]
        z=abs(U*X[:,4]+X[:,:4]@c[5:])+abs(X[:,:4])@h[5:]
        lhs=L*(abs(T@(U*b-M@c))+abs(K-T@M)@h)
        lhs += abs(T)@((U+D*abs(Y))*z)
        assert np.all(h>0) and np.all(lhs<L*U**2*h), (i, np.max(lhs/(L*U**2*h)))
        inside=all((abs(c[j])+h[j])*d<=U for j,d in [(4,20_000_000),(2,2500)])
        outside=any((abs(c[j])-h[j])*d>U for j,d in [(4,20_000_000),(2,2500)])
        assert (inside and decision[i]==1) or (outside and decision[i]==-1)
        count+=1
    return count

def trial(positive,bias=0,exact=True):
    recovery=bias in ("uncorrected","dark")
    dark=bias=="dark"
    bound=1e-9 if dark else 5e-10
    truth,parameters,rel,absolute,g=dataset(20261220 if recovery else SEED)
    x=freq(positive)
    ideal=through(x,*parameters)
    y=ideal*(1+rel)+absolute
    if recovery:
        offset=g.uniform(-4e-8,4e-8,(TRIALS,1))
        reference=offset+g.uniform(-5e-10,5e-10,(TRIALS,1))
        y+=offset
        if dark:
            y-=reference
    else:
        y+=bias
    c,r,R=screen(x,y,full=True,absolute_bound=bound)
    fit,rad=c[:,[4,2]],r[:,[4,2]]
    good=np.all(np.abs(truth)<=LIMIT,axis=1)
    ok=np.all(np.abs(fit)+rad<=LIMIT,axis=1)
    bad=np.any(np.abs(fit)-rad>LIMIT,axis=1)
    impossible=(fit[:,0]+rad[:,0]<0)|(np.max(y,axis=1)>1.001+bound)|(np.min(y,axis=1)<-bound)
    ok &= ~impossible
    bad &= ~impossible
    answer=ok.astype(int)-bad.astype(int)
    wrong_ok=np.sum(ok & ~good)
    wrong_bad=np.sum(bad & good)
    if bias==0 or dark:
        assert np.all(abs(truth-fit)<=rad)
        assert not (wrong_ok or wrong_bad or np.any(impossible))
    result=dict(frequencies=list(positive),bias=bias,eligible=int(good.sum()),
                release=int(ok.sum()),reject=int(bad.sum()),abstain=int((answer==0).sum()),
                inconsistent_within_abstain=int(impossible.sum()),
                false_release=int(wrong_ok),false_reject=int(wrong_bad))
    if exact:
        result['integer_checked']=exact_batch(x,y,c,r,R,answer,dark)
    return result

def run(exact):
    assert optimize()[0][1]==DESIGN
    results=[]
    for positive in [DESIGN,*BASELINES]:
        for bias in [0,4e-8,-4e-8,"uncorrected","dark"] if positive==DESIGN else [0]:
            result=trial(positive,bias,exact)
            print(result, flush=True)
            results.append(result)
    return results

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--quick',action='store_true',help='skip exact arithmetic')
    ap.add_argument('--save',type=Path,default=None)
    ap.add_argument('--check',type=Path,default=None)
    args=ap.parse_args()
    result=run(not args.quick)
    if args.save:
        args.save.write_text(json.dumps(result,indent=2)+'\n')
    if args.check:
        assert result==json.loads(args.check.read_text())
