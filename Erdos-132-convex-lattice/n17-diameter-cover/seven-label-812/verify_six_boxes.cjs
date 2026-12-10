// Exact outward dyadic interval arithmetic with integer endpoints.
'use strict';
const W=2**21, MAX=2**53-1;
function ck(a){if(!Number.isSafeInteger(a))throw Error("unsafe integer");return a}
function Z(x){return [ck(x*W),ck(x*W)]}
function add(a,b){return [ck(a[0]+b[0]),ck(a[1]+b[1])]}
function sub(a,b){return [ck(a[0]-b[1]),ck(a[1]-b[0])]}
function neg(a){return [-a[1],-a[0]]}
function mul(a,b){let vs=[ck(a[0]*b[0]),ck(a[0]*b[1]),ck(a[1]*b[0]),ck(a[1]*b[1])];return [Math.floor(Math.min(...vs)/W),Math.ceil(Math.max(...vs)/W)]}
function floorU(n,d){ // exact integer quotient certified by checking n-q*d and n-(q+1)*d
 let k=Math.floor(n/d);if(!(ck(k*d)<=n&&ck((k+1)*d)>n))throw Error("bad floor");return k}
function div(a,b){if(b[0]<=0)throw Error("not positive");return mul(a,[floorU(W*W,b[1]),-floorU(-W*W,b[0])])}
function sq(a){return [Math.floor(ck(a[0]*a[1])<=0?0:Math.min(ck(a[0]*a[0]),ck(a[1]*a[1]))/W), Math.ceil(Math.max(ck(a[0]*a[0]),ck(a[1]*a[1]))/W)]}
function hit(a,b){return a[0]<=b[1]&&b[0]<=a[1]}
const zero=Z(0),one=Z(1),two=Z(2),half=Z(0.5);
function delta(A,B){return add(sq(sub(A[0],B[0])),sq(sub(A[1],B[1])))}
function cis(t){let f=sq(t),b=add(one,f);return [div(sub(one,f),b),div(mul(two,t),b)]}
function complex(a,b){return [sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))]}
function n(a){return [neg(a[0]),neg(a[1])]}
function cadd(a,b){return [add(a[0],b[0]),add(a[1],b[1])]}
function analyze(L,R,B,T){
 if(R<=W/128 || T<=W/1024 || R<B || L+B>=3*W/8)return 0;
 L=Math.max(L,W/128);B=Math.max(B,W/1024);
 let z=cis([L,R]),w=cis([B,T]),p=[ [one,zero],[zero,zero],z ], step=z;
 for(let i=0;i<3;i++){step=n(complex(step,[w,z][i%2]));p.push(cadd(p[p.length-1],step))}
 let pal=[one,delta(p[0],p[2]),delta(p[1],p[3]),delta(p[0],p[3]),delta(p[0],p[4]),delta(p[1],p[5]),delta(p[0],p[5])]
 // All chain labels are non-diametral; the three-step value t is third overall.
 if(pal.slice(1).some(x=>x[0]>one[1]))return 0;
 if([1,2,4,5,6].some(i=>pal[i][0]>pal[3][1]&&!hit(pal[i],one)))return 0;
 let lo=pal.map(a=>a[0]).sort((a,b)=>a-b),hi=pal.map(a=>a[1]).sort((a,b)=>a-b);
 for(let [k,g] of [[1,3],[2,5],[3,7],[4,9],[5,12],[6,13]])if(lo[k]>g*g*hi[k-1])return 0;
 let min=Math.min(...pal.map(x=>x[0]));let sites=[];
 for(let a of pal)for(let b of pal)for(let c of pal){
  let tx=mul(half,sub(add(one,b),a)),ty=div(sub(mul(half,sub(add(one,b),c)),mul(z[0],tx)),z[1])
  if(!hit(add(sq(tx),sq(ty)),b))continue;
  let pt=[tx,ty];if(p.slice(3).some(v=>{let d=delta(pt,v);return !pal.some(q=>hit(q,d))}))continue;
  sites.push(pt);if(sites.length>80)return 7
 }
 if(sites.length<7)return 0;
 // Each selected point must have mutual squared distance at least min.
 let adj=sites.map((p,i)=>sites.map((q,j)=>j>i&&(()=>{let g=delta(p,q);return g[1]>=min&&(g[1]>W||pal.some(b=>hit(b,g)))})()))
 function rec(sel,can){if(sel>=7)return true;for(let i=0;i<can.length;i++){if(sel+can.length-i<7)break;let v=can[i];if(rec(sel+1,can.slice(i+1).filter(j=>adj[v][j])))return true}return false}
 return rec(0,sites.map((_,i)=>i))?7:0
}
function run(den,maxDepth,c0,c1){
 let nodes=0,un=0,deep=0,examples=[],layer={};
 function go(L,R,B,T,d){
  nodes++;if(!analyze(L,R,B,T))return;deep=Math.max(deep,d);layer[d]=(layer[d]||0)+1;
  if(d==maxDepth){un++;if(examples.length<3)examples.push([L/W,R/W,B/W,T/W]);return}
  let x=(L+R)/2,y=(B+T)/2;if(!Number.isInteger(x)||!Number.isInteger(y))throw Error('grid');
  go(L,x,B,y,d+1);go(x,R,B,y,d+1);go(L,x,y,T,d+1);go(x,R,y,T,d+1)
 }
 for(let i=c0;i<c1;i++)for(let j=0;j<=i;j++)go(i*W/den,(i+1)*W/den,j*W/den,(j+1)*W/den,0);
 return {nodes,un,deep,layer,examples}
}

let nodes=0,unresolved=0;
for(let i=0;i<12;i++){
 const ans=run(32,11,i,i+1); nodes+=ans.nodes;unresolved+=ans.un;
 console.log('strip',i,'nodes',ans.nodes,'unresolved',ans.un,'deepest undecided level',ans.deep,JSON.stringify(ans.layer));
}
if(nodes!==94526||unresolved!==0)throw Error("unexpected replay");
console.log('total nodes',nodes,'unresolved',unresolved);
