"""Run in a clean extraction. Use --full for all of the longer enumerations."""
from argparse import ArgumentParser
from pathlib import Path
from subprocess import run
import os
import sys

base=Path(__file__).resolve().parent
env=os.environ.copy()
for key in ['OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS']:
    env[key]='1'
if not __debug__ or env.get('PYTHONOPTIMIZE'):
    raise RuntimeError('Enable Python assertions.')
def test(folder,argv,log=None):
    print(folder,argv,flush=True)
    folders={
        'heat':base.parent/'hidden-heat/general',
        'chains':base.parent/'periodic-chains/marked',
        'rigidity':base.parents[1]/'Geometry/Hard-Sphere-Rigidity-20261227',
        'placement':base.parents[1]/'Graph-Theory/Fragile-Power-Domination-20261227',
        'baseline':base/'baseline',
        'sparse':base.parent/'hidden-heat/sparse',
        'unmarked':base.parent/'periodic-chains/unmarked'
    }
    cwd=folders[folder]
    p=run([sys.executable,'-B']+argv.split(),cwd=cwd,check=True,text=True,
          stdout=-1,env=env)
    if log is not None:
        if p.stdout.strip()!=(cwd/log).read_text().strip():
            print(p.stdout)
            raise RuntimeError('Reference output differs in '+log)
        print('  matched',log,flush=True)
    else:
        print(' ',p.stdout.strip().splitlines()[-1],flush=True)
if __name__=='__main__':
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('--full',action='store_true')
    full=parser.parse_args().full
    test('sparse','finite.py','finite.jsonl')
    test('sparse','measure.py','measure.txt')
    test('sparse','audit.py','audit.txt')
    test('unmarked','check.py','check.txt')
    test('baseline','heat.py','tests/heat.txt')
    test('baseline','spheres.py','tests/spheres.txt')
    test('heat','exact.py','exact.txt')
    test('heat','recover.py','recover.txt')
    test('heat','tree.py','tree.txt')
    test('heat','simulation.py')
    test('chains','support.py','support.txt')
    test('chains','untagged.py')
    test('chains','gap.py --max-length 18 --skip-tag' if not full else 'gap.py')
    test('chains','decode.py','reconstruction.txt')
    test('rigidity','rigid.py','checks.txt')
    test('placement','verify.py','checks.txt')
    test('chains','fast.py --basis --direct','fast.txt')
    if full:
        test('chains','fast.py --direct 000000000000000000 111111111111111111 100000000000000000 000000000100000000 010101010101010101 110100100010111000 010001111111110101','extra.txt')
        test('chains','verify.py --limit 18','census.txt')
        test('chains','poles.py --limit 100','ranks.txt')
        test('baseline','sensors.py --trees 15 --height 4','tests/sensors.txt')
        test('baseline','crystals.py','tests/crystals.txt')
    print('All requested checks passed.')

