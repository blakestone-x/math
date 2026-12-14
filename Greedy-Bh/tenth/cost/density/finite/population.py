"""All-order calculator. Outside the tabulated ranges this can take substantial time."""
import subprocess
import sys
from hashlib import sha256
from functools import cache
from tempfile import TemporaryDirectory
from pathlib import Path
from model import HERE, START, COMPLETE, STOP, S, order, tenth, cost, check, primary
from calculator import population as later
from residual import extras

CASES=(4124,4000,4123,5000,5999)

def direct_orders():
    return sorted(set(range(2,122)) | {212,238,294,421,799,1000} |
                  {h for h in range(122,421) if h%30 in S and cost(h)==2})

def compile_cpp(name,folder):
    exe=Path(folder)/name
    subprocess.run(['g++','-std=c++17','-O3','-march=native',HERE/(name+'.cpp'),'-o',exe],check=True)
    return exe

def direct_input(orders):
    return ''.join(' '.join(map(str,(h,*order(h),tenth(h))))+'\n' for h in orders).encode('ascii')

def direct_line(row):
    h,n,b,c,v,*examples=map(int,row.split())
    check(n>0 and b>=c>=0 and 0<=v<tenth(h))
    check((len(examples)==v if h<=21 else not examples) and examples==sorted(set(examples)))
    v-=int(h in (5,21))
    check(v>=0 and (v>0)==(cost(h)>=2))
    return h,v,examples

def read_tables():
    early={}
    for line in (HERE/'direct.txt').read_text().splitlines():
        h,v,_=direct_line(line)
        early[h]=v
    check(list(early)==direct_orders())
    region={}
    for line in (HERE/'region.txt').read_text().splitlines():
        h,a,b=map(int,line.split())
        check(min(a,b)>=0 and a+b<tenth(h))
        region[h]=a+b
    check(list(region)==[h for h in range(STOP-1,START-1,-1) if h%30 not in S])
    for h in range(START,STOP):
        if h%30 in S:region[h]=0
    for h in CASES:
        early[h]=region[h]+(6492 if h==4124 else 0)
    return early,region

@cache
def tables():
    for name,digest in zip(('region.txt','direct.txt'),DIGESTS,strict=True):
        check(sha256((HERE/name).read_bytes()).hexdigest()==digest,'changed table',name)
    return read_tables()

def lookup(h):
    if type(h)!=int or h<=0:raise ValueError('positive order required')
    if h>=STOP:return later(h)
    if cost(h)<=1:return 0
    early,region=tables()
    if h in early:return early[h]
    if h>=COMPLETE:return region[h]
    return None

def population(h):
    n=lookup(h)
    if n is not None:return n
    with TemporaryDirectory() as tmp:
        if h>=START:
            # This optional certificate either closes every box or falls back.
            exe=compile_cpp('cover',tmp)
            primary()
            try:
                _,values=extras(h,exe)
            except (subprocess.CalledProcessError,ArithmeticError):
                pass
            else:
                return tables()[1][h]+len(values)
        raw=subprocess.check_output([compile_cpp('canonical',tmp)],input=direct_input([h]))
        k,v,_=direct_line(raw)
        check(h==k)
        return v

DIGESTS=('82a0778273742e6217733498bbeefcdb10fb3cdaef4c19abde9074ea9e9bcdb5', '48f3a8ea94dac3b1e7c2da33e0bf5e3b98e5a2615e7c6fb73bd2467a5f1a044b')

if __name__=='__main__':
    if len(sys.argv)<2:raise SystemExit('usage: python3 -B population.py ORDER ...')
    print('h N2')
    for h in map(int,sys.argv[1:]):print(h,population(h),flush=True)
