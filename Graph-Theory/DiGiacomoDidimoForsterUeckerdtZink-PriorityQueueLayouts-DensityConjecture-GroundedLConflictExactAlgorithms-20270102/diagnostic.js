"use strict";
const assert=require("node:assert/strict");
let seed=762173; function rnd(n){seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed%n}
function conflict(e,f){if(e.b>f.b)[e,f]=[f,e];return e.b<f.b&&f.a<e.b&&e.h>f.h}
function geom(e,f){if(e.b>f.b)[e,f]=[f,e];return e.b===f.b||(f.a<=e.b&&f.h<=e.h)}
function normalize(E,geometry=false){
  let end=[];for(let i=0;i<E.length;i++){end.push({i,v:E[i].a,left:true},{i,v:E[i].b,left:false})}
  end.sort((x,y)=>x.v-y.v||(x.left!==y.left?(geometry?(x.left?-1:1):(x.left?1:-1)):x.left?x.i-y.i:(geometry?-1:1)*(E[x.i].h-E[y.i].h)||x.i-y.i));
  const R=E.map(e=>({h:e.h,z:e.z,p:e.p}));
  end.forEach((e,j)=>R[e.i][e.left?"a":"b"]=j+1);
  let I=R.map((_,i)=>i).sort((i,j)=>R[i].h-R[j].h+(R[i].h===R[j].h?(geometry?-1:1)*(R[i].b-R[j].b):0));
  I.forEach((i,j)=>R[i].h=j+1);return R
}
function dp(E){
  const m=E.length,T=[null,...E.slice().sort((x,y)=>x.h-y.h)],M=new Map();
  function F(A,B,h){
    if(A>=B||h===0)return [1n,0];
    const key=A+","+B+","+h;if(M.has(key))return M.get(key);
    let ans=F(A,B,h-1),e=T[h];if(e.a>=A&&e.b<=B){
      const L=F(A,e.b-1,h-1), R=F(e.b+1,B,h-1);
      ans=[ans[0]+BigInt(e.z)*L[0]*R[0],Math.max(ans[1],e.p+L[1]+R[1])];
    }M.set(key,ans);return ans
  }return F(1,2*m,m)
}
function cutClique(E){
  let best=0,profit=0;for(let cut=0;cut<2*E.length;cut++){
    const C=E.filter(e=>e.a<=cut&&cut<e.b).sort((x,y)=>x.b-y.b);
    let D=[],P=[];for(let i=0;i<C.length;i++){
      D[i]=1; P[i]=C[i].p;for(let j=0;j<i;j++)if(C[j].h>C[i].h){D[i]=Math.max(D[i],1+D[j]);P[i]=Math.max(P[i],C[i].p+P[j])}
      best=Math.max(best,D[i]);profit=Math.max(profit,P[i]);
    }
  }return [best,profit]
}
function brute(E){
  let count=0n,profit=0,cl=0,cp=0;
  for(let s=0;s<1<<E.length;s++){
    const I=E.filter((_,i)=>(s>>i)&1);
    let independent=true,clique=true;for(let j=0;j<I.length;j++)for(let i=0;i<j;i++){if(conflict(I[i],I[j]))independent=false;else clique=false}
    if(independent){count+=I.reduce((z,e)=>z*BigInt(e.z),1n);profit=Math.max(profit,I.reduce((z,e)=>z+e.p,0))}
    if(clique){cl=Math.max(cl,I.length);cp=Math.max(cp,I.reduce((z,e)=>z+e.p,0))}
  }return [count,profit,cl,cp]
}
let pairTests=0,instances=0;
for(let geometry of [false,true])for(let rep=0;rep<500;rep++){
  let E=[],m=1+rnd(9),n=2+rnd(6),available=[];
  for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)available.push([a,b]);
  if(!geometry)m=Math.min(m,available.length);
  while(E.length<m){
    let a,b;if(geometry){a=rnd(n);b=rnd(n);if(a>b)[a,b]=[b,a]}else [a,b]=available.splice(rnd(available.length),1)[0];
    E.push({a,b,h:rnd(5),z:rnd(7)-3,p:rnd(15)-5})
  }
  let R=normalize(E,geometry);
  for(let i=0;i<m;i++){assert(R[i].a<R[i].b);for(let j=0;j<i;j++){pairTests++;assert.equal(conflict(R[i],R[j]),(geometry?geom:conflict)(E[i],E[j]))}}
  const b=brute(R);assert.deepEqual(dp(R),b.slice(0,2));assert.deepEqual(cutClique(R),b.slice(2));instances++;
}
let gridTests=0;
for(let r=1;r<=4;r++)for(let s=1;s<=4;s++)for(let mask=0;mask<1<<(r*s);mask++){
  let diag=Array(r+s-1).fill(0),count=0;for(let i=0;i<r;i++)for(let j=0;j<s;j++)if((mask>>(i*s+j))&1){diag[i+j]++;count++}
  let k=Math.max(...diag);assert(count<=k*(r+s-k));gridTests++;
}
let paletteTests=0,orderTests=0;
function permutations(I,act,p=[]){if(!I.length){act(p);return}for(let i=0;i<I.length;i++)permutations(I.slice(0,i).concat(I.slice(i+1)),act,p.concat(I[i]))}
for(let rep=0;rep<35;rep++){
  let n=6+rnd(2),E=[];for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)if(rep<3||rnd(5)>0)E.push({a,b,marks:0,h:0});
  let lists=Array.from({length:n},(_,v)=>E.filter(e=>e.a===v||e.b===v));
  let d=Math.min(...lists.map(x=>x.length));if(!d)continue;
  for(let v=0;v<n;v++){let L=lists[v].slice();for(let j=0;j<d;j++){let e=L.splice(rnd(L.length),1)[0];e.marks|=v===e.a?1:2}}
  let used=Array.from({length:n},()=>new Set()),mut=E.filter(e=>e.marks===3);
  function col(i){if(i===mut.length)return true;let e=mut[i];for(let c=1;c<=d+1;c++)if(!used[e.a].has(c)&&!used[e.b].has(c)){
    e.h=c;used[e.a].add(c);used[e.b].add(c);if(col(i+1))return true;used[e.a].delete(c);used[e.b].delete(c);e.h=0
  }return false}
  assert(col(0));
  for(let e of E)if(e.marks===1||e.marks===2){let v=e.marks===1?e.a:e.b;for(let c=1;c<=d+1;c++)if(!used[v].has(c)){e.h=c;used[v].add(c);break}assert(e.h)}
  for(let v=0;v<n;v++)assert.equal(used[v].size,d);
  permutations([...Array(n).keys()],p=>{
    let pos=p.map((_,v)=>p.indexOf(v)),k=Math.floor(d/5);if(!k)return;let r=2*k,C=0,diag=Array(r+d).fill(0);
    for(let v of p.slice(n-r))for(let e of lists[v]){
      let marked=e.a===v?(e.marks&1):(e.marks&2),u=e.a===v?e.b:e.a;
      if(marked&&pos[u]<n-r){C++;diag[pos[v]-(n-r)+e.h-1]++}
    }
    assert(C>=r*(d-r+1));assert(Math.max(...diag)>k);orderTests++;
  });paletteTests++;
}
console.log("PASS", {instances,pairTests,gridTests,paletteTests,orderTests});
