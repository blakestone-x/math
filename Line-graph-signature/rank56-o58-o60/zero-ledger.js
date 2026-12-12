"use strict";

function ordinary(max=36){
const inf=-999;const B=Array.from({length:max+1},()=>Array(34).fill(inf)), C=B.map(r=>r.slice());for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;for(let r=1;r<34;r++){
const deficit=o-2*(r-1);if(o>=(r===1?6:r===2?8:r===3?10:r===4?11:12)&&deficit>=2&&!(deficit===2&&o<14)&&!(deficit===3&&o<13)&&!(deficit===4&&o<12)&&!(deficit===5&&o<11)){
const simple=r===1||r===2?1:r===3?2:r===5?3:Math.floor((2*r-2)/3);
const double=(r>=3&&o>=6&&B[o-6][r-2]>=0)?1+B[o-6][r-2]:inf;C[o][r]=Math.max(simple,double);}
if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];for(let i=1;i<r;i++)for(let v=6;v<=o-6;v++)if(C[v][i]>=0&&B[o-v][r-i]>=0)B[o][r]=Math.max(B[o][r],C[v][i]+B[o-v][r-i]);}}
return B;}
const B=ordinary(60);

const lit={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,53:15,56:16,57:16,60:17,64:18,67:19,68:19,71:20,72:20,75:21,76:21,82:23,83:23,86:24,87:24,90:25,91:25};
const mins={2:14,3:13,4:12,5:11};
function cell(O,t){
 const R=55-O/2,memo=new Map(), rows=Array.from({length:3*t+1},()=>[]);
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
  if(score+evalp(Orem,Brem,Srem,lo)[1]>=27)return;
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
const f=b-(r%2?4:2);if(f>8+Math.max(0,D-need))continue;
P.push({o,r,b,f,cs});}
const bad=[];
function simple(A,X){const n=A.length,U=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)U.push([i,j]);const d=Array(n).fill(0),mask=Array(n).fill(0);function rec(i,left){if(!left){if(d.some((x,i)=>!x||x>A[i].b))return false;let S=1,prev=0;while(S!==prev){prev=S;for(let j=0;j<n;j++)if(S>>j&1)S|=mask[j];}return S===(1<<n)-1;}if(U.length-i<left)return false;const [u,v]=U[i];if(d[u]<A[u].b&&d[v]<A[v].b){d[u]++;d[v]++;mask[u]^=1<<v;mask[v]^=1<<u;if(rec(i+1,left-1))return true;mask[u]^=1<<v;mask[v]^=1<<u;d[u]--;d[v]--;}return rec(i+1,left);}return X>=n-1&&rec(0,X);}
function go(o,ds,f,lo,A){if(!o){const X=(ds-D)/2;if(A.length>=2&&f<=D-need&&X>=A.length-1+Number(bridgeless)&&Number.isInteger(X)&&simple(A,X))bad.push({X,A});return;}
for(let i=lo;i<P.length;i++){const x=P[i];if(x.o>o)break;go(o-x.o,ds+x.b,f+x.f,i,[...A,x]);}}
go(N,0,0,0,[]);const plain=bad.map(({X,A})=>[X,A.map(({o,r,b})=>[o,r,b])]);

return plain;
}



const cases=[[58,2],[58,4],[58,6],[58,8],[60,1],[60,3],[60,5],[60,7]];
const all=cases.map(x=>cell(...x));
const memo=new Map(), count=[],res=[];
function ordinaryCost(O,o,b,r){
 const k=[O,o,b].join();if(memo.has(k))return memo.get(k);
 let xi=r%2,w=[];
 for(let p=xi+2;p<=Math.min(r,Math.floor(o/6));p+=2){
  const a=obstructions(O,o,b,2*(p+1),false);
  if(!a.length)break;xi=p;w=a;
 }
 const z=[(r+xi)/2,w];memo.set(k,z);return z;
}
for(const [O,t,n,bad] of all){
 let fail=0;
 for(const [P] of bad){
  const values=P.map(([o,b,s])=>{
   const r=1+(o-b)/2,n=(o+s)/2,m=(2*o+s-b)/2,a=4*n-m-1;
   if(!r)return n;
   return Math.max(n-Math.min(B[o][r],Math.floor((o-1+r)/5),ordinaryCost(O,o,b,r)[0]),Math.ceil((a+1)/4),Math.ceil(5*a/19),lit[a]||0);
  });
  const total=values.reduce((u,v)=>u+v,0);
  if(total<27){if(total!==26)throw Error("not exactly one below target");fail++;
    res.push([O,t,P,P.map(([o,b])=>memo.get([O,o,b].join())?.[1]||[])]);
  }
 }
 count.push([O,t,n,bad.length,fail]);
}
const extras=[];
for(const row of [[58,58,0,6,false],[60,23,3,6,false],[60,26,2,6,false],[60,27,3,6,false],[60,30,2,6,false],[60,31,3,6,false]]){
 extras.push([row,obstructions(...row)]);
}

const expected=[[[58,2,2248,15,6],[58,4,43119,3,0],[58,6,524871,5,0],[58,8,3331750,0,0],[60,1,1,1,1],[60,3,10672,1,0],[60,5,198146,1,0],[60,7,1915770,0,0]],[[58,2,[[26,2,12],[30,4,14]],[[],[[1,[[12,5,4],[18,9,2]]],[1,[[14,7,2],[16,7,4]]],[1,[[15,7,3],[15,7,3]]]]]],[58,2,[[28,2,16],[28,4,10]],[[[1,[[14,7,2],[14,7,2]]]],[]]],[58,2,[[30,2,12],[26,4,14]],[[],[[1,[[12,5,4],[14,7,2]]]]]],[58,2,[[27,3,11],[29,3,15]],[[],[[1,[[14,7,2],[15,7,3]]]]]],[58,2,[[29,3,15],[27,3,11]],[[[1,[[14,7,2],[15,7,3]]]],[]]],[58,2,[[56,6,26]],[[[3,[[6,1,6],[14,7,2],[14,7,2],[22,11,2]]],[3,[[6,1,6],[14,7,2],[18,9,2],[18,9,2]]],[3,[[10,3,6],[14,7,2],[14,7,2],[18,9,2]]],[3,[[12,5,4],[12,5,4],[14,7,2],[18,9,2]]],[3,[[12,5,4],[14,7,2],[14,7,2],[16,7,4]]],[3,[[12,5,4],[14,7,2],[15,7,3],[15,7,3]]],[3,[[13,5,5],[14,7,2],[14,7,2],[15,7,3]]],[3,[[14,5,6],[14,7,2],[14,7,2],[14,7,2]]]]]],[60,1,[[59,3,25]],[[[4,[[12,5,4],[14,7,2],[14,7,2],[19,9,3]]],[4,[[12,5,4],[14,7,2],[15,7,3],[18,9,2]]],[4,[[13,5,5],[14,7,2],[14,7,2],[18,9,2]]],[4,[[14,7,2],[14,7,2],[14,7,2],[17,7,5]]],[4,[[14,7,2],[14,7,2],[15,7,3],[16,7,4]]],[2,[[14,7,2],[14,7,2],[31,15,3]]],[4,[[14,7,2],[15,7,3],[15,7,3],[15,7,3]]],[2,[[14,7,2],[15,7,3],[30,15,2]]],[2,[[14,7,2],[18,9,2],[27,13,3]]],[2,[[14,7,2],[19,9,3],[26,13,2]]],[2,[[14,7,2],[22,11,2],[23,11,3]]],[2,[[15,7,3],[18,9,2],[26,13,2]]],[2,[[15,7,3],[22,11,2],[22,11,2]]],[2,[[18,9,2],[18,9,2],[23,11,3]]],[2,[[18,9,2],[19,9,3],[22,11,2]]]]]]],[[[58,58,0,6,false],[[5,[[14,7,2],[14,7,2],[15,7,3],[15,7,3]]],[3,[[14,7,2],[14,7,2],[30,15,2]]],[3,[[14,7,2],[18,9,2],[26,13,2]]],[3,[[14,7,2],[22,11,2],[22,11,2]]],[3,[[18,9,2],[18,9,2],[22,11,2]]]]],[[60,23,3,6,false],[]],[[60,26,2,6,false],[]],[[60,27,3,6,false],[]],[[60,30,2,6,false],[]],[[60,31,3,6,false],[]]]];
const got=[count,res,extras];
if(JSON.stringify(got)!==JSON.stringify(expected))throw Error("unexpected cases");
for(const row of count)console.log("cell",JSON.stringify(row));
for(const row of res)console.log("repair",JSON.stringify(row));
for(const row of extras)console.log("cotree",JSON.stringify(row));
