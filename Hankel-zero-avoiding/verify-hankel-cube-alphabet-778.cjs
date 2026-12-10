"use strict";
// Run: node verify-hankel-cube-alphabet-778.cjs
const check=(b,msg)=>{if(!b)throw Error(msg);};
const same=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const Z=[0n,0n], O=[1n,0n], W=[0n,1n], Q=[-1n,-1n];
const norm=([a,b])=>a*a-a*b+b*b;
const E={
  z:Z,o:O,zero:([a,b])=>a===0n&&b===0n,
  sub:([a,b],[c,d])=>[a-c,b-d],
  mul:([a,b],[c,d])=>[a*c-b*d,a*d+b*c-b*d],
  div:(x,[c,d])=>{
    const n=norm([c,d]), [a,b]=E.mul(x,[c-d,-d]);
    check(n!==0n&&a%n===0n&&b%n===0n,"non-exact Eisenstein division");
    return [a/n,b/n];
  }
};
function residue(p){
  const mod=x=>(x%p+p)%p;
  const mul=(a,b)=>mod(a*b);
  const inv=Array(p).fill(0);
  for(let a=1;a<p;a++)for(let b=1;b<p;b++)if(mul(a,b)===1)inv[a]=b;
  return {z:0,o:1,zero:a=>a===0,sub:(a,b)=>mod(a-b),mul,
          div:(a,b)=>{check(b!==0,"division by zero");return mul(a,inv[b]);}};
}
// Scheme 1: only construct shifted determinants whose factor ends at the new position.
function condense(D,letters,limit){
  let layer=[{w:"",rows:[]}], counts=[1], last=[""], norms=new Set();
  for(let L=1;L<=limit;L++){
    const next=[];
    for(const {w,rows} of layer) for(let k=0;k<3;k++){
      const h=[D.o,letters[k]];
      for(let n=2;2*n-1<=L&&!D.zero(h.at(-1));n++){
        const a=rows[L-3][n-1], b=rows[L-2][n-1], c=h[n-1];
        h.push(D.div(D.sub(D.mul(a,c),D.mul(b,b)),rows[L-3][n-2]));
      }
      if(D.zero(h.at(-1)))continue;
      if(D===E)for(const x of h.slice(1))norms.add(Number(norm(x)));
      next.push({w:w+k,rows:[...rows,h]});
    }
    layer=next;counts.push(layer.length);
    if(!layer.length)break;
    last=layer.map(s=>s.w);
  }
  return {counts,last,norms:[...norms].sort((a,b)=>a-b)};
}
// Scheme 2: direct determinants: pivoted Bareiss over Z[zeta],
// pivoted Gaussian elimination over each prime field. No condensation.
function direct(D,letters,limit){
  function nonzero(w){
    const n=(w.length+1)/2;
    const A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>letters[+w[i+j]]));
    let prev=D.o;
    for(let k=0;k<n;k++){
      let s=k;
      while(s<n&&D.zero(A[s][k]))s++;
      if(s===n)return false;
      if(s!==k)[A[s],A[k]]=[A[k],A[s]];
      const piv=A[k][k];
      for(let i=k+1;i<n;i++){
        const aik=A[i][k];
        if(D!==E&&D.zero(aik))continue;
        const factor=D===E?aik:D.div(aik,piv);
        for(let j=k+1;j<n;j++){
          A[i][j]=D===E?D.div(D.sub(D.mul(piv,A[i][j]),D.mul(factor,A[k][j])),prev)
            :D.sub(A[i][j],D.mul(factor,A[k][j]));
        }
        A[i][k]=D.z;
      }
      prev=piv;
    }
    return true;
  }
  const memo=new Map();
  let layer=[""], last=layer, counts=[1];
  for(let L=1;L<=limit;L++){
    const next=[];
    for(const prefix of layer) for(let k=0;k<3;k++){
      const w=prefix+k;
      let good=true;
      // Reverse the order of suffix checks to reduce correlated mistakes.
      for(let len=L%2===1?L:L-1;len>=1;len-=2){
        const s=w.slice(-len);
        if(!memo.has(s))memo.set(s,nonzero(s));
        if(!memo.get(s)){good=false;break;}
      }
      if(good)next.push(w);
    }
    layer=next;counts.push(layer.length);
    if(!layer.length)break;
    last=layer;
  }
  return {counts,last};
}
const generic=condense(E,[O,W,Q],16), independent=direct(E,[O,W,Q],16);
check(same(generic.counts,independent.counts)&&same(generic.last,independent.last),"integer replays differ");
check(same(generic.counts,[1,3,9,18,36,54,90,90,108,126,162,126,126,90,72,18,0]),"generic counts");
check(same(generic.norms,[1,3,9,27,81,189,243,1701,5103,19683,41553,59049,133407,1222533]),"norms");
const factors=new Set();
for(let n of generic.norms)for(let a=2;a<=n;a++)while(n%a===0){factors.add(a);n/=a;}
check(same([...factors].sort((a,b)=>a-b),[3,7,13,19,43,61]),"norm prime support");
console.log("Eisenstein counts: "+generic.counts.join(" "));
console.log("norms: "+generic.norms.join(" "));
const permutations=["012","021","102","120","201","210"];
const orbit=w=>[...new Set(permutations.flatMap(p=>{
  const u=[...w].map(x=>p[+x]).join("");return [u,[...u].reverse().join("")];
}))].sort();
const a=orbit("001101121101100"), b=orbit("010110100110112");
check(a.length===6&&b.length===12&&same([...a,...b].sort(),generic.last),"extremal orbits");
console.log("extremal orbit sizes: "+a.length+" "+b.length);
function compareField(p,letters,goal,count,universalLimit=goal+1){
  const d=residue(p), a=condense(d,letters,universalLimit), b=direct(d,letters,universalLimit);
  check(same(a.counts,b.counts)&&same(a.last,b.last),"field replays differ");
  check(a.counts.length===goal+2&&a.counts[goal]===count&&a.counts[goal+1]===0,"field cutoff");
  console.log("F"+p+" {"+letters.join(",")+"}: max "+goal+"; longest "+count+
              "; an extremal word (indices) "+a.last[0]);
  return a;
}
for(const [p,r,goal,count] of [[7,2,11,18],[13,3,15,9],[19,7,15,9],[43,6,15,9],[61,13,15,9]]){
  check(r!==1&&(1+r+r*r)%p===0,"invalid cube root");
  const s=compareField(p,[1,r,r*r%p],goal,count);
  if(p!==7){
    const survivorSet=["001101121101100","010110100110112","022122112122121",
      "100200220200202","112212202212211","121221211221220","202002022002001",
      "211011001011010","220020010020022"];
    check(same(s.last,survivorSet),"exceptional survivor set");
    const opposite=condense(residue(p),[1,r*r%p,r],16);
    check(same(opposite.last,survivorSet.map(w=>[...w].map(c=>"021"[+c]).join("")).sort()),
      "alternate primitive root");
  }
}
for(const [p,classes] of [
 [5,[[[1,2,3],17,2,4]]],
 [7,[[[1,2,3],27,2,6],[[1,2,4],11,18,2],[[1,2,5],26,10,6],[[1,2,6],24,4,6]]]
]){
  const cover=new Set();
  for(const [letters,goal,count,size] of classes){
    const cl=new Set();
    for(let u=1;u<p;u++)cl.add(letters.map(x=>x*u%p).sort((a,b)=>a-b).join(","));
    check(cl.size===size,"scaling orbit size");
    for(const v of cl){check(!cover.has(v),"scaling classes overlap");cover.add(v);}
    compareField(p,letters,goal,count);
  }
  check(cover.size===(p-1)*(p-2)*(p-3)/6,"incomplete scaling classes");
  console.log("F"+p+" scaling coverage: "+cover.size);
}
