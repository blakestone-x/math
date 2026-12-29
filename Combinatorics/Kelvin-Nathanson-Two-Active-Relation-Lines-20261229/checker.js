// Exact safe-integer exhaustive normalized four-set check, h=2..8.
const gcd=(a,b)=>{a=Math.abs(a);b=Math.abs(b);while(b){let t=a%b;a=b;b=t}return a};
const gcda=x=>x.reduce(gcd,0);
let fixtures=0,two=0,boundary=0,allPairs=0,suff=0;
for(let h=2;h<=8;h++){
 let U=[];for(let a=0;a<=h;a++)for(let b=0;b<=h-a;b++)for(let c=0;c<=h-a-b;c++)U.push([a,b,c,h-a-b-c]);
 let seen=new Set(),tcount=0,bcount=0;
 const M=t=>(t+3)*(t+2)*(t+1)/6;
 for(let D=3;D<=h*h;D++)for(let a=1;a<D-1;a++)for(let b=a+1;b<D;b++){
   if(gcda([a,b,D])!==1)continue;fixtures++;let fibers=new Map();for(let u of U){let z=a*u[1]+b*u[2]+D*u[3],f=fibers.get(z);if(f)f.push(u);else fibers.set(z,[u])}
   let lines=new Map();outer:for(let f of fibers.values())for(let i=0;i<f.length;i++)for(let j=i+1;j<f.length;j++){let z=f[i].map((x,k)=>x-f[j][k]),g=gcda(z);z=z.map(x=>x/g);if(z.find(x=>x!==0)<0)z=z.map(x=>-x);lines.set(z.join(','),z);if(lines.size>2)break outer}
   if(lines.size!==2)continue;two++;tcount++;let uv=[...lines.values()],pq=uv.map(z=>z.reduce((s,x)=>s+Math.max(0,x),0)).sort((x,y)=>x-y),[p,q]=pq;
   if(U.length-fibers.size!==M(h-p)+M(h-q)||p+q<h+2)throw Error("formula");
   let minors=[];for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)minors.push(uv[0][i]*uv[1][j]-uv[0][j]*uv[1][i]);if(gcda(minors)!==1)throw Error("index");
   if(p+q===h+2){boundary++;bcount++;if(gcd(p-1,q)!==1&&gcd(p,q-1)!==1)throw Error("boundary")}
   seen.add(p+","+q);
 }
 for(let p=2;p<=h;p++)for(let q=p;q<=h;q++){allPairs++;let g=gcd(p-1,q)===1||gcd(p,q-1)===1;let hit=seen.has(p+","+q);if(p+q===h+2&&hit!==g)throw Error("boundary iff missing");if(p+q>=h+2&&g){suff++;if(!hit)throw Error("suff missing")}}
 console.log({h,tcount,bcount,pairs:seen.size})
}
console.log({fixtures,two,boundary,allPairs,suff});
if(fixtures!==59653||two!==8238||boundary!==60||allPairs!==84||suff!==44)throw Error("counts");
