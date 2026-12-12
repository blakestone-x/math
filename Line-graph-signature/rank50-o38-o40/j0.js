"use strict";
// Rank 50 O38/O40, d=t only: enumerate integer shores and matched unit totals.
// This script never generates an ambient graph, a marking, or a candidate matching.
const shore = [0,0,14,13,12,11];
const tok = [[1,6,1],[2,6,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3]];
for(let r=7;r<=20;r++) tok.push([r,2*r,Math.floor((2*r-2)/3)]);
const F=Array.from({length:41},()=>Array(21).fill(-Infinity));
for(let o=0;o<=40;o++){F[o][0]=0;for(let r=1;r<=20;r++)for(const [x,y,c] of tok)if(o>=y&&r>=x)F[o][r]=Math.max(F[o][r],F[o-y][r-x]+c);}
function ledger(O,t,k=0,single=false){
 const R=49-O/2, N=O-t-2*k, B=3*t+4*k, U=R;
 const parts=[];
 for(let o=1;o<=N;o++)for(let b=2;b<=Math.min(B,o+2);b++){
  const r0=(o-b)/2+1;
  if(!Number.isInteger(r0)||(!single&&o===1)||(t===3&&r0===0&&o<=3)||t===2&&k===1&&((r0===0&&o>=2&&o<=4)||(r0===1&&o<=8)))continue;
  if(r0&&o<(shore[b]??6))continue;
  const r=r0;
  if(!Number.isFinite(F[o][r]))continue;
  if(r===1&&((o===6&&t+2*k<=5)||(o===7&&t===3)))continue;
   for(let u=o%2;u<=Math.min(U,o);u+=2){
    const n=(o+u)/2,m=(2*o+u-b)/2;
    if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
    const a=4*n-m-1;
    const v=Math.max(n-Math.min(F[o][r],Math.floor((o-1+r)/5)),Math.ceil((a+1)/4),Math.ceil(5*a/19));
    parts.push({o,b,u,v,row:[o,b,r,u,v]});
   }
 }
 let count=0, bad=[];
 function rec(o,b,u,j,c,A){
  if(!o){
   if(single&&A.filter(x=>x[0]===1).length>1)return;
   if(t===4&&A.filter(x=>x[0]===2).length>1)return;
   if(!b&&!u){count++;if(c<24)bad.push([c,A]);}return;
  }
  if(A.length>=(k?Math.floor(B/2):t))return;
  for(let i=j;i<parts.length;i++){const p=parts[i];if(p.o>o)break;
   if(p.b<=b&&p.u<=u)rec(o-p.o,b-p.b,u-p.u,i,c+p.v,[...A,p.row]);
  }
 }
 rec(N,B,U,0,0,[]);
 return [O,t,count,bad];
}

const expected=[[38,2,112,4],[38,4,305,0],[38,6,964,0],[38,8,671,0],
                [40,3,131,0],[40,5,1596,0],[40,7,4401,0],[40,9,3873,0]];
for(const [O,t,N,B] of expected){
 const low=O===38&&t===2;
 const result=ledger(O,t,low?1:0,low), [,,n,bad]=result;
 if(n!==N||bad.length!==B)throw Error(JSON.stringify(result));
 for(const [c,rows] of bad){
  const x=rows.find(r=>r[0]===21||r[0]===33);
  if(!low||!x||c!==23||!rows.some(r=>r[0]===1))throw Error(JSON.stringify(result));
  const [o,b,r,u,v]=x, f=o===21?5:8;
  if((o===21&&(b!==3||r!==10))||(o===33&&(b!==7||r!==14))||
      (o+u)/2-f<=v)throw Error("ineffective ordinary repair "+JSON.stringify(result));
 }
 console.log(JSON.stringify(result));
}
function bags(o,r,c,i=0,A=[],out=[]){if(!r){if(c<0)out.push(A.join(","));return out;}for(let j=i;j<tok.length;j++){const z=tok[j];if(z[0]<=r&&z[1]<=o)bags(o-z[1],r-z[0],c-z[2],j,[...A,z[0]],out);}return out;}
const b=bags(33,14,8);
if(b.length!==1||b[0]!=="1,13")throw Error("unexpected block bag "+b);
console.log(JSON.stringify(["bag",33,14,8,b]));
