import numpy as np
src = open('heisen.py').read().split("res = {}\nCL = {}")[0]
src = src.replace("P1f = np.einsum('apc,xyc->xyap', TP['6,-32'], hm(16, 26, 10))", "P1f = None").replace("P2f = np.einsum('xzy,ybq->xzbq', table(14, 16), hm(6, 36, 30))", "P2f = None")
exec(src)
import sys; RR = {"1": 1, "-1": -1, "i": 1j, "-i": -1j}[sys.argv[1]]; m = classes12(RR)
rr = np.random.default_rng(3)
def rinv(n):
    Pr = invproj(n); v = Pr @ (rr.normal(size=(2 * n) ** 2) + 1j * rr.normal(size=(2 * n) ** 2)); return v.reshape(2 * n, 2 * n) / np.linalg.norm(v)
for trial in range(2):
    X3, X4, X5 = rinv(3), rinv(8), rinv(3)
    print('random invariant staircase: |c1| = %.3e, |m| = %.3e' % (np.linalg.norm(c1f(m, X3, X4, X5)), np.linalg.norm(m)))
# parity sectors of Y_1 and of x3
Y = np.einsum('ab,apc,bqd,pqer->cder', X5, TP['6,-32'], TP['6,-36'], m); Y = np.einsum('dx,cxer->cder', KP[30], Y)
Y = np.einsum('ab,apc,bqd,pqer->cder', X4, TP['16,-26'], TP['16,-30'], Y); Y = np.einsum('dx,cxer->cder', KP[14], Y)
I1 = Pi(10); print('Y_1 parity: even part %.3e, odd part %.3e' % (np.linalg.norm(Y + np.einsum('xc,cder->xder', I1, Y)) / 2, np.linalg.norm(Y - np.einsum('xc,cder->xder', I1, Y)) / 2))
T3, T3y = ST[3]; T8, T8y = ST[8]
for name, xs in (('theta powers', (T3, T8, T3)), ('x3 translated', (T3y, T8, T3)), ('all translated', (T3y, T8y, T3y))):
    print('%-16s |c1| = %.3e' % (name, np.linalg.norm(c1f(m, *xs))))
