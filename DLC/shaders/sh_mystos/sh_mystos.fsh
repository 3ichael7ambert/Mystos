varying vec2 pt;
uniform vec4 u_vale;
float grain(vec2 x){vec3 z=fract(x.xyx*vec3(.188,.097,.143));z+=dot(z,z.yzx+33.33);return fract((z.x+z.y)*z.z);}
void main(){
 vec2 p=pt-vec2(640.,365.);
 float t=u_vale.x;
 float w=sin(.023*p.x+.011*p.y+t)*cos(.032*p.y+sin(.017*p.x)-t*.67);
 float h=sin(.057*p.y+w*3.+t*.8)*.6+sin(.093*p.x+1.9*w-t*.65)*.4;
 float edge=length(p/vec2(614.,294.))+.019*w+.009*h;
 float wave=abs(sin(length(pt-u_vale.zw)*.085-t*4.));
 vec3 a=vec3(.054,.085,.18),b=vec3(.27,.17,.38);
 if(u_vale.y>.5){a=vec3(.018,.095,.164);b=vec3(.06,.38,.38);}
 if(u_vale.y>1.5){a=vec3(.105,.035,.128);b=vec3(.42,.14,.26);}
 vec3 col=mix(a,b,.47+.21*w+.11*h);
 col+=.053*grain(floor(pt*.44));
 float silk=abs(sin(.074*p.y+.41*h+.87*w+t));
 col+=vec3(.17,.14,.26)*smoothstep(.967,1.,silk)*smoothstep(.12,.69,w);
 col+=vec3(.07,.16,.18)*smoothstep(.97,1.,wave)*(1.-smoothstep(29.,174.,length(pt-u_vale.zw)));
 col+=vec3(.22,.43,.4)*(1.-smoothstep(.0,.033,abs(edge-.94)));
 col=mix(col,vec3(.024,.057,.091),smoothstep(.96,1.14,edge));
 gl_FragColor=vec4(col,1.);
}
