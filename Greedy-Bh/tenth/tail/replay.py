"""Reproduce all transcripts from this directory, without external Python packages."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from subprocess import run
from tempfile import TemporaryDirectory
from emit import payload
from tenth import HERE, E, require, sys, Path


def script(name):
    x = run([sys.executable,'-B',HERE/(name+'.py')],check=True,text=True,stdout=-1)
    require(x.stdout==(HERE/(name+'.txt')).read_text(),name,x.stdout)
    print(name,'passed',flush=True)


def cover(jobs):
    with TemporaryDirectory() as td:
        exe = Path(td)/'cover'
        run(['g++','-O3','-march=native','-std=c++17',HERE/'cover.cpp','-o',exe],check=True)
        def test(data):
            return run([exe],input=data,text=True,check=True,stdout=-1).stdout
        with ThreadPoolExecutor(jobs) as pool:
            out = ''.join(pool.map(test,(payload(j) for j in E)))
        require(out==(HERE/'coverage.txt').read_text(),out)
        print('coverage passed',flush=True)
        print(out,end='',flush=True)


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--jobs',type=int,choices=range(1,6),default=1)
    parser.add_argument('--part',choices=('all','boundary','arithmetic','exclusion','cover'),default='all')
    args = parser.parse_args()
    for name in ('boundary','arithmetic','exclusion'):
        if args.part in ('all',name):
            script(name)
    if args.part in ('all','cover'):
        cover(args.jobs)
