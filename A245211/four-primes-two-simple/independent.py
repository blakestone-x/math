"""Independent enumeration. No imports from the first search."""
from bisect import bisect_left
from collections import Counter
from functools import lru_cache
from math import gcd,isqrt,prod
from pathlib import Path
import os,subprocess,tempfile


def moment(x,i):
 h=0
 for k in range(i+1,0,-1):h=h*x+k
 return h

def candidates():
 for b in range(4,56):
    for a in range(b,114):
        C=4*(a+1)*(b+1)+1
        if (a+1)*(a+2)%4!=2 or (b+1)*(b+2)%4!=2:continue
        if (4*(a+1)*b+1)**(b+2)>=(4*C)**36:continue
        if (4*(b+1)*a+1)**(a+2)>=(4*C)**72:continue
        # A forbidden multiple of 3 in a repeated local factor.
        if C%3 and any(moment(1,e)%3==moment(2,e)%3==0 for e in (a,b)):continue
        yield a,b,C
def smallprimes(n):
 v=[]
 for t in range(3,n,2):
    for q in v:
        if q*q>t:break
        if t%q==0:break
    if not v or q*q>t:v.append(t)
 return v

prof=list(candidates())
pr=smallprimes(max(c for a,b,c in prof)*16+100)
sp=set(pr)
# Products of primes smaller than the least candidate.
assert max(c for a,b,c in prof)<20000
small={}
s=2
for p in pr:
 if p>4*max(c for a,b,c in prof):break
 small[p]=s
 s*=p
del s
log=Counter()
@lru_cache(None)
def initial(x,i):
 h=moment(x,i)
 w=h
 while (g:=gcd(w,small[x]))>1:
    w//=g
    if h//w>20000:return h,0
 return h,h//w
def compatible(x,i,j,C,L):
 # L <= second repeated base. Use the three possible positions of
 # the first tail x^(i+2) among the two simple primes.
 X=x**(i+2)
 d=4*C*x*x
 if X>=d**12 and j>6 and L**(j-6)>=d**4:return False
 if j<=6:return True
 w=j-6
 for k in (2,1,0):
    m=d**4 * x**((i-2)*(2**(2-k)))
    if L**w>=m:continue
    if k==2 or X**w < (d**(1<<k))**w*m**(2<<k):return True
 return False

def intervals():
 for a,b,C in prof:
    for i,j in sorted({(a,b),(b,a)}):
        D=4*(j+1)*i
        for x in pr[bisect_left(pr,D+1):]:
            if x>=4*C:break
            h,v=initial(x,i)
            if not v or C%v:continue
            t=x**i
            gap=C*t-4*(j+1)*h
            if gap<=0:continue
            L=max(x+1,((C-1)//2*t)//gap+1)
            U=2*C*t//gap
            if U<L:continue
            bound=max(L,((C-1)//(j+1)*j*t)//gap+1)
            if compatible(x,i,j,C,bound):yield x,i,j,L,U

def sieve(ranges,exe,file):
 txt=''.join('%d %d %d %d %d\n'%row for row in ranges)
 with open(file,'wb')as f:
    subprocess.run([str(exe)],input=txt,stdout=f,text=True,check=True)



def lastone(u,v,j,x):
    # Search the sole possible base by a bitwise integer root.
    g=gcd(u,v)
    a=u//g;b=v//g
    if j==1:
        if a==2*b+1 and b>x:raise ArithmeticError('linear last',a,b)
        return
    if b<=x**j:return
    # F_j(t) decreases. Its denominator equals t^j.
    if a<=(j+1)*b:return
    if b%2==0:return
    if j%2==0 and isqrt(b)**2!=b:return
    if any(b%p and pow(b,(p-1)//gcd(p-1,j),p)!=1 for p in (3,5,7,11,13,17,19,23,29,31,37)):return
    t=0
    for k in range((b.bit_length()-1)//j,-1,-1):
        r=t+2**k
        if r**j<=b:t=r
    if t**j==b and moment(t,j)==a:raise ArithmeticError('last',j,t)

def twosimple(u,v,x):
    # 4 + g/a = (2+1/r)(2+1/s) with r,s>x
    b=u-4*v
    if b<=0 or x*b>=u:return
    h=gcd(b,v)
    a=v//h
    if a<=x or a%2==0:return
    d=b//h
    if d>2 and (2*a+1)%(d-2)==0:
        t=(2*a+1)//(d-2)
        if t>x and t!=a:raise ArithmeticError('simple',a,t)
    if d%2==0 or a<=x*x:return
    # 2*r and 2*s have sum d-1 and product 4a.
    D=(d-1)**2-16*a
    if D>0 and D%16 in (0,1,4,9):
        t=isqrt(D)
        if t*t==D and (d-1-t)%4==0 and d-1-t>4*x:
            raise ArithmeticError('two simple',a,t)

@lru_cache(None)
def local(j,p):
    return [(y,moment(y,j)*pow(y,-j,p)%p)for y in range(1,p)]

def twokinds(u,v,j,x):
    log['mixed']+=1
    if u<=2*(j+1)*v:return
    h=gcd(u,v)
    A,B=u//h,v//h
    if B<=x or gcd(B,small[x]*x)!=1:return
    # If B equals the simple prime alone, cancellation leaves one unknown.
    lastone(A,2*B+1,j,x)
    # If B is a power of the repeated prime alone, bound the candidate
    # by the order of the multiplicative group modulo small primes.
    for k in range(1,j+1):
        if (x+1)**k>B:break
        if any(pow(B,(p-1)//gcd(p-1,k),p)!=1 for p in pr[:12] if p<=x):continue
        if k==1:y=B
        else:
            z=1<<(1+(B.bit_length()-1)//k)
            while True:
                r=((k-1)*z+B//z**(k-1))//k
                if r>=z:break
                z=r
            y=z
        if y**k==B:lastone(A*y**(j-k),moment(y,j),1,x)
    # If both primes divide B, write B=y^k q. Eliminate k one at a time.
    choices=set(k for k in range(1,j+1)if (x+1)**(k+1)<=B)
    for p in pr:
        if not choices or p>x or p>257:break
        choices={k for k in choices if any((f*(2*B+pow(y,k,p))-A)%p==0 for y,f in local(j,p))}
    if choices:
        raise ArithmeticError('residual exponents',A,B,j,x,choices)

def run_simple():
 for a,b,C in prof:
    for x in pr[bisect_left(pr,(C+1)//2):]:
        if x>=4*C:break
        r=x*2+1
        if r not in sp:continue
        log['simple first']+=1
        for i,j in sorted({(a,b),(b,a)}):
            # x, 2x+1 repeated at exponent i
            twokinds(C*x*r**i,r*moment(r,i),j,x)
            # x, 2x+1 simple. Try *every* divisor of 4x+3 above x.
            for m in (1,3):
                if (2*r+1)%m==0:
                    t=(2*r+1)//m
                    if t>x and t in sp:
                        lastone(C*x*t**i,(2*r+1)*moment(t,i),j,x)

def run_repeated(z,file):
 with open(file,'rb')as f:
    prev=None
    for line in f:
        index,y,tag=map(int,line.split())
        if index!=prev:
            x,i,j,L,U=z[index]
            w=moment(x,i)
            C=4*(i+1)*(j+1)+1
            N=C*x**i
            prev=index
        if not L<=y<=U:raise ValueError('interval')
        if tag&1:
            log['second repeated']+=1
            twosimple(N*y**j,w*moment(y,j),y)
        if tag&14:
            t=y*2+1
            if tag&2 and N%t==0:
                log['composite successor']+=1
                twokinds(N*y,w*t,j,x)
            if tag&4:
                log['simple successor']+=1
                lastone(N*y,w*(2*t+1),j,y)
            if tag&8:
                log['repeated successor']+=1
                lastone(N*y*t**(j-1),w*moment(t,j),1,y)

def verify():
    z=list(intervals())
    print('Exponent pairs',len(prof),'ranges',len(z),'max endpoint',max(r[-1]for r in z),flush=True)
    run_simple()
    print('Simple minimum verified',dict(log),flush=True)
    with tempfile.TemporaryDirectory()as d:
        exe=Path(d)/('screen.exe' if os.name=='nt' else 'screen')
        subprocess.run([os.environ.get('CXX','c++'),'-O3','-std=c++20',str(Path(__file__).with_name('screen.cpp')),'-o',str(exe)],check=True)
        file=Path(d)/'test.txt'
        sieve(z,exe,file)
        run_repeated(z,file)
    print('Verified all',dict(log))

if __name__=='__main__':verify()
