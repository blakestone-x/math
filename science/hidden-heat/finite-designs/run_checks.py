"""Second run of each certificate. Enable assertions. Expected logs are adjacent."""
from pathlib import Path
import os,sys,subprocess

tasks=[
    ("slabs","verify","verification"),
    ("slabs","four","four"),
    ("slabs","contacts","contacts"),
    ("plate","check","results"),
    ("ball","lower_check","lower_check"),
    ("ball","tensor_check","tensor_check"),
    ("ball","finite_tensor","finite_tensor"),
    ("two-material","verify","results"),
    ("bridge","coarse","coarse"),
    ("bridge","verify","results"),
    ("bridge","independent","independent"),
    ("bridge","robust","robust"),
    ("bridge","window","window"),
]
def main():
    if not __debug__ or os.environ.get("PYTHONOPTIMIZE"):
        raise RuntimeError("Run without optimization, assertions required.")
    env=os.environ.copy()
    for key in ["OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","MKL_NUM_THREADS"]:
        env[key]="1"
    for folder,script,out in tasks:
        base=Path(__file__).resolve().parent/folder
        result=subprocess.run([sys.executable,"-B",script+".py"],check=True,cwd=base,
                              text=True,stdout=subprocess.PIPE,env=env)
        if result.stdout.strip()!=(base/(out+".txt")).read_text().strip():
            print(result.stdout)
            raise AssertionError(f"Review the changed output of {folder}/{script}.py, including possible numerical rounding.")
        print(f"{folder}/{script}.py matched {out}.txt",flush=True)
    print(f"{len(tasks)} checks passed. The analytic arguments require separate evaluation.")
if __name__=="__main__":main()
