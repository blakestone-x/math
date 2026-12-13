"""Run all certificates. Pass --quick to omit the large box verification."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import os
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
from allorders import HERE, ninth, require, START
from orders import batches, single_rows
from ninth import E, LABEL

CUTS = (113,150,220,350,550,850,1500,2400,4500,9000,START)


def plain(rows):
    return ''.join(' '.join(map(str,row))+'\n' for row in rows)


def compile_check(name,tmp):
    exe = str(Path(tmp)/name)
    subprocess.run([os.getenv('CXX','g++'),'-O3','-std=c++17',
                    str(HERE/(name+'.cpp')),'-o',exe],check=True)
    return exe


def run(args,inp):
    r = subprocess.run(args,input=inp,text=True,capture_output=True)
    if r.returncode:
        raise ArithmeticError(r.stderr)
    return r.stdout,r.stderr


def numbers(s):
    return [tuple(map(int,row.split())) for row in s.splitlines()]


def single(tmp):
    data = list(single_rows())
    out,err = run([compile_check('one',tmp)],plain(data))
    require(not err)
    rows = numbers(out)
    require([x[0] for x in rows]==[x[0] for x in data])
    require(all(y==0 for h,y,b,t in rows))
    require(out==(HERE/'one.txt').read_text())
    print('direct one-copy proofs',len(rows),'boxes',sum(r[2] for r in rows),
          'point tests',sum(r[3] for r in rows),flush=True)


def large(tmp,jobs,generate):
    exe = compile_check('verify',tmp)

    def solve(j):
        reports = []
        for lo,hi in reversed(list(zip(CUTS,CUTS[1:]))):
            inp = plain(batches(lo,hi,j,generate))+'0\n'
            out,log = run([exe]+(['--generate'] if generate else []),inp)
            rows = numbers(out)
            require(sorted(h for h,x,b,t in rows)==
                    [h for h in range(lo,hi) if LABEL[h%600]==j])
            require(all(ninth(h)==x for h,x,b,t in rows),j,lo)
            lines = numbers(log)
            require(sum(v[2] for v in lines)==len(rows))
            require(sum(v[6] for v in lines)==sum(v[2] for v in rows))
            require(sum(v[7] for v in lines)==sum(v[3] for v in rows))
            reports.extend(lines)
        return reports

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        report = [row for rows in pool.map(solve,E) for row in rows]
    require(sum(v[2] for v in report)==START-113)
    if not generate:
        expected = (HERE/'coverage.txt').read_text().splitlines()[1:]
        require(plain(report).splitlines()==expected)
    print('regenerated' if generate else 'verified',START-113,'orders in',len(report),'batches')
    print('shared boxes',sum(v[4] for v in report),'individual boxes',sum(v[6] for v in report),
          'direct fallback tests',sum(v[7] for v in report))


if __name__=='__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--jobs',type=int,default=1,choices=range(1,6))
    group = p.add_mutually_exclusive_group()
    group.add_argument('--quick',action='store_true')
    group.add_argument('--generate',action='store_true')
    args = p.parse_args()
    import sys
    out,err = run([sys.executable,'-B',str(HERE/'check.py')],'')
    require(not err and out==(HERE/'audit.txt').read_text())
    print(out,end='',flush=True)
    with TemporaryDirectory() as tmp:
        single(tmp)
        if not args.quick:
            large(tmp,args.jobs,args.generate)
