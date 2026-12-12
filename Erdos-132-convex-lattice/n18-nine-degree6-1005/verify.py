import sys,subprocess
from pathlib import Path
for script,frozen in [('seven.py','classification.out'),('grids.py','grids.out'),('strict7.py','strict7.out'),('strict-ap7-verified.py','strict-ap7-verified.out')]:
    s=subprocess.check_output([sys.executable,script],text=True)
    assert s==Path(frozen).read_text(),(script,s)
    print('PASS',script,flush=True)
