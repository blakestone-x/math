// Node.js, dependency-free exact integer combinatorial certificate.
const n=5, pop=x=>x.toString(2).replace(/0/g,'').length;
let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
let B=[];for(let a=1;a<32;a++)for(let b=a+1;b<32;b++)if(!(a&b)&&pop(a)<=2&&pop(b)<=2){
 let mask=0;E.forEach(([i,j],k)=>{if(((a>>i&1)&&(b>>j&1))||((a>>j&1)&&(b>>i&1)))mask|=1<<k});
 B.push({a,b,mask,verts:a|b});
}
let by=E.map((_,i)=>B.filter(b=>b.mask>>i&1));
let states=0,partitions=0,feasible=0,angular=0,tests=0,types={};
const profile=c=>c.map(({a,b})=>[pop(a),pop(b)].sort().join('')).sort().join(',');
function signs(c,all=false){
 let h=c.length,ans=[],found=false;
 function perm(o,left){if(found&&!all)return;if(!left){
   for(let s=0;s<1<<h;s++){tests++;let ok=true;
     for(let i=0;i<n;i++){
       let x=o.filter(k=>c[k].verts>>i&1).map(k=>((c[k].a>>i&1)?0:1)^(s>>k&1));
       if(x.length===3&&(x[0]!==x[2]||x[0]===x[1])){ok=false;break}
     }
     if(ok){ans.push([o,s]);found=true;if(!all)return;}
   }return;}
   for(let j=0;j<h;j++)if(left>>j&1)perm([...o,j],left^(1<<j));
 }perm([], (1<<h)-1);return ans;
}
function go(left,c,d){states++;if(!left){
 partitions++;
 let supp=d.map((_,i)=>c.map((x,k)=>x.verts>>i&1?k:-1).filter(k=>k>=0).join(','));
 if(d.some((x,i)=>x===3&&d.some((y,j)=>j<i&&y===3&&supp[j]===supp[i])))return;
 feasible++;
 let p=profile(c);types[p]??=[0,0];types[p][0]++;
 if(signs(c).length){angular++;types[p][1]++;}
 return;
}
let k=31-Math.clz32(left&-left);for(let x of by[k])if((x.mask&left)===x.mask){
 let d2=d.map((v,i)=>v+(x.verts>>i&1));if(d2.some(v=>v>3))continue;
 go(left^x.mask,[...c,x],d2);
}}
go((1<<E.length)-1,[],Array(n).fill(0));
if(states!==2327||partitions!==399||feasible!==294||angular!==60||tests!==845065)throw Error('counts');
let expected={'11,11,11,11,12,22':[60,60],'11,11,12,12,22':[150,0],'12,12,12,22':[60,0],'12,12,12,12,12':[24,0]};
for(let p in expected)if(String(types[p])!==String(expected[p]))throw Error('profile');
let c=[[1,2],[1,4],[1,24],[10,20],[2,8],[4,16]].map(([a,b])=>({a,b,verts:a|b}));
let all=new Set(signs(c,true).map(([o,s])=>o.join(',')+'|'+s));
let orbit=new Set,queue=[[[0,3,1,5,2,4],13]];
while(queue.length){let [o,s]=queue.pop(),id=o.join(',')+'|'+s;if(orbit.has(id))continue;orbit.add(id);
 queue.push([[...o.slice(1),o[0]],s^(1<<o[0])],[[...o].reverse(),s],[o,s^63]);
}
if(all.size!==24||orbit.size!==24||[...orbit].some(x=>!all.has(x)))throw Error('angular orbit');
console.log(JSON.stringify({states,partitions,feasible,angular,types,initialAngularTests:845065,representativeOrders:all.size,allAngularTests:tests}));
