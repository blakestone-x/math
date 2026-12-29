// Execute with node
console.log((function(){
const fact=n=>{let a=1n;for(let j=2;j<=n;j++)a*=BigInt(j);return a};
let total=0, compatible=0, checks=0, covChecks=0;
for(let n=2;n<=5;n++){
 const C=Array(n+1).fill(0n); let leaves=0;
 function rec(mask,row,j,ok){if(row===n){leaves++;if(ok){C[j]++;compatible++;}return;}
 for(let a=0;a<2*n;a++)if(!(mask>>a&1))for(let b=a+1;b<2*n;b++)if(!(mask>>b&1)){
 let ea=a===2*row||a===2*row+1, eb=b===2*row||b===2*row+1;
 rec(mask|1<<a|1<<b,row+1,j+Number(ea&&eb),ok&&(ea===eb));}}
 rec(0,0,0,true); total+=leaves;
 if(BigInt(leaves)!==fact(2*n)/2n**BigInt(n))throw Error("candidate total");
 for(let j=0;j<=n;j++){let q=n-j, r=[1n];for(let i=0;i<q;i++){
 let s=Array(r.length+2).fill(0n);for(let k=0;k<r.length;k++){s[k]+=r[k];s[k+1]+=4n*r[k];s[k+2]+=2n*r[k]}r=s;}
 let ways=r.reduce((sum,v,k)=>sum+(-1n)**BigInt(k)*v*fact(2*q-k),0n);
 let val=fact(n)/fact(j)/fact(q)*ways/2n**BigInt(q);
 if(C[j]!==val)throw Error("count "+n+","+j);checks++;}
 // incidence kernel covariance exact on cycle quadrilateral vectors
 let edges=[];for(let a=0;a<2*n;a++)for(let b=a+1;b<2*n;b++)edges.push([a,b]);
 let den=BigInt((2*n-1)**2*(2*n-3)), p=BigInt((2*n-1)*(2*n-3)), p2=BigInt(2*n-1), pp=BigInt(2*n-3);
 for(let a=0;a<2*n;a++)for(let b=a+1;b<2*n;b++)for(let c=b+1;c<2*n;c++)for(let d=c+1;d<2*n;d++){
 let z=edges.map(([i,j])=> Number((i===a&&j===b)||(i===c&&j===d))-Number((i===a&&j===c)||(i===b&&j===d)));
 for(let k=0;k<edges.length;k++){
 let [u,v]=edges[k], s=0n;for(let l=0;l<edges.length;l++){let [x,y]=edges[l];let w=k===l?p-pp:([u,v].includes(x)||[u,v].includes(y))?-pp:p2-pp;s+=w*BigInt(z[l]);}
 if(s!==(p+p2)*BigInt(z[k]))throw Error("cov");covChecks++;
 }}
}
return {total,compatible,checks,covChecks};
})());
