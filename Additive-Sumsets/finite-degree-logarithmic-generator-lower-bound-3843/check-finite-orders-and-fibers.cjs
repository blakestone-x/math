"use strict";
function ok(c,msg){if(!c)throw Error(msg??'regression failed');}
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a;}
const phi=n=>Array.from({length:n},(_,i)=>i).filter(x=>gcd(x,n)===1).length;
const mod=(x,b)=>((x%b)+b)%b;
let congruenceClasses=0, degrees=0, curves=0, shortDirections=0, fibers=0;
for(let b=3;b<=90;b++){
 const ds=Array.from({length:b},(_,i)=>i+1).filter(g=>b%g===0);
 let normalized=0;
 for(const g of ds)normalized+=g*phi(g)*phi(b/g);
 let count=0;
 const test=[[1,0],[0,1],[1,1],[2,-1],[-2,3],[5,2]];
 const stats=test.map(()=>Array(b+1).fill(0));
 for(let x=0;x<b;x++)for(let y=0;y<b;y++)if(gcd(gcd(x,y),b)===1){
   count++;
   test.forEach(([a,c],i)=>stats[i][b/gcd(x*a+y*c,b)]++);
 }
 ok(normalized===count,'primitive count');
 const lcm=b; // clear denominators g in the weighted identity by b.
 let dsum=0;
 for(const g of ds){
   for(const stat of stats){ok(stat[g]===g*phi(g)*phi(b/g),'order fiber');congruenceClasses++;}
   dsum+=(lcm/g)*phi(g)*phi(b/g);
 }
 ok(dsum===count,'weighted mass');
 degrees++;
 if(b>35)continue;
 for(let x=1;x<b;x++)for(let y=x+1;y<b;y++)if(gcd(gcd(x,y),b)===1){
   curves++;
   const V0=[];
   const R=Math.floor(Math.sqrt(b));
   for(let a=0;a<=R;a++)for(let c=-R;c<=R;c++){
     if((a===0&&c<=0)||gcd(a,c)!==1)continue;
     const g=b/gcd(x*a+y*c,b), norm2=g*g*(a*a+c*c);
     if(norm2<b)V0.push([g*a,g*c]);
   }
   ok(V0.length<=1,'short direction uniqueness');
   if(!V0.length)continue;
   shortDirections++;
   const [a,c]=V0[0],g=gcd(a,c);
   let w=null;
   for(let j=-b;j<=b&&!w;j++)for(let k=-b;k<=b&&!w;k++)
      if(a*k-c*j===b&&mod(x*j+y*k,b)===0)w=[j,k];
   ok(w!==null,'unimodular basis search');
   const T=(j,k)=>{
      const z=-(x*j+y*k)/b;
      ok(Number.isInteger(z),'lift lifts integrally');return [-j-k-z,j,k,z];
   };
   const V=T(a,c), W=T(...w);
   if(V.some(t=>t===0))continue;
   const projected=[];
   for(let n=-b;n<=b;n++){
      const U=W.map((t,i)=>t+n*V[i]);
      const split=(s)=>{const signs=V.filter((t,i)=>s*U[i]>0);return signs.some(t=>t<0)&&signs.some(t=>t>0);};
      if(!split(1)||!split(-1))continue;
      const A=U.map(t=>Math.max(t,0)), B=U.map(t=>Math.max(-t,0));
      const H=A.reduce((s,t)=>s+t,0), S=x*A[1]+y*A[2]+b*A[3];
      const pts=[];
      for(let j=0;j<=H;j++)for(let k=0;k<=H-j;k++){
        const z=(S-x*j-y*k)/b;
        if(Number.isInteger(z)&&z>=0&&z<=H-j-k)pts.push([H-j-k-z,j,k,z].join(','));
      }
      ok(pts.sort().join(';')===[A.join(','),B.join(',')].sort().join(';'),'exact two-point fiber');
      projected.push(H+','+S);fibers++;
   }
   ok(new Set(projected).size===projected.length,'no repeated degree fiber in a curve');
 }
}
console.log({degrees,congruenceClasses,curves,shortDirections,fibers});
