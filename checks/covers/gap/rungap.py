"""Run a GAP file through libgap (passagemath-gap) and stream its printed output."""
import sys
import sage.all__sagemath_gap
from sage.libs.gap.libgap import libgap
libgap.eval('SetInfoLevel(InfoWarning, 0);')
libgap.eval('Read("%s");' % sys.argv[1])
