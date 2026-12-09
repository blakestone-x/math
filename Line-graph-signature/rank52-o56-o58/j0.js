"use strict";
// Integer ordinary shore/retained-unit tuples, indexed by increasing cut size.
// Permutations of equal cuts are retained; no ordinary host or marking census.
const lit={...{15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24},90:25,91:25};
const shore=[0,0,14,13,12,11];
function check(O,t) {
 const R=51-O/2,N=O-t,B=3*t,h=(O+R-t)/2,maxC=t<=1?1:Math.floor(3*t/2);
 const score=a=>Math.max(lit[a]||0,Math.ceil((a+1)/4),Math.ceil(5*a/19));
 if(!t) return [O,t,1,score(h+50)];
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
 [56,1,1,25],[56,3,6463,25],[56,5,103822,25],[56,7,878073,25],
 [58,0,1,25],[58,2,2470,25],[58,4,42679,25],[58,6,504629,25]
];
for(const [O,t,n,f] of expected){
 const row=check(O,t);
 if(row[2]!==n||row[3]!==f)throw Error(JSON.stringify(row));
 console.log(row.join(" "));
}
