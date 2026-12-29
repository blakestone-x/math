"use strict";
const phi={1:[-1,1],2:[1,1],3:[1,1,1],5:[1,1,1,1,1],6:[1,-1,1],10:[1,-1,1,-1,1],12:[1,0,-1,0,1]};
const gcd=(x,y)=>{while(y){let z=x%y;x=y;y=z}return x};
const powers=Array.from({length:144},(_,n)=>{let v=1,a=[];for(let i=0;i<=5;i++){a.push(v);v*=n}return a});
let tested=0,half=0,rootChecks=0,derivatives=0,directRootSteps=0,maxRemoved=0,minN=1,minD=1;
function zero(r,ex,c,order){let v=Array(r).fill(0);for(let i=0;i<6;i++)v[ex[i]%r]+=c[i]*powers[ex[i]][order];let f=phi[r],g=f.length-1;for(let j=r-1;j>=g;j--){let x=v[j];if(x!==0)for(let i=0;i<=g;i++)v[j-g+i]-=x*f[i];}return v.every(x=>x===0)}
for(let d=37;d<=143;d++)for(let j=1;2*j<d;j++)for(let k=j+1;2*k<d;k++){
 if(gcd(gcd(d,j),k)!==1)continue;
 let ex=[0,j,k,d-k,d-j,d],N=2*d;
 for(let e of [-1,1])for(let sig of [-1,1]){
  if(e===-1&&2*(j+k)===d){half+=8;continue}
  let distinct=0;for(let t=e===1?1:0;t<N;t+=2){directRootSteps++;if(t*(j+k)%N===(sig===1?0:d)||t*(k-j)%N===(sig===1?d:0))distinct++}
  let minor=[1,2,3,6].filter(r=>N%r===0&&(-e===1?d%r===0:d%r===r/2));
  let major=[3,5,6,10,12].filter(r=>N%r===0&&(e===1?d%r===0:d%r===r/2));
  for(let a of [-5,-4,-3,-2,2,3,4,5]){let b=sig*a,c=[e,e*a,e*b,b,a,1],removed=distinct;
    for(let r of minor){rootChecks++;if(zero(r,ex,c,0)){let o=1;for(;o<=5;o++){derivatives++;if(!zero(r,ex,c,o))break;}if(o>5)throw Error("multiplicity");removed+=(o-1)*(phi[r].length-1);}}
    if(a%2===0)for(let r of major){rootChecks++;if(zero(r,ex,c,0))removed+=phi[r].length-1;}
    let h=d-removed;if(2*h<d)throw Error(JSON.stringify({d,j,k,e,a,b,h}));if(h*minD<minN*d){minN=h;minD=d}maxRemoved=Math.max(maxRemoved,removed);tested++;
  }
 }
}
let g=gcd(minN,minD);
console.log(JSON.stringify({tested,half,directRootSteps,rootChecks,derivatives,maxRemoved,minRetained:[minN/g,minD/g]}));
