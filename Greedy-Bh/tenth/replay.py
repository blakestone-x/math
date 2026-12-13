"""Replay from this directory in a checkout containing the previous terms."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from subprocess import run
import sys
from tempfile import TemporaryDirectory
from check import table
from separate import cover_inputs
from inputs import HERE, batches, order, DIRECT, require

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--jobs',type=int,default=1,choices=range(1,33))
parser.add_argument('--part',choices=['all','low','cover','prefix','pair','quick','strict'],default='all')
parser.add_argument('--generate',action='store_true',help='start the prefix without the proposed values')
args = parser.parse_args()


def verify_script(name):
    out = run([sys.executable,'-B',HERE/(name+'.py')],capture_output=True,check=True,text=True)
    require(out.stdout == (HERE/(name+'.txt')).read_text())
    print(out.stdout,end='',flush=True)


def verify_cpp(name,groups,output):
    with TemporaryDirectory() as tmp:
        exe = str(Path(tmp)/name)
        run(['g++','-O3','-march=native','-std=c++17',HERE/(name+'.cpp'),'-o',exe],check=True)
        command = [exe]
        if args.generate and name == 'prefix':
            command.append('--generate')
        def job(rows):
            s = ''.join(' '.join(map(str,row))+'\n' for row in rows)
            if name == 'cover':
                s += '0\n'
            r = run(command,input=s,text=True,stdout=-1,check=True)
            return [tuple(map(int,line.split())) for line in r.stdout.splitlines()]
        with ThreadPoolExecutor(args.jobs) as pool:
            got = [row for result in pool.map(job,groups) for row in result]
        expected = table(output)
        if args.part == 'pair':
            expected = expected[-2:]
        if '--generate' in command:
            # Node counts and direct test counts may differ.
            def math(row):
                return row[:2]+row[4:]
            got,expected = list(map(math,got)),list(map(math,expected))
        require(got == expected)
        print(name,'passed',len(got),'rows',flush=True)


if __name__ == '__main__':
    if args.part in ('all','quick'):
        verify_script('five')
        verify_script('check')
        verify_script('separate')
    if args.part in ('all','strict'):
        verify_cpp('separate',cover_inputs(),'strict.txt')
    if args.part in ('all','cover'):
        verify_cpp('cover',batches(),'coverage.txt')
    if args.part in ('all','low'):
        verify_cpp('low',([(h,*order(h))] for h in DIRECT),'low.txt')
    if args.part in ('all','prefix','pair'):
        rows = table('terms.txt')
        if args.part == 'pair':
            rows = rows[-2:]
        verify_cpp('prefix',([(h,*order(h),*(() if args.generate else (y,)))]
                             for h,y in rows),'prefix.txt')
