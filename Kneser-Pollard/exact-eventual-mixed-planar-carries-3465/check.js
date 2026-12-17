(function verify() {
  // Root coordinates of 3 times the centers.
  const c = [[-2, 1, 1], [1, -2, 1], [1, 1, -2], [4, -2, -2]];
  const A = [], B = [];
  for (let b = 1; b <= 15; ++b) {
    function inside(x, y, i) {
      const z = [2*x-y, 2*y-x, -x-y];
      return z.every((v, j) => Math.abs(3*v-c[i][j]) < 3*b);
    }
    const digits = [];
    for (let i = 0; i < 4; ++i) {
      const pts = [], residues = new Set();
      for (let x = -b-2; x <= b+2; ++x)
        for (let y = -b-2; y <= b+2; ++y)
          if (inside(x, y, i)) {
            pts.push([x, y]);
            residues.add(((x+4*b)%b)*b + (y+4*b)%b);
          }
      if (pts.length !== b*b || residues.size !== b*b) throw Error('digits');
      digits.push(pts);
    }
    function count(i, j, k) {
      let n = 0;
      for (const [x, y] of digits[i])
        for (const [u, v] of digits[j])
          if (inside(-x-u, -y-v, k)) ++n;
      return n;
    }
    const a = count(0, 1, 2), d = count(0, 0, 3), h = b%3 === 0 ? 0 : 1;
    if (12*a !== 7*b**4 + b*b + 4*h || d !== a-h) throw Error('counts');
    A.push(a);
    B.push(d);
  }
  console.log('Type A, b=1..15: ' + A.join(', '));
  console.log('Type B, b=1..15: ' + B.join(', '));
})();
