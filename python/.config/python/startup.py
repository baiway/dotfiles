"""Startup file for interactive `python` sessions (set by `PYTHONSTARTUP`).

Preloads the usual numerical modules. It also runs inside project virtual
environments, so anything that isn't installed there is skipped silently.
"""

# Python 3.15+ defers the imports listed here until first use (PEP 810), which
# keeps startup quick. Older versions ignore this and import straight away.
# Imports inside `try` are never deferred, hence `find_spec` below instead.
__lazy_modules__ = ["scipy", "scipy.constants", "matplotlib.pyplot"]

import math
from importlib.util import find_spec as _installed
from math import pi

if _installed("numpy"):
    import numpy as np

    # Show NumPy scalars as `1.5` rather than `np.float64(1.5)`
    if np.__version__ >= "2":
        np.set_printoptions(legacy="1.25")

if _installed("scipy"):
    import scipy
    import scipy.constants as const

if _installed("matplotlib"):
    import matplotlib

    # Same as `plt.ion()` but without loading pyplot yet. Figures appear and
    # update without blocking the prompt.
    matplotlib.interactive(True)
    import matplotlib.pyplot as plt

del _installed, __lazy_modules__
