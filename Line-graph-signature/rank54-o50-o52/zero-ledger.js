"use strict";

function ordinary(max=36){
const inf=-999;const B=Array.from({length:max+1},()=>Array(31).fill(inf)), C=B.map(r=>r.slice());for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;for(let r=1;r<31;r++){
const deficit=o-2*(r-1);if(o>=(r===1?6:r===2?8:r===3?10:r===4?11:12)&&deficit>=2&&!(deficit===2&&o<14)&&!(deficit===3&&o<13)&&!(deficit===4&&o<12)&&!(deficit===5&&o<11)){
const simple=r===1||r===2?1:r===3?2:r===5?3:Math.floor((2*r-2)/3);
const double=(r>=3&&o>=6&&B[o-6][r-2]>=0)?1+B[o-6][r-2]:inf;C[o][r]=Math.max(simple,double);}
if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];for(let i=1;i<r;i++)for(let v=6;v<=o-6;v++)if(C[v][i]>=0&&B[o-v][r-i]>=0)B[o][r]=Math.max(B[o][r],C[v][i]+B[o-v][r-i]);}}
return B;}
const B=ordinary(54);

const lit={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,53:15,56:16,57:16,60:17,64:18,67:19,68:19,71:20,72:20,75:21,76:21,82:23,83:23,86:24,87:24,90:25,91:25};
const mins={2:14,3:13,4:12,5:11};
function cell(O,t){
 const R=53-O/2,memo=new Map(), rows=Array.from({length:3*t+1},()=>[]);
 for(let b=2;b<=3*t;b++)for(let o=Math.max(2,b-2);o<=O-t;o++){
  if((o-b)%2)continue;
  const tree=o===b-2,r=1+(o-b)/2;
  if(tree&&(t===2&&o<=2||t===3&&o<=3))continue;
  if(!tree&&(o<(mins[b]||6)||t===3&&o<=8||[4,5].includes(t)&&o<=7))continue;
  if(mins[b]&&O-o>b-2&&O-o<mins[b])continue;
  for(let s=o%2;s<=Math.min(o,R);s+=2){
   if(o===14&&b===2&&s>8)continue;
   const n=(o+s)/2,m=(2*o+s-b)/2,a=4*n-m-1;
   if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4))||B[o][r]<0)continue;
   const f=tree?n:Math.max(n-Math.min(B[o][r],Math.floor((o-1+r)/5)),Math.ceil((a+1)/4),Math.ceil(5*a/19),lit[a]||0);
   if(!Number.isFinite(f))throw Error([O,t,o,b,s,n,m,r]);
   rows[b].push([o,b,s,f]);
  }
 }
 function evalp(Orem,Brem,Srem,lo){
  if(!Orem)return !Brem&&!Srem?[1,0]:[0,Infinity];
  if(Brem<lo||Srem>Orem)return [0,Infinity];
  const key=[Orem,Brem,Srem,lo].join(), prev=memo.get(key);if(prev)return prev;
  let count=0,min=Infinity;
  for(let b=lo;b<=Brem;b++)for(const [o,,s,f] of rows[b]){
   if(o>Orem)break;if(s>Srem)continue;
   const [c,a]=evalp(Orem-o,Brem-b,Srem-s,b);count+=c;min=Math.min(min,a+f);
  }
  const z=[count,min];memo.set(key,z);return z;
 }
 const bad=[];
 function find(Orem,Brem,Srem,lo,parts,score){
  if(score+evalp(Orem,Brem,Srem,lo)[1]>=26)return;
  if(!Orem){bad.push([parts,score]);return;}
  for(let b=lo;b<=Brem;b++)for(const [o,,s,f] of rows[b]){
   if(o>Orem)break;if(s>Srem)continue;
   find(Orem-o,Brem-b,Srem-s,b,[...parts,[o,b,s]],score+f);
  }
 }
 const [count,min]=evalp(O-t,3*t,R,2);find(O-t,3*t,R,2,[],0);
 return [O,t,count,bad];
}

function obstructions(O,N,D,need,bridgeless){
const M={2:14,3:13,4:12,5:11},P=[];
for(let o=1;o<N;o++)for(let r=0;r<=Math.floor((o+2)/2);r++){const b=o+2-2*r;if(b<2||!(r%2))continue;
const cs=[];for(let c=o%2?3:2;c<=b;c+=2){
if(r>0&&o<(M[c]||6))continue;
if(c<=5&&O-o>c-2&&O-o<M[c])continue;


cs.push(c);
}
if(!cs.length)continue;
const f=b-(r%2?4:2);if(f>6+Math.max(0,D-need))continue;
P.push({o,r,b,f,cs});}
const bad=[];
function simple(A,X){const n=A.length,U=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)U.push([i,j]);const d=Array(n).fill(0),mask=Array(n).fill(0);function rec(i,left){if(!left){if(d.some((x,i)=>!x||x>A[i].b))return false;let S=1,prev=0;while(S!==prev){prev=S;for(let j=0;j<n;j++)if(S>>j&1)S|=mask[j];}return S===(1<<n)-1;}if(U.length-i<left)return false;const [u,v]=U[i];if(d[u]<A[u].b&&d[v]<A[v].b){d[u]++;d[v]++;mask[u]^=1<<v;mask[v]^=1<<u;if(rec(i+1,left-1))return true;mask[u]^=1<<v;mask[v]^=1<<u;d[u]--;d[v]--;}return rec(i+1,left);}return X>=n-1&&rec(0,X);}
function go(o,ds,f,lo,A){if(!o){const X=(ds-D)/2;if(A.length>=2&&f<=D-need&&X>=A.length-1+Number(bridgeless)&&Number.isInteger(X)&&simple(A,X))bad.push({X,A});return;}
for(let i=lo;i<P.length;i++){const x=P[i];if(x.o>o)break;go(o-x.o,ds+x.b,f+x.f,i,[...A,x]);}}
go(N,0,0,0,[]);const plain=bad.map(({X,A})=>[X,A.map(({o,r,b})=>[o,r,b])]);

return plain;
}


const all=[[50,2],[50,4],[50,6],[50,8],[52,1],[52,3],[52,5],[52,7],[52,9]].map(z=>cell(...z));
const cc=new Map(), cnt=new Map(), unresolved=[];
function maxCost(O,o,b,r){
 const k=[O,o,b].join();if(cc.has(k))return cc.get(k);
 let xi=r%2, witnesses=[];
 for(let p=xi+2;p<=Math.min(r,Math.floor(o/6));p+=2){
  const z=obstructions(O,o,b,2*(p+1),false);
  if(!z.length)break;
  xi=p;witnesses=z;
 }
 const result=[(r+xi)/2,witnesses];cc.set(k,result);return result;
}
for(const [O,t,count,bad] of all){
 let left=0;
 for(const [P,raw] of bad){
  const scores=P.map(([o,b,s])=>{
   const r=1+(o-b)/2,n=(o+s)/2,m=(2*o+s-b)/2,a=4*n-m-1;
   if(!r)return n;
   const f=Math.max(n-Math.min(B[o][r],Math.floor((o-1+r)/5),maxCost(O,o,b,r)[0]),Math.ceil((a+1)/4),Math.ceil(5*a/19),lit[a]||0);
   if(!Number.isFinite(f))throw Error("bad score");return f;
  });
  const sum=scores.reduce((a,b)=>a+b,0);
  if(sum<26){if(sum!==25)throw Error(JSON.stringify([O,t,P,sum]));left++;unresolved.push([O,t,P,scores]);}
 }
 cnt.set([O,t].join(),[count,bad.length,left]);
}
const canonical=new Map();
for(const [O,t,P,z] of unresolved){
 const Q=P.map(([o,b])=>[o,b]).sort((a,b)=>a[0]-b[0]||a[1]-b[1]);
 const k=JSON.stringify([O,t,Q]);canonical.set(k,(canonical.get(k)||0)+1);
}
const targets=[];
for(const [O,t,Q] of [[50,2,[[48,6]]],[50,2,[[18,2],[30,4]]],[50,2,[[22,2],[26,4]]],[50,2,[[20,4],[28,2]]],[50,2,[[16,4],[32,2]]],[50,2,[[12,4],[36,2]]],[50,2,[[15,3],[33,3]]],[50,2,[[19,3],[29,3]]],[52,1,[[51,3]]],[52,3,[[21,7],[28,2]]],[52,3,[[15,3],[34,6]]],[52,3,[[20,6],[29,3]]]]) {
 const k=JSON.stringify([O,t,Q]);if(!canonical.has(k))throw Error("unlisted shape:"+k);
 const target=[];
 for(const [o,b] of Q){const [,w]=cc.get([O,o,b].join())||[0,[]];if(w.length)target.push([o,b,w]);}
 targets.push([O,t,Q,canonical.get(k),target]);
}
if(canonical.size!==targets.length)throw Error("unexpected shapes");

const wantCounts=[["50,2",[476,42,19]],["50,4",[10206,28,0]],["50,6",[89661,3,0]],["50,8",[437588,0,0]],["52,1",[1,1,1]],["52,3",[3331,15,3]],["52,5",[44298,1,0]],["52,7",[344916,0,0]],["52,9",[1383855,0,0]]];
const wantTargets=[[50,2,[[48,6]],1,[[48,6,[[3,[[6,1,6],[14,7,2],[14,7,2],[14,7,2]]]]]]],[50,2,[[18,2],[30,4]],2,[[30,4,[[1,[[12,5,4],[18,9,2]]],[1,[[14,7,2],[16,7,4]]],[1,[[15,7,3],[15,7,3]]]]]]],[50,2,[[22,2],[26,4]],2,[[26,4,[[1,[[12,5,4],[14,7,2]]]]]]],[50,2,[[20,4],[28,2]],2,[[28,2,[[1,[[14,7,2],[14,7,2]]]]]]],[50,2,[[16,4],[32,2]],2,[[32,2,[[1,[[14,7,2],[18,9,2]]]]]]],[50,2,[[12,4],[36,2]],2,[[36,2,[[1,[[14,7,2],[22,11,2]]],[1,[[18,9,2],[18,9,2]]]]]]],[50,2,[[15,3],[33,3]],4,[[33,3,[[1,[[14,7,2],[19,9,3]]],[1,[[15,7,3],[18,9,2]]]]]]],[50,2,[[19,3],[29,3]],4,[[29,3,[[1,[[14,7,2],[15,7,3]]]]]]],[52,1,[[51,3]],1,[[51,3,[[2,[[14,7,2],[14,7,2],[23,11,3]]],[2,[[14,7,2],[15,7,3],[22,11,2]]],[2,[[14,7,2],[18,9,2],[19,9,3]]],[2,[[15,7,3],[18,9,2],[18,9,2]]]]]]],[52,3,[[21,7],[28,2]],1,[[21,7,[[1,[[6,1,6],[15,7,3]]],[1,[[7,1,7],[14,7,2]]]]],[28,2,[[1,[[14,7,2],[14,7,2]]]]]]],[52,3,[[15,3],[34,6]],1,[[34,6,[[2,[[6,1,6],[14,7,2],[14,7,2]]]]]]],[52,3,[[20,6],[29,3]],1,[[20,6,[[1,[[6,1,6],[14,7,2]]]]],[29,3,[[1,[[14,7,2],[15,7,3]]]]]]]];
if(JSON.stringify([...cnt])!==JSON.stringify(wantCounts))throw Error("wrong ledger counts");
if(JSON.stringify(targets)!==JSON.stringify(wantTargets))throw Error("wrong cotree profiles");
for(const row of cnt)console.log("cell",JSON.stringify(row));
for(const row of targets)console.log("repair",JSON.stringify(row));
