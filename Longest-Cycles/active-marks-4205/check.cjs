'use strict';
const assert=require('node:assert/strict');
let state=197421, cases=0,brackets=0;
const rng=n=>((state=Math.imul(state,1664525)+1013904223|0)>>>8)%n;
for(let j=0;j<1500;j++){
 const n=2+rng(5), m=rng(11), E=[];
 for(let i=0;i<m;i++){const a=rng(n),k=rng(n-1),b=k+(k>=a?1:0);E.push([a,b,1+rng(3)]);}
 let target=Array.from({length:n},()=>rng(2)),r=target.slice(),adj=Array.from({length:n},()=>[]);
 for(const [a,b,h] of E){if(h===1)r[a]^=1;else if(h===2)r[b]^=1;else{adj[a].push(b);adj[b].push(a);}}
 let ok=true, seen=new Set();
 for(let v=0;v<n;v++)if(!seen.has(v)){
   let st=[v],sum=0,d=0;seen.add(v);
   while(st.length){const a=st.pop();sum+=r[a];d+=adj[a].length;for(const b of adj[a])if(!seen.has(b)){seen.add(b);st.push(b);}}
   ok&&=(sum-d/2)%2===0;
 }
 let brute=false;for(let s=0;s<1<<m;s++){let t=Array(n).fill(0),good=true;
   for(let i=0;i<m;i++){const z=s>>i&1;if(!(E[i][2]>>z&1)){good=false;break;}t[E[i][z]]^=1;}
   if(good&&t.every((v,i)=>v===target[i])){brute=true;break;}
 }
 assert.equal(ok,brute);cases++;
}
for(let n=1;n<=8;n++)for(let z=0;z<1<<n;z++){
 const act=Array.from({length:n},(_,j)=>z>>j&1?j:-1).filter(j=>j>=0);
 if(act.length>1&&act.at(-1)-act[0]>1)continue;
 for(let A=0;A<n;A++)for(let B=A;B<n;B++){
   if(A>0&&!(z>>(A-1)&1)||B+1<n&&!(z>>(B+1)&1))continue;
   assert(A===0||B===n-1);brackets++;
 }
}
const P='p v p10 z w q u p11 u2 p12 v2 p13 a b p20 u1 p21 v1 p22 p23'.split(' ');
const X='p t0 z p10 v t1 q w t2 u p11 t5 u1 t6 p12 u2 t8 p20 b a p13 t7 v1 p21 t9 v2 t10 p22 p23'.split(' ');
const E=[['z','u','p'],['z','v','q'],['w','u','a'],['w','v','b'],...[1,2].flatMap(j=>[0,1,2,3].map(i=>['u'+j,'v'+j,'p'+j+i]))];
const has=(a,b)=>E.some(e=>e.includes(a)&&e.includes(b));
assert(P.slice(1).every((a,i)=>!has(a,P[i])));
assert(X[0]===P[0]&&X.at(-1)===P.at(-1)&&new Set(X).size===29&&P.every(v=>X.includes(v)));
for(let i=1;i<X.length;i++){
 let a=X[i-1],b=X[i]; if(b[0]==='t')[a,b]=[b,a];
 assert(a[0]==='t'?E[Number(a.slice(1))].includes(b):Math.abs(P.indexOf(a)-P.indexOf(b))===1);
}
const heads=['u','v','w','w','u1','v1','v1','v1','u2','v2','v2','v2'], marks=new Set(['z','w']), neutral=new Set(['a','b']);
const W=a=>marks.has(a)||neutral.has(a)?0: a[0]==='u'||a[0]==='v'?-1:1;
const dg={};for(let i=0;i<E.length;i++){assert(E[i].slice(0,2).includes(heads[i]));dg[heads[i]]=(dg[heads[i]]??0)+1;assert(W(heads[i])+W(E[i][2])<=0);}
for(const a of ['u','v','u1','v1','u2','v2'])assert.equal(dg[a]%2,1);
assert.equal(dg.z??0,0);assert.equal(dg.w,2);
for(let i=1;i<P.length;i++)assert(W(P[i-1])+W(P[i])>=0);
console.log({cases,brackets,extension:X.length});