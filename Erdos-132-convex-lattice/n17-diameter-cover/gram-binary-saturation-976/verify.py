import json,sys,subprocess
from pathlib import Path
for q in json.loads(Path("examples.json").read_text()):
 a=json.loads(subprocess.check_output([sys.executable,"saturated.py"],input=json.dumps(q).encode()));assert a==q["saturated"] and all(v["closed"] for v in a)
print("all rank-120 and binary-saturated rank-119 cases verified")
