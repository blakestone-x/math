'use strict';
const A=(x)=>{if(!x)throw Error('assert')};
let seed=123564;const rng=n=>((seed=Math.imul(seed,1664525)+1013904223|0)>>>8)%n;
const gc=(a,b)=>b?gc(b,a%b):a<0n?-a:a;
const R=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);const g=gc(a,b)*(b<0n?-1n:1n);return [a/g,b/g];};
const plus=([a,b],[c,d])=>R(a*d+b*c,b*d),times=([a,b],[c,d])=>R(a*c,b*d),div=([a,b],[c,d])=>R(a*d,b*c),neg=([a,b])=>[-a,b];
function solve(C,E){
 const m=C.length,B=C.map(r=>[...r.map(x=>R(x)),R(2*E,m)]);
 for(let i=0;i<m;i++){let j=i;while(j<m&&!B[j][i][0])j++;if(j===m)return null;
  [B[i],B[j]]=[B[j],B[i]];let x=B[i][i];for(let k=i;k<=m;k++)B[i][k]=div(B[i][k],x);
  for(let j=0;j<m;j++)if(i!==j&&B[j][i][0]){const t=B[j][i];for(let k=i;k<=m;k++)B[j][k]=plus(B[j][k],neg(times(t,B[i][k])));}
 }
 return B.map(r=>r[m]);
}
function trial(m,L,weights,tree){
 const k=L%2?1:2,P=L-k*m;
 const E=weights.reduce((x,y)=>x+y,0),W=Math.max(...weights.filter((w,i)=>i<m-1||i>P)),C=Array.from({length:m},()=>Array(m).fill(0));A(E>=k*W*m);
 const cc=Array.from({length:m},()=>Array(m+1).fill(0));
 for(let j=0;j<m;j++)for(let o=0;o<2;o++){
  const refl=(k===2||tree?.parallel||tree?.centralRaw)&&o===1;
  const z=refl?m-1-j:j,s=[0];for(let i=0;i<m;i++){if(i===z)for(let u=0;u<P/2;u++)s.push(i+1,i);s.push(i+1);}
  if(k===2)for(let i=m-1;i>=0;i--)s.push(i);
  if(refl)for(let i=0;i<s.length;i++)s[i]=m-s[i];
  A(s.length===L+1&&weights.length===L);
  const row=Array(m).fill(0);for(let i=0;i<L;i++){const e=Math.min(s[i],s[i+1]);A(Math.abs(s[i]-s[i+1])===1);row[e]+=weights[i];}
  A(row.reduce((x,y)=>x+y,0)===E&&row.every((x,i)=>i===j||x<=k*W));
  for(let i=0;i<m;i++)C[i][j]+=row[i];
  if(tree){
   const f=tree.bags.map(([e,side])=>s[e+side]);const deg=Array(f.length).fill(0),load=Array(m).fill(0),charge=Array(m+1).fill(0);
   for(const [a,b]of tree.edges){A(Math.abs(f[a]-f[b])===1);deg[a]++;deg[b]++;load[Math.min(f[a],f[b])]++;}
   for(let i=0;i<f.length;i++)charge[f[i]]+=deg[i]-2;
   A(load.every((x,i)=>x===row[i]));for(let i=0;i<=m;i++){cc[j][i]+=charge[i];if(!tree.centralRaw)A(charge[i]===(tree.parallel?-2*Number(i===s.at(-1)):-Number(i===s[0])-Number(i===s.at(-1))));}maps++;
  }
 }
 if(tree)for(const vec of cc)A(vec.every((x,i)=>x===(i===0||i===m?-2:0)));
 const q=solve(C,E);A(q&&q.every(x=>x[0]>=0n));const total=q.reduce(plus,R(0));A(total[0]===total[1]);
 for(let i=0;i<m;i++){const tot=C[i].reduce((a,c,j)=>plus(a,times(R(c),q[j])),R(0)),goal=R(2*E,m);A(tot[0]===goal[0]&&tot[1]===goal[1]);}
 mixtures++;
}
let maps=0,mixtures=0;
for(let m=3;m<=21;m+=2)for(let it=0;it<14;it++){
 const L=(it%2?6:5)*m,weights=Array(L).fill(1).map(_=>1+rng(3)),P=L-(L%2?1:2)*m;
 for(let i=m-1;i<=P;i++)if(rng(4)===0)weights[i]+=5+rng(3*m);
 if(weights.reduce((x,y)=>x+y,0)<(L%2?1:2)*3*m)throw Error('size');trial(m,L,weights,null);
}
for(let m=3;m<=17;m+=2)for(let it=0;it<7;it++){
 const L=(it%2?8:7)*m,P=L-(L%2?1:2)*m;
 const bags=[],edges=[],weights=Array(L).fill(1);let last=-1;
 function add(e,side,parent){const id=bags.length;bags.push([e,side]);if(parent>=0)edges.push([parent,id]);return id}
 for(let e=0;e<L;e++){
   if(e===0)last=add(0,0,-1);
   let v=add(e,1,last);
   if(e>0&&e<L-2&&e%6===2){
    // Begin two-vertex packet on the next edge. Both roots are re-indexed to it.
    const w=add(e+1,1,v);bags[v]=[e+1,0];const t=e+1>=m-1&&e+1<=P?1+rng(3):1;
    for(let r=0;r<t;r++){add(e+1,1,v);add(e+1,0,w);}weights[e+1]+=2*t;
    e++;v=w;
   }else if(e<L-1&&e%6===4){ // degree-two stem with an even pendant branch, singleton
    bags[v]=[e+1,0];const u=add(e+1,1,v);add(e+1,0,u);weights[e+1]+=2;
   }
   last=v;
 }
 trial(m,L,weights,{bags,edges});
}
for(let m=3;m<=29;m+=2)for(let it=0;it<8;it++){
 const L=(it%2?8:7)*m, bags=[[0,0]],edges=[],weights=Array(L).fill(2);
 function add(e,side,parent){const id=bags.length;bags.push([e,side]);edges.push([parent,id]);return id}
 for(let arm=0;arm<2;arm++){let last=0;for(let e=0;e<L;e++){
   const v=add(e,1,last);
   if(e>0&&e<L-1&&e%9===2){
    bags[v]=[e+1,0];
    const x=add(e+1,1,v);weights[e+1]++;
    if(arm===1){add(e+1,0,x);add(e+1,0,x);weights[e+1]+=2;}
   }
   last=v;
 }}
 trial(m,L,weights,{bags,edges,parallel:true});
}
for(let m=3;m<=25;m+=2)for(let it=0;it<6;it++){
 const L=(it%2?8:7)*m,P=L-(L%2?1:2)*m,bags=[[0,0]],edges=[],weights=Array(L).fill(1);
 function add(e,side,parent){const id=bags.length;bags.push([e,side]);edges.push([parent,id]);return id}
 let last=0;for(let e=0;e<L;e++){
   const v=add(e,1,last);
   if(e>0&&e<L-1&&e%2===0&&e+1>=m-1&&e+1<=P){
    bags[v]=[e+1,0];
    for(let n=0;n<1+e%5;n++){add(e+1,1,v);weights[e+1]++;}
   }
   last=v;
 }
 trial(m,L,weights,{bags,edges,centralRaw:true});
}
console.log({mixtures,maps});
