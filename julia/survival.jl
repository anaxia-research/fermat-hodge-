# Theorem w:thm-survival and Corollary w:cor-twotheta: the groups between the 260 pieces of Proposition w:prop-cubes
# on A = E_0^6 and their twists by a generic P in Pic^0(A).  For a nondegenerate difference N the group
# Ext^k(F_a, F_b (x) P) = H^k(N (x) P) sits in degree k = i_-(N) with dimension |det N|; degenerate differences
# (a = b included) give zero for generic P.  Total degree k + s_b - s_a.  Expected:
#   by total degree 0..6: 47104, 118676, 283712, 383232, 283712, 118676, 47104; Euler characteristic 41048;
#   total degree 0: D->A 46656, M_123(c=1)->C 16 x 27 = 432, B->M_empty(c=0) 16 x 1 = 16; nothing in degree -1;
#   chi(E,E) = 39000 + 2048 from the multiples of theta and the Weil classes; 2*5^6 - 4^6 = 27154, 6^6 - 27154 = 19502.
# ---- hermitian forms as three 2x2 blocks (a_j, d_j, b_j): H[j,j] = a, H[3+j,3+j] = d, H[3+j,j] = b
struct Herm; a::NTuple{3,Int}; d::NTuple{3,Int}; b::NTuple{3,Complex{Int}}; end
Base.:-(x::Herm, y::Herm) = Herm(x.a .- y.a, x.d .- y.d, x.b .- y.b)
Base.:+(x::Herm, y::Herm) = Herm(x.a .+ y.a, x.d .+ y.d, x.b .+ y.b)
const MU4 = (1 + 0im, 0 + 1im, -1 + 0im, 0 - 1im)
zeroH() = Herm((0, 0, 0), (0, 0, 0), (0im, 0im, 0im))
mform(j, a) = Herm(ntuple(k -> k == j ? 1 : 0, 3), ntuple(k -> k == j ? 1 : 0, 3), ntuple(k -> k == j ? a : 0im, 3))
tI(t) = Herm((t, t, t), (t, t, t), (0im, 0im, 0im))
function inertia(H::Herm)            # (n_-, n_+), complex counts
    neg = 0; pos = 0
    for j in 1:3
        a, d, b = H.a[j], H.d[j], H.b[j]; det = a * d - abs2(b); tr = a + d
        if det > 0; tr > 0 ? (pos += 2) : (neg += 2)
        elseif det < 0; neg += 1; pos += 1
        elseif tr > 0; pos += 1
        elseif tr < 0; neg += 1
        end
    end
    neg, pos
end

struct Pc; H::Herm; d::Int; cube::Int; S::Vector{Int}; t::Int; end
cubes = Tuple{NTuple{3,Int},Int}[]
for k1 in 0:3, k2 in 0:3, k3 in 0:3
    s = k1 + k2 + k3; isodd(s) && continue
    push!(cubes, ((k1, k2, k3), mod(s, 4) == 0 ? 0 : 1))
end
pieces = Pc[]
for (ci, (z, c)) in enumerate(cubes), S in ([Int[]], [[1], [2], [3]], [[1, 2], [1, 3], [2, 3]], [[1, 2, 3]])
    for s in S
        H = zeroH(); for j in s; H += mform(j, MU4[z[j] + 1]) end
        push!(pieces, Pc(H, length(s) + c, ci, s, 0))
    end
end
const TS = [(-2, -1), (-1, 0), (3, 4), (4, 5)]
for (t, d) in TS; push!(pieces, Pc(tI(t), d, 0, Int[], t)) end
V = length(pieces)
blockdet(H::Herm, j) = H.a[j] * H.d[j] - abs2(H.b[j])
tab = Dict{Int,Int}(); deg0 = Dict{String,Int}()
kind(P::Pc) = P.cube == 0 ? string(P.t) : (cubes[P.cube][2] == 0 ? "c0_" : "c1_") * string(length(P.S))
for a in 1:V, b in 1:V
    N = pieces[b].H - pieces[a].H
    dets = [blockdet(N, j) for j in 1:3]
    any(==(0), dets) && continue
    neg, pos = inertia(N); @assert neg + pos == 6
    dim = abs(prod(dets)); tot = neg + pieces[b].d - pieces[a].d
    tab[tot] = get(tab, tot, 0) + dim
    if tot == 0
        key = kind(pieces[a]) * "->" * kind(pieces[b]); deg0[key] = get(deg0, key, 0) + dim
    end
end
println("by total degree: ", sort(collect(tab)))
chi = sum((-1)^k * v for (k, v) in tab); println("Euler characteristic: ", chi)
println("total degree 0: ", deg0)
@assert [tab[k] for k in 0:6] == [47104, 118676, 283712, 383232, 283712, 118676, 47104]
@assert !haskey(tab, -1) && chi == 41048
@assert deg0 == Dict("4->-2" => 46656, "c1_3->3" => 432, "-1->c0_0" => 16)
ts = (-2, -1, 3, 4); sg = (-1, 1, 1, -1)
@assert sum(sg[i] * sg[l] * (ts[l] - ts[i])^6 for i in 1:4, l in 1:4) == 39000
@assert 39000 + 2048 == chi && 2 * 5^6 - 4^6 == 27154 && 6^6 - 27154 == 19502 && 2 * (448 + 19502) < 41048 - 114
println("survival checks passed")

# Remark w:rem-rankcount: leading-order kernel on the D->A block, sum over J of (-1)^|J| det(6 theta - c_J),
# for the sections s, s' (class theta), t (2 theta) and u (4 theta - m_123 of a cube with c = 1).
hdet(H::Herm) = prod(blockdet(H, j) for j in 1:3)
c1cube = findfirst(c -> c[2] == 1, cubes)
m123 = pieces[findfirst(P -> P.cube == c1cube && length(P.S) == 3, pieces)].H
cls = Dict("s" => tI(1), "sp" => tI(1), "t" => tI(2), "u" => tI(4) - m123)
function kernel(lst)
    K = 0
    for mask in 0:(2^length(lst) - 1)
        H = tI(6); r = 0
        for i in 1:length(lst); if (mask >> (i - 1)) & 1 == 1; H = H - cls[lst[i]]; r += 1 end end
        K += (-1)^r * hdet(H)
    end
    K
end
@assert kernel(["s", "sp"]) == 19502 && kernel(["s", "sp", "u"]) == 19044
@assert kernel(["s", "sp", "t"]) == 16800 && kernel(["s", "sp", "t", "t"]) == 14160
@assert kernel(["s", "t", "t"]) == 24360 && kernel(["t", "t", "t"]) == 34560
println("rank count checks passed")
