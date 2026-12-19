"""Optional floating-point search replay in a disposable working directory."""
import argparse
import difflib
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--broad', action='store_true',
                        help='compile cells.cpp and rerun the full Sobol and local search')
    args = parser.parse_args()
    here = Path(__file__).resolve().parent
    with TemporaryDirectory() as folder:
        work = Path(folder)
        for path in here.glob('*.py'):
            if path.name != 'replay_search.py':
                shutil.copyfile(path, work / path.name)
        def run(*command):
            return subprocess.run(command, cwd=work, check=True, text=True,
                                  stdout=subprocess.PIPE).stdout
        def python(*command):
            return run(sys.executable, '-B', *command)
        def compare(label, observed, ref):
            expected = ref.read_text()
            if observed == expected:
                print(f'{label} reproduced', flush=True)
            else:
                print(f'{label} differs from the saved exploratory run', flush=True)
                delta = difflib.unified_diff(expected.splitlines(),observed.splitlines(),
                                             fromfile='saved',tofile='replay',lineterm='')
                for j,line in enumerate(delta):
                    if j>28:
                        print('Further differences omitted.')
                        break
                    print(line)
        print(python('saddle.py'))
        python('refine.py')
        print(python('tune.py'))
        for name in ('root','price-matrix'):
            compare(name, (work / (name+'.generated.txt')).read_text(),
                    here.parent / (name+'.txt'))
        if args.broad:
            shutil.copyfile(here/'cells.cpp', work/'cells.cpp')
            run('g++','-O3','-march=native','-shared','-fPIC','cells.cpp','-o','cells.so')
            print('Running broad search', flush=True)
            python('broad.py','scan','15')
            print('Running local search', flush=True)
            python('broad.py','local')
            summary = python('summarize.py')
            print(summary)
            compare('summary',summary,here/'record'/'summary.log')
            compare('72 local runs',(work/'broad-local.csv').read_text(),
                    here/'record'/'broad-local.csv')


if __name__=='__main__':
    main()
