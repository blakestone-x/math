#!/usr/bin/env python3
"""Shorten the identifiers a model defines itself, leaving its behaviour unchanged.

    python3 minify.py model.py > model_min.py

Only names bound in the file are renamed (variables, arguments, functions other than
`predict` and `order`, classes).  A name is left alone if it is imported, or is ever
used as an attribute or as a keyword-argument name.  Comments are dropped.
"""
import ast
import builtins
import itertools
import keyword
import string
import sys

src = open(sys.argv[1], encoding="utf-8").read()
tree = ast.parse(src)
bound, pinned, used = set(), {"predict", "order"}, set()
for n in ast.walk(tree):
    if isinstance(n, ast.Name):
        used.add(n.id)
        if isinstance(n.ctx, (ast.Store, ast.Del)):
            bound.add(n.id)
    elif isinstance(n, ast.arg):
        bound.add(n.arg); used.add(n.arg)
    elif isinstance(n, (ast.FunctionDef, ast.ClassDef)):
        bound.add(n.name); used.add(n.name)
    elif isinstance(n, ast.Attribute):
        pinned.add(n.attr); used.add(n.attr)
    elif isinstance(n, ast.keyword) and n.arg:
        pinned.add(n.arg); used.add(n.arg)
    elif isinstance(n, ast.alias):
        pinned.add(n.asname or n.name.split(".")[0]); used.add(n.name); used.add(n.asname or n.name)
    elif isinstance(n, (ast.Global, ast.Nonlocal)):
        used.update(n.names)
    elif isinstance(n, ast.ExceptHandler) and n.name:
        bound.add(n.name); used.add(n.name)
rename = sorted(bound - pinned, key=lambda s: (-src.count(s), s))
taken = (used - set(rename)) | set(dir(builtins)) | set(keyword.kwlist)
letters = string.ascii_lowercase + string.ascii_uppercase


def fresh():
    for k in itertools.count(1):
        for tup in itertools.product(letters, repeat=k):
            yield "".join(tup)


gen, table = fresh(), {}
for name in rename:
    new = next(gen)
    while new in taken:
        new = next(gen)
    table[name] = new
    taken.add(new)


class R(ast.NodeTransformer):
    def visit_Name(self, n):
        n.id = table.get(n.id, n.id); return n

    def visit_arg(self, n):
        n.arg = table.get(n.arg, n.arg); return n

    def visit_FunctionDef(self, n):
        n.name = table.get(n.name, n.name); self.generic_visit(n); return n

    def visit_ClassDef(self, n):
        n.name = table.get(n.name, n.name); self.generic_visit(n); return n

    def visit_Global(self, n):
        n.names = [table.get(x, x) for x in n.names]; return n

    visit_Nonlocal = visit_Global

    def visit_ExceptHandler(self, n):
        if n.name:
            n.name = table.get(n.name, n.name)
        self.generic_visit(n); return n


print(ast.unparse(R().visit(tree)))
