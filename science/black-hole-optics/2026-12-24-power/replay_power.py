"""Run all new checks with Python, SciPy, NumPy and SymPy. No network calls."""
from pathlib import Path
import sys,os,subprocess
if not __debug__:raise RuntimeError("Enable assertions")
base=Path(__file__).resolve().parent
env=dict(os.environ,OPENBLAS_NUM_THREADS="1",OMP_NUM_THREADS="1",PYTHONDONTWRITEBYTECODE="1")
for name in ("port_identities","power","power_shell","clockfree","hidden","intercept"):
    data=subprocess.check_output([sys.executable,"-Werror","test_"+name+".py"],cwd=base,text=True,env=env)
    print(data,end="")
    print(name,"assertions passed, stored text matches:",data==(base/(name.replace("_","-")+"-results.txt")).read_text(),flush=True)
