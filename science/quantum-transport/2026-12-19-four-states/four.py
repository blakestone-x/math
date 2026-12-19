"""Four distinct states cannot attain the unrestricted power.

Place next to check.py. Pass the sibling contacts folder as an optional
positional argument, as in check.py.
"""
from check import (E,Q,Q0,T,S,contacts,combinations,line,linear,prep,select)

if not __debug__:
    raise RuntimeError('Enable assertions')

def partition(C):
    def one(sub):
        if len(sub)<=2:return 0
        return line(sub)
    ans=T
    # One label may be empty. Fix first cold observation on the first.
    for mask in range(1,1<<len(C),2):
        a=[];b=[]
        for j,row in enumerate(C):
            (a if mask>>j&1 else b).append(row)
        u=one(a)
        if u<ans:ans=min(ans,u+one(b))
    return ans

def four_loss(h,c,target):
    H=select(h,target)
    C=select(c,target)
    if min(len(H),len(C))<5:return [0]
    single=min(line(H[:i]+H[i+1:]) for i in range(len(H)))
    dual=partition(C)
    mixed=min(linear((i,j,k)) for a,b in ((H,C),(C,H))
                       for i,j in combinations(a,2) for k in b)
    return target,single,dual,mixed

def block4(lo,hi,params,n=700):
    l,m,s,r=params
    assert 0<m and s+l<0 and 0<=l<S//5 and s<0
    v0=lo*(Q0//1000)
    v1=hi*(Q0//1000)
    hot=[q*Q0//10 for q in range(-133,8,14)]
    cold=[q*Q0//10 for q in range(-87,12,14)]
    total=Q(0)
    width=14*Q0//10
    assert width%n==0
    for seq in (hot,cold):
        assert all(b-a>=width for a,b in zip(seq,seq[1:]))
    for i in range(n):
        l=-width//2+i*(width//n)
        h=l+width//n
        H=prep(True,hot,l,h,v0,v1,params)
        C=prep(False,cold,l,h,v0,v1,params)
        dat=four_loss(H,C,8*T//10**6)
        total+=Q(h-l,Q0*T)*min(dat)
    return total

def main():
    E.direct()
    cutoff=Q('0.431622')
    worst=E.upper(0,0,(0,1550000,-S,0),25)[0]+Q('0.015')
    assert worst<cutoff
    print("High bias",float(worst),flush=True)
    left=0
    for row in (contacts/'prices.txt').read_text().splitlines():
        lo,hi,n,*params=map(int,row.split())
        assert lo==left<hi<=6000 and n>1
        assert E.R%(2*n)==0 and Q(hi-lo,1000)+Q(1,n)<2
        base=E.upper(lo,hi,params,n)[0]
        penalty=block4(lo,hi,params) if base>=cutoff else Q(0)
        bound=base-penalty
        print(lo,hi,n,*[f"{float(x):.11f}" for x in
                        (base,penalty,bound)],flush=True)
        assert bound<cutoff
        worst=max(worst,bound)
        left=hi
    assert left==6000
    print("Largest bound",float(worst))

if __name__=='__main__':
    main()
