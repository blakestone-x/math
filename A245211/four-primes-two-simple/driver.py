from heads import *
from collections import Counter
from subprocess import check_output
from pathlib import Path

def listed(exe):
 c=Counter()
 z=list(cases(c))
 print('Repeated least prime',dict(c),flush=True)
 data=''.join(f'{i} {j} {x} {u}\n'for i,j,x,u in z)
 r=check_output([str(exe)],input=data,text=True)
 z2=list(map(int,r.splitlines()))
 assert len(z2)==len(z)
 w=[(*t,b)for t,b in zip(z,z2)]
 assert all(not b or x<b<=u and (H(i,x)//gcd(4*(i+1)*(j+1)+1,H(i,x)))%b==0 for i,j,x,u,b in w)
 print('Search limit',max(u for i,j,x,u,b in w),'hits',sum(b>0 for *_,b in w),flush=True)
 return w



def controls(exe):
 import subprocess
 from finish import ratio,powers,last,simple,mixed,local
 trial=[]
 for e in (4,8,9,12,21,45,73):
    for j in (4,8,12,21):
        C=4*(e+1)*(j+1)+1
        for x in P[bisect_right(P,C-1-4*(j+1)):][:3]:
            trial.append((e,j,x,2*x+1))
 r=check_output([str(exe)],input=''.join('%d %d %d %d\n'%v for v in trial),text=True)
 want=[]
 for e,j,x,u in trial:
    C=4*(e+1)*(j+1)+1
    h=sum((r+1)*x**r for r in range(e+1))
    assert h==H(e,x)
    w=h//gcd(C,h)
    want.append(next((p for p in P if x<p<=u and w%p==0),0))
 assert want==list(map(int,r.split())) and 0 in want and any(want)
 counts=Counter()
 for x in (3,5,11,31):
    ps=P[bisect_right(P,x):][:13]
    for t in ps:
        for q in ps:
            if t==q:continue
            A,E=ratio((2*t+1)*(2*q+1),t*q)
            assert any({t,q}=={r,s}for r,s in simple(A,E,x))
            counts['simple']+=1
            for j in (4,8,9,33,81):
                h=sum((a+1)*t**a for a in range(j+1))
                assert (t in last(h,t**j,j,x)) and H(j,t)==h
                A,E=ratio(h*(2*q+1),t**j*q)
                if E%q==0 and E!=q:
                    v=next(k for r,k in powers(E//q,j,x) if r==t)
                    assert local(A,E,j,x)&(1<<v)
                    counts['both']+=1
                else:
                    assert (t,q) in mixed(A,E,j,x)
                    counts['pure']+=1
 assert all(counts[s]>0 for s in ['simple','both','pure'])
 print('Direct divisor scans',len(trial),'positive pairs',dict(counts),flush=True)

def main():
 import os,subprocess,tempfile
 from solve import solve
 if not __debug__:raise SystemExit('Keep assertions enabled')
 print('Exponent pairs',len(shapes),'maxima',max(t[0] for t in shapes),max(t[1] for t in shapes))
 with tempfile.TemporaryDirectory()as d:
    exe=Path(d)/('least.exe' if os.name=='nt' else 'least')
    subprocess.run([os.environ.get('CXX','c++'),'-std=c++20','-O3',str(Path(__file__).with_name('least.cpp')),'-o',str(exe)],check=True)
    controls(exe)
    rows=listed(exe)
    solve(rows)
if __name__=='__main__':main()
