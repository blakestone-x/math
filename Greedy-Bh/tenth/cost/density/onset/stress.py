"""Supplementary point checks, reverse perturbation and a second character."""
from fractions import Fraction as F
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent.parent))
from data import tenth,order
from bridge import HERE, S, L, H, old, check, ORDINARY, C8, C9, add
from chambers import Chamber,bits,cone
from geometry import targets
from count import part

def possible(w,h,x,m):
    def loop(i,r,p,n):
        if i==0:
            return -n<=r<=p
        hi=min(p,(r+n*w[i-1])//w[i])
        lo=max(-n,-((p*w[i-1]-r)//w[i]))
        for k in range(lo,hi+1):
            if loop(i-1,r-k*w[i],p-max(k,0),n-max(-k,0)):
                return True
        return False
    return loop(8,m*x,h,h-m)

def small():
    escapes=dict(tuple(map(int,x.split())) for x in
                 (HERE.parent.parent/'escapes.txt').read_text().splitlines()[1:])
    changes=[tuple(map(int,x.split())) for x in
             (HERE.parent.parent/'changes.txt').read_text().splitlines()[1:]]
    for r in sorted(S):
        h=max(h for h,c in changes if h%30==r and c==2)
        w,x=order(h),escapes[h]
        check(w[8]<x<tenth(h) and not possible(w,h,x,1) and possible(w,h,x,2))
        print('zero class',r,'last witness',h,x)

def alternate(C,b):
    m=C.at(b)
    total=F(0)
    for i in bits(m):
        I,d,D=C.bases[i]
        total+=cone(d,D,tuple(b[j] for j in I),73)
    check(total.denominator==1)
    return total.numerator

def audit():
    lines=(HERE/'corrections.txt').read_text().splitlines()[1:]
    edits={h:(a,b) for h,a,b in (map(int,x.split()) for x in lines)}
    items=[max(h for h,v in edits.items() if sum(v) and h%30==r) for r in ORDINARY]
    C9rev,C8rev=Chamber(9,True),Chamber(8,True)
    for h in items+[H,53324,55573,56023,56323]:
        b9,b8=targets(h)
        check(targets(h+L)==(add(b9,C9),add(b8,C8)))
        d=old.digits(h)
        check((1-b9[-1],-b8[-1])==(d[8],d[7]))
        a,b=alternate(C9rev,b9),alternate(C8rev,b8)
        diff=(a-part(9,b9),b-part(8,b8))
        check(diff==edits.get(h,(0,0)),h,diff)
        print('class',h%30,'order',h,'actual',a+b,'difference',*diff)

if __name__=='__main__':
    small()
    audit()
