#!/usr/bin/env python3
"""Run the axiom audit `scripts/Axioms.lean` against a built checkout.

Usage:
    python scripts/check_axioms.py

`lake build` must have been run first.  This script constructs LEAN_PATH
from the project's `.lake/build` directory and all Lake packages (including
Mathlib) and invokes `lean` on `scripts/Axioms.lean`.  It is useful on
setups where `lake env lean` does not propagate the package search path.
"""
import glob
import os
import shutil
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
AUDIT = os.path.join(ROOT, 'scripts', 'Axioms.lean')

dirs = [os.path.join(ROOT, '.lake', 'build', 'lib', 'lean')]
dirs += [os.path.join(p, '.lake', 'build', 'lib', 'lean')
         for p in sorted(glob.glob(os.path.join(ROOT, '.lake', 'packages', '*')))]

lean = shutil.which('lean')
if lean is None and os.environ.get('ELAN_HOME'):
    cand = os.path.join(os.environ['ELAN_HOME'], 'bin', 'lean')
    if os.path.exists(cand) or os.path.exists(cand + '.exe'):
        lean = cand
if lean is None:
    sys.exit('error: `lean` not found on PATH (install Lean 4 via elan)')

env = dict(os.environ)
env['LEAN_PATH'] = os.pathsep.join(d for d in dirs if os.path.isdir(d))
res = subprocess.run([lean, AUDIT], cwd=ROOT, env=env, text=True)
sys.exit(res.returncode)
