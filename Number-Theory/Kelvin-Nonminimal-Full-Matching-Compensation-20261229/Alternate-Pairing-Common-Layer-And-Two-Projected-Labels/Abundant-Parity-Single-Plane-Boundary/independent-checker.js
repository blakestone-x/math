'use strict';
let tuples=0,baseFibers=0,boundaryCases=0,covered=0,weightCases=0,invariantCases=0;
const mod=(x,m)=>(x%m+m)%m;
for(let d=15;d<=250;d++)for(let s=1;s<=3;s++)for(let a=1;a<=3;a++)for(let b=1;b<=3;b++){weightCases++;if(mod(a+b-s-1,d)===0&&a+b!==s+1)throw Error('weight wrap')}
for(let d=2;d<=1000;d++)for(let n1=2;n1<=8;n1++)if(8%n1===0){let n2=8/n1;if(n2>1&&n2%n1===0&&(2*d)%n2===0){invariantCases++;if(n1!==2||n2!==4||d%2)throw Error('rank factor')}}
for(let c=6;c<=12;c+=2){let d=c/2;for(let m=2;m<=4;m++)if(c%m===0)for(let b0=0;b0<m;b0++)if(d*b0%m===0){
let add=(a,b)=>[mod(a[0]+b[0],c),a[1]^b[1],mod(a[2]+b[2],m)],enc=a=>a[0]+c*(a[1]+4*a[2]),par=a=>(a[0]%2)*4+a[1];
for(let z0=0;z0<m;z0++)for(let z1=0;z1<m;z1++)for(let z2=0;z2<m;z2++){let zs=[z0,z1,z2,mod(1+2*b0-z0-z1-z2,m)],es=zs.map(z=>mod(2*z-b0,m)),bad=false;for(let I=0;I<16;I++){let v=0;for(let i=0;i<4;i++)if(I>>i&1)v+=es[i];if(mod(v,m)===1){bad=true;break}}if(bad)continue;tuples++;
let A=zs.map((z,i)=>[1,i,z]),U=[],fib=Array.from({length:4*c},()=>new Set());for(let I=0;I<16;I++){let q=[0,0,0];for(let i=0;i<4;i++)if(I>>i&1)q=add(q,A[i]);for(let j=0;j<=d-2;j++){let r=add(q,[2*j,0,j*b0]);U.push(r);fib[r[0]+c*r[1]].add(r[2])}}
for(let x=0;x<c;x++)for(let w=0;w<4;w++){let incomplete=(w===0&&x%2===0&&(x===2||x===c-2))||(x%2===1&&(x===1||x===c-1))||(x%2===0&&w!==0&&x===0);if(!incomplete&&fib[x+c*w].size<2)throw Error('base fiber');if(!incomplete)baseFibers++}
let Uplus=[];for(let q of U)for(let j=0;j<=m-2;j++)Uplus.push(add(q,[0,0,j]));let vs=[];for(let w=1;w<4;w++)for(let z=0;z<m;z++)vs.push([0,w,z]);for(let i=0;i<4;i++)vs.push([c-1,i,mod(1-zs[i],m)]);
for(let v of vs){boundaryCases++;let S=new Set();for(let q of Uplus){S.add(enc(q));S.add(enc(add(q,v)))}for(let x=0;x<c;x++)for(let w=0;w<4;w++)for(let z=0;z<m;z++){let q=[x,w,z];if(par(q)===0||par(q)===par(v)){covered++;if(!S.has(enc(q)))throw Error('boundary coverage')}}}
}
}}
console.log(JSON.stringify({tuples,baseFibers,boundaryCases,covered,weightCases,invariantCases}));