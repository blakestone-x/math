'use strict';const ok=(z,s)=>{if(!z)throw Error(s)};
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
let profiles=0,tests=0;for(const Y of [16,32,64])for(let d=1;d<=2*Y;d++)for(let u=Math.ceil(3*d/2);u<=Math.floor(8*d/5);u++){
 if(gcd(u,d)!==1)continue;let mlist=[];for(let m=2;m<=4*Y;m++){const g=gcd(u,m),n=d*m/g;if(n<=2*Y&&m*m>Y)mlist.push([m,g,n])}
 if(mlist.length>1)profiles++;for(let j=1;j<mlist.length;j++)for(let i=0;i<j;i++){const [s,gs,ns]=mlist[i],[t,gt,nt]=mlist[j];
 ok((t-s)*u>=gs*gt&&gs*2*Y>=d*s&&gt*2*Y>=d*t,'gcd slope separation');tests++}}
ok(8n*11n**5n<90n*7n**5n,'alpha^5/90 < 1/8');
console.log('rational profiles with multiple slopes:',profiles);console.log('exact pairs passing gcd separation:',tests);
console.log('(11/7)^5/90 < 1/8:',8n*11n**5n<90n*7n**5n);