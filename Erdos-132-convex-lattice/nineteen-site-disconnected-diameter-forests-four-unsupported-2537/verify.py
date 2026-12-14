"""Integer profile and end-deficit replay; Python 3.10+."""
from itertools import product
from collections import Counter
def parts(total,start=2):
    if total==0:yield ()
    for x in range(start,total+1):
        for t in parts(total-x,x):yield (x,)+t
def classify():
    tallies=Counter()
    for T in range(2,16):
        for paths in parts(T):
            if len(paths)<2:continue
            k=sum(x>2 for x in paths)
            for u in range(16-T):
                if u and not k:continue
                f=15-T-u
                for q,rho in product(range(len(paths)+1),range(T+1)):
                    if min(T,f)<5+u+k+q+rho:continue
                    if max(paths)<=3:
                        assert len(paths)>=3
                        tallies["stars"]+=1;continue
                    t=max(paths)-1
                    budget=T-5-u-k-q-rho
                    assert k in (1,2) and t>=3
                    if budget+q+rho<2:
                        tallies["both sides"]+=1
                        assert 2-q-rho>budget
                        continue
                    tallies["one side"]+=1
                    assert not u
                    assert paths in ((2,2,4),(2,6),(2,2,5),(2,7))
                    if paths==(2,2,4):
                        # t=3 switch shared by ends.
                        if rho:assert q==0 and budget<=1
                    assert q+rho<=1
                    # Count failures of a full jump at either end due to its
                    # own omission; tests allow t=3 switch to fail at both.
                    for missL,missR,swL,swR in product((0,1),repeat=4):
                        if t==3 and swL!=swR:continue
                        if missL+missR>q+rho:continue
                        nsw=swL if t==3 else swL+swR
                        if nsw>rho or missL+missR+nsw>q+rho:continue
                        needed=sum(0 if m else 1 if s else 2 for m,s in [(missL,swL),(missR,swR)])
                        assert needed>budget
                    print("residual",paths,"q rho allowance",q,rho,budget)
    print(sorted(tallies.items()))
classify()
