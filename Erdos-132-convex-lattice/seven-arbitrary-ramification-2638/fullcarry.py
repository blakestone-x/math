"""Integer-carry global profiles; same mask stream as the mod-49 theorem."""
from runpy import run_path


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions")
    tools = run_path("profiles.py")
    data = tools['patterns'](False)
    print('carry line supports', len(data), 'histograms', sum(map(len, data.values())))
    A, _ = tools['profiles'](data, True)
    B, _ = tools['profiles'](data, False)
    X = tools['combine'](A, B)
    tools['emit']('whole', ((r, sum(1 << t for t in q)) for q, r in sorted(X.items())))
