// Exact integer diagnostics, no floating computations.
function check(){
let out=[];
for(const p of [3,5,7,11]) {
 const P=[];for(let i=0;i<p;i++)for(let j=0;j<p;j++)P.push([i,j]);
 const N=P.length,m=(p-1)/2;
 const mod=x=>(x%p+p)%p;
 const C=a=>{a=mod(a);return a===0?m:a-(p+1)/2};
 const area=(a,b,c)=>mod((P[b][0]-P[a][0])*(P[c][1]-P[a][1])-(P[b][1]-P[a][1])*(P[c][0]-P[a][0]));
 const t=(a,b,c)=>C(area(a,b,c));
 let counts={p,triples:0,glueTwoRoots:0,glueOneRoot:0,glueThree:0,rootSquare:0,scaledLineSquare:0,affineRules:0};
 let S=P.map((x,i)=>x[1]==0?i:-1).filter(i=>i>=0);
 function req(x,msg){if(!x)throw Error(p+" "+msg)}
 for(let a=1;a<N;a++)for(let b=1;b<N;b++)for(let c=1;c<N;c++){
 let s=t(a,b,c)-t(0,b,c)-t(a,0,c)-t(a,b,0)+t(0,0,c)+t(0,b,0)+t(a,0,0)-t(0,0,0);req(s%p===0,"root triple");counts.triples++;
 }
 for(let a=1;a<N;a++)for(let b=1;b<N;b++){
 let s=S.reduce((s,c)=>s+t(a,b,c)-t(0,b,c)-t(a,0,c)+t(0,0,c),0)-p*m*((a===b?1:0)+1);req(s%p===0,"root root glue");counts.glueTwoRoots++;
 }
 for(let a=1;a<N;a++){
 let s=0;for(const b of S)for(const c of S)s+=t(a,b,c)-t(0,b,c);s-=2*p*m*((S.includes(a)?1:0)-1);req(s%p===0,"root glue glue");counts.glueOneRoot++;
 }
 let s=m*p*(p-1)*(p-2);req(s%p===0,"glue triple");counts.glueThree++;
 for(let a=0;a<N;a++)for(let b=a+1;b<N;b++)for(let c=0;c<N;c++){
 let v=t(a,a,c)+t(b,b,c)-t(a,b,c)-t(b,a,c);
 let expected=area(a,b,c)===0?0:p;
 req(v===expected,"root square");counts.rootSquare++;
 }
 for(let c=0;c<N;c++){
 let s=0;for(const a of S)for(const b of S)s+=t(a,b,c);
 req(s===(S.includes(c)?p*p*m:0),"line square raw");counts.scaledLineSquare++;
 }
 if(p<=5)for(let q=0;q<p**p;q++){
 let f=[],a=q;for(let i=0;i<p;i++){f.push(a%p);a=Math.floor(a/p)}
 let yes=true;for(let a=1;a<p;a++)for(let b=0;b<p;b++)if(mod(f[mod(a+b)]-f[a]-f[b]+f[0])!==0)yes=false;
 let affine=f.every((v,a)=>mod(v-f[0]-a*(f[1]-f[0]))===0);
 req(yes===affine,"coefficient classification");counts.affineRules++;
 }
 out.push(counts);
}
return out;
}
const result=check();console.log(JSON.stringify(result));
