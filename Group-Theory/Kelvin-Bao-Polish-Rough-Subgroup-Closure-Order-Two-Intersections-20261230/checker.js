
const cases=[];
function add(name,n,mul){cases.push({name,n,mul});}
for(let n=2;n<=16;n+=2)add("C"+n,n,(a,b)=>(a+b)%n);
function ab(mods){let n=mods.reduce((a,b)=>a*b,1);let name=mods.map(x=>"C"+x).join("x");add(name,n,(a,b)=>{let x=0,m=1;for(let k of mods){x+=((a%k+b%k)%k)*m;a=Math.floor(a/k);b=Math.floor(b/k);m*=k;}return x;});}
for(let a=2;a<=8;a++)for(let b=a;b<=8;b++)if(a*b<=16&&(a*b)%2===0)ab([a,b]);ab([2,2,2]);ab([2,2,4]);ab([2,2,2,2]);
for(let m=3;m<=8;m++)add("D"+(2*m),2*m,(a,b)=>{let s=Math.floor(a/m),t=Math.floor(b/m);return ((a%m+(s?-1:1)*(b%m)+m)%m)+m*((s+t)%2)});
for(let m=2;m<=4;m++)add("Dic"+(4*m),4*m,(a,b)=>{let n=2*m,s=Math.floor(a/n),t=Math.floor(b/n);return ((a%n+(s?-1:1)*(b%n)+m*s*t+n)%n)+n*((s+t)%2)});
let fixtures=0,subsets=0,roughs=0,pairs=0,positive=0,negative=0;
for(const {name,n,mul} of cases){
 const inv=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>j).find(j=>mul(i,j)===0&&mul(j,i)===0));
 for(let z=1;z<n;z++){
 if(mul(z,z)!==0||Array.from({length:n},(_,j)=>j).some(j=>mul(z,j)!==mul(j,z)))continue;
 fixtures++;
 const sat=Array.from({length:n},(_,i)=>(1<<i)|(1<<mul(i,z)));
 const orbits=[];for(let i=1;i<n;i++)if(i<=inv[i])orbits.push((1<<i)|(1<<inv[i]));
 const list=[],good=new Set();
 function isRough(mask){let S=0;for(let i=0;i<n;i++)if(mask>>i&1)S|=sat[i];for(let i=0;i<n;i++)if(mask>>i&1)for(let j=0;j<n;j++)if(mask>>j&1)if(!(S>>mul(i,j)&1))return false;return true;}
 for(let s=0;s<(1<<orbits.length);s++){let mask=1;for(let k=0;k<orbits.length;k++)if(s>>k&1)mask|=orbits[k];subsets++;if(isRough(mask)){list.push(mask);good.add(mask);roughs++;}}
 let ok=true;
 outer:for(let i=0;i<list.length;i++)for(let j=i;j<list.length;j++){pairs++;if(!good.has(list[i]&list[j])){ok=false;break outer;}}
 let expected=n<=6||name==="C8"||name==="Dic8";
 if(ok!==expected)throw Error(JSON.stringify({name,z,ok,expected}));
 if(ok)positive++;else negative++;
 }
}
console.log({groupFixtures:cases.length,kernelFixtures:fixtures,symmetricIdentitySubsets:subsets,roughSubgroups:roughs,intersectionPairsUntilFirstFailure:pairs,positive,negative});
