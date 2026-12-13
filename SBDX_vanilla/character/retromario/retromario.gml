#define spritelist
stand,wait,lookup,pose,crouch,hurt,dead,walk,run,brake,jump,bonk,fall,runjump,swim,paddle,fire,push,balancing,climbing,flagslide,growing,piping,pipingup,sidepiping,doorenter,doorexit

#define soundlist
skid,swim,pound,stomp,smalljump,kick,fireball,weirdjump,weirdfall

#define rosterswap
mario

#define movelist
Retro Mario
#
[a]: Jump
[b]: Run / [flwr]: Fireball

#define skininit
//smasblock=funnytruefalse(playerskindat(p2,string(name)+" smas brick physics"))

#define grabflagpole
grabflagpole=1
hsp=0
vsp=0
frspd=0
yflagfake=y
auto=1

#define start
yflagfake=0
releasedinput = false;
powerupfreeze=0;
jumpglitch=false;
walljumpglitch=false;
runningtimer=0;
cancrouch=1;

__tempstore = 0;
__temphsp = 0;
__tempvsp = 0;

savedposx = x;
savedposy = y;

currentgravity = 0.156;

jumpindex = 0;

//there are multiple outcomes when jumping, depending on mario's speed
//usually jumpspeed 0/1 are -4 in smb1's code, but for some reason it doesnt go as high here
jumpspeed[0] = -4.1;
jumpspeed[1] = -4.1;
jumpspeed[2] = -5.1;

jumpgravity[0] = 0.125;
jumpgravity[1] = 0.117;
jumpgravity[2] = 0.156;

fallgravity[0] = 0.438;
fallgravity[1] = 0.375;
fallgravity[2] = 0.563;

frick = walkfriction;
currentaccel = walkfriction;

//also used for accel!
walkfriction = 0.0371
//
runaccel = 0.0557
runfriction = 0.0508

mask_set(12,12)
global.animatePrincess=1

#define stop
if (skidding) {soundstop(name+"skid") skidding=0}
star=0
grow=0
hurt=0
push=0
pound=0


#define itemget
if (type="jumprefresh") {
	spinjump=0
	if (double) double=0
    insted=0
    mc=0
    itemget=1
}
else if (type="1up") {
    sound("item1up")
    itemc+=1
	global.lifes+=1
	deaths=max(0,deaths-1)
	itemget=1
} 

switch(type) {
	case "mushroom":
		if (size==0) || (size==5) {
			powerupfreeze = 60;
		}
	break;
	case "fflower":
		if (size!=2) {
			powerupfreeze = 60;
		}
	break;
	case "bfeather":
		if (size!=3) {
			powerupfreeze = 60;
		}
	break;
	case "btroot":
		if (size!=6) {
			powerupfreeze = 60;
		}
	break;
	case "glui":
		if (size!=7) {
			powerupfreeze = 60;
		}
	break;
	case "mini":
		if (size!=5) {
			powerupfreeze = 60;
		}
	break;
}
com_item()

#define endofstage
right=1
akey=(push || (jump && akey) || !collision(16,8))

#define projectile
if (event="create") {
if ((owner.hang && owner.vsp>1) || owner.braking) {hspeed*=-1 x-=8*xsc}
image_xscale=3
image_yscale=3
frame_sub=0
frame=0
brickc=0
seqcount=2
kek=8
vspeed=3
hspeed=owner.xsc*4
exploding=0
exploframe=0
visible=1
depth=-1;
playsfx(owner.name+"fireball")
}

if (event="step") {
calcmoving()
if exploding=0{
vspeed=min(2.75,vspeed+0.35)
xsc=esign(hspeed,1)

frame_sub=!frame_sub
if frame_sub frame+=1
if (frame>=3) frame=0

if (!inview()) instance_destroy()

coll=instance_place(x,y,collider)
if (coll) {
if (coll.object_index=lavablock) {instance_destroy() exit}
if (y<coll.y+4 && !instance_place(x,y-8,collider)) {vspeed=-2.75 y-=2 exit}
if coll.object_index=phaser exit
exploding=1
    sound("itemblockbump")
}

image_xscale=5
image_yscale=5
coll=instance_place(x,y,bowserboss)
if (coll) {
    if (!coll.flash) {
        coll.hp-=1
        coll.flash=64
        coll.owner=owner
        sound("enemybowserhurt")
        instance_create(x,y,kickpart)
        instance_destroy()
    }
}

coll=instance_place(x,y,enemy)
if coll {
if (coll.object_index!=beetle && coll.object_index!=bulletbill
&& coll.object_index!=bullseyebill && coll.object_index!=banzaibill 
&& coll.object_index!=cannonball && coll.object_index!=drybones 
&& coll.object_index!=bombenemy && coll.object_index!=boo 
&& coll.object_index!=urchin) {
yes=1
if (coll.object_index=shell) if (coll.type="beetle") yes=0
if (yes) {
global.coll=owner.id  
instance_create(x,y,kickpart)  
enemydie(coll,2)
}
}
exploding=1
}
image_xscale=3
image_yscale=3



coll=instance_place(x,y,player)
if (coll) {
if (coll.id!=owner) if (!invincible(coll)) {    
if (!flag.passed[owner.p2] && !flag.passed[coll.p2] && !coll.flash && !coll.piped) { 
if (coll.name="knux" && coll.glide && sign(hspeed)=-sign(coll.hsp) && object_index!=powah_wave) {hspeed=abs(coll.hsp+1)*esign(coll.hsp,1) owner=coll.id with (owner) playsfx("knuxreflect") exit}                                                                   
if (coll.name="robo" && coll.lookup && coll.xsc=sign(hspeed)) {instance_create(x,y,kickpart) exploding=1 exit}
with(coll) fragplayer(other.owner)
}
exploding=1
}
}
}
else if exploding=1
{
exploframe+=0.5
if (exploframe>=3) {visible=0 instance_destroy()}
hspeed=0
vspeed=0
}
}
if (event="draw") {
if exploding=0
{
draw_sprite_part_ext(sheet,0,10+17*frame,104,16,16,round(x-12*xsc),round(y-8),xsc,1,$ffffff,1)
} else
{
draw_sprite_part_ext(sheet,0,10+17*floor(exploframe/1.333333333),87,16,16,round(x-12*xsc),round(y-8),xsc,1,$ffffff,1)
}
}


#define sprmanager
frspd=1
keepframebetween=0
showgrow = false;
if (powerupfreeze) {
dontflash = true;

if (powerupfreeze < 30) {
showoldsize = false;
} else {
showoldsize = true;
}

if (powerupfreeze mod 10 >= 5) {
sprite="growing"
} else {
sprite="stand"
}
frspd=0
exit;
} else {
dontflash = false;
gk = 3;
showoldsize = false;
}

if (grabflagpole) {
sprite="flagslide"
if yflagfake!=y {frspd=abs(y-yflagfake) yflagfake=y}
else if yflagfake=y && frspd!=0 {frspd=0}
}
else if (hurt) {sprite="hurt"}
else if (dive) {sprite="dive"}
else if (spin) {sprite="roll"}
else if (bellyslide) {sprite="bellyslide"}
else if (fired && !spinjump) {sprite="fire" cantslowanim=1}
else if (pound) {sprite="groundpound" if (pound>12 || vsp>0) sprite="poundfall"}
else if (slipnslide) {sprite="slide"}
else if (_longjump) {sprite="longjump"}
else if (crouch) {sprite="crouch"}
else if (jump) {
if (onvine) 
{
sprite="climbing" frspd=sign(left+right+up+down)
}
else if (fall=6) {sprite="stand"}
else if (water) {sprite="swim" if (swim) sprite="paddle"}
else if (bonk) {sprite="bonk"} 
else {if size==3 {if (!carry && runjump) sprite="run" else sprite="walk"} else sprite="jump" if (vsp>0) if size==3 {if (!carry && runjump) sprite="runjump" else sprite="jump"} else sprite="fall" if (!carry && runjump && size!=3) sprite="runjump"}
} else {
if (push!=0 && !carry) {sprite="push" frspd=1+abs(hsp/3)}
else if (braking && !carry) {sprite="brake" xsc=-brakedir}
else if (hsp=0) {
if (lookup) {sprite="lookup"}
else if (balancing) {sprite="balancing"}
else if (waittime>maxwait &&!carry) {sprite="wait"}
else if (posed) {sprite="pose"}
else {sprite="stand"}
} else {
if (abs(hsp+hyperspeed)>2.25 && !carry) {sprite="run"}
else {
sprite="walk"
frspd=median(0.5,1,0.3+abs(hsp/4))
}
}
}
if (carry) sprite=sprite+"carry"

#define controls
com_inputstack()

if (powerupfreeze) && !(piped) {
    //i'm not sure why theres two of these but ok you can have it too
    if (!__tempstore) {
        __temphsp = hsp; __tempvsp = vsp; __tempstore = 1;
    }
    hsp = 0; vsp = 0;
    
    if (abut) && !(hurt) {
    jumpglitch = true;
    }
exit;
}

tempbrick=0
luijump-=1
carryoffsetx=10
carryoffsety=5

//situations in which it should skip controls entirely
if (rise!=0 || watrlock || hurt || piped || move_lock) {
    di=0
    h=0
    exit
}

if (up) com_piping()
oup=up

lookup=0
if (up && hsp=0 && !jump && !throw) lookup=1

if (
rise!=0 || 
flight ||
(crouch && !jump) ||
(poundcancel || pound || spin || dive || bellyslide)
) h=0

if (h!=0 && !wallkick) {
    loose=0
    coll=noone
    if (h=sign(hsp) || hsp=0) coll=collision(h,0)
    if (coll) if (object_is_ancestor(coll.object_index,moving)) coll=place_meeting(x+h,y+coll.vsp+sign(coll.vsp),coll)
    if (coll) if (player_climbstep(coll)) coll=noone
    if (x<=minx && left) coll=1
    if (coll) {
        com_hitwall(h)
        if (!jump && !crouch) {
            push=h
            xsc=h
            braking=0
        }
    } else {
        if (!jump) {
            if (esign(hsp,xsc)!=h) {
            ///SKIDDING DEACCEL
                if (abs(hsp)>0.5625 && !carry) {
                    braking=1
                    skidding=1
                    playsfx(name+"skid",1)
                    brakedir=h
                }
                hsp+=(currentaccel*h)*2
                ///
                if (abs(hsp)<0.5625 || carry && !spin) xsc=h
            } else if !(down) {
            ///WALKING ACCEL
            if (run || runningtimer) {
            currentaccel = runaccel;
            } else {
            currentaccel = walkfriction;
            }
            
            if (abs(hsp) > 1.56) {
frick = runfriction;
} else {
frick = walkfriction;
}
            
            if (abs(hsp)) {
            runvar=inch(runvar,run,0.05)
            }
            
                hsp+=currentaccel*h
                xsc=h
                braking=0
                ///
            }
        } else {
        ///MIDAIR ACCEL
            if (size==5) {
            hsp+=0.085*wf*h
            } else {
            var currentfric;
            currentfric = frick;
            if (hsp*xsc < 0) {
            //Mario gets pushed twice as fast when his speed goes lower than 0
            currentfric = frick*2;
            }
            
            hsp+=(currentfric*h)*wf
            }
            ///
        }
    }
}

if (push!=h) push=0

com_di()

if !(akey) {
    if (canstopjump && jump && !sprung && !water && size!=3) {
    currentgravity = fallgravity[jumpindex];
    }
canstopjump=0
luijump=0
}

if ((abut || jumpbufferdo || jumpglitch) && !springin) {
    if (!jump || water || fall=69 || grabflagpole || jumpglitch) {
        if (water) {
if (!pound && !carry && !dive ){
vsp=-1.5-up*0.75 swim=24 crouch=0 playsfx(name+"swim") double=0
if (sprite="paddle") frame=0
}
}
        else {
        if !(jumpglitch) || (size != 2) {
if (size==0 || size==5) jumpsnd=playsfx(name+"smalljump",0,1+(size==5)/3)
        else if (size==3) jumpsnd=playsfx(name+"weirdjump",0,1)
        else jumpsnd=playsfx(name+"jump",0,1)
        } else {
        jumpsnd=playsfx(name+"fireball",0,1)
        }
        
        if abs(hsp) >= 1.56 {
        jumpindex = 2;
        } else if (abs(hsp)) > 1 {
        jumpindex = 1;
        } else {
        jumpindex = 0;
        }
        
            currentgravity = jumpgravity[jumpindex];
            
vsp=jumpspeed[jumpindex]; 

hellothisisajump=1
   if (water) vsp=-sqrt(sqr(vsp)*wf+2)
        }
if !crouch {cancrouch=0} else {cancrouch=1}
        if (poundjump) {springsmoke(x,y+8) crouch=0}
bellyslide=0
        jumptiming=0
        onvine=0
        jump=1
        jumpglitch=false
         if (size==7 || size==3) luijump=9
if (run && energy=maxe && abs(hsp+hyperspeed)>2.4) {runjump=1}
        fall=0
        dropkick=0
        braking=0
        canstopjump=1
        if (mymoving) hsp+=avgmovingh
        if (!star) fall=1
        else crouch=0
        if (rise && !down) crouch=0
        //jumpspd=min(1,0.5+abs(hsp)/5)
    } else {
        if (hang && !carry && !flying) {
            hang=0 spinjump=0 dive=0 triplexsc=0
            kicked=xsc
            hsp=esign((right)+(-left),xsc)*-2.5 jumpspd=100 instance_create(x+6*xsc,y+8,kickpart)
            xsc*=-1 vsp=-4
            if (size) playsfx(name+"wallkick") else playsfx(name+"smallwallkick",0,1+(size==5)/3)
            wallkick=12 crouch=0
            run=1
            canstopjump=1
        }
        
        if (super && !crouch && !flying && fall!=6 && !float && ((abs(hsp)>2 && (vsp)<0) || fly)) {
            fly=1
            vsp=-3
            playsfx(name+"flip")
        } else if (super && !flying &&  !crouch && fall!=6 && !fly) {
            float=20
            playsfx(name+"flip")
        }
        jumpbuffer=4*!jumpbufferdo
    }
}


springin=0

if size==3{
if jump && !akey && !falled {vsp+=1.25 falled=1}
if jump && vsp>=0 && !fallen {fallen=1 playsfx(name+"weirdfall")}
}

if (bbut) {
    if (size=2 && count_projectiles()<2 && !crouch && !dive) {
        fire_projectile(x+8*xsc,y+2)
        fired=firelength
        if (sprite="fire") frame=0
    }
  else if (size=6 && count_projectiles()<2 && !crouch) {
            p2 = 10;
            with fire_projectile(x+8*xsc,y+2) {
                hspeed=max((1 + (abs(other.hsp) / 2.2)),1.2) * xsc; //yaargh me formula
                vspeed = -2.4;
                visible = 0;
            }
            if (!jump) fired=firelength; //fired = 8;
            if (sprite = "fire") frame = 0;
            p2 = real(ss);

            playsfx(name+"fireball");
    }

}

if (bkey) {
    if (!jump) && (abs(hsp) != 0) {
    run=1;
    runningtimer = 10;
    }
} 

if (cbut) {
}

if (ckey) {
    if (spinjump && vsp>0) spinjump=1
} else {
    if (spinjump=1 && vsp<-2) {
        vsp*=0.6
        spinjump=2
    }
}

//crouching
if (down && !up) {
if (!braking) {
        if (cancrouch && size>0 && size!=5) {
            crouch=1    
        }
    }
    poundlok=1
    com_piping()
} else {
    if (pound=-1) pound=0
    if !(jump) && (crouch) {
    if (collision(0,-12)) {
    y-=16;
    }
    crouch=0
    }
    poundlok=0
}

if !jump runjump=0

if (bellyslide) && (round(hsp)==0) {
bellyslide=0
}

if (size==5) mask_set(9,8)
else if (size=0 || crouch || pound || spin || dropkick || dive) mask_set(12,12)
else if (jump) mask_set(12,26)
else mask_set(12,24)


#define movement
if (piped || move_lock) exit

if (powerupfreeze) {
is_intangible = true;
powerupfreeze -= 1;

    if (!__tempstore) {
        __temphsp = hsp; __tempvsp = vsp; __tempstore = 1;
    }
    hsp = 0; vsp = 0;

if !(powerupfreeze) {
is_intangible = false;
if (hurt) {
flash=1;
fk=0;
hurt=0;
}
hsp = __temphsp; vsp = __tempvsp; __tempstore = 0;
        currentgravity = fallgravity[jumpindex];
}
exit;
}

if (auto) {hsp=1}

///FRICTION
if ((loose && !jump) || (down && !jump)) {
if (braking) xsc=brakedir
braking=0

if !flight hsp=max(0,abs(hsp)-frick)*sign(hsp)
}
///

//RUNNING
if (runningtimer) {
runningtimer=max(runningtimer-1,0);
}

if !(underwater()) {
maxspd=1.5+run
} else {
maxspd=1;
}
if (abs(hsp)>maxspd) hsp=maxspd*sign(hsp)
///

calcmoving()

///GRAVITY
if (!dead && !grabflagpole) {
if fall!=69
player_horstep()
player_nslopforce()

if (jump) {
if (water) vsp=min(1.5,vsp+0.04)
else if fall!=69 && !luijump {
vsp=min(4,vsp+currentgravity);

if (vsp > 0.1) {
currentgravity = fallgravity[jumpindex];
} else if (sprung) {
currentgravity = jumpgravity[0];
}

if size==5 && vsp>-0.75 vsp-=0.175
} 

vine_climbing() 

if (onvine) {
dive=0
pound=0
_longjump=0
crouch=0
spinjump=0
}


if (skidding) {soundstop(name+"skid") skidding=0}
braking=0
braking=max(0,braking-1)

if (!fall && !spinjump) fall=1
if (pound=-1) pound=0
if (sprung && !fall) fall=1
if (fall=12) {vsp=6*wf hsp=0}
if !flight frame1flight=0

push=0
rise=0 risec=0
var monitorcoll;
monitorcoll=collision(0,vsp)
if (monitorcoll.object_index=monitor && ((vsp > 0 && !antigrav) || (vsp < 0 && antigrav))) {
        vsp = jumpspeed[0];
        canstopjump = false;
        with(monitorcoll) {
            event_user(0);
        }
    }

player_vertstep()
}

if (osld<180 && osld>0 && !instance_place(x-16,y+4,ground)) dy=3
else if (osld>180 && osld<320 && !instance_place(x-16,y+4,ground)) dy=3
}
///

///Falling off a ledge
if (!collision(0,4)) {
jump=1
fall=1
}

com_finishmove()

#define actions
com_warping()
com_actions()

weight=0.5+0.5*!!size
bartype=1

if size!=3 watering=0

if !(pound) {
	nocratebounce=0
}

maxe=4

if (abs(hsp)>=2 && !jump) {
	if (mcs>8) {energy+=1 mcs=0}
} else if (!jump) if (mcs>30) {energy-=1 mcs=0}

if (pound<14) && (pound) {if !(is_intangible_timer) is_intangible_timer=10}

is_intangible_timer=max(is_intangible_timer-1,0)

if (is_intangible_timer)
is_intangible=1
else
is_intangible=0

with (flag) if (passed[other.p2]) other.is_intangible=1
if (transform || finish || piped=1 || poweruptimer) is_intangible=1

power_lv=0
if (spin || dropkick) power_lv=1
if (spinjump) power_lv=1
if (!poundcancel && pound) power_lv=3
if (star) power_lv=5
if (super) power_lv+=1


//Special interactions
pvp_spin=spin //rolling clash
pvp_avoid=0 //I don't like social interactions
pvp_stomper=!pound //make sure to set for 0 for the mario bros when pounding
pvp_ignore=pound //For when you wanna hit the others but not yourself
pvp_knockaway=0 //I won't hurt you, just go away

//waiting animation
if maxwait{
if (sprite="stand")
{waittime+=1}
else if sprite!="wait" waittime=0
}

if (!jump) {
	vsp=0
	if (!star) seqcount=0
	
	//ledge hang animation detection
	if ((sprite="stand" && hsp==0) || balancing) {
        image_xscale=1/6
        balancing=(!instance_place(x,y+8,collider) && instance_place(x-7*xsc,y+4,collider))
        image_xscale=1
    } else balancing=0
	//check for deathpits
	if (dive) dive+=1
	if (dive=3) dive=0
	if (push=0 && hsp!=0 && braking) {
	if (!skidding) {skidding=1 playsfx(name+"skid",1)}
	} else if (skidding) {soundstop(name+"skid") skidding=0}
}

//water
if (underwater()) {
	if (!water) {
		if (abs(vsp)>2) water_splash(1)
		watrlock=10 spinjump=0 fall=1 hang=0
		if (!pound) vsp=min(1,vsp/4)
		if (dive) {vsp+=2 hsp=max(0,abs(hsp)-2)*xsc dive=0}
		jumpspd=1
		dropkick=0
	}
	water=1 wf=0.45 eoll=0 dropkick=0 run=0
} else {
if (water) {
	water=0
	if (vsp<-1) vsp=min(vsp,-3+(-1*up))
	else {vsp=1 y+=1 water=underwater() y-=1}
	if (abs(vsp)>2) water_splash(0)
}
wf=1
}

//smoke generation
if (global.dustframe) {
	if (slipnslide) {
		i=shoot(x,y+10,psmoke) i.depth=depth+2
	}
	if (spin) {
		i=shoot(x,y+10,psmoke) i.depth=depth+2
	}
	if (vsp<-5-2*!sprung) {
		shoot(x,y+8,psmoke,0,-1)
	}
	if (vsp>7) {
		speedwagon+=1
		if (speedwagon>60) shoot(x,y,psmoke,0,1)
	} else speedwagon=0
}

if (jump && size==7 && global.fastframe4 != ff4prev) {ff4prev = global.fastframe4 with instance_create(x, y, afterimagenoblend) {event_user(0) alphadecay=1 alarm[0] = 24 maxalarm = 24 maxalpha=0.8}}

stomplok=max(0,stomplok-1)
wallkick=max(0,wallkick-1)
watrlock=max(0,watrlock-1)
throw=max(0,throw-1)
hang=max(0,hang-1)
swim=max(0,swim-1)
wsk=(wsk+0.1) mod 4
if (spin) spinframe+=1
else spinframe=0
if (spinframe>=8) spinframe=0
if (sprung) {triplexsc=0}

if (auto && yflagfake!=0 && !jump && abs(flag.x-x)>16) {
	if !finish finish=1
}

if (!jump && run && !bkey) run=0
if (!collpos(xsc*16,0) || !jump) hang=0
if (pound) {
	crouch=1
	hang=0
	if (pound<15) pound+=1
	else if (up || (water && vsp>5)) {pound=0 dive=-1 fall=0 insted=1 crouch=0 canstopjump=1}
	else fall=4
} else poundcancel=0
if (fall=6 && sign(hsp)=xsc) fall=1
if (rise!=0) {crouch=1 hsp=0 xsc=rise risec+=1 if (risec=10) {risec=0 rise=0 crouch=down}}
sprung=0
if (slipnslide) {
	slipnslide=0
	crouch=1
	if ((slobal=0 && (hsp=0 || ((left || right) && !down))) || jump) {slipnslide=0 crouch=0}
}
jumpspd=min(jumpspd,100)

if (dropkick) xsc=esign(hsp,xsc)
if (spinjump) {
	fall=(vsp<0)
	spinball+=1 if (spinball=16) {spinball=0
	if (count_projectiles()<2 && !poundcancel && size=2 && !pound && !carry) {
			ballspin=!ballspin
			i=fire_projectile(x+8*ballspin,y+2)
			fired=8
			i.hspeed=-4+8*ballspin
		}
	}
}

jesus=(((boost && vsp<4)||(size==5 && !down && abs(hsp)>2.8)) && !water)

com_endactions()

#define enemycoll
if (powerupfreeze) exit;

coll=noone extracheck=id inst=0
if (insta) {extracheck=myhitbox inst=1}


with (pswitch) if (phase!=other.id && !lock && !carry) {
    mask_index=spr_cratemask
    if (instance_place(x,y-other.vsp-16*!!other.diggity,other.id) || instance_place(x,y,extracheck)) other.coll=id
    mask_index=spr_mask16x16
}
with (enemy) if (phase!=other.id && !lock && !carry)
    if (instance_place(x,y-other.vsp-16*!!other.diggity,other.id) || instance_place(x,y,extracheck)) other.coll=id

if (coll) {
    if (!coll.damage_player_on_contact) {
    
        calcfall=fall
        if (fall=5 || fall=12) calcfall=0
        global.coll=id
        type=coll.object_index
            
        seqcount=max(1,seqcount)
        
        if (super) {
            if (water) seqcount=1
            enemyexplode(coll)
            exit
        }
        
       
        if (slipnslide && type!=spinyegg && type!=bulletbill) {
            instance_create(mean(x,coll.x),mean(y,coll.y),kickpart)
            enemydie(coll)                
            exit
        }
        
        if (coll.object_index=lakitu) if (coll.flee) exit
    
        
        if (star  
        || (spin && type!=spinyegg && type!=beetle && type!=shell)
        || (pound>13 && type!=piranha && type!=spinyegg && type!=spiny)) {
            if size==5 && !spin && !star && (hurt || piped || (intangible() && !diggity)) {if vsp<=0 {hurtplayer("enemy") exit} else playsfx(name+"smalljump",0,3.6) vsp=jumpspeed[0] canstopjump=false if !pound exit else pound=0}
            instance_create(mean(x,coll.x),mean(y,coll.y),kickpart)
            if (type=hammerbro) seqcount=max(5,seqcount)
            enemydie(coll)                
            exit
        }
        
    if (hurt || piped || (intangible() && !diggity)) exit
        
        if (type=piranha || coll.damage_player_on_contact)  {
            hurtplayer("enemy")
            exit
        }
        
        if (type=spiny) {
            if (!fall && vsp<0) enemyexplode(coll)
            else hurtplayer("enemy") exit
        }
        if (type=spinyegg) {
            if (punch && punch<=10) enemydie(coll) else hurtplayer("enemy") exit
        }                
                
        if (type=shell && !coll.time) {          
            if (coll.type="spiny" && (coll.vspeed-vsp)*coll.ysc<0) {
                hurtplayer("enemy") exit
            } else if (!coll.kicked || (coll.stop && (coll.owner=id || coll.vspeed>=0))) {
                { 
                    if (coll.stop && !coll.kicked && size!=5) doscore_p(8000)
                    else if size!=5 {seqcount=max(seqcount,2+scorelok1) doscore_p()}
                    /*if (jump) {
                        if (vsp>0) {
                            vsp=-3-akey*1.5
                            canstopjump=akey
                            if size==5 playsfx(name+"smalljump",0,3.6)
                            if (fall=12) fall=5
                            dive=0
                        }
                    }*/
                    if size!=5 {
                    kicksound(0)
                    instance_create(mean(x,coll.x),mean(y,coll.y),kickpart)
                    with (coll) {spd=max(3,abs(other.hsp)+1) hspeed=spd*esign(x-other.x,other.xsc) owner=other.id kicked=1 stop=0 phase=owner}}
                }
                exit
            } else {
                if (coll.kicked && !coll.stop && sign(hsp)=sign(coll.hspeed) && abs(hsp)>abs(coll.hspeed)) {
                    kicksound(0)
                    instance_create(mean(x,coll.x),mean(y,coll.y),kickpart)
                    coll.spd=max(3,abs(hsp)+1)
                    coll.owner=id
                    coll.phase=id
                    exit
                } else if (coll.kicked && (!coll.stop || (coll.owner!=id && coll.vspeed<0)) && (vsp<0 || !jump)) {hurtplayer("enemy") exit}
                else {
                    if size==5 {playsfx(name+"smalljump",0,3.6) vsp=-2 canstopjump=false if fall=12 fall=5 exit}
                    with (coll) {hspeed=0 owner=noone phase=other.id stop=0 kicked=0 time=15}
                    vsp=jumpspeed[0] canstopjump=false sound("enemystomp") doscore_p() if (fall=12) fall=5 exit
                }
            }                    
        }
        
        if (type=blooper) {
            if (jump && (!calcfall || !water) && vsp>0) {if (calcfall) {enemystomp(coll,5) vsp=jumpspeed[0] canstopjump = false} else enemyexplode(coll)}
            else hurtplayer("enemy") exit
        }
        
        if (type=cheepred || type=cheepwhite) {
            if (jump && !calcfall) {enemyexplode(coll) exit}
            else {hurtplayer("enemy") exit}
        }
        
        if (jump) {
            if (type=koopa || type=beetle || object_is_ancestor(type,koopa)) {
                if (vsp<0) {
                    if (calcfall) hurtplayer("enemy")
                    else if size==5 {playsfx(name+"smalljump",0,3.6) vsp=jumpspeed[0] canstopjump=false exit}
                    else enemyexplode(coll) exit
                }
            } else {
                if (!calcfall && size!=5) {enemyexplode(coll) exit}
                if size==5 {playsfx(name+"smalljump",0,3.6) vsp=jumpspeed[0] canstopjump=false if fall=12 fall=5 exit}
                if (vsp<0) {hurtplayer("enemy") exit}
            }
            
            if (type=bulletbill)
            {
            if (coll.vspeed<0 && coll.y>y+8) {if size==5 {playsfx(name+"smalljump",0,3.6) vsp=jumpspeed[0] canstopjump=false exit} else {jump=1 fall=1 dive=0 vsp=-0.5 enemydie(coll) exit}}
            }
            
            if (type=goomba && seqcount=1 && !scorelok4) {seqcount=0 scorelok4=1}    
            if ((type=koopa || type=redkoopa) && seqcount=1) scorelok1=1    
            if (type=hopkoopa || type=redhover) seqcount=max(seqcount,1)
            if (type=hammerbro) seqcount=max(5,seqcount)
            if (fall=12) fall=5     
            dive=0                   
            if size==5 {if vsp<=0 {hurtplayer("enemy") exit} else playsfx(name+"smalljump",0,3.6) vsp=jumpspeed[0] canstopjump=false exit}
            enemystomp(coll) vsp=jumpspeed[0] canstopjump = false exit      
        } else if (coll.vspeed<0 && coll.y>y+8) {if size==5 {playsfx(name+"smalljump",0,3.6) vsp=jumpspeed[0] canstopjump=false exit} else {jump=1 fall=1 dive=0 vsp=-0.5 enemystomp(coll) vsp=jumpspeed[0] canstopjump = false exit}} //boll team watching me paste this same line 12 times like an idiot:
        
        hurtplayer("enemy")   
    } else hurtplayer("enemy")
}    


#define hurt
pipe=0
sprongin=0
speed=0
if (skidding) {soundstop(name+"skid") skidding=0}
onvine=0
energy=0
braking=0
sprung=0
diggity=0
grow=0
gk=0
luijump=0
fk=0
punch=0
bounce=0
spinjump=0
dive=0
oldsize=size
jumpbuffer=0
hyperspeed=0
hp=0
star=0
if (super) stopsuper()   


if ((((!size || size==5) && global.rings[p2]==0) || ohgoditslava || name="kid") && !shielded) {
   if (global.mplay>1 || global.debug || global.lemontest) alarm[7]=120
   if (global.gamemode="battle") dropcoins(0)
   die()
} else {
    rise=0
    slide=0
    sprung=0
    fall=0
    pound=0  
    braking=0
    boost=0
    upper=0
    hyperspeed=0
    if (shielded) playsfx(name+"shielddamage")
    else playsfx(name+"damage")

    starhit=0

    fired=0
    if (shielded) {shielded=0} else if global.rings[p2]>0 {droprings(0)} else {size=0}
    jump=1
    fall=6
    flash=1;
    hurt=1;
    hsp=0;
    vsp=0;
    powerupfreeze = 60;
    is_intangible = true;
}

//Block hitting

#define hitblocks
if typeblockhit=0{
with (blockcoll){
if (stonebump || (owner.size=0 || owner.size=5) && insted!=1 && !owner.tempkill && (biggie || cracked=0 || (cracked=1 && owner.size=5))) {
    if (!goinup) {if (insted!=2) owner.vsp=1.5 sound("itemblockbump") tpos=1}
} else if (stonebump || owner.size && owner.size!=5 && insted!=1 && !owner.tempkill && cracked=0 && biggie) { //break spiner
    if (!goinup) {if (insted!=2) owner.vsp=1.5 sound("itemblockbump") tpos=1} 			//-3*owner.smasblock
    if (!stonebump){
    owner.vsp=1.5
    cracked=1
    i=instance_create(x,y,crackedbrick)
    i.owner=id
    i.biome=biome
    i.imcrack=1
    i.go=go
    i.tpos=1
    i.biggie=biggie
    }
}   
else { 
if (!insted) {
if owner.size == 7 {owner.vsp=-2.5}
else owner.vsp=1.5
}
owner.blockc+=1
upwardthrust()
global.scor[owner.p2]+=10
sound("itemblockbreak")
hit=1
if (skindat("bricd")) {
    i=instance_create(x,y,bricd)
    i.biome=biome
    i.biggie=biggie
    i.depth=depth
}
if (stoned="1") with (instance_create(x,y+8,stone)) phase=1
i=instance_create(x+4,y+12+(16*biggie),part) i.type=(6*biggie) i.hspeed=-1 i.vspeed=-1+2*go
i=instance_create(x+12+(16*biggie),y+12+(16*biggie),part) i.type=(6*biggie) i.hspeed=1 i.vspeed=-1+2*go
i=instance_create(x+4,y+4,part) i.type=(6*biggie) i.hspeed=-1 i.vspeed=-3+2*go
i=instance_create(x+12+(16*biggie),y+4,part) i.type=(6*biggie) i.hspeed=1 i.vspeed=-3+2*go

with (turing) event_user(4)

instance_destroy()
  }
 }
} else if typeblockhit=1{
    if (blockcoll.cc!=0 && !blockcoll.hit)
    hititembox()
    if !(stoppounding) && place_meeting(x,y+max(4,vsp),blockcoll) {
        if (pound && !poundcancel && !piped) {
            playsfx(name+"stomp")         
            shoot(x-8,y+4,psmoke,-2,-1)
            shoot(x+8,y+4,psmoke,2,-1)    
        }
    }
}
if blockcoll.object_index == goalblock hititembox()

#define hitwall
skiphsp=0
flight=0

if (!collpos(sign(hitside)*10,8,1)) {
    //gap running
    if (y<coll.y-12) {y=coll.y-14 coll=noone exit}
}

if (!skiphsp) hsp=0
hyperspeed=0         




#define landing
cancrouch=1
hang=0   
kicked=0
braking=0
double=0
flight=0
fallen=0
falled=0
_longjump=0
if spin{spin=0}

spinjump=0
    if (dive && ckey) {bellyslide=1}
    else {
        dropkick=0
        if (((right-left=sign(hsp) || hsp=0) && (left || right)) && down && !pound && !water && !carry && !crouch && !_longjump) {spin=0 crouch=0 xsc=(right-left) playsfx(name+"kick")}
    }
dive=0

if (downpiped) {
    shoot(x-8,y+4,psmoke,-2,-1)
shoot(x+8,y+4,psmoke,2,-1)
    downpiped=0
}
           
playsfx(name+"step")

//jump buffering
if (jumpbuffer) jumpbuffer=-1

hang=0   
kicked=0

if (pound) {
com_piping()
if (!poundcancel && !piped) {
        playsfx(name+"stomp")         
        shoot(x-8,y+4,psmoke,-2,-1)
        shoot(x+8,y+4,psmoke,2,-1)    
    }
with (itembox) if (instance_place(x,y-max(4,other.vsp),other.id)) {
go=1    
event_user(0)
picked=0
other.stoppounding=!hit
other.jump=1
other.vsp=-0.1
}
with (crate) if (instance_place(x,y-max(4,other.vsp),other.id)) {
event_user(0)
other.stoppounding=1
other.jump=1
other.vsp=-0.1
}
if (stoppounding=1 && !down) {stoppounding=0}
if stoppounding=0 {pound=0}     
}

#define sprung
currentgravity = fallgravity[0];

if (spronge.object_index == pollenflower) {
	vsp*=1.8;
	canstopjump = false;
}

#define death
if (event="create"){
alarmmp=60
alarm0=60
alarm1=600
sprite="dead"
didonce=0
frspd=1
fr=0
size=0
spindash=0
alpha=1

//with owner frn=unreal(skindat(name+" dead frames"),9999)
if owner.sprite!=sprite {owner.sprite=sprite with owner set_sprite(sprite)}
name=owner.name
p2=owner.p2
owner=owner.id
size=owner.size
xsc=owner.xsc
ysc=owner.ysc
frn=owner.frn


} 
else if (event="step"){
	if owner.sprite!=sprite {owner.sprite=sprite with owner set_sprite(sprite)}
	alarm0=max(0,alarm0-1)
	alarm1=max(0,alarm1-1)
	if (alarm0=0 && !didonce) {
	    vspeed=-3.5 gravity=0.1-(owner.water*0.015) didonce=1
	}
	alarmmp=max(0,alarmmp-1)
	if alphadecay &&!alarmmp alpha-=0.1
	if alarm1=0 instance_destroy()
} else if (event="draw"){

}

#define enterpipe
if (type="door") {
	//set_sprite("stand")
}
if (type="side") {
	if (carry) {crouch=1 set_sprite("crouch")}
}
if (type="down") {
	if (pound) {set_sprite("pound") frame=frame_number(sprite) vspeed=5 alarm[6]=6 fastpipe=1}
}

if (skidding) {soundstop(name+"skid") skidding=0}
braking=0
crouch=0
push=0
pound=0

#define exitpipe
if (type="door") {}
if (type="side") {}
if (type="up") {}
if (type="down") {}   
#define customhud
draw_skintext(200,200,vsp)

