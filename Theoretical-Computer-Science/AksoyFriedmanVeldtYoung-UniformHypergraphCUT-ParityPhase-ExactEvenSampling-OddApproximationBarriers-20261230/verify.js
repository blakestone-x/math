const assert=require('assert');
const pop=x=>{let z=0;while(x){x&=x-1;z++;}return z};
function triples(m){let n=(1<<m)-1,E=[];for(let a=1;a<=n;a++)for(let b=a+1;b<=n;b++){let c=a^b;if(c>b)E.push([a,b,c]);}return E;}
function cutCost(E,S){return E.reduce((z,e)=>{let a=e.reduce((n,v)=>n+((S>>BigInt(v-1))&1n?1:0),0);return z+(a&&a<e.length?1:0)},0)}
let cuts=0,pairs=0,subs=0;
for(let m=2;m<=5;m++){
 let n=(1<<m)-1,E=triples(m),D=new Map();
 for(let e of E)for(let i=0;i<3;i++)for(let j=i+1;j<3;j++){let key=e[i]+','+e[j];D.set(key,(D.get(key)||0)+1);}
 assert.equal(D.size,n*(n-1)/2);assert([...D.values()].every(v=>v===1));pairs+=D.size;
 for(let l=2;l<=m;l++){let k=(1<<l)-1;assert.equal(E.filter(e=>e.every(v=>v<=k)).length,k*(k-1)/6);subs++;}
 if(n<=15)for(let S=0;S<2**n;S++){let k=pop(S);assert.equal(cutCost(E,BigInt(S)),k*(n-k)/2);cuts++;}
}
console.log('PASS Steiner triple system pair counts:',pairs,'; subdesign checks:',subs,'; all-cut profiles:',cuts);
function trade(r,b){let E=[];for(let j=0;j<1<<r;j++)if(pop(j)%2===b){let a=0;for(let i=0;i<r;i++)a|=1<<(2*i+(j>>i&1));E.push(a);}return E;}
function cut(E,S){return E.reduce((z,e)=>z+((e&S)!==0&&(e&S)!==e?1:0),0)}
let tradeCuts=0;
for(let r=3;r<=7;r+=2){let A=trade(r,0),B=trade(r,1);for(let S=0;S<1<<(2*r);S++){assert.equal(cut(A,S),cut(B,S));tradeCuts++;}}
console.log('PASS complete octahedral trade cut equality r=3,5,7:',tradeCuts);
let gadgets=0,edges=0;
for(let r=3;r<=7;r+=2)for(let m=2;m<=3;m++){
 let M=m**r,core=r*m,n=core+r*M;
 for(let parity=0;parity<2;parity++){
  let seen=new Set(),degree=Array(n).fill(0),coreEdge=0;
  for(let t=0;t<M;t++){
   let q=t,A=[];for(let i=0;i<r;i++){A.push(i*m+q%m);q=Math.floor(q/m);}
   for(let b=0;b<1<<r;b++)if(pop(b)%2===parity){
    let e=Array.from({length:r},(_,i)=>b>>i&1?core+r*t+i:A[i]).sort((a,b)=>a-b);
    let key=e.join(',');assert(!seen.has(key));seen.add(key);e.forEach(v=>degree[v]++);if(e.every(v=>v<core))coreEdge++;
   }
  }
  assert.equal(coreEdge,parity?0:M);assert(degree.slice(core).every(d=>d===1<<(r-2)));assert.equal(seen.size,M*2**(r-1));edges+=seen.size;gadgets++;
 }
}
console.log('PASS simple uniform dense/sparse gadget degree checks:',gadgets,'gadgets;',edges,'edges');
let seed=93278411;
function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function massDirect(E,cells){return E.reduce((z,[e,w])=>z+(cells.every(A=>pop(e&A)===1)?w:0),0)}
function massOracle(E,cells){
 let result=0,r=cells.length;
 for(let J=0;J<(1<<r);J++){
  let x=0;for(let i=0;i<r;i++)if(J>>i&1)x^=cells[i];
  let f=E.reduce((z,[e,w])=>z+((e&x)!==0&&(e&x)!==e?w:0),0);
  result+=pop(J)%2?-f:f;
 }
 return -result/2;
}
let masses=0,splits=0,aggregates=0;
for(let r of [2,4,6,8])for(let iteration=0;iteration<150;iteration++){
 let n=r+3,E=[];for(let e=1;e<1<<n;e++)if(pop(e)===r&&rand(3))E.push([e,1+rand(14)]);
 for(let rep=0;rep<25;rep++){
  let C=Array(r).fill(0);for(let i=0;i<n;i++){let j=rand(r+1);if(j<r)C[j]|=1<<i;}
  let M=massOracle(E,C);assert.equal(M,massDirect(E,C));masses++;
  for(let j=0;j<r;j++)if(pop(C[j])>=2){
   let A=C[j]&-C[j],B=C[j]^A,D=C.slice(),F=C.slice();D[j]=A;F[j]=B;
   assert.equal(M,massOracle(E,D)+massOracle(E,F));splits++;
  }
 }
}
// Exact color-acceptance numerator over all r^n colorings, no simulation.
for(let r of [2,4])for(let n=r;n<=r+3;n++){
 let E=[];for(let e=1;e<1<<n;e++)if(pop(e)===r)E.push([e,1+rand(8)]);
 let W=E.reduce((z,p)=>z+p[1],0),T=0,D=new Map(E.map(([e])=>[e,0]));
 for(let code=0;code<r**n;code++){
  let C=Array(r).fill(0),c=code;for(let i=0;i<n;i++){C[c%r]|=1<<i;c=Math.floor(c/r);}
  let M=massDirect(E,C);T+=M;
  for(let [e,w] of E)if(C.every(A=>pop(A&e)===1))D.set(e,D.get(e)+w);
 }
 let fac=1;for(let i=2;i<=r;i++)fac*=i;
 assert.equal(T,W*fac*r**(n-r));
 for(let [e,w] of E){assert.equal(D.get(e),w*fac*r**(n-r));aggregates++;}
}
console.log('PASS exact weighted even rainbow masses:',masses,'; split identities:',splits,'; all-coloring output probability numerators:',aggregates);
