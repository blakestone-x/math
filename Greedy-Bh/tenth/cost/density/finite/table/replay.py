"""Compare regenerated reports byte for byte. No replay overwrites the tables."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory, TemporaryFile

from inputs20 import (ROOT, partition, check, groups, payload, affine, certify,
                      direct_input, digest, reports)

def compile_cpp(name,target,scalar=False):
    exe=Path(target)/name
    flags=['-DSCALAR'] if scalar else ['-march=native']
    subprocess.run(['g++','-O3','-std=c++17',*flags,ROOT/(name+'.cpp'),'-o',exe],
                   check=True)
    return exe

def captured(fn,*args):
    out=StringIO()
    with redirect_stdout(out):
        fn(*args)
    return out.getvalue().encode('ascii')

def match(filename,got):
    check(got==(ROOT/filename).read_bytes(),'changed transcript',filename)
    print('verified',filename,digest(got),flush=True)

def common(transfer,residual,key):
    name,width=key
    rows=groups()[key]
    with TemporaryFile() as out:
        with subprocess.Popen([residual],stdin=subprocess.PIPE,stdout=out) as rec:
            rec.stdin.write(affine(rows))
            rec.stdin.flush()
            try:
                subprocess.run([transfer,str(width),'points'],input=payload(rows),
                               stdout=rec.stdin,check=True)
            finally:
                rec.stdin.close()
            check(rec.wait()==0,'residual failure',name)
        out.seek(0)
        return ('batch '+name+'\n').encode('ascii')+out.read()

def direct_rows(exe,jobs):
    direct=partition()[0]
    def one(i):
        return subprocess.check_output([exe],input=direct_input(direct[i::jobs]))
    with ThreadPoolExecutor(max_workers=jobs) as threads:
        lines=[line for result in threads.map(one,range(jobs))
               for line in result.splitlines(keepends=True)]
    return b''.join(sorted(lines,key=lambda x:int(x.split()[0])))

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('parts',nargs='*',help='audit geometry region reverse direct cover scalar controls prior upper')
    parser.add_argument('--jobs',type=int,default=1,help='direct workers')
    parser.add_argument('--batch',action='append',help='selected cover batch, repeatable')
    args=parser.parse_args()
    defaults=['audit','geometry','region','reverse','direct','cover']
    parts=args.parts or (['cover'] if args.batch else defaults)
    check(set(parts)<=set(defaults+['prior','scalar','controls','upper']) and 1<=args.jobs<=16)
    check(not args.batch or 'cover' in parts)
    if 'prior' in parts:
        import sys
        match('prior.txt',subprocess.check_output([sys.executable,'-B',ROOT.parent/'replay.py']))
    if 'audit' in parts:
        from audit20 import audit
        match('audit.txt',captured(audit))
    if 'geometry' in parts:match('geometry.txt',captured(certify))
    if 'region' in parts or 'reverse' in parts:
        from chamber20 import generate,alternate
        if 'region' in parts:match('region.txt',captured(generate))
        if 'reverse' in parts:match('cones.txt',captured(alternate,ROOT/'region.txt'))
    with TemporaryDirectory() as folder:
        for name in ('direct','scalar'):
            if name in parts:
                exe=compile_cpp('direct',folder,name=='scalar')
                match('direct.txt',direct_rows(exe,args.jobs))
        if 'upper' in parts:
            from upper import audit as upper_audit
            from population import compile_cpp as prior_compiler
            match('upper.txt',captured(upper_audit,compile_cpp('transfer',folder),
                                      prior_compiler('cover',folder)))
        if 'controls' in parts:
            for name,scalar in [('controls.txt',False),('scalar.txt',True)]:
                hs=[int(line.split()[0]) for line in (ROOT/name).read_text().splitlines()]
                exe=compile_cpp('direct',folder,scalar)
                match(name,subprocess.check_output([exe],input=direct_input(hs)))
        if 'cover' in parts:
            transfer=compile_cpp('transfer',folder)
            residual=compile_cpp('residual',folder)
            stored=reports()
            if args.batch:check(set(args.batch)<=stored.keys())
            for key in groups():
                name=key[0]
                if args.batch and name not in args.batch:continue
                out=common(transfer,residual,key)
                check(out==stored[name],'cover disagreement',name)
                print('verified batch',name,digest(out),flush=True)

if __name__=='__main__':
    main()
