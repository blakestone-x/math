// Diagnostic for the centered partition/leaf-kernel inequality in the proof.
// Integer arithmetic only: two equiprobable vertex blocks, q=3,4,5;
// all labelled simple forests on 4 or 5 vertices having >=3 edges.
const choose=(n)=>{let e=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)e.push([i,j]);return e};
function partitions(k){
 const out=[],a=Array(k).fill(0);
 function rec(i,b){if(i===k){const c=Array(b).fill(0);for(const j of a)c[j]++;if(c.every(x=>x>=2))out.push([a.slice(),b]);return;}for(let j=0;j<=b;j++){a[i]=j;rec(i+1,Math.max(b,j+1));}}
 rec(1,1);return out;
}
let seed=91357;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
let forestCount=0, tests=0, terms=0;
const D=12n;
for(const n of [4,5]){
 const E=choose(n);
 for(let mask=0;mask<(1<<E.length);mask++){
  let p=Array.from({length:n},(_,i)=>i);const find=x=>p[x]===x?x:find(p[x]);
  const F=[];let cycle=false;
  for(let i=0;i<E.length;i++)if(mask>>i&1){const [u,v]=E[i];let x=find(u),y=find(v);if(x===y){cycle=true;break;}p[x]=y;F.push([u,v]);}
  if(cycle||F.length<3)continue;
  forestCount++;const k=F.length;
  for(const q of [3,4,5])for(let rep=0;rep<3;rep++){
   const Q=BigInt(q),H=Q*D;
   let U=Array.from({length:q},()=>[[0n,0n],[0n,0n]]);
   for(let x=0;x<2;x++)for(let y=x;y<2;y++){
    let w=Array(q).fill(0);for(let z=0;z<Number(D);z++)w[rnd(q)]++;
    for(let i=0;i<q;i++)U[i][x][y]=U[i][y][x]=BigInt(w[i])*Q-D;
   }
   let VN=0n,RN=0n;
   for(let i=0;i<q;i++)for(let x=0;x<2;x++){
    const a=U[i][x][0],b=U[i][x][1];VN+=(a+b)**2n;
    const r=(a<0n?-a:a)+(b<0n?-b:b);if(r>RN)RN=r;
   }
   for(const [part,b] of partitions(k)){
    let T=0n;const lab=Array(b).fill(0);
    function sum(j){if(j<b){for(let i=0;i<q;i++){lab[j]=i;sum(j+1)}return;}
      for(let v=0;v<1<<n;v++){let mul=1n;for(let z=0;z<k;z++){const [x,y]=F[z];mul*=U[lab[part[z]]][v>>x&1][v>>y&1]}T+=mul;terms++;}
    }sum(0);
    // T/(2^n H^k), V=VN/(8 H^2), rho=RN/(2H).
    let e=BigInt(k-b-1),L=(T<0n?-T:T)*8n*H**2n*(2n*H)**e;
    let R=2n**BigInt(b-1)*RN**e*VN*2n**BigInt(n)*H**BigInt(k);
    if(L>R)throw Error(JSON.stringify({n,F,q,part}));
    tests++;
   }
  }
 }
}
console.log(JSON.stringify({labelledForests:forestCount,partitionInequalities:tests,exactProductTerms:terms,discrepancies:0}));
