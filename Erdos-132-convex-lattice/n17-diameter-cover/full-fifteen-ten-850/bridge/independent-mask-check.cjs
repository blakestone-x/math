'use strict';
const h=15, E=Array.from({length:30},(_,i)=>[i%15,(i%15+(i<15?6:7))%15]);
const between=(x,a,b)=>(x-a+h)%h>0&&(x-a+h)%h<(b-a+h)%h;
const compatible=([a,b],[c,d])=>a===c||a===d||b===c||b===d||between(c,a,b)!==between(d,a,b);
const masks=E.map(e=>E.reduce((m,f,i)=>compatible(e,f)?m|1<<i:m,0));
const unit=Array.from({length:15},(_,i)=>(1<<(15+i))|(1<<(15+(i+14)%15)));
const bitIndex=p=>31-Math.clz32(p&-p);
const count=m=>{let n=0;while(m){m&=m-1;n++;}return n;};
const full=(1<<30)-1,short=(1<<15)-1;
let total=0,cyclic=0;
function record(m){
 let parent=Array.from({length:h},(_,i)=>i);
 function root(i){while(parent[i]!==i)i=parent[i];return i;}
 total++;
 for(let p=m;p;p&=p-1){const [a,b]=E[bitIndex(p)],x=root(a),y=root(b);
  if(x===y){cyclic++;return;}
  parent[x]=y;
 }
}
function extend(m,allowed,k){
 if(!k){record(m);return;}
 while(count(allowed)>=k){const i=bitIndex(allowed),bit=1<<i;allowed^=bit;extend(m|bit,allowed&masks[i],k-1);}
}
for(let s=0;s<=short;s++){
 let needed=s,allowed=full;
 for(let p=s;p;p&=p-1){const i=bitIndex(p);needed|=unit[i];allowed&=masks[i];}
 let k=10-count(needed);
 if(k<0||(needed&allowed)!==needed)continue;
 for(let p=needed&~short;p;p&=p-1)allowed&=masks[bitIndex(p)];
 if((needed&allowed)!==needed)continue;
 extend(needed,allowed&~short&~needed,k);
}
if(cyclic||total!==32538)throw Error('non-forest or empty enumeration');
console.log('labelled allowed ten-edge masks:',total,'cyclic masks:',cyclic);
