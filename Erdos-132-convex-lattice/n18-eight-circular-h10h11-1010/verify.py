from pathlib import Path
import subprocess,sys
for program,args in [('saturation',['10','11']),('sat12',[]),('two-pentagons',[])]:
    result=subprocess.check_output([sys.executable,program+'.py',*args],text=True)
    assert result==Path(program+'.out').read_text(),(program,result)
    print('PASS',program,flush=True)
