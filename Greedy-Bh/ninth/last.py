"""Compute the final exception, using the same box proof at one extra order."""
from pathlib import Path
from tempfile import TemporaryDirectory
import os
import subprocess
from ninth import (HERE, E, LABEL, START, basis, digits, dot, ninth,
                   require, rhs, slope, system, weights)
from exclude import cost, witness
import audit as prior


h = START-1
j = LABEL[h%600]
D = 5
e = E[j]
w = weights(h)
c,R = system(j)
b = rhs(h,c)
g = R[-1]
d = digits(h)


def slacks(i,t):
    if i==8:
        if not t:
            yield ()
        return
    for k in range(1+t//g[i]):
        for v in slacks(i+1,t-k*g[i]):
            yield (k,)+v


def vector(s):
    v = tuple(a+k for a,k in zip(b,s))
    y = tuple(dot(row,v)//D for row in R)
    require(tuple(dot(u,y) for m,z,side,u in c)==v)
    return y


def check_points():
    require(h==23323 and j==13 and len(c)==8)
    require(w==prior.weights(h)+[prior.eighth(h)])
    require(d==vector((0,)*8) and dot(g,b)==D*7219)
    step = tuple(row[0]//D for row in R)
    require(step==(1,-1,0,-1,0,1,0,0) and all(row[0]%D==0 for row in R))
    v = (-4108,8757,6777,-3780,568,-6333,-5421,7220)
    require(dot(v,w)==ninth(h) and d[3]==258)
    for k in (0,258):
        u = tuple(a+k*t for a,t in zip(v,step))
        require(cost(u,1)<=h and cost(u,-1)<=h-1)
        print('slack',k,'positive',cost(u,1),'negative',cost(u,-1))
    rows = [vector((0,)+s) for s in slacks(1,5)]
    y = min(rows,key=lambda a:a[::-1])
    x = dot(y,w)
    require(y[-1]==7220 and min(y)>=0 and len(rows)==314)
    require(all(dot(w[:i],y[:i])<w[i] for i in range(1,8)))
    require(all((a[i]+1)*w[i]>w[i+1] for i,a in enumerate(basis(h))))
    require(h*w[-1]//x==3)
    for m in (1,2,3):
        require(prior.collision(h,w,x,m) is None)
    print('slack vectors',len(rows),'first digits',*y)
    print(h,x,'excess over F',x-ninth(h))
    print('increase to next order',ninth(h+1)-x)
    a = dot(w,witness(h))
    require(w[-1]<a<x and prior.collision(h,w,a,1) is None)
    v = prior.collision(h,w,a,2)
    require(v)
    print('needs two copies',a,'coefficients',*v)
    return y[-1]


def cover(q):
    # Compile the identical inequality checks at h=23323 with one input model.
    code = (HERE/'cover.cpp').read_text()
    for old,new in [('K=23324','K=23323'),('i<5;i++)Model','i<1;i++)Model')]:
        require(code.count(old)==1)
        code = code.replace(old,new)
    A = slope(j)
    err = [600*y-h*x for a,b0 in zip(A,basis(h)) for x,y in zip(a[:-1],b0[:-1])]
    inp = [j,D,e[-1],*e[:-1],*(x for col in A for x in col[:-1])]
    for m,z,side,u in c:
        inp.extend((m,side,*z))
    inp.extend((1,600*D*q-h*e[-1],*err))
    with TemporaryDirectory() as tmp:
        src,exe = Path(tmp)/'last.cpp',Path(tmp)/'last'
        src.write_text(code)
        subprocess.run([os.getenv('CXX','g++'),'-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
        out = subprocess.run([str(exe)],input=' '.join(map(str,inp))+'\n',
                             capture_output=True,text=True,check=True)
        print(out.stdout,end='')


if __name__=='__main__':
    cover(check_points())
