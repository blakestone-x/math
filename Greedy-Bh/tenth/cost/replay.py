"""Verify the entire supplement, or a single independently selected batch."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

from data import HERE, groups, payload, check
from ledger import check_batch, plan


def compile_cover(folder,scalar=False):
    exe = Path(folder)/('scalar' if scalar else 'cover')
    flags = ['-DSCALAR'] if scalar else ['-march=native']
    subprocess.run([os.environ.get('CXX','g++'),'-O3','-std=c++17',*flags,
                    HERE/'cover.cpp','-o',exe],check=True)
    return exe


def compare(name,*args):
    p = subprocess.run([sys.executable,'-B',HERE/(name+'.py'),*args],
                       stdout=subprocess.PIPE,check=True)
    check(p.stdout==(HERE/(name+'.txt')).read_bytes(),name,p.stdout)
    print(name,'passed',flush=True)


def main():
    p = argparse.ArgumentParser()
    choose = p.add_mutually_exclusive_group()
    choose.add_argument('--quick',action='store_true',help='omit the long box runs')
    choose.add_argument('--batch',type=int,action='append',help='1-based, repeatable')
    p.add_argument('--jobs',type=int,choices=range(1,9),default=1)
    p.add_argument('--scalar',action='store_true')
    args = p.parse_args()
    batches,escapes,totals = plan()
    ids = args.batch or list(range(1,len(batches)+1))
    check(len(set(ids))==len(ids) and all(1<=i<=len(batches) for i in ids))
    with TemporaryDirectory() as tmp:
        exe = compile_cover(tmp,args.scalar)
        if not args.batch:
            compare('damage',exe)
            for name in ('prior','signed_cost','ledger'):
                compare(name)
        if args.quick:
            print('point and integrity checks only')
            return
        def verify(i):
            batch,expected = batches[i-1]
            proc = subprocess.run([exe],input=payload(batch),capture_output=True,check=True)
            check_batch(batch,proc.stdout,proc.stderr,expected,escapes)
            print('batch',i,'passed',flush=True)
            return len(batch[-1])
        with ThreadPoolExecutor(args.jobs) as pool:
            n = sum(pool.map(verify,ids))
        print('verified',n,'orders in',len(ids),'one-copy batches')


if __name__=='__main__':
    main()
