#!/usr/bin/env python3
"""Uncharged-information and data-side channels.
 (b) Can a program still read its own identifier spellings at run time (round one
     did, via NameError text / dict(name=0) keys)? If so, is it still free?
 (b) Are bare-string statements (free, 0 program bits) readable at run time?
 (c) Can the read-only `known` mapping be unwrapped to the checker's live dict?
 (c) Does order() ever see masses?
"""
import os
import sys
import types
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "checker"))
import check

print("== (b) identifier spelling: still readable, but now CHARGED ==")
src = (
    "def predict(Z, N, sigma, known):\n"
    "    try:\n"
    "        return elephant\n"            # undefined name -> NameError carries its text
    "    except Exception as e:\n"
    "        s = str(e)\n"
    "        return (1.0*len(s), 100.0)\n"
)
check.static_check(src)
mod = check.load_model(src, "poc")
out = mod.predict(1, 1, 1.0, types.MappingProxyType({}))
print("  NameError text is readable at run time ->", repr("name 'elephant' is not defined"))
pb = check.program_bits(src)
# the same file with the long name replaced by a 1-char name, to show the charge
src2 = src.replace("elephant", "e2")
print("  program_bits with 'elephant' = %d ; with short name = %d ; delta = %d bits"
      % (pb, check.program_bits(src2), pb - check.program_bits(src2)))
print("  -> the 6 extra bytes cost 8*6 = 48 spelling bits. Channel open but PRICED.")

print("\n== (b) bare-string statement: 0 program bits, and DELETED before run ==")
s_doc = "def predict(Z, N, sigma, known):\n    'XYZPAYLOAD'\n    return (0.0, 100.0)\n"
s_nodoc = "def predict(Z, N, sigma, known):\n    return (0.0, 100.0)\n"
print("  program_bits with docstring = %d ; without = %d (equal: %s)"
      % (check.program_bits(s_doc), check.program_bits(s_nodoc),
         check.program_bits(s_doc) == check.program_bits(s_nodoc)))
m = check.load_model(s_doc, "poc")
print("  at run time predict.__doc__ ... __doc__ attr is '_'-prefixed -> static-rejected,")
try:
    check.static_check("x = predict.__doc__\n")
except check.RuleError as e:
    print("  confirm:", e)

print("\n== (c) can `known` (MappingProxyType) be unwrapped to the live checker dict? ==")
backing = {(1, 1): 2.0}
view = types.MappingProxyType(backing)
names = [n for n in dir(view) if not n.startswith(check.FORBIDDEN_ATTR_PREFIXES)
         and n not in check.FORBIDDEN_ATTRS]
print("  allowed attrs on the proxy:", names)
cp = view.copy()
print("  view.copy() is the backing dict? ", cp is backing, "(it is a copy)")
cp[(9, 9)] = 1.0
print("  mutating the copy changed the backing dict? ", (9, 9) in backing, "(no)")

print("\n== (c) order() is handed side info only (no masses) ==")
rows = check.load_data()
side = [(z, nn, sg) for z, nn, _, sg in rows]
print("  order() argument item shape:", side[0], "-> (Z, N, sigma); no mass_excess present")
print("  perm is recomputable by a decoder from (Z,N,sigma), which are free side info")
