"use strict";
// Exact Number integer arithmetic at these bounds; run with Node.js.
const S=350,N=Math.floor(S**3/45), H=11*N+S;
function scan(){
 const count=Array(16).fill(0), best=Array(16).fill(null);
 return {scan(n,row){
   row.sort((a,b)=>a-b);
   for(let i=0;i+2<row.length;i++)for(let j=i+2;j<row.length;j++){
     const w=row[j]-row[i];if(w>S)break;
     const q=j-i+1;if(q>=count.length)throw Error("increase result range");
     count[q]++;
     if(!best[q]||w<best[q].width)best[q]={width:w,hits:0};
     if(w===best[q].width)Object.assign(best[q],{hits:best[q].hits+1,n,shifts:Array.from(row.slice(i,j+1))});
   }
 }, count,best};
}
function factorReplay(){
 const spf=new Int32Array(N+1), res=scan();
 for(let p=2;p<=N;p++)if(!spf[p])for(let i=p;i<=N;i+=p)if(!spf[i])spf[i]=p;
 for(let n=1;n<=N;n++){
   let m=n, factors=[];
   while(m>1){
     let p=spf[m],k=0;
     do{m/=p;k++;}while(m%p===0);
     factors.push([p,2*k]);
   }
   let row=[];
   function walk(i,d){
     if(i===factors.length){
       const e=n*n/d;
       if((d+e)%2===0&&e-d>2*n)row.push((e-d)/2-n);
       return;
     }
     const [p,k]=factors[i];
     for(let j=0;j<=k&&d<n;j++,d*=p)walk(i+1,d);
   }
   walk(0,1);
   if(row.length>=3)res.scan(n,row);
 }
 return res;
}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a;}
function primitiveChoices(visit){
 for(let u=2;u*u+1<=H;u++)for(let v=(u%2)+1;v<u&&u*u+v*v<=H;v+=2){
   if(gcd(u,v)!==1)continue;
   let a=u*u-v*v,b=2*u*v, h=u*u+v*v;
   if(a>b)[a,b]=[b,a];
   let top=Math.min(Math.floor(N/a),Math.floor(H/h));
   if(b>11*a)top=Math.min(top,Math.floor(S/(b-11*a)));
   for(let t=1;t<=top;t++)visit(t*a,t*(b-a));
 }
}
function euclidReplay(){
 const counts=new Int32Array(N+1);
 primitiveChoices(n=>counts[n]++);
 const starts=new Int32Array(N+2);
 for(let n=1;n<=N;n++)starts[n+1]=starts[n]+counts[n];
 const rows=new Int32Array(starts[N+1]), cursors=starts.slice();
 primitiveChoices((n,k)=>{rows[cursors[n]++]=k;});
 const res=scan();
 for(let n=1;n<=N;n++)if(counts[n]>=3)res.scan(n,rows.slice(starts[n],starts[n+1]));
 return res;
}
const A=factorReplay(), B=euclidReplay();
if(JSON.stringify(A.count)!==JSON.stringify(B.count)||JSON.stringify(A.best)!==JSON.stringify(B.best))
 throw Error("independent enumerations disagree");
console.log("PASS: two complete integer enumerations; width cap "+S+", index cap "+N+".");
for(let q=3;q<A.count.length;q++)if(A.count[q]){
 const v=A.best[q];
 console.log(q+": windows="+A.count[q]+" minimum="+v.width+" witnesses="+v.hits+" n="+v.n+" shifts="+v.shifts.join(","));
}
console.log("Windows of size at least 10: "+A.count.slice(10).reduce((a,b)=>a+b,0));
