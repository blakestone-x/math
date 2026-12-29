"use strict";
let out=[];
for(let n=1;n<=3;n++){
 const base=n+1,M=1<<n,N=base**n;
 let T=[];for(let k=0;k<N;k++){let q=k,a=[];for(let j=0;j<n;j++){a.push(q%base);q=Math.floor(q/base)}T.push(a)}
 function enc(a){let k=0,p=1;for(let x of a){k+=p*x;p*=base}return k}
 function comp(a,b){return enc(T[a].map(x=>x?T[b][x-1]:0));}
 function c(D,y){return enc(Array.from({length:n},(_,i)=>D>>i&1?y:0))}
 function dm(a){let k=0;for(let i=0;i<n;i++)if(T[a][i])k|=1<<i;return k}
 const J=T.map((a,i)=>[a,i]).filter(([a])=>new Set(a.filter(Boolean)).size<=1).map(([,i])=>i);
 const C=Array.from({length:N},(_,a)=>Array.from({length:N},(_,b)=>comp(a,b)));
 let localTests=0,orbitCounts=[],orbitCandidates=[],rankOneClosure=0;
 for(let a of J)for(let b=0;b<N;b++){if(!J.includes(C[a][b]))throw Error("ideal");rankOneClosure++}
 for(let D=1;D<M;D++){
  let good=[];
  for(let p=0;p<N;p++){
   let f=Array.from({length:n+1},(_,y)=>C[p][c(1,y)]);
   // f(c_D,1) must equal p and f(0)=0
   if(f[1]!==p||f[0]!==0)continue;
   let pass=true;for(let y=0;y<=n;y++)for(let s=0;s<N;s++){let z=y?T[s][y-1]:0;localTests++;if(C[f[y]][s]!==f[z])pass=false;}
   if(pass){let d=dm(p);if(!f.every((v,y)=>v===c(d,y)))throw Error("orbit not predicted");good.push(d)}
  }
  if(good.length!==M||new Set(good).size!==M)throw Error("orbit count");
  orbitCandidates.push(good);orbitCounts.push(good.length);
 }
 function code(F){let r=0,p=1;for(let x of F){r+=x*p;p*=M}return r}
 let ext=new Set;
 for(let t=0;t<N;t++){let F=[];for(let D=1;D<M;D++){let p=dm(C[t][c(D,1)]);for(let y=1;y<=n;y++)if(C[t][c(D,y)]!==c(p,y))throw Error("left mult");F.push(p)}ext.add(code(F))}
 if(ext.size!==N)throw Error("mult restriction distinct");
 let total=0,extendible=0,notExtendible=0,F=Array(M-1);
 function gen(d){if(d===M-1){total++;let additive=true;let used=0;for(let i=0;i<n;i++){let x=F[(1<<i)-1];if(used&x)additive=false;used|=x}
 for(let D=1;D<M;D++){let p=0;for(let i=0;i<n;i++)if(D>>i&1)p|=F[(1<<i)-1];if(F[D-1]!==p)additive=false;}
 let ok=ext.has(code(F));if(ok!==additive)throw Error("extension criterion");if(ok)extendible++;else notExtendible++;return}
 for(let D of orbitCandidates[d]){F[d]=D;gen(d+1)}
 }
 gen(0);out.push({n,monoid:N,rankOne:J.length,rankOneClosure,localTests,orbitCounts,total,extendible,notExtendible});
}
let acts=0,subacts=0,homomorphisms=0,checks=0;
for(let n=1;n<=4;n++){
 let N=n**n,T=[];for(let k=0;k<N;k++){let q=k,a=[];for(let j=0;j<n;j++){a.push(q%n);q=Math.floor(q/n)}if(a.every((x,i)=>a[x]===x))T.push(a)}
 for(let e of T)for(let z of T){if(!e.every((x,i)=>z[x]===z[i]&&e[z[i]]===z[i]))continue;acts++;
  for(let s=0;s<1<<n;s++){if(!e.every((x,i)=>!(s>>i&1)||((s>>x&1)&&(s>>z[i]&1))))continue;subacts++;
   for(let f=0;f<1<<n;f++){if(f&~s)continue;if(!e.every((x,i)=>!(s>>i&1)||((f>>x&1)===(f>>i&1)&&!(f>>z[i]&1))))continue;homomorphisms++;
   let h=e.map(x=>s>>x&1?f>>x&1:0);for(let i=0;i<n;i++){if(s>>i&1&&h[i]!== (f>>i&1))throw Error("ext");if(h[e[i]]!==h[i]||h[z[i]]!==0)throw Error("equiv");checks++;}
   }
  }
 }
}
console.log(JSON.stringify({out,singleton:{acts,subacts,homomorphisms,checks}}));
