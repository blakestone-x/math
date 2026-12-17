#!/usr/bin/env python3
"""Can an object returned by predict() run code in the checker's frames or read
its variables? The checker inspects predict's value with isinstance/len/float and
unpacking, and order()'s items with int(). Those calls invoke __float__/__int__/
__iter__/__getitem__/__index__ on whatever the submission returns -- submission
code. Question: from inside such a method, can it reach the checker frame (and so
`x`, `rows`, future masses), or anything outside model globals?
"""
import os
import sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "checker"))
import check

def show(tag, src):
    try:
        check.static_check(src)
        print("  [%s] static_check: PASSED" % tag)
        return True
    except check.RuleError as e:
        print("  [%s] static_check: REJECTED -> %s" % (tag, e))
        return False

print("== 1. primitives a crafted method would need to walk to the checker frame ==")
# every known route to a caller frame uses a forbidden name or a forbidden attr prefix
for tag, body in [
    ("sys._getframe", "import sys\n"),                       # sys import not allowed
    ("obj.__class__",       "class C:\n def __float__(s): return s.__class__ and 1.0\n"),
    ("frame via traceback", "class C:\n def __float__(s):\n  try: raise ValueError\n  except ValueError as e: return e.__traceback__ and 1.0\n"),
    ("f_back walk",         "class C:\n def __float__(s): return s.f_back\n"),
    ("gi_frame of a gen",   "def g():\n yield 1\nx = g().gi_frame\n"),
]:
    show(tag, body)

print()
print("== 2. a STATIC-LEGAL crafted object: what can its method actually see? ==")
# This is the most a submission can legally write. It runs during scoring.
legal = (
    "canary = 7\n"
    "seen = []\n"
    "class C:\n"
    "    def __init__(s, v): s.v = v\n"
    "    def __float__(s):\n"
    "        seen.append(canary)      # model globals: reachable\n"
    "        return float(s.v)\n"
    "def predict(Z, N, sigma, known):\n"
    "    return (C(Z*1.0), C(1000.0))\n"
)
assert show("legal crafted predict", legal)
mod = check.load_model(legal, "poc")
# drive it exactly as the checker does
view = __import__("types").MappingProxyType({})
comps = check._components(mod.predict(8, 8, 5.0, view))
print("  predict ran; _components ->", comps)
print("  model global 'seen' after the call:", mod.seen, "(saw only model globals)")
print("  the method had no argument or attribute naming the checker frame, `x`,")
print("  `rows`, or future masses; static_check forbids every attr/name that reaches them.")

print()
print("== 3. stateful crafted numbers (legal) cannot see the true value x ==")
# __float__ can return different values across calls (hidden counter) -- allowed
# module state -- but it is never handed x, so it cannot match it.
stateful = (
    "n = [0]\n"
    "class C:\n"
    "    def __float__(s):\n"
    "        n[0] = n[0] + 1\n"
    "        return 1.0*n[0]\n"
    "def predict(Z, N, sigma, known):\n"
    "    return (C(), 100.0)\n"
)
assert show("stateful crafted", stateful)
m2 = check.load_model(stateful, "poc")
mus = [check.point(check._components(m2.predict(1, 1, 1.0, view))) for _ in range(3)]
print("  means returned across 3 calls:", mus, "-> just a counter, independent of x")
