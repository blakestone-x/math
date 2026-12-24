// Exhaustive small graph test of label-and-component XP characterization.
"use strict";
const assert=require("assert");
let graphs=0,subsets=0,branches=0,accepted=0;
function pop(x){let y=0;for(;x;x&=x-1)y++;return y;}
for(let n=1;n<=5;n++){
 const pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);
 for(let E=0;E<2**pairs.length;E++){
 const A=Array.from({length:n},()=>[]);pairs.forEach(([i,j],k)=>{if(E>>k&1){A[i].push(j);A[j].push(i);}});
 function dist(S){const d=Array(n).fill(Infinity),Q=[];for(let i=0;i<n;i++)if(S>>i&1){d[i]=0;Q.push(i);}for(let h=0;h<Q.length;h++){const i=Q[h];for(const j of A[i])if(d[j]===Infinity){d[j]=d[i]+1;Q.push(j);}}return d;}
 for(let p=1;p<=3;p++)for(let q=p+1;q<=4;q++){
 const best=new Map();for(let S=0;S<2**n;S++){const d=dist(S);subsets++;if(d.some(x=>x>q))continue;let B=0,L=[];for(let i=0;i<n;i++)if(1<=d[i]&&d[i]<=p){B|=1<<i;L.push(d[i]);}const k=B+":"+L.join(",");best.set(k,Math.min(best.get(k)??Infinity,pop(S)));}
 for(let B=0;B<2**n;B++){
 const bv=[];for(let i=0;i<n;i++)if(B>>i&1)bv.push(i);
 function evalLabels(L){
 branches++;const d=Array(n).fill(0);bv.forEach((v,j)=>d[v]=L[j]);let valid=true;
 for(const i of bv){for(const j of A[i])if(B>>j&1&&Math.abs(d[i]-d[j])>1)valid=false;if(d[i]>1&&!A[i].some(j=>B>>j&1&&d[j]===d[i]-1))valid=false;}
 let cost=Infinity;
 if(valid){const seen=new Set(),components=[];for(let i=0;i<n;i++)if(!(B>>i&1)&&!seen.has(i)){const C=[i];seen.add(i);for(let h=0;h<C.length;h++)for(const j of A[C[h]])if(!(B>>j&1)&&!seen.has(j)){seen.add(j);C.push(j);}components.push(C);}
 let dp=new Map([[0,0]]),goal=0;for(const i of bv)if(d[i]===1)goal|=1<<i;
 for(const C of components){let att=0;for(const i of C)for(const j of A[i])if(B>>j&1)att|=1<<j;
 const canS=bv.every(i=>!(att>>i&1)||d[i]===1);
 const canF=att!==0&&bv.every(i=>!(att>>i&1)||d[i]===p)&&C.every(i=>dist(att)[i]<=q-p);
 const next=new Map();function put(m,v){next.set(m,Math.min(next.get(m)??Infinity,v));}
 for(const [m,v] of dp){if(canS)put(m|att,v+C.length);if(canF)put(m,v);}dp=next;}
 cost=dp.get(goal)??Infinity;}
 const expected=best.get(B+":"+L.join(","))??Infinity;assert.strictEqual(cost,expected);if(cost<Infinity)accepted++;
 }
 function rec(L){if(L.length===bv.length){evalLabels(L);return;}for(let v=1;v<=p;v++)rec(L.concat(v));}
 rec([]);
 }
 graphs++;
 }
 }
}
console.log(JSON.stringify({graphParameterPairs:graphs,subsets,branches,accepted,failures:0}));
