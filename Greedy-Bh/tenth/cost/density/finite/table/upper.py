"""Second exact recursion on every additional value of the upper batches."""
from collections import defaultdict
from inputs20 import (ROOT, base, check, digest, dot, groups, old, order, payload,
                      remainder_bound, tables, tenth, undo)
from signed_cost import signed
from residual import extras
import subprocess

def audit(transfer,prior):
    key=('a4',550)
    raw=subprocess.check_output([transfer,'550','points'],input=payload(groups()[key]))
    rows=defaultdict(list)
    lines=raw.decode('ascii').splitlines()
    for line in lines[2:-1]:
        tag,h,*v=line.split()
        check(tag=='point' and len(v)==8)
        rows[int(h)].append(tuple(map(int,v)))
    check(sum(map(len,rows.values()))==int(lines[-1].split()[-1])==15382)
    records={int(r[0]):list(map(int,r[1:])) for line in
             (ROOT/'coverage.txt').read_text().splitlines() if line[0].isdigit()
             for r in [line.split()] if int(r[0])>=4000}
    check(set(rows)==set(records))
    last=None
    for h,V in sorted(rows.items()):
        _,q,*_=base(h)
        j=old.model(h)
        w,Y=order(h),tenth(h)
        t=remainder_bound(h,w)
        vals=set()
        for v in set(V):
            for k in range(q,0,-1):
                x=dot(w,undo(v+(k,),j,1))
                if x>=Y:continue
                if 4*x<=h*w[8] or signed(w,h,x,1) is not None:break
                check(w[8]<x and x%w[8]%w[7]>t)
                check(signed(w,h,x,2) is not None)
                vals.add(x)
        n,m,lo,hi,u,l=records[h]
        check((len(V),len(vals),min(vals),max(vals))==(n,m,lo,hi))
        check(sum(vals)%(1<<128)==(u<<64)+l)
        print(h,len(V),len(set(V)),len(vals),min(vals),max(vals),
              digest(''.join(f'{v}\n' for v in sorted(vals)).encode('ascii')))
        last=sorted(vals)
    check(max(rows)==5646 and last==[16549265699476337368911203054213])
    for h in (5646,5647):
        log,values=extras(h,prior)
        check(values==(last if h==5646 else []))
        print('individual',h,'region',tables()[1][h],'additional',len(values))
        print(*log,sep='\n')
