
const bit=(a,b)=>1<<(3*a+b), infl=(R,a,b)=>((R&(bit(a-1,b-1)|bit(a,b)))===0)||((R&(bit(a-1,b)|bit(a,b-1)))===0);
function count(p,t,R){let s=0;for(let i=0;i<p.length;i++)for(let j=i+1;j<p.length;j++){if((p[i]<p[j])!==t)continue;const lo=Math.min(p[i],p[j]),hi=Math.max(p[i],p[j]);let blocked=false;for(let k=0;k<p.length;k++)if(k!==i&&k!==j){const a=k<i?0:k<j?1:2,b=p[k]<lo?0:p[k]<hi?1:2;if(R&bit(a,b)){blocked=true;break;}}if(!blocked)s++;}return s;}
function* perms(a){if(!a.length){yield [];return;}for(const x of a)for(const p of perms(a.filter(y=>y!==x)))yield [x,...p];}
let checks=0,crossChecks=0;const classes=[];
for(const t of [true,false]){
 let q=0;let linear=[];
 for(let R=0;R<512;R++){
   const b1=t?1:2,b2=t?2:1;
   if(infl(R,1,b1)&&infl(R,2,b2)){
     q++;
     for(let n=2;n<=16;n++){
       const m=Math.floor(n/2);
       let a=Array.from({length:m},(_,i)=>i+(t?1:n-m+1)),b=Array.from({length:n-m},(_,i)=>i+(t?m+1:1));
       if(R&(bit(0,b1-1)|bit(1,b1)))a.reverse();
       if(R&(bit(1,b2-1)|bit(2,b2)))b.reverse();
       if(count([...a,...b],t,R)<m*(n-m))throw Error("cross lower");
       crossChecks++;
     }
   }else linear.push(R);
 }
 classes.push([q,linear.length]);
 for(let n=1;n<=7;n++)for(const p of perms(Array.from({length:n},(_,i)=>i+1)))for(const R of linear){
   if(count(p,t,R)>n-1)throw Error("linear upper");
   checks++;
 }
}
console.log(JSON.stringify({classes,checks,crossChecks}));

