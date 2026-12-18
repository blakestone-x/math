"use strict";
// Run: node check-fringes.js (Node.js, no dependencies).
function checkFringes() {
  const gcd = (a,b) => b ? gcd(b,a%b) : a;
  function apery(p) {
    const b=p.at(-1), w=Array(b).fill(Infinity), used=Array(b).fill(false); w[0]=0;
    for(let j=0;j<b;j++) {
      let u=-1;
      for(let r=0;r<b;r++) if(!used[r] && (u<0 || w[r]<w[u])) u=r;
      if(!Number.isFinite(w[u])) throw Error("nonprimitive tuple");
      used[u]=true;
      for(const a of p) {const v=(u+a)%b; w[v]=Math.min(w[v],w[u]+a);}
    }
    return w;
  }
  // Separate direct bounded and unbounded dynamic programs.
  let cases=0, three=0, layers=0, holes=0;
  function run(p) {
    if(p.reduce(gcd)!==1) return;
    const b=p.at(-1), h=b+2, limit=h*b;
    const rev=[...p.slice(0,-1).reverse().map(a=>b-a),b];
    const bounded=new Int16Array(limit+1); bounded.fill(limit+1); bounded[0]=0;
    for(let n=1;n<=limit;n++) for(const a of p)
      if(n>=a) bounded[n]=Math.min(bounded[n],bounded[n-a]+1);
    function semigroup(a) {
      const v=new Uint8Array(limit+1); v[0]=1;
      for(let n=1;n<=limit;n++) for(const s of a) if(n>=s&&v[n-s]) {v[n]=1;break;}
      return v;
    }
    const lo=semigroup(p), up=semigroup(rev), ws=[apery(p),apery(rev)];
    let gl=0, gr=0, sl=0, sr=0;
    for(let n=0;n<=limit;n++) {
      if((n>=ws[0][n%b])!==Boolean(lo[n])||(n>=ws[1][n%b])!==Boolean(up[n]))
        throw Error("Apéry membership");
      if((bounded[n]<=h)!==Boolean(lo[n]&&up[limit-n])||(!lo[n]&&!up[limit-n]))
        throw Error("wrong fringe identity");
      if(!lo[n]) {gl++; sl+=n;}
      if(!up[n]) {gr++; sr+=n;}
    }
    for(let j=0;j<2;j++) {
      let g=0,s=0;
      for(let r=0;r<b;r++) {
        const a=(ws[j][r]-r)/b;
        g+=a; s+=a*r+b*a*(a-1)/2;
      }
      if(g!==[gl,gr][j]||s!==[sl,sr][j]) throw Error("wrong gap count/moment");
    }
    if(p.length===2) {
      const a=p[0];
      if(2*gl!==(a-1)*(b-1)||2*gr!==(b-a-1)*(b-1)) throw Error("two generators");
      three++;
    }
    cases++; layers+=limit+1; holes+=gl+gr;
  }
  function choose(left,b,p=[]) {
    if(!left) {run([...p,b]); return;}
    for(let a=(p.at(-1)||0)+1;a<=b-left;a++) choose(left-1,b,[...p,a]);
  }
  for(let b=2;b<=26;b++) choose(1,b);
  for(let b=3;b<=21;b++) choose(2,b);
  for(let b=4;b<=18;b++) choose(3,b);
  return {cases,three,layers,holes};
}
console.log(checkFringes());
