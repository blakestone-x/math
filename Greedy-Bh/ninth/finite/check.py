"""Independent signed recursion and complete sign, value and copy audit."""
from collections import Counter
from allorders import (HERE, VALUES, RAYS, EXTRA, S, ADD, REMOVE, START, copies,
                       decreases, table, continuation, ninth, require)
from orders import earlier
from ninth import weights as formal
from exclude import witness


def collision(w,x,h,m):
    # Count positive coefficients at most p and negative magnitudes at most n.
    # Splitting by sign saves the budget already spent on this coefficient:
    # k>0 leaves (p-k)*w[i-1], and k<0 leaves (n+k)*w[i-1].
    def search(i,t,p,n):
        if i==0:
            return -n<=t<=p
        a,b = w[i],w[i-1]
        # max positive lower contribution = p*b - max(k,0)*b.
        # min negative lower contribution = -n*b - min(k,0)*b.
        lo = max(-n, -((p*b-t)//a), -((p*b-t)//(a-b)))
        hi = min(p, (t+n*b)//a, (t+n*b)//(a-b))
        return any(search(i-1,t-k*a,p-max(k,0),n+min(k,0))
                   for k in range(lo,hi+1))
    return search(7,m*x,h,h-m)


def audit():
    require(S=={1,5,11,15,21} and len(S)==len(RAYS))
    require(all(h%30 not in S for h in EXTRA|ADD))
    require(all(h%30 in S for h in REMOVE))
    require(max(ADD)==358 and max(REMOVE)<=112)
    special = dict(table('witnesses.txt','h skipped'))
    prefix = [list(map(int,s.split())) for s in (HERE.parent/'terms.txt').read_text().splitlines()]
    require(len(prefix)==112)
    changes, exceptions, one, unusual, missing = [],[],[],[],[]
    cost, cutoff, prior = Counter(),Counter(),Counter()
    late, allowed, bad = [],[],[]
    for h in range(1,START):
        x,y = ninth(h),ninth(h+1)
        if h<=112:
            k,*w,t = prefix[h-1]
            require(k==h and x==t)
        else:
            w = earlier(h)
            require(w[:7]==formal(h)[:7] and (h<4124 or w==formal(h)))
        require(len(w)==8 and w[0]==1 and all(a<b for a,b in zip(w,w[1:])))
        require(w[-1]<x<=h*w[-1]+1 and (x==w[-1]+1)==(h==1))
        limit = h*w[-1]//x
        cutoff[limit]+=1
        require(all(not collision(w,x,h,m) for m in range(1,limit+1)),h,'accepted')
        require(x!=y and decreases(h)==(x>y),h,'direction')
        if x>y:
            changes.append(h)
        if (x>y)!=(h%30 in S):
            (missing if x<y else unusual).append(h)
        f = continuation(h)
        if f!=x:
            exceptions.append(h)
            prior['above' if x>f else 'below']+=1
            if f>x:
                late.append(h)
            if f<=w[-1]:
                bad.append(h)
            elif not any(collision(w,f,h,m) for m in range(1,h*w[-1]//f+1)):
                allowed.append(h)
        m = copies(h)
        cost[m]+=1
        if m<=1:
            if m==1 and h%30 not in S: one.append(h)
            require(h not in special)
            continue
        if h in special:
            z = special[h]
        else:
            z = sum(u*v for u,v in zip(w,witness(h),strict=True))
        require(w[-1]<z<x and not collision(w,z,h,1) and collision(w,z,h,2),
                h,'two-copy lower bound')
    require(exceptions==list(VALUES) and max(exceptions)==START-1)
    require(bad==[1,3] and max(late)==1013 and max(allowed)==341)
    require(all(h in late for h in allowed))
    require(max(h for h in exceptions if h%30 in S)==341)
    require([h for h in changes if copies(h)==2]==sorted(EXTRA))
    require([h for h in range(1,START) if (copies(h)==1)!=decreases(h)][-1]==19708)
    require(set(unusual)==EXTRA and max(unusual+missing)==19708)
    require(set(one)==ADD and (cost[0],cost[1],cost[2])==(1,3964,19358))
    print('finite orders',START-1,'through the last exception')
    print('value exceptions',len(VALUES),'actual below',prior['below'],'above',prior['above'])
    print('last actual below continuation',max(late),'continuation at or below eighth',*bad)
    print('admissible but late',len(allowed),'orders',*allowed)
    print('signed exclusion tests by highest multiplicity',sorted(cutoff.items()))
    print('increases',START-1-len(changes),'decreases',len(changes),'ties 0')
    print('five rays beginning',*RAYS,'step 30 and',len(EXTRA),'other decreases')
    print('sign disagreements',len(missing)+len(unusual),'missing decreases',len(missing),
          'additional',len(unusual),'last',max(missing+unusual))
    print('copies',sorted(cost.items()),'one-copy additions',len(ADD),'removals',len(REMOVE))
    print('two-copy witnesses',len(special),'stored and',cost[2]-len(special),'scaled')
    for h in (8,111,112,113,125,127,358,359,19708,19709,23322,23323,23324):
        print(h,ninth(h),'change',ninth(h+1)-ninth(h),'copies',copies(h))


if __name__=='__main__':
    audit()
