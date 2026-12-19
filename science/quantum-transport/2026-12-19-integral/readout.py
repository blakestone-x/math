"""Convert calibrated fractions from 4 or 12 power integrals to an upper bound."""
from weights import *
import argparse,csv

HEADER="profile,input,output,detected,error".split(",")
names=("broad","middle","fine","single")

def settings():
    d={}
    for _,_,k,u in CELLS:
        for name,pair in zip(names,[*u,mixed(u)]):
            for i,t in enumerate(pair):
                a=(name,"BC"[i],"HA"[i^int(k)])
                d[a]=d.get(a,0)+t
    assert all(p>0 for p in d.values()) and len(d)==16
    return d

def screen(rows):
    rows=iter(rows)
    if next(rows,None)!=HEADER:raise ValueError("Header must equal "+",".join(HEADER))
    mass=settings()
    seen=set()
    data={}
    for name,i,j,value,err in rows:
        key=(name,i,j)
        if key not in mass or key in seen:raise ValueError("Invalid or duplicate setting")
        seen.add(key)
        val,e=F(value),F(err)
        if e<0 or val+e<0 or val-e>1:raise ValueError("Invalid interval")
        data[name]=data.get(name,0)+mass[key]*min(F(1),1-val+e)
    if seen=={k for k in mass if k[0]=="single"}:
        score=data['single']/MIX_MASS
        bound=score*MIX_MASS/Q
        print("Single upper score",float(score))
    elif seen=={k for k in mass if k[0]!="single"}:
        scores=[data[z]/t for z,t in zip(names[:3],MASS)]
        print("Three upper scores",*[float(y) for y in scores])
        bound=max(scores)
    else:raise ValueError("Expected 4 single or 12 separate readings.")
    for threshold,gain in [(500,"7.04"),(1000,"5.53"),(1500,"3.92"),(2300,"1.11")]:
        if bound*10**6<=threshold:
            print("Conditional on all assumptions, net power gain above "+gain+"%.")
            return threshold
    print("Inconclusive.")
    return None

if __name__=='__main__':
    a=argparse.ArgumentParser(description=__doc__)
    a.add_argument("csv",help="CSV of normalized detected fractions and absolute errors")
    with open(a.parse_args().csv,newline="") as f:screen(csv.reader(f))
