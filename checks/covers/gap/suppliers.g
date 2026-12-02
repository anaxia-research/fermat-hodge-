# Supplier lattice of App. app:severn (Schoen and product suppliers) for a Hurwitz datum.
# Input file DATUM defines gens (matrices) and tuple (branch elements, product 1).
# Output to LOGF.  Schoen suppliers: h_chi even and positive, simple exponents; covers without branch points are
# allowed (Schoen, Thm. 2.0).  If SEVERN_STEP is false, the suppliers whose exponents all equal m/2 with 4 | m
# (which need Severn's replacement step) are left out.  Product suppliers: genus(C/H') >= 1, every slot with at
# least two branch points, balanced; the bound 12 on reduced orders is not imposed (Cor. cor:fermatall).
Read(DATUM);
Out := function(arg) CallFuncList(AppendTo, Concatenation([LOGF], arg)); end;
G := Group(gens);
v := List([1..Length(gens[1])], i -> 0*E(3)); v[1] := 1;
orb := Orbit(G, v, OnRight);
hom := ActionHomomorphism(G, orb, OnRight);
P := Image(hom);
tup := List(tuple, x -> Image(hom, x));
Out("group order ", Size(P), ", points ", Length(tup), ", product trivial ", Product(tup) = (), "\n");
tbl := CharacterTable(P);
irr := Irr(tbl);
ccl := ConjugacyClasses(tbl);
natvals := List(ccl, c -> Trace(PreImagesRepresentative(hom, Representative(c))));
nat := ClassFunction(tbl, natvals);
sigma := Position(irr, nat);
Out("natural character is Irr[", sigma, "]\n");
fixdim := function(chi, g) local o; o := Order(g); return Sum([0..o-1], k -> (g^k)^chi) / o; end;
age := function(chi, g)
  local o, k, a, mk; o := Order(g); a := 0;
  for k in [1..o-1] do
    mk := Sum([0..o-1], l -> (g^l)^chi * E(o)^(-k*l)) / o;
    a := a + mk * k / o;
  od;
  return a;
end;
# classes of the branch points with multiplicities
reps := []; mults := [];
for g in tup do
  pos := PositionProperty(reps, x -> IsConjugate(P, x, g));
  if pos = fail then Add(reps, g); Add(mults, 1); else mults[pos] := mults[pos] + 1; fi;
od;
Out("branch classes: orders ", List(reps, Order), " multiplicities ", mults, "\n");
mult := List(irr, chi -> -2*chi[1] + Sum([1..Length(reps)], j -> mults[j]*(chi[1] - fixdim(chi, reps[j]))));
mult[1] := 0;
hodge := List(irr, chi -> Sum([1..Length(reps)], j -> mults[j]*age(chi, reps[j]^-1)) - chi[1]);
hodge[1] := 0;
Out("m_sigma = ", mult[sigma], ", Hodge number of sigma = ", hodge[sigma], ", of its conjugate = ",
    hodge[Position(irr, ComplexConjugate(irr[sigma]))], "\n");
ind := Indicator(tbl, 2);
pairs := []; quats := [];
for i in [2..Length(irr)] do
  if mult[i] > 0 then
    j := Position(irr, ComplexConjugate(irr[i]));
    if j <> i and i < j then Add(pairs, [i, j]); fi;
    if j = i and ind[i] = -1 then Add(quats, i); fi;
  fi;
od;
Out("pairs with m > 0: ", Length(pairs), ", quaternionic: ", Length(quats), "\n");
esig := List([1..Length(pairs) + Length(quats)], x -> 0);
for k in [1..Length(pairs)] do
  if pairs[k][1] = sigma then esig[k] := 1; fi;
  if pairs[k][2] = sigma then esig[k] := -1; fi;
od;
Out("e_sigma = ", esig, "\n");
avec := function(ip)
  return Concatenation(List(pairs, pr -> ip[pr[1]] - ip[pr[2]]), List(quats, i -> ip[i] mod 2));
end;
dlog := function(z, m) local k; for k in [0..m-1] do if E(m)^k = z then return k; fi; od; return fail; end;
issimple := function(al, m)
  local a, b, rest, pos;
  rest := ShallowCopy(al);
  while Length(rest) > 0 do
    a := rest[1]; Remove(rest, 1);
    pos := Position(rest, (-a) mod m);
    if pos = fail then return false; fi;
    Remove(rest, pos);
  od;
  return true;
end;
IdGroupIfPossible := function(H) if Size(H) <= 2000 and Size(H) <> 1024 and Size(H) <> 512 then return IdGroup(H); else return Size(H); fi; end;
cc := ConjugacyClassesSubgroups(P);
Out("subgroup classes: ", Length(cc), "\n");
schoen := []; schoendesc := []; prodvecs := []; nschoen := 0; nprod := 0; consistency := true;
for c in cc do
  H := Representative(c);
  if Size(H) = 1 then continue; fi;
  lin := Filtered(LinearCharacters(H), x -> Lcm(List(ValuesOfClassFunction(x), Order)) >= 3);
  if Length(lin) = 0 then continue; fi;
  # double cosets per branch class
  dcs := List(reps, g -> List(DoubleCosetRepsAndSizes(P, H, Group(g)),
          d -> [d[1] * g^(d[2]/Size(H)) * d[1]^-1, d[2]/Size(H)]));
  twoq := -2*Index(P, H) + Sum([1..Length(reps)], j -> mults[j]*Sum(dcs[j], d -> d[2] - 1)) + 2;
  q := twoq/2;
  res := List(irr, chi -> RestrictedClassFunction(chi, H));
  data := [];
  for chi in lin do
    m := Lcm(List(ValuesOfClassFunction(chi), Order));
    ip := List(res, x -> ScalarProduct(x, chi));
    al := [];
    for j in [1..Length(reps)] do
      for d in dcs[j] do
        if not d[1] in H then Error("stabiliser"); fi;
        a := dlog(d[1]^chi, m);
        if a <> 0 then Append(al, List([1..mults[j]], x -> a)); fi;
      od;
    od;
    s := Length(al); h := 2*q - 2 + s;
    if h <> Sum([2..Length(irr)], i -> ip[i]*mult[i]) then consistency := false; fi;
    p := Sum([2..Length(irr)], i -> ip[i]*hodge[i]);
    Add(data, rec(chi := chi, m := m, ip := ip, al := al, s := s, h := h, p := p, a := avec(ip)));
    if h > 0 and h mod 2 = 0 and issimple(al, m) and (SEVERN_STEP or not (s > 0 and m mod 4 = 0 and ForAll(al, x -> x = m/2))) then
      Add(schoen, avec(ip)); nschoen := nschoen + 1;
      Add(schoendesc, [Size(H), m, q, h, SortedList(al), IdGroupIfPossible(H)]);
      av := avec(ip);
      if av{[1..Length(pairs)]} = esig{[1..Length(pairs)]} or av{[1..Length(pairs)]} = -esig{[1..Length(pairs)]} then
        Out("  single supplier: |H'| = ", Size(H), " ", StructureDescription(H), ", order of chi ", m,
            ", genus of C/H' ", q, ", h_chi = ", h, ", exponents ", SortedList(al), ", quaternionic part ",
            av{[Length(pairs)+1..Length(av)]}, "\n");
      fi;
    fi;
  od;
  if q >= 1 then
    adm := Filtered(data, d -> d.h > 0 and d.s >= 2);
    if Length(adm) > 0 then
      M := Lcm(List(lin, x -> Lcm(List(ValuesOfClassFunction(x), Order))));
      ts := PrimeResidues(M);
      B := [];
      for d in adm do
        row := [];
        for t in ts do
          ct := ClassFunction(H, List(ValuesOfClassFunction(d.chi), z -> z^t));
          pos := PositionProperty(data, e -> e.chi = ct);
          if pos = fail then Error("conjugate character"); fi;
          Add(row, 2*data[pos].p - data[pos].h);
        od;
        Add(B, row);
      od;
      K0 := NullspaceIntMat(B);
      for n in K0 do
        vec := Sum([1..Length(adm)], k -> n[k] * adm[k].a);
        if vec <> 0*vec then Add(prodvecs, vec); nprod := nprod + 1; fi;
      od;
    fi;
  fi;
od;
Out("consistency of h with the multiplicities: ", consistency, "\n");
Out("admissible Schoen suppliers (H', chi) with H' up to conjugacy: ", nschoen, "\n");
Out("product supplier generators: ", nprod, "\n");
dimX := Length(esig);
if Length(schoen) > 0 then rs := RankMat(schoen); else rs := 0; fi;
allv := Concatenation(schoen, prodvecs);
Out("rank of Schoen part ", rs, ", rank of the full lattice ", RankMat(allv), ", dim X*(T) ", dimX, "\n");
# the quaternionic coordinates are Z/2: add 2*e_k for them
tors := List([1..Length(quats)], k -> List([1..dimX], i -> 0));
for k in [1..Length(quats)] do tors[k][Length(pairs) + k] := 2; od;
allv := Concatenation(allv, tors);
hs := Filtered(HermiteNormalFormIntegerMat(allv), x -> x <> 0*x);
sol := SolutionIntMat(hs, esig);
Out("e_sigma in L: ", sol <> fail, "\n");
sch := Concatenation(schoen, tors);
if Length(sch) > 0 then
  hs2 := Filtered(HermiteNormalFormIntegerMat(sch), x -> x <> 0*x);
  Out("e_sigma in Schoen part alone: ", SolutionIntMat(hs2, esig) <> fail, "\n");
fi;
Out("e_sigma in rational span: ", SolutionMat(allv, esig) <> fail, "\n");
Out("rank of L (with the Z/2 relations) ", Length(hs), "; elementary divisors other than 1: ",
    Filtered(ElementaryDivisorsMat(hs), x -> x <> 1), "\n");
if sol <> fail then
  supp := Filtered([1..Length(sol)], k -> sol[k] <> 0);
  Out("an integral identity uses ", Length(supp), " rows of the Hermite form\n");
fi;

if SolutionIntMat(hs2, esig) <> fail then
# a sparse integral identity: add Schoen vectors in order of increasing h until e_sigma is reached
ordr := List([1..Length(schoen)], k -> k);
SortParallel(List(schoendesc, d -> d[4]), ordr);
basisrows := ShallowCopy(tors); used := [];
for k in ordr do
  cand := Concatenation(basisrows, [schoen[k]]);
  if RankMat(cand) > RankMat(basisrows) or SolutionIntMat(Filtered(HermiteNormalFormIntegerMat(basisrows), x -> x <> 0*x), schoen[k]) = fail then
    Add(basisrows, schoen[k]); Add(used, k);
    if SolutionIntMat(Filtered(HermiteNormalFormIntegerMat(basisrows), x -> x <> 0*x), esig) <> fail then break; fi;
  fi;
od;
coef := SolutionIntMat(basisrows, esig);
Out("sparse identity: ", Length(used), " Schoen suppliers (plus the Z/2 relations)\n");
for k in [1..Length(used)] do
  c := coef[Length(tors) + k];
  if c <> 0 then
    d := schoendesc[used[k]];
    Out("  coefficient ", c, ": |H'| = ", d[1], " (", d[6], "), chi of order ", d[2], ", genus ", d[3], ", h = ", d[4], ", exponents ", Collected(d[5]), "\n");
  fi;
od;
Out("check: ", Sum([1..Length(basisrows)], k -> coef[k]*basisrows[k]) = esig, "\n");
fi;
