"""Run from a copy of this directory. Use --archive for the noncommercial checks."""
from pathlib import Path
import argparse
import sys
import subprocess

if not __debug__:
    raise RuntimeError('Enable assertions.')
root=Path(__file__).resolve().parent
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--archive',type=Path,help='Unmodified 4TU v2 archive or corresponding 142034 data file')
parser.add_argument('--stress',action='store_true',help='Also run the optional SciPy stress study')
args=parser.parse_args()

def run(name,reply,*extra,exact=True):
    cmd=root/name
    result=subprocess.check_output([sys.executable,'-B',cmd.name,*extra],cwd=cmd.parent,text=True)
    if exact and result!=(cmd.parent/reply).read_text():
        raise RuntimeError('Output differs from '+reply+'\n'+result)
    if not exact:
        print(result)
    print('PASS',name,flush=True)

run('test_meter.py','test_meter.txt')
run('frontier.py','frontier.txt')
run('filters.py','filters.txt')
run('thermalbound/check.py','results.txt')
run('measured/replay.py','replay.txt')
if args.archive:
    for stem,log in [('check','results'),('amplitude','amplitude')]:
        run('conductance/'+stem+'.py',log+'.txt',str(args.archive.resolve()))
else:
    print('SKIPPED archived DC sweep. Supply --archive for this test.')
if args.stress:
    run('cooling/stress.py','stress.txt',exact=False)
else:
    print('SKIPPED optional SciPy diagnostic. Supply --stress to include.')
