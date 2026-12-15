'use strict';
// Run: node verify.cjs   (ES2020 BigInt, no packages or network)
// All coefficients and Smith row operations are exact BigInts. Number
// loop indices and character counts are small integers (<2^53).
function check(x, note) { if (!x) throw Error(note || 'assertion failed'); }
function prime(p) {
  if (p < 2) return false;
  for (let t=2; t*t<=p; t++) if (!(p%t)) return false;
  return true;
}
function valuation(x, l) {
  check(x > 0);
  let v=0;
  while (x % l === 0) { x /= l; v++; }
  return v;
}
function gcd(a, b) { while (b) [a,b]=[b,a%b]; return a; }
function power(x, e, p) {
  let a=BigInt(x), m=BigInt(p), r=1n;
  for (a%=m; e>0; e=Math.floor(e/2),a=a*a%m) if (e%2) r=r*a%m;
  return Number((r+m)%m);
}
function pascal(n) {
  let row=[1n];
  for (let i=1; i<n; i++)
    row.push(row[i-1]*BigInt(n-i)/BigInt(i));
  return row;
}
function primeList(n) {
  let primes=[];
  for (let p=2; p<=n; p++) if (prime(p)) primes.push(p);
  return primes;
}
function factorRow(n) {
  // Literal entries, not adjacent ratios.
  const primes=primeList(n-1);
  let rows=pascal(n).slice(1).map(h=>{
    const row=primes.map(p=>{
      let q=BigInt(p), e=0n;
      while (h%q===0n) { e++; h/=q; }
      return e;
    });
    check(h===1n);
    return row;
  });
  return {rows,r:primes.length};
}
function smith(rows, cols) {
  // Present Z^cols / rowspan(rows). Isolate the top-left pivot by
  // unimodular operations. Whenever a residual entry is not divisible
  // by the corner, introduce it in the first row; the next Euclidean
  // remainder decreases the absolute value of the pivot.
  let a=rows.filter(row=>row.some(Boolean)).map(row=>row.slice()), diag=[];
  while (a.length && cols) {
    let u=-1,v=-1;
    pick: for (let i=0;i<a.length;i++) for (let j=0;j<cols;j++) {
      if (a[i][j]) { u=i; v=j; }
      if (a[i][j]===1n || a[i][j]===-1n) break pick;
    }
    check(u>=0);
    [a[0],a[u]]=[a[u],a[0]];
    for (let row of a) [row[0],row[v]]=[row[v],row[0]];
    isolate: for (;;) {
      const pivot=a[0][0];
      for (let i=1;i<a.length;i++) if (a[i][0]) {
        let q=a[i][0]/pivot;
        a[i]=a[i].map((x,j)=>x-q*a[0][j]);
        if (a[i][0]) { [a[0],a[i]]=[a[i],a[0]]; continue isolate; }
      }
      // Reducing row 0 modulo the pivot is a column operation because
      // column 0 now vanishes strictly below the pivot.
      for (let j=1;j<cols;j++) {
        a[0][j]%=pivot;
        if (a[0][j]) {
          for (let row of a) [row[0],row[j]]=[row[j],row[0]];
          continue isolate;
        }
      }
      if (pivot!==1n && pivot!==-1n) {
        for (let i=1;i<a.length;i++) if (a[i].some(x=>x%pivot!==0n)) {
          a[0]=a[0].map((x,j)=>x+a[i][j]);
          continue isolate;
        }
      }
      diag.push(pivot<0n ? -pivot : pivot);
      break;
    }
    a=a.slice(1).map(row=>row.slice(1)).filter(row=>row.some(Boolean));
    cols--;
  }
  for (let i=1;i<diag.length;i++) check(diag[i]%diag[i-1]===0n);
  return {free:cols, torsion:diag.filter(x=>x>1n)};
}
function quotient(n) {
  // Compute the proposed finite factors directly inside F_P^*.
  const primes=primeList(n);
  const P=Math.max(...primes.filter(q=>n%q===0));
  const d=n/P**valuation(n,P), r=primes.length-Number(P===n);
  if (d>P) return {P,d,r,delta:0,T:1,U:1};
  check(d<P);
  const H=new Set([1]);
  for (let i=1;i<d;i++) {
    const g=(i-d+P)*power(i,P-2,P)%P;
    for (const z of H) H.add(z*g%P); // JS visits each newly added element
  }
  const V=new Set(H);
  for (const z of H) V.add(P-z);
  check(!H.has(0) && (P-1)%H.size===0 && (P-1)%V.size===0);
  return {P,d,r,delta:Number(P!==n),T:(P-1)/H.size,U:(P-1)/V.size};
}
function smithChecks() {
  const counts=[0,0,0];
  for (let n=2;n<=180;n++) {
    const {rows,r}=factorRow(n), q=quotient(n);
    check(r===q.r);
    counts[q.P===n ? 0 : q.d<q.P ? 1 : 2]++;
    const signed=rows.map((row,i)=>[BigInt((i+1)%2),...row]);
    signed.push([2n,...Array(r).fill(0n)]);
    for (const [M,k,t] of [[rows,r,q.U],[signed,r+1,q.T]]) {
      const result=smith(M,k);
      check(result.free===q.delta && result.torsion.join(',')===(t===1?'':String(t)),
            'Smith mismatch n='+n+' k='+k);
    }
  }
  console.log('Smith checks, lengths 2..180 (both signs): 358');
  console.log('Prime / composite d<P / composite d>P: '+counts.join(' '));
}
function signedDensity(n) {
  const {P,d,r,delta,T,U}=quotient(n);
  if (n%2===0 || d>P || T!==2*U) return '0';
  const rho=valuation(P-1,2), b=BigInt(r+1-delta), y=2n**b;
  let a, z;
  if (rho===1) { a=y*(y-1n)+2n; z=y*y*(y-1n); }
  else { a=2n**BigInt(rho); z=y**BigInt(rho-1)*(y-1n); }
  const g=gcd(a,z);
  return (a/g)+'/'+(z/g);
}
function conditional(n,l,s,j,sg) {
  const {P,d,r,delta,T,U}=quotient(n), L=l**j;
  let total=L**r;
  if (l===2 && s>=2) total/=2;
  if (sg && l===2 && s===j) {
    if (n%2===0 || d>P || T!==2*U) return [0,total];
    const rho=valuation(P-1,2);
    if (s<rho || (s===2 && rho===1)) return [0,total];
    return [L**delta * 2**(rho-1),total];
  }
  let count=L**delta * gcd(U,L);
  if (l===2 && s>=2) {
    const flexible=P===2 || (j<=valuation(U,2) && power(2,(P-1)/2,P)===P-1);
    if (flexible) { check(count%2===0); count/=2; }
    else if (s===2) count=0;
  }
  return [count,total];
}
function assignmentChecks() {
  let tests=0, candidates=0;
  for (const n of [3,4,5,6,7,8,9,10,11,12,15,25,33,45,51]) {
    const {rows,r}=factorRow(n), mat=rows.map(row=>row.map(Number));
    for (const l of [2,3,5]) for(let s=1;s<=4;s++) for(let j=1;j<=s;j++) {
      let L=l**j;
      if (BigInt(L)**BigInt(r)>70000n) continue;
      let total=0, hits=0, signedHits=0;
      const neg=(l===2 && s===j) ? L/2 : 0;
      for (let code=0;code<L**r;code++) {
        const v=[];
        for (let i=0,h=code;i<r;i++,h=Math.floor(h/L)) v.push(h%L);
        if (l===2 && s>=2 && v[0]%2!==Number(s===2)) continue;
        total++;
        let good=true, sg=true;
        for (let i=0;i<mat.length && (good || sg);i++) {
          let a=0;
          for (let k=0;k<r;k++) a+=v[k]*mat[i][k];
          good=good && a%L===0;
          sg=sg && (a+neg*(i+1))%L===0;
        }
        if (good) hits++;
        if (sg) signedHits++;
      }
      for (let signed of [false,true]) {
        const [c,all]=conditional(n,l,s,j,signed);
        check(c===(signed?signedHits:hits) && all===total,
              'conditional mismatch '+[n,l,s,j,signed].join(','));
        tests++;
      }
      candidates+=total;
    }
  }
  console.log('Conditional character-count comparisons: '+tests);
  console.log('Admissible coordinate tuples enumerated: '+candidates);
}
function examples() {
  check([3,5,9,15,25,45].map(signedDensity).join(',')===
        '7/24,1/14,121/1920,0,1/65408,0');
  console.log('n P d r delta T Tplus signed-odd-density');
  for (let n of [2,3,5,7,9,12,15,16,25,33,45,51]) {
    const {P,d,r,delta,T,U}=quotient(n);
    console.log([n,P,d,r,delta,T,U,signedDensity(n)].join(' '));
  }
  console.log('First-moment witnesses (n p e), no minimality claimed:');
  for (const [n,p] of [[3,11],[5,149],[7,103],[9,83],[25,1673453],[33,166979]]) {
    const e=1+(p-1)/2**valuation(p-1,2);
    check(prime(p) && p>n && 0<=e && e<p-1 && e%2===0);
    check(pascal(n).every((h,i)=>power(h,e-1,p)===(i%2?p-1:1)));
    console.log([n,p,e].join(' '));
  }
}
smithChecks();
assignmentChecks();
examples();
