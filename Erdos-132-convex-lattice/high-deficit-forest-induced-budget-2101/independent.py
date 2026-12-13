"""Independent high-deficit budget audit, no external helpers.
0 ordinary, 1 selected, 2 >=1 additional leaves. Extra copies at an
already marked pivot affect neither the optimal matching nor the ledger,
and increase a; since the three tested conclusions include R-a <=1,
extra copies could only give a new R=a=4rho when previously R-a=1 and
R=4rho, forbidden by the second test. Hence one copy per marked pivot
suffices. State weights count words not metric realizations.
"""
from collections import defaultdict
def advance(prev,i,finish):
    nxt=defaultdict(int)
    for (u,v,w,f,g,h,k,R),n in prev.items():
        for p in ((0,) if finish else (0,2) if w==1 else (0,1,2)):
            # F_i is the optimum through i, after tagging pendants there.
            # If i matched on [i-1,i] it leaves free indices <=i-3;
            # if matched to its pendant, indices <=i-2.
            t=max(h,f+1,g+1 if p==2 else 0)
            r=R+(p==1 and i>1)-(finish and w==1)
            if i>=3:
                # turn joining pivots i-2,i-1
                r+=not ((u==1 and v!=2) or (p==1 and w!=2))
            nxt[v,w,p,g,h,t,k+(p==2),r]+=n
    return nxt
q={(0,0,0,0,0,0,0,3):1}
profiles=excess=extreme=0
for t in range(1,36):
    obs=advance(q,t,True)
    for (_,_,_,f,g,rho,k,R),n in obs.items():
        a=t+1+k
        assert R<=4*rho and R<=a+1
        assert R<=a or R<=3*rho
        assert R!=a or R!=4*rho or (t,k)==(3,0)
        profiles+=n
        excess+=(R>a)*n
        extreme+=(R==a==4*rho)*n
    if t in (1,2,3,8,16,24,32,35):
        print('t',t,'terminal states',len(obs),'words',sum(obs.values()))
    if t<35:
        q=advance(q,t,False)
print('total',profiles,'positive',excess,'extremal',extreme)
