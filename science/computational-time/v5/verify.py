"""Run the draft's diagnostic programs. No network access or external data required."""
from pathlib import Path
import os
import subprocess
import sys

def main():
    if not __debug__:
        raise SystemExit('Run without -O to keep assertions enabled')
    here = Path(__file__).resolve().parent
    env = dict(os.environ, PYTHONHASHSEED='0', OPENBLAS_NUM_THREADS='1', OMP_NUM_THREADS='1',
               MKL_NUM_THREADS='1', PYTHONDONTWRITEBYTECODE='1', PYTHONOPTIMIZE='')
    files = sorted(here.glob('*_check.py'))
    if len(files)!=13:
        raise SystemExit("Expected thirteen companion scripts")
    for src in files:
        print(f'\n--- {src.name} ---',flush=True)
        subprocess.run([sys.executable, src.name],cwd=here,env=env,check=True)
    print(f'\n{len(files)} scripts completed. This is a diagnostic run, not a formal proof.')

if __name__=='__main__':
    main()
