// Direct cell-monotonicity replay; run node check-c0.js [max_n], default 8.
const limit = Number(process.argv[2] ?? 8);
if (!Number.isInteger(limit) || limit < 0 || limit > 9) throw Error("Size must be from 0 through 9.");
const fib=[0,1]; for(let j=2;j<=2*limit+2;j++) fib[j]=fib[j-1]+fib[j-2];
function binom(n,k){if(n<k||n<0)return 0;let x=1;for(let j=1;j<=k;j++)x=x*(n-j+1)/j;return x;}
function A(n){let x=0;for(let j=0;j<=n;j++)x+=2**(n-j)*binom(2*j,j);return x;}
function R(n){return n<0?0:(3**(n+1)-1)/2;}
for(let n=0;n<=limit;n++){
 const p=Array.from({length:n},(_,i)=>i+1), g=new Uint8Array((n+1)**2);
 let V=0,H=0,L=0,Q=0,N=0,D=0,U=0;
 function walk(k){
  if(k<n){for(let j=k;j<n;j++){[p[k],p[j]]=[p[j],p[k]];walk(k+1);[p[k],p[j]]=[p[j],p[k]];}return;}
  const rows=[];
  let v=0,h=0,l=0,q=0;
  for(let x=0;x<=n;x++){
   let lo=n+1,hi=-1;
   for(let y=0;y<=n;y++){
    const m=x*(n+1)+y, last=[0,0,0,0]; let good=true;
    for(let i=0;i<n;i++){
     const b=2*(p[i]>y)+(i>=x), a=last[b];
     if(a && a<p[i]){good=false;break;} last[b]=p[i];
    }
    g[m]=+good;
    if(!good)continue;
    lo=Math.min(lo,y);hi=y;v++;
    if(x&&g[m-n-1])h++;
    if(y&&g[m-1])l++;
    if(x&&y&&g[m-n-1]&&g[m-1]&&g[m-n-2])q++;
   }
   if(hi>=0){
    for(let y=lo;y<=hi;y++)if(!g[x*(n+1)+y])throw Error("Non-interval fiber");
    rows.push({x,lo,hi});
   }
  }
  let d=0,u=0;
  for(let i=1;i<rows.length;i++){
   const a=rows[i-1],b=rows[i];
   if(a.x+1<b.x)u++;
   else if(Math.max(a.lo,b.lo)>Math.min(a.hi,b.hi))d++;
  }
  if(u>1||(u&&d)||v-h-l+q!==+!!v+d+u)throw Error("Wrong cut defect for "+p);
  V+=v;H+=h;L+=l;Q+=q;N+=+!!v;D+=d;U+=u;
 }
 walk(0);
 const eh=2*R(n-1);
 let sumT=0; for(let k=0;k<=n-2;k++) sumT+=fib[2*k+2];
 const eq=n+2*sumT, ed=A(n-1)-2*fib[2*n]+n;
 let eu=binom(n+1,6); for(let j=0;j<=n-4;j++)eu+=(j+1)*2**j*binom(n-j-1,3);
 const expected=[A(n)-2*eh+eq-ed-eu,A(n),eh,eh,eq,ed,eu];
 const got=[N,V,H,L,Q,D,U];
 if(got.join()!==expected.join())throw Error(JSON.stringify({n,got,expected}));
 console.log([n,...got].join(","));
}
