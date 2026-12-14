"""Reproduce the discrete checks, the 36/40-bit sweeps, and a changed anchor order."""
from hashlib import sha256
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent


def replay(bits, swap):
    grid = (HERE / "grid.hpp").read_bytes()
    assert sha256(grid).hexdigest() == "8a9b1bb07bd906dabdb7f624b820e5e38b3523e12dac9a944be9c33c585b2093"
    assert grid.count(b"G=1LL<<36") == 1
    grid = grid.replace(b"G=1LL<<36", b"G=1LL<<" + str(bits).encode())
    source = (HERE / "ca.cpp").read_bytes()
    assert sha256(source).hexdigest() == "1e56a9d56754102dfa2d88a6942e321c167d3f3fe811c359f49c897034ad5006"
    assert source.count(b"{X,Y,Z,W,N,R,S,T}") == 1
    if swap:
        source = source.replace(b"{X,Y,Z,W,N,R,S,T}", b"{Z,T,Y,W,N,R,S,X}")
    print("grid", bits, "anchors", "ZTY" if swap else "XYZ", flush=True)
    with TemporaryDirectory() as work:
        (Path(work) / "grid.hpp").write_bytes(grid)
        (Path(work) / "ca.cpp").write_bytes(source)
        subprocess.run(["g++", "-std=c++20", "-O3", "ca.cpp", "-o", "ca"],
                       check=True, cwd=work)
        subprocess.run(["./ca"], check=True, cwd=work)


if __name__ == "__main__":
    assert __debug__
    subprocess.run([sys.executable, "-IB", "roles.py"], cwd=HERE, check=True)
    replay(36, False)
    replay(40, False)
    replay(40, True)
