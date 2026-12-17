(function verify() {
  const dirs = [[1, 0], [0, 1], [1, 1]], rows = [];
  for (const [a, b] of dirs)
    for (const [c, d] of dirs) rows.push([a*c, a*d, b*c, b*d]);
  function det(m) {
    if (m.length === 0) return 1;
    return m[0].reduce((s, x, i) =>
      s + (i % 2 ? -x : x) * det(m.slice(1).map(r => r.filter((_, j) => i !== j))), 0);
  }
  const counts = [0, 0];
  for (let i = 0; i < 9; ++i)
    for (let j = 0; j < i; ++j)
      for (let k = 0; k < j; ++k)
        for (let l = 0; l < k; ++l) {
          const z = Math.abs(det([rows[i], rows[j], rows[k], rows[l]]));
          if (z > 1) throw Error('determinant');
          ++counts[z];
        }
  if (counts[0] !== 45 || counts[1] !== 81) throw Error('minor counts');
  const table = [];
  for (let b = 1; b <= 15; ++b) {
    function inside(x, y) {
      const u = 2*x - y, v = 2*y - x, w = -x - y;
      return -b <= u && u < b && -b < v && v <= b && -b < w && w <= b;
    }
    const pts = [], residues = new Set();
    for (let x = -b; x <= b; ++x)
      for (let y = -b; y <= b; ++y)
        if (inside(x, y)) {
          pts.push([x, y]);
          residues.add(((x+b)%b)*b + (y+b)%b);
        }
    if (pts.length !== b*b || residues.size !== b*b) throw Error('digits');
    let n = 0;
    for (const [x, y] of pts)
      for (const [z, t] of pts)
        if (inside(x+z, y+t)) ++n;
    const c = b%3 === 1 ? b+1 : b%3 === 2 ? 1-b : 0;
    if (36*n !== 21*b**4 - b*b + 8*c) throw Error('count');
    table.push(n);
  }
  console.log('minors (absolute 0 and 1): ' + counts.join(', '));
  console.log('ordered pairs, bases 1 to 15: ' + table.join(', '));
})();
