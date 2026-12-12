"use strict";

function ordinary(max=36){
const inf=-999;const B=Array.from({length:max+1},()=>Array(25).fill(inf)), C=B.map(r=>r.slice());for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;for(let r=1;r<25;r++){
const deficit=o-2*(r-1);if(o>=(r===1?6:r===2?8:r===3?10:r===4?11:12)&&deficit>=2&&!(deficit===2&&o<14)&&!(deficit===3&&o<13)&&!(deficit===4&&o<12)&&!(deficit===5&&o<11)){
const simple=r===1||r===2?1:r===3?2:r===5?3:Math.floor((2*r-2)/3);
const double=(r>=3&&o>=6&&B[o-6][r-2]>=0)?1+B[o-6][r-2]:inf;C[o][r]=Math.max(simple,double);}
if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];for(let i=1;i<r;i++)for(let v=6;v<=o-6;v++)if(C[v][i]>=0&&B[o-v][r-i]>=0)B[o][r]=Math.max(B[o][r],C[v][i]+B[o-v][r-i]);}}
return B;}
const B=ordinary(44);
const O=44,R=25;
const lit={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,53:15,56:16,57:16,60:17,64:18,67:19,68:19,71:20,72:20,75:21,76:21,82:23};
const mins={2:14,3:13,4:12,5:11};
function cell(t){
 let count=0,bad=[];
 function go(Orem,Brem,Srem,parts,lo,score){
  if(!Orem){if(!Brem&&!Srem){count++;if(score<23)bad.push([parts,score]);}return;}
  for(let b=Math.max(2,lo);b<=Brem;b++)for(let o=Math.max(2,b-2);o<=Orem;o++){
   if((o-b)%2)continue;
   const tree=o===b-2,r=1+(o-b)/2;
   if(tree&&t===3&&o<=3)continue;
   if(!tree&&(o<(mins[b]||6)||t===3&&o<=8||t===5&&o<=7))continue;
   if(mins[b]&&O-o>b-2&&O-o<mins[b])continue;
   for(let s=o%2;s<=Math.min(o,Srem);s+=2){
    if(s>(3*o+b)/2)continue;
    const n=(o+s)/2,m=(2*o+s-b)/2,a=4*n-m-1;
    if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4))||B[o][r]<0)continue;
    const f=tree?n:Math.max(n-Math.min(B[o][r],Math.floor((o-1+r)/5)),Math.ceil((a+1)/4),Math.ceil(5*a/19),lit[a]||0);
    go(Orem-o,Brem-b,Srem-s,[...parts,[o,b,s]],b,score+f);
   }
  }
 }
 go(O-t,3*t,R,[],2,0);
 return [t,count,bad];
}
const got=[3,5,7].map(cell), want=[
 [3,565,[[[[14,2,10],[27,7,15]],22],[[[15,3,9],[26,6,16]],22]]],
 [5,8958,[]],[7,52323,[]]
];
if(JSON.stringify(got)!==JSON.stringify(want))throw Error(JSON.stringify(got));
for(const x of got)console.log("cell",JSON.stringify(x));
const token=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3]];
for(let r=7;r<=22;r++)token.push([r,2*r,Math.floor((2*r-2)/3)]);
function bags(o,r,k,j=0,a=[],out=[]){if(!r){if(k<0)out.push(a);return out;}
for(let i=j;i<token.length;i++){let [b,v,f]=token[i];if(v<=o&&b<=r)bags(o-v,r-b,k-f,i,[...a,token[i]],out);}return out;}
for(const o of [26,27]){const x=bags(o,11,6);
if(JSON.stringify(x)!=="[[[1,6,1],[10,20,6]]]")throw Error(JSON.stringify(x));console.log("block",o,JSON.stringify(x));}
if(B[14][7]>4||B[15][7]>4)throw Error("small side costs");
