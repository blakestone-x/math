import os,subprocess,sys
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
def capture(args):return subprocess.check_output(args,text=True)
def match(out,f):assert out==Path(f).read_text(),(out,f)
P=sys.executable
match(capture([P,'masks.py'])+capture([P,'independent.py']),'mark-replay.txt')
args=[f'masks-10-{s}.json' for s in (1,2,3)]
match(capture(['node','circle-terminal.cjs',*args]),'pure-replay.txt')
match(capture([P,'arc-step2.py'])+capture([P,'step2-mod.py']),'geometry-replay.txt')
if '--native' in sys.argv:
 subprocess.run(['g++','-std=c++17','-O3','-shared','-fPIC','fast.cpp','-o','fast.node'],check=True)
 match(capture(['node','native.cjs',*args]),'pure-replay.txt')
 for f in args:
  assert Path(f+'.native-terminal').read_bytes()==Path(f+'.circle-terminal').read_bytes()
print('PASS complete h10 exactly-nine D steps 1,2,3')
