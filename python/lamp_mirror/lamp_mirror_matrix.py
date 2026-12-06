# The mirror matrix of the transcendental pieces of the two lamps, at a Kummer point.
#
# General rule.  Let Z, Z' be abelian subvarieties of E_0^n (E_0 = C/Z[i]), cut out by Z[i]-linear
# equations, and let W be the identity component of Z cap Z', which has n_c components, n_f of
# them fixed by the inversion.  With e = n - dim Z - dim Z' + dim W (excess) and m = dim Z' - dim W,
#     sum_k dim Ext^k(O_Z, O_Z') t^k        = n_c   t^m (1+t)^(e + dim W),
#     sum_k tr(iota | Ext^k(O_Z, O_Z')) t^k = n_f (-t)^m (1-t)^(e + dim W),
# for the canonical symmetric structures (local Ext = wedge^(q-m) E (x) det N_{W/Z'}, all bundles
# trivial; iota acts by -1 on E and N, by (-1)^p on H^p(O_W), and only fixed components count).
# n_c and n_f come from the Smith form d_1..d_s of the realified equation matrix of Z cap Z':
# n_c = prod d_j and n_f = prod gcd(d_j, 2).
#
# Validation: the thirty-two signed threefolds on E_0^6 (Theorem "The Bhattacharjee mirror matrix
# of the signed threefolds"): dims 224,1344,7456,10624,7456,1344,224, symmetric parts
# 32,1152,2784,2304,2784,1152,32.
#
# Lamps.  At a Kummer point S_0 = Km(A), A = E_1 x E_2 = E_0^2, the derived McKay correspondence
# (Bridgeland-King-Reid) gives D(Km(A) x Y) = D^G(A x Y), G = <iota_A x 1>.  The transcendental
# part of the lamp class at sigma_0 is, on A x Y, a sum over coordinate pairs (a_k, b_k) of Y of
# classes c_1 c_2 + conj, with c_1 the mixed part of a graph divisor in E_1 x E_{a_k} and c_2 in
# E_2 x E_{b_k}.  Pieces: Z_{k,zeta} = {z_1 + zeta_1 w_{a_k} = 0, z_2 + zeta_2 w_{b_k} = 0},
# zeta in mu_4^2 with zeta_1 zeta_2 = +-1, shifted by c = 0 or 1 as the product is 1 or -1.
# G sends Z_{k,zeta} to Z_{k,-zeta} (same sign), so the 8K pieces form 4K induced objects on
# Km(A) x Y, and with s = 1 x iota_Y (the mirror on Km(A) x Y):
#     dim Ext(E,E)            = (1/2) sum over all 8K x 8K pairs of the A x Y polynomials,
#     tr(s | Ext(E,E))        = (1/2) sum of the iota_{A x Y}-trace polynomials.
#   split lamp (Witt index two):  Y = B = E_0^4, pairs (w1,w2), (w3,w4)         n = 6,  K = 2
#   Witt index one lamp:          Y = C_0 x C_0^vee = E_0^16, pairs (w_k, w'_k)  n = 18, K = 8
import json, itertools, sys
from functools import lru_cache
import sympy as sp
from sympy.matrices.normalforms import smith_normal_form

t = sp.symbols('t')
MU4 = [1, 1j, -1, -1j]

def gi(z):
    """Gaussian integer from a python complex with integer parts"""
    return (int(round(z.real)), int(round(z.imag)))

def realify(rows, cols):
    """rows: list of dicts coord -> gaussian integer (a,b); returns integer matrix 2r x 2|cols|"""
    M = []
    for r in rows:
        re_row, im_row = [], []
        for c in cols:
            a, b = r.get(c, (0, 0))
            # (a+bi)(x+iy) = (ax-by) + i(bx+ay)
            re_row += [a, -b]
            im_row += [b, a]
        M += [re_row, im_row]
    return sp.Matrix(M)

@lru_cache(maxsize=None)
def snf_data(key):
    rows, cols = key
    rows = [dict(r) for r in rows]
    M = realify(rows, cols)
    S = smith_normal_form(M, domain=sp.ZZ)
    d = [abs(S[i, i]) for i in range(min(S.shape)) if S[i, i] != 0]
    rk = len(d)
    nc = 1
    nf = 1
    for x in d:
        nc *= int(x)
        nf *= int(sp.gcd(int(x), 2))
    return rk, nc, nf

def pair_poly(F1, F2, n):
    """F1, F2: lists of equations (dict coord -> gaussian int) of Z, Z' in E_0^n"""
    cols = sorted(set(c for r in F1 + F2 for c in r))
    nU = len(cols)
    free = n - nU
    key = lambda F: (tuple(tuple(sorted(r.items())) for r in F), tuple(cols))
    r1, _, _ = snf_data(key(F1))
    r2, _, _ = snf_data(key(F2))
    r12, nc, nf = snf_data(key(F1 + F2))
    assert r1 % 2 == 0 and r2 % 2 == 0 and r12 % 2 == 0
    dZ, dZp, dW = nU - r1 // 2, nU - r2 // 2, nU - r12 // 2
    e = nU - dZ - dZp + dW
    m = dZp - dW
    P = nc * t**m * (1 + t)**(e + dW + free)
    Tr = nf * (-t)**m * (1 - t)**(e + dW + free)
    return sp.expand(P), sp.expand(Tr), dict(dZ=dZ + free, dW=dW + free, e=e, m=m, nc=nc, nf=nf)

def total(pieces, n, weight=1):
    """pieces: list of (equations, shift). Returns Poincare and trace polynomials (Laurent) of Ext(E,E),
    E = sum pieces[shift], and the block data."""
    P = 0
    Tr = 0
    blocks = {}
    for i, (Fa, ca) in enumerate(pieces):
        for j, (Fb, cb) in enumerate(pieces):
            p, tr, data = pair_poly(Fa, Fb, n)
            # Ext^k(Pa[ca], Pb[cb]) = Ext^{k + cb - ca}(Pa, Pb): multiply by t^{ca - cb}
            P += t**(ca - cb) * p
            Tr += t**(ca - cb) * tr
            blocks[(i, j)] = (p, tr, data)
    return sp.expand(weight * P), sp.expand(weight * Tr), blocks

def coeffs(poly, lo, hi):
    poly = sp.expand(poly)
    return [int(poly.coeff(t, k)) if k != 0 else int(poly.subs(t, 0) - sum(0 for _ in [])) for k in range(lo, hi + 1)]

def laurent_coeffs(poly, lo, hi):
    poly = sp.expand(poly * t**(-lo))
    pp = sp.Poly(poly, t)
    c = pp.all_coeffs()[::-1]
    c = c + [0] * (hi - lo + 1 - len(c))
    return [int(x) for x in c[:hi - lo + 1]]

out = {}

# ---------- validation on the signed threefolds of E_0^6
def eq(coef):  # coef: dict coord -> complex
    return {c: gi(v) for c, v in coef.items() if v != 0}

pieces6 = []
for z in itertools.product(range(4), repeat=3):
    p = MU4[z[0]] * MU4[z[1]] * MU4[z[2]]
    if abs(p.imag) > 0.5:
        continue
    c = 0 if p.real > 0 else 1
    F = [eq({j: 1, 3 + j: MU4[z[j]]}) for j in range(3)]
    pieces6.append((F, c))
assert len(pieces6) == 32
P6, T6, _ = total(pieces6, 6)
d6 = laurent_coeffs(P6, 0, 6)
tr6 = laurent_coeffs(T6, 0, 6)
sym6 = [(a + b) // 2 for a, b in zip(d6, tr6)]
out['validation_signed_threefolds'] = dict(dims=d6, symmetric=sym6, antisymmetric=[a - s for a, s in zip(d6, sym6)])
assert d6 == [224, 1344, 7456, 10624, 7456, 1344, 224], d6
assert sym6 == [32, 1152, 2784, 2304, 2784, 1152, 32], sym6
print('validation on the signed threefolds of E_0^6 passed:', d6, sym6)

# ---------- the lamps
def lamp(n, pairs):
    pieces = []
    meta = []
    for k, (a, b) in enumerate(pairs):
        for z in itertools.product(range(4), repeat=2):
            p = MU4[z[0]] * MU4[z[1]]
            if abs(p.imag) > 0.5:
                continue
            c = 0 if p.real > 0 else 1
            F = [eq({0: 1, a: MU4[z[0]]}), eq({1: 1, b: MU4[z[1]]})]
            pieces.append((F, c))
            meta.append((k, z, c))
    P, Tr, blocks = total(pieces, n, weight=sp.Rational(1, 2))
    lo, hi = -1, n + 1
    d = laurent_coeffs(P, lo, hi)
    tr = laurent_coeffs(Tr, lo, hi)
    sym = [(a + b) // 2 for a, b in zip(d, tr)]
    assert all((a + b) % 2 == 0 for a, b in zip(d, tr))
    res = dict(n=n, pieces_on_AxY=len(pieces), induced_pieces_on_KmxY=len(pieces) // 2,
               degrees=list(range(lo, hi + 1)), dims=d, symmetric=sym,
               antisymmetric=[a - s for a, s in zip(d, sym)])
    res['chi'] = int(sum((-1)**k * x for k, x in zip(range(lo, hi + 1), d)))
    res['chi_iota'] = int(sum((-1)**k * x for k, x in zip(range(lo, hi + 1), tr)))
    res['Ext2'] = d[2 - lo]
    res['Ext2_plus'] = sym[2 - lo]
    res['Ext2_minus'] = d[2 - lo] - sym[2 - lo]
    res['Ext_negative'] = sum(d[:0 - lo])
    # gluings: Hom^1(Pa[ca], Pb[cb]) = Ext^{1+cb-ca}(Pa,Pb); split by same k / other k, signs
    g = {}
    for (i, j), (p, trp, data) in blocks.items():
        ki, zi, ci = meta[i]
        kj, zj, cj = meta[j]
        deg = 1 + cj - ci
        dim1 = int(sp.expand(p).coeff(t, deg)) if deg > 0 else (int(p.subs(t, 0)) if deg == 0 else 0)
        tr1 = int(sp.expand(trp).coeff(t, deg)) if deg > 0 else (int(trp.subs(t, 0)) if deg == 0 else 0)
        kind = ('same k' if ki == kj else 'other k') + ', signs %d->%d' % (ci, cj)
        G = g.setdefault(kind, dict(pairs=0, dim=0, sym=0, anti=0, block_dims=set()))
        G['pairs'] += 1
        G['dim'] += dim1
        G['sym'] += (dim1 + tr1) // 2
        G['anti'] += (dim1 - tr1) // 2
        G['block_dims'].add((dim1, (dim1 + tr1) // 2))
    for G in g.values():
        G['block_dims'] = sorted(G['block_dims'])
        # these counts are on A x Y; on Km(A) x Y each is halved (G-invariants of the induced objects)
        G['dim_on_KmxY'] = G['dim'] / 2
        G['sym_on_KmxY'] = G['sym'] / 2
        G['anti_on_KmxY'] = G['anti'] / 2
    res['gluing_degree_one'] = g
    # cross-pair intersection data
    cross = set()
    for (i, j), (p, trp, data) in blocks.items():
        if meta[i][0] != meta[j][0]:
            cross.add((data['dW'], data['e'], data['m'], data['nc'], data['nf']))
    res['cross_pair_intersections(dimW,e,m,n_c,n_f)'] = sorted(cross)
    return res

split = lamp(6, [(2, 3), (4, 5)])
out['split_lamp_SxB'] = split
print('split lamp done')
witt1 = lamp(18, [(2 + k, 10 + k) for k in range(8)])
out['witt_one_lamp_SxCxCv'] = witt1
print('Witt index one lamp done')

def show(name, r, target):
    print('\n==', name, 'target', target)
    print(' pieces on A x Y:', r['pieces_on_AxY'], ' induced pieces on Km(A) x Y:', r['induced_pieces_on_KmxY'])
    print(' Ext^k, k =', r['degrees'][0], '..', r['degrees'][-1])
    print('  dims     ', r['dims'])
    print('  symmetric', r['symmetric'])
    print('  antisym  ', r['antisymmetric'])
    print(' Ext^2 = %d, Ext^2_+ = %d, Ext^2_- = %d; Ext^{<0} = %d; chi = %d, chi_iota = %d' % (
        r['Ext2'], r['Ext2_plus'], r['Ext2_minus'], r['Ext_negative'], r['chi'], r['chi_iota']))
    for kind, G in sorted(r['gluing_degree_one'].items()):
        print('  gluing', kind, ': on Km(A)xY dim %g, symmetric %g, antisymmetric %g; block (dim,sym) %s' % (
            G['dim_on_KmxY'], G['sym_on_KmxY'], G['anti_on_KmxY'], G['block_dims']))
    print(' cross-pair intersections (dim W, excess, m, components, fixed):', r['cross_pair_intersections(dimW,e,m,n_c,n_f)'])

show('split lamp on S x B (Witt index two)', split, 46)
show('lamp on S x C x C^vee (Witt index one)', witt1, 514)

json.dump(out, open('lamp_mirror_matrix.json', 'w'), indent=1, default=str)
