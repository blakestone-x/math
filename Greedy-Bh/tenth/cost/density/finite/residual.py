"""Try one exact contact cover and count the additional escapes it exposes."""
from hashlib import sha256
import subprocess
from model import G, base, check, coverrow, order, payload, tenth, old, dot, START, STOP, S
from geometry import undo
from signed_cost import signed

def extras(h,exe):
    check(START<=h<STOP and h%30 not in S)
    B,q,p,_,_=base(h)
    _,row=coverrow(h,B,q)
    proc=subprocess.run([exe,'1200','points'],input=payload([row]),capture_output=True,check=True)
    lines=proc.stdout.decode().splitlines()
    points=[tuple(map(int,s.split()[1:])) for s in lines[2:-1]]
    check(int(lines[-1].split()[-1])==len(points) and all(len(v)==8 for v in points))
    j,w=old.model(h),order(h)
    Y=tenth(h)
    t=(24100*h*w[6]+G-1)//G+9*h*sum(w[:6])
    result=set()
    for a in set(points):
        # A one-copy witness descends until the known quarter cover takes over.
        for k in range(q,0,-1):
            x=dot(w,undo(a+(k,),j,1))
            if x>=Y:continue
            if 4*x<=h*w[8] or signed(w,h,x,1) is not None:break
            check(w[8]<x and x%w[8]%w[7]>t,'potential overlap',h,x)
            check(signed(w,h,x,2) is not None)
            result.add(x)
    return (lines[:2]+lines[-1:],sorted(result))

def report(h,exe,c):
    lines,values=extras(h,exe)
    print('order',h,'region',c)
    print(*lines,sep='\n')
    print('additional',len(values),'exact',len(values)+c)
    if values:
        print('least',values[0],'greatest',values[-1])
        print('SHA256 of sorted extras, one decimal integer per line',
              sha256(''.join(f'{v}\n' for v in values).encode()).hexdigest())
    return len(values)+c
