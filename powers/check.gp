\\ Check a magic or semi-magic square of k-th powers, independently of check.py.
\\ usage: SQ_FILE=FILE SQ_K=K SQ_KIND=magic|semi gp -q -f check.gp
\\ FILE has n lines of n positive integers (the bases).
check(path, k, kind) = {
  my(L = select(s -> #s > 0, readstr(path)), n = #L, m, b, S, D1 = 0, D2 = 0, lines);
  if (n < 3, error("too small"));
  m = matrix(n, n);
  for (i = 1, n,
    my(w = select(s -> #s > 0, strsplit(L[i], " ")));
    if (#w != n, error("row ", i, " has ", #w, " entries"));
    for (j = 1, n, m[i, j] = eval(w[j]); if (type(m[i, j]) != "t_INT" || m[i, j] < 1, error("bad base"))));
  b = Set(concat(Vec(m)));
  if (#b != n^2, error("bases are not distinct"));
  m = apply(x -> x^k, m);
  S = sum(j = 1, n, m[1, j]);
  for (i = 1, n,
    if (sum(j = 1, n, m[i, j]) != S, error("row ", i));
    if (sum(j = 1, n, m[j, i]) != S, error("column ", i));
    D1 += m[i, i]; D2 += m[i, n + 1 - i]);
  lines = 2 * n;
  if (kind == "magic", if (D1 != S || D2 != S, error("diagonals")); lines += 2,
      kind != "semi", error("kind must be magic or semi"));
  printf("PASS %s n=%d k=%d lines=%d bases %d..%d S=%d\n", kind, n, k, lines, b[1], b[#b], S);
}
iferr(check(getenv("SQ_FILE"), eval(getenv("SQ_K")), getenv("SQ_KIND")), e, print("FAIL ", e); quit(1));
quit(0);
