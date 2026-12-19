"use strict";
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a), mod=(a,b)=>(a%b+b)%b;
const ok=(q,s)=>{if(!q)throw Error(s)};
let lifts=0,zeroSlices=0,projected=0,axis=0;
for(let b=13;b<=55;b+=2)for(let p=1;p<b-2;p++)for(let q=p+1;q<b-1;q+=2)for(let r=q+1;r<b;r+=5){
 if(gcd(b,gcd(p,gcd(q,r)))!==1)continue;
 const W=[0,p,q,r,b];
 for(let k=0;k<4;k++){
  const near=W[k+1]-W[k];if(near*10> b)continue;
  for(const i of [k,k+1])for(let j=0;j<5;j++)if(j!==k&&j!==k+1&&Math.abs(W[j]-W[i])*3>=b){
   const z=[k+k+1-i,...[0,1,2,3,4].filter(h=>h!==i&&h!==j&&h!==k&&h!==k+1)];
   const C=z.map(h=>W[h]-W[i]);const n=Math.abs(W[j]-W[i]);
   ok(gcd(n,gcd(C[0],gcd(C[1],C[2])))===1,"primitive projection");
   for(let x=-2;x<=2;x++)for(let y=-2;y<=2;y++)for(let v=-2;v<=2;v++){
    const A=C[0]*x+C[1]*y+C[2]*v;if(A%n!==0)continue;
    const u=Array(5).fill(0);
    [u[z[0]],u[z[1]],u[z[2]]]=[x,y,v];
    u[j]=-A/(W[j]-W[i]);u[i]=-x-y-v-u[j];
    ok(u.reduce((a,e)=>a+e,0)===0&&u.reduce((a,e,h)=>a+e*W[h],0)===0,"integer relation");lifts++;
   }
   for(let e=1;e<=near;e++)if(n%e===0&&C[0]%e===0){ok((n/e)*near>=n,"zero slice margin");zeroSlices++;}
  }
 }
}
for(let m=1;m<=30;m++)for(let a=-12;a<=12;a++)if(a)for(let b=-18;b<=18;b++)if(gcd(m,gcd(a,b))===1){
 const e=gcd(a,m), x=m/e,z=-a/e;ok(a*x+m*z===0&&x>0,"axis");axis++;
 for(let x=0;x<=7;x++)for(let y=0;y<=7;y++)if((a*x+b*y)%m===0){const z=-(a*x+b*y)/m;ok(a*x+b*y+m*z===0&&x>=0&&y>=0,"mixed lift");projected++;}
}
console.log({lifts,zeroSlices,projected,axis});