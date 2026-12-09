"use strict";
const ck=(v,m)=>{if(!v)throw Error(m)};
const lam=i=>i%2===0?(i%4===0?1:-1):lam((i-1)/2);
const b=i=>(lam(i+1)+lam(i+2))/2;
function alphabet(H,p,q){
 const out=new Set();
 for(let a=1;a<=H;a++)if(a%p)for(let d=p;a+d<=H;d+=p)if(d%(p*p)&&d%q){
  const e=[Math.abs(a-d),a,a+d].sort((x,y)=>x-y);
  ck(e.every(Boolean)&&new Set(e).size===3,"distinct signed classes");
  out.add(e.join(","));
 }
 return [...out].map(x=>x.split(",").map(Number));
}
for(const H of [7,8,9]){
 const ev=alphabet(H,3,7),od=alphabet(H,7,3),hist={};
 for(const x of ev)for(const y of od){
  const size=2*new Set([...x,...y]).size;hist[size]=(hist[size]??0)+1;
 }
 const min=Math.min(...Object.keys(hist).map(Number));
 ck(min==={7:Infinity,8:10,9:8}[H],"sharp family");
 const eight=[...new Set(ev.flatMap(x=>od.map(y=>[...new Set([...x,...y])].sort((a,b)=>a-b))).filter(z=>z.length===4).map(z=>z.join(",")))].sort();
 if(H===9)ck(eight.join(";")==="1,2,5,9;2,5,8,9","all optimal eight-letter alphabets");
 console.log(JSON.stringify({H,even:ev.length,odd:od.length,hist,eight}));
}
function det(A){
 let sign=1n,prev=1n,n=A.length;
 for(let i=0;i<n-1;i++){
   let r=i;while(r<n&&!A[r][i])r++;
   if(r===n)return 0n;
   if(r!==i){[A[r],A[i]]=[A[i],A[r]];sign=-sign;}
   const d=A[i][i];
   for(let r=i+1;r<n;r++){
     for(let c=i+1;c<n;c++){
       const numer=d*A[r][c]-A[r][i]*A[i][c];
       ck(numer%prev===0n,"exact Bareiss division");A[r][c]=numer/prev;
     }
     A[r][i]=0n;
   }
   prev=d;
 }
 return sign*A[n-1][n-1];
}
for(const [A,B,C,D,want] of [[-2,-3,-2,-7,'1,2,5,9'],[-1,-3,-1,-7,'1,2,4,6,8'],[5,3,-2,-7,'2,5,8,9']]){
 const X=j=>{const t=Math.floor(j/2);return (t%2?-1:1)*(j%2?C+D*b(t):A+B*b(t));};
 const absolute=[...new Set(Array.from({length:256},(_,i)=>Math.abs(X(i))))].sort((a,b)=>a-b);
 ck(absolute.join(",")===want,"absolute alphabet");
 ck(new Set(Array.from({length:256},(_,i)=>X(i))).size===2*absolute.length,"signed alphabet");
 let checks=0,lift3=0,lift7=0;
 for(let h=0;h<200;h++)for(let n=1;n<=24;n++){
  const d=det(Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>BigInt(X(h+i+j)))));
  const p=h%2?7n:3n;
  ck(d%(p*p)!==0n,"nonzero at prime square");
  if(d%p===0n){if(h%2)lift7++;else lift3++;}
  checks++;
 }
 console.log(JSON.stringify({coefficients:[A,B,C,D],absolute,checks,lift3,lift7}));
}
