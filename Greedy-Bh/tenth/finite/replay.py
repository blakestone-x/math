"""Reconstruct the finite proof. See README.md for batch selection and restart."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

from build import HERE, FIRST, START, payload, ids, require

HEADER = ('mode model lo hi width count shifts shared residual contacts individual '
          'direct learned input_sha256 output_sha256')


def digest(data):
    return sha256(data).hexdigest()


def read_plan():
    header,*lines = (HERE/'coverage.txt').read_text().splitlines()
    require(header==HEADER)
    groups=[]
    found=[]
    for line in lines:
        spec=tuple(map(int,line.split()[:5]))
        m,j,lo,hi,width=spec
        hs=ids(j,lo,hi)
        require(len(line.split())==15 and len(hs)==int(line.split()[5]))
        groups.append((spec,line))
        found.extend(hs)
    require(sorted(found)==list(range(FIRST,START)))
    return groups


def report(spec,data,out,err,lookup):
    mode,j,lo,hi,width=spec
    hs=ids(j,lo,hi)
    rows=[tuple(map(int,line.split())) for line in out.splitlines()]
    require([v[0] for v in rows]==hs)
    for row in rows:
        require(len(row)==4+bool(mode),row)  # Any recorded rare skip fails.
        h,x,n,p=row[:4]
        require(x==lookup(h) and x>0 and n>=0 and p>=0,h,x)
        if mode:
            require(0<=row[4]<=p)
        else:
            require(p==0)
    first,label,count,shifts,shared,residual,cuts,individual,direct=map(int,err.split())
    require((first,label,count)==(hs[0],j,len(hs)))
    require(individual==sum(v[2] for v in rows) and direct==sum(v[3] for v in rows))
    learned=sum(v[4] for v in rows) if mode else 0
    return ' '.join(map(str,(*spec,count,shifts,shared,residual,cuts,individual,
                              direct,learned,digest(data),digest(out))))


def compile_check(directory,scalar):
    exe=Path(directory)/'verify'
    flags=['-DSCALAR'] if scalar else ['-march=native']
    subprocess.run([os.environ.get('CXX','g++'),'-std=c++17','-O3',*flags,
                    HERE/'verify.cpp','-o',exe],check=True)
    return exe


def audit(exe):
    for name,args in [('boundary',[exe]),('traces',[]),('checks',[])]:
        p=subprocess.run([sys.executable,'-B',HERE/(name+'.py'),*args],
                         stdout=subprocess.PIPE,check=True)
        require(p.stdout==(HERE/(name+'.txt')).read_bytes(),name,p.stdout)
        print(p.stdout.decode(),end='',flush=True)


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--jobs',type=int,default=1,choices=range(1,9))
    p.add_argument('--scalar',action='store_true',help='omit the AVX2 implementation')
    p.add_argument('--cache',type=Path,help='retain and revalidate completed transcripts')
    select=p.add_mutually_exclusive_group()
    select.add_argument('--quick',action='store_true',help='point and boundary audit only')
    select.add_argument('--batch',type=int,action='append',help='one-based batch, repeatable')
    args=p.parse_args()
    from complete import tenth
    groups=read_plan()
    todo=list(range(1,len(groups)+1)) if not args.batch else args.batch
    require(all(1<=k<=len(groups) for k in todo) and len(set(todo))==len(todo))
    if args.cache:
        args.cache.mkdir(exist_ok=True,parents=True)
    with TemporaryDirectory() as td:
        exe=compile_check(td,args.scalar)
        if not args.batch:
            audit(exe)
        if args.quick:
            return
        code=digest((HERE/'verify.cpp').read_bytes()+bytes([args.scalar]))
        def run_one(k):
            spec,expected=groups[k-1]
            data=payload(*spec)
            require(digest(data)==expected.split()[-2],k,'inputs')
            saved=(args.cache/f'batch-{k}-{code}.txt') if args.cache else None
            if saved and saved.exists():
                out,err=saved.read_bytes().split(b'\n---\n')
            else:
                proc=subprocess.run([exe,str(spec[0])],input=data,capture_output=True)
                require(proc.returncode==0,k,proc.stderr)
                out,err=proc.stdout,proc.stderr
            actual=report(spec,data,out,err,tenth)
            require(actual==expected,k,actual)
            if saved and not saved.exists():
                tmp=saved.with_suffix('.tmp')
                tmp.write_bytes(out+b'\n---\n'+err)
                tmp.replace(saved)
            print('batch',k,'passed',flush=True)
            return int(actual.split()[5])
        with ThreadPoolExecutor(args.jobs) as pool:
            count=sum(pool.map(run_one,todo))
        print('verified',count,'orders in',len(todo),'batches')


if __name__=='__main__':
    main()
