// Save as check.js and run: node check.js
// Integer-only centralizer arithmetic; small test parameters keep exponent indexing exact.
function fact(n) { let x=1n; for(let i=2;i<=n;i++) x*=BigInt(i); return x; }
function gcd(a,b) { while(b) [a,b]=[b,a%b]; return a; }
function lcm(a,b) { return a*b/gcd(a,b); }
function parts(n,k=1) {
  if(!n) return [[]];
  return Array.from({length:n-k+1},(_,i)=>i+k)
    .flatMap(x=>parts(n-x,x).map(y=>[x,...y]));
}
function egcd(a,b) {
  if(!b) return [a,1,0];
  let [g,x,y]=egcd(b,a%b);
  return [g,y,x-Math.floor(a/b)*y];
}
function roots(l,b,K) {
  let g=gcd(l,K); if(b%g!==0) return [];
  let k=K/g,[_,x]=egcd(l/g,k),u=((x*(b/g))%k+k)%k;
  return Array.from({length:g},(_,j)=>u+j*k);
}
function cent(q,K,groups) {
  let seen=new Set(),out=1n;
  for(let [e,arr] of groups) {
    if(seen.has(e)) continue;
    let f=0,x=e;
    do {
      if(!groups.has(x)) throw Error("invalid Frobenius orbit");
      seen.add(x); ++f; x=(x*q)%K;
    } while(x!==e);
    let E=0,counts={};
    for(let j=1;j<=Math.max(...arr);j++) E+=arr.filter(a=>a>=j).length**2;
    for(let a of arr) counts[a]=(counts[a]||0)+1;
    let U=0;
    for(let m of Object.values(counts)) U+=m*(m+1)/2;
    out*=BigInt(q)**BigInt(f*(E-U));
    for(let m of Object.values(counts))
      for(let j=1;j<=m;j++) out*=BigInt(q)**BigInt(f*j)-1n;
  }
  return out;
}
function count(n,q,p) {
  let K=2**(n-1)*Array.from({length:n},(_,j)=>2**(j+1)-1).reduce(lcm,1);
  while(K%p===0) K/=p;
  let bset=roots(q-1,0,K),total=0n;
  for(let ls of parts(n)) {
    let ds=ls.map(l=>{ while(l%p===0) l/=p; return l; }),cs=[],sum=0n;
    function iter(i) {
      if(i<ls.length) {
        for(let c of bset) {cs[i]=c;iter(i+1);} return;
      }
      let mp=new Map(),mp2=new Map();
      for(let i=0;i<ls.length;i++) {
        let l=ls[i],d=ds[i],r=l/d,c=cs[i],rt=roots(l,c,K),rt2=roots(l,2*c,K);
        if(rt.length!==d||rt2.length!==d) return;
        for(let j=0;j<d;j++) {
          let e=rt[j],e2=rt2[j];
          mp.set(e,[...(mp.get(e)||[]),r]);
          mp2.set(e2,[...(mp2.get(e2)||[]),r]);
        }
      }
      if(mp.size!==mp2.size) return;
      for(let [e,a] of mp)
        if(a.slice().sort().join()!==(mp2.get(e)||[]).slice().sort().join()) return;
      let num=cent(q,K,mp),den=BigInt(q-1)**BigInt(ls.length);
      if(num%den!==0n) throw Error("cycle denominator not divisible");
      sum+=num/den;
    }
    iter(0);
    let den=1n,cts={};
    for(let l of ls) { den*=BigInt(l); cts[l]=(cts[l]||0)+1; }
    for(let m of Object.values(cts)) den*=fact(m);
    total+=(fact(n)/den)*sum;
  }
  let den=fact(n);
  if(total%den!==0n) throw Error("nonintegral Burnside count");
  return total/den;
}
for(let [q,p] of [[2,2],[3,3],[4,2],[5,5],[7,7],[8,2],[9,3],[11,11],[13,13],[16,2]])
  console.log([q,...[1,2,3,4].map(n=>String(count(n,q,p)))].join("\t"));
