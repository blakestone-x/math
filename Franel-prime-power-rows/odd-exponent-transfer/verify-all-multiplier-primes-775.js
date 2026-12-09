"use strict";
function ck(x,m){if(!x)throw Error(m);}
function prime(n){if(n<2)return false;for(let k=2;k*k<=n;k++)if(n%k===0)return false;return true;}
function left(L,H){for(let x=Math.floor(L)+1;x<H;x++)if(prime(x))return x;return 0;}
function val(n,l){let v=0;while(n){n=Math.floor(n/l);v+=n;}return v;}
function vp(n,l){let v=0;while(n%l===0n){n/=l;v++;}return v;}
function row(n,P){let x=1n, A=[x];for(let k=1;k<P;k++){x=x*BigInt(n+1-k)/BigInt(k);A.push(x);}return A;}
let first=0,half=0,tried=0,entries=0,blocks=0,miss=0;
for(let p=3;p<=47;p+=2)if(prime(p))for(let q=1,P=p;P<=500;q++,P*=p)for(let a=3;a<=30;a++){
 for(let mode=0;mode<2;mode++){
  if(mode&&a%2)continue;
  const l=mode?left((a-1)*P/2,a*P/2):left((a-1)*P,a*P),n=a*P-1;
  tried++;
  if(!l){
   if(a<=6)ck(mode&&(a===4&&P===5||a===6&&P===3),"small theorem interval missing");
   miss++;continue;
  }
  ck(l>p-1&&l*l>n&&l>a*P/p-1&&(mode||l>a-1),"prime conditions");
  if(mode)half++;else first++;
  const V=val(n,l);
  for(let i=0;i<a;i++){
   if(mode?i!==0:i===0||i===a-1){if(mode?i!==0:a%2===0)continue;}
   let signed=0;
   for(let k=0;k<P;k++){
    const j=i*P+k, v=V-val(j,l)-val(n-j,l);
    const w=mode?+(k>=a*P-2*l):+(j>=a*P-l&&j<l);
    ck(v===w,"valuation support");if(v)signed+=k%2?-1:1;entries++;
   }
   ck(signed===1,"signed noncancellation");blocks++;
  }
 }
}
for(const [a,p,l,expected,ratio] of [[4,5,3,"0,0,2,1,1",4],[6,3,17,"0,1,1",8]]){
 const A=row(a*p-1,p),v=A.map(n=>vp(n,BigInt(l)));
 ck(v.join()===expected&&A[p-1]===BigInt(ratio)*A[p-2],"exception support");
 // Ratio is 4 mod 5 or 2 mod 3; the Teichmuller unit is exactly -1.
 ck(ratio%p===p-1&&ratio!==-1&&(p-1)%l,"nontrivial principal ratio");
 console.log(JSON.stringify({a,p,l,valuations:v,ratio}));
}
console.log(JSON.stringify({tried,first,half,miss,blocks,entries,maxP:500,maxA:30,maxPBase:47}));
