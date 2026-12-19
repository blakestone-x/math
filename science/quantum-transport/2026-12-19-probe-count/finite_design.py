"""Finite sufficient counts using the directional path witnesses."""
from segments import HOT, COLD, Q, Interpolant, root, segment
import json
from grids import PI_L,PI_U
from heapq import heappop, heappush

STEP=Q(1,10**20)

def margins(n,B,C):
    return B/n+C/n**2-B/(n+1)-C/(n+1)**2

def upward(x):
    return (int(x/STEP)+1)*STEP

def witness(grid,p,step):
    I=p/2
    c0=PI_L**2/6
    c1=PI_U**2/6
    t0=root((5-(p+I*I)/c0)/2)
    t1=root((5-(p+I*I)/c1)/2)+STEP
    entropy=2*c0*(2*t0-3)
    # For |E|<=64, use a common slope and enclose the logit error.
    s=Q(int(10**14/t0),10**14)
    err=67*max(abs(s-1/t0),abs(s-1/t1))
    assert err<Q(1,10**10)
    e=Q(1,10**10)
    bounds=[(s,s*I-e),(s,s*I+e),(s,-s*(2+I)-e),(s,-s*(2+I)+e)]
    with open("paths120.json") as f:
        tracks=json.load(f)
    assert len(tracks)==2
    costs=[]
    for i,entries in enumerate(tracks):
        path=[HOT if i==0 else COLD]
        for a,b in entries[step-1::step]:
            path.append((Q(a,10**9),Q(b,10**9)))
        low,high=bounds[2*i:2*i+2]
        path.append(low)
        assert all(Q(1,2)<=a<=1 and abs(b)<=2 for a,b in path)
        for x,y in zip(path,path[1:]):
            assert (y[0]-x[0])*(1-2*i)>e
            v,w=segment(grid,i,x,y,high if y==low else y,bounds)
            costs.append((upward(v),upward(w)))
    ns=[1]*len(costs)
    route_loss=sum(a+b for a,b in costs)
    priority=[]
    for j,(a,b) in enumerate(costs):
        heappush(priority,(-margins(1,a,b),j))
    while route_loss>=entropy:
        saved,j=heappop(priority)
        route_loss+=saved
        ns[j]+=1
        heappush(priority,(-margins(ns[j],*costs[j]),j))
    replay=sum(a/n+b/n**2 for (a,b),n in zip(costs,ns))
    assert replay==route_loss and replay<entropy
    upper=int(upward(route_loss)*10**12)+1
    lower=int(entropy*10**12)
    assert upper<lower
    print("PASS",p,"step",step,"sufficient",sum(ns),"loss ceiling",upper,"entropy floor",lower)
    return ns

if __name__=="__main__":
    grid=Interpolant(False,67)
    for p,step,count in [("0.69",30,104),("0.699",6,1052),("0.6999",3,13562)]:
        counts=witness(grid,Q(p),step)
        assert sum(counts)==count
