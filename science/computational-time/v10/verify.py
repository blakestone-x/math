"""Run the diagnostics in this release. Results are a mix of exact checks and finite numerical tests."""
from pathlib import Path
import os
import subprocess
import sys

def main():
    if not __debug__:
        raise SystemExit('Run without -O to keep assertions enabled')
    here=Path(__file__).resolve().parent
    scripts=sorted(here.glob('*_check.py'))
    if len(scripts)!=11:
        raise SystemExit('Expected eleven local checks')
    env=dict(os.environ, PYTHONHASHSEED='0', OPENBLAS_NUM_THREADS='1', OMP_NUM_THREADS='1',
             MKL_NUM_THREADS='1', PYTHONDONTWRITEBYTECODE='1', PYTHONOPTIMIZE='')
    for script in scripts:
        print(f'\n--- {script.name} ---',flush=True)
        subprocess.run([sys.executable,script.name],cwd=here,env=env,check=True)
    print(f'\n{len(scripts)} diagnostic programs completed. This does not formally verify a proof.')
if __name__=='__main__':
    main()
