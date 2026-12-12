"use strict";
// Integer ordinary shore/retained-unit tuples, indexed by increasing cut size.
// Permutations of equal cuts are retained; no ordinary host or marking census.
const inherited={...{15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24},90:25,91:25,93:26,94:26,95:26};

const literalBase=a=>Math.max(inherited[a]||0,Math.ceil((a+1)/4),Math.ceil(5*a/19));
'use strict';

// Kernel feedback caps for simple triangle-free subcubic graphs.
function four(max){
 const C=Array.from({length:max+1},()=>Array(30).fill(-999)),B=C.map(x=>x.slice());
 for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;
 for(let r=1;r<25;r++){const min=r===1?4:r===2?5:Math.max(6,2*(r-1));
 if(o>=min){const basic=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
 C[o][r]=Math.max(basic,(o>=4&&r>=3&&B[o-4][r-2]>=0)?1+B[o-4][r-2]:-999);}
 if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];
 for(let j=1;j<r;j++)for(let v=4;v<=o-4;v++)if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
 }}return {B,C};}

const {C}=four(26);
for(const [a,target,cutDeficits,forests] of [
 [48,14,[[3,44],[7,40],[11,36]],[15,14,14]],
 [63,18,[[3,59],[7,55],[11,51],[14,48]],[20,18,18,18]]
]) {
 const cuts=[],fs=[];
 for(let x=3;x<=a-x;x++)if(literalBase(x)+literalBase(a-x)<target)throw Error("bridge");
 for(let x=3;x<=a-1-x;x++){
  const y=a-1-x, f=literalBase(x),g=literalBase(y);
  if(f+g<target){
   cuts.push([x,y]);
   if(literalBase(x+2)<=f||literalBase(y+2)<=g||literalBase(x+2)+g<target||
      f+literalBase(y+2)<target||literalBase(x+2)+literalBase(y+2)-1<target)
    throw Error("cut");
  }
 }
 if(JSON.stringify(cuts)!==JSON.stringify(cutDeficits))throw Error("cut receipt");
 for(let n=Math.ceil((a+1)/3);n<=Math.floor(2*(a+1)/5);n++){
  const f=n-C[n][3*n-a];if(f<target)throw Error("subcubic");fs.push(f);
 }
 if(JSON.stringify(fs)!==JSON.stringify(forests))throw Error("subcubic receipt");
 console.log("factor "+a+" "+JSON.stringify(cuts)+" "+fs.join(","));
}
const lit={...inherited,48:14,63:18};
const shore=[0,0,14,13,12,11];
function check(O,t) {
 const R=53-O/2,N=O-t,B=3*t,h=(O+R-t)/2,maxC=t<=1?1:Math.floor(3*t/2);
 const score=a=>Math.max(lit[a]||0,Math.ceil((a+1)/4),Math.ceil(5*a/19));
 if(!t) return [O,t,1,"ordinary cotree"];
 const parts=Array.from({length:B+1},()=>[]);
 for(let b=2;b<=B;b++) for(let o=Math.max(2,b-2);o<=N;o++) {
  const r=1+(o-b)/2;
  if(!Number.isInteger(r)||r&&o<(shore[b]??6)||
     !r&&o<=3&&t<=3||r===1&&((t===3&&o<=8)||(t===4&&o<=7)||(o===6&&t<=5)))continue;
  for(let u=o%2;u<=Math.min(o,R);u+=2) {
   const n=(o+u)/2,m=(2*o+u-b)/2;
   if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
   const a=4*n-m-1;
   parts[b].push([o,u,score(a)]);
  }
 }
 const memo=new Map();
 function rec(o,b,u,low,left,n2) {
  if(!o)return !b&&!u?[1,0]:[0,Infinity];
  if(!left||b<low||u>o||b>o+2*left)return [0,Infinity];
  const key=[o,b,u,low,left,n2].join(",");
  if(memo.has(key))return memo.get(key);
  let count=0,min=Infinity;
  for(let p=low;p<=b;p++)for(const [v,s,f] of parts[p]) {
   if(v>o)break;
   if(s>u||u-s>o-v||b-p>o-v+2*(left-1)||o>v&&b-p<p||
      t===4&&v===2&&n2)continue;
   const [ways,pairs]=rec(o-v,b-p,u-s,p,left-1,t===4&&(n2||v===2)?1:0);
   count+=ways;min=Math.min(min,f+pairs);
  }
  const ans=[count,min];memo.set(key,ans);return ans;
 }
 return [O,t,...rec(N,B,R,2,maxC,0)];
}


const expected=[
 [54,0,1,"ordinary cotree"],[54,2,1567,26],[54,4,24655,26],[54,6,257199,26],[54,8,1423131,26],
 [56,1,1,26],[56,3,6821,26],[56,5,109097,26],[56,7,916388,26]
];
for(const [O,t,n,f] of expected){
 const row=check(O,t);
 if(row[2]!==n||row[3]!==f)throw Error(JSON.stringify(row));
 console.log(row.join(" "));
}
