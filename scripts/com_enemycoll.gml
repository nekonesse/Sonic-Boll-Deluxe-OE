///com_enemycoll() for default enemy checks
// returns 0 if you're hit, 1 if an enemy is hit, 2 if they're stomped
// 3 if an enemy is killed, 4 if a koopa is flipped, 5 if player bounces with no kill
// 6 if a shell is kicked, 7 if nothing happens

///Enemy variables:
//damage_player_on_contact - will damage players unless they have stars / flash
//doesnthurt               - won't harm the player
//invul                    - will ignore collision completely
//flippable                - getting hit from the side will trigger a #define flip when hit from the side   ///TO BE ADDED
//kickable                 - can be kicked and harm players when in motion
//spiky_top                - will hurt on stomp, but can be bounced off of with spinjumps and similar
//transform_on_stomp       - will trigger a #define stomped in enemystomp()                                 ///TO BE ADDED

///Player variables (charms can set this before the com_enemycoll():
//sidehitter - will try to apply damage from the side, like spin
//explodehitter - will try to explode enemies like firedash collision, for strong moves
//spikebouncer - bounce off spiky enemies like the spinjump
//can_carry - ignores shell kicking where applicable


// PROGRESS NOTE SO FAR ONLY FULLY COVERS MARIO AND IS MISSING A FEW ADDITIONS OUTSIDE OF THIS TO WORK HUGE WIP

if (coll) {
    if (!coll.damage_player_on_contact) {
        calcfall=fall
        if (fall=5 || fall=12) calcfall=0
        global.coll=id
        type=coll.object_index
            
        seqcount=max(1,seqcount)
        
        if (super) { //super kills enemies
            if (water) seqcount=1
            enemyexplode(coll)
            return 1
        }
        
        if (slipnslide && type!=spinyegg && type!=bulletbill) { //sliding into enemies
            instance_create(mean(x,coll.x),mean(y,coll.y),kickpart)
            enemydie(coll)                
            return 3
        }
        
        //ignored colls
        if (coll.object_index=lakitu) if (coll.flee) return 7  //little shit.
        if (coll.object_index=drybones) if (coll.revive) return 7
        if coll.invul return 7
        
        //misc ways of hurting enemies
        if (star  
        || ((spin || sidehitter) && type!=spinyegg && type!=beetle && type!=koopa && !object_is_ancestor(type,koopa) && type!=shell && !coll.flippable)
        || (pound>13 && type!=piranha && type!=spinyegg && type!=spiny && !coll.spiky_top)) {
            instance_create(mean(x,coll.x),mean(y,coll.y),kickpart)
            if (type=hammerbro) seqcount=max(5,seqcount)
            enemydie(coll)
            return 3
        }
        
        //exploding enemies
        if (spindash || inst || firedash || explodehitter) {if (diggity=32) exit enemyexplode(coll) return 1}
        
        //spinjumping into enemies
        if (spinjump || spikebouncer) {
            if (fall && (hurt || piped || (intangible() && !diggity))) {if (y>coll.y && type!=shell && type!=bomb && type!=boo && type!=urchin ) if !coll.doesnthurt hurtplayer("enemy")}
            else if (type=spinyegg || type=spiny || type=piranha || type=firepiranha || type=redpiranha || coll.spiky_top) {
                instance_create(mean(x,coll.x),mean(y,coll.y),kickpart)
                playsfx(name+"spinbounce",0,1+(size==5)/3)
                vsp=-3-ckey*1.5
                canstopjump=akey
                pound=0
                coll.phase=id
                return 5
            } else if size==5 {vsp=-3-ckey*1.5 playsfx(name+"spinbounce",0,1+(size==5)/3) canstopjump=akey return 5} else {enemyexplode(coll) return 3}
        }
        
        if (hurt || piped || (intangible() && !diggity)) return 7
        
        if (type=piranha || type=firepiranha || type=redpiranha || coll.damage_player_on_contact) {
            if !coll.doesnthurt hurtplayer("enemy")
            return 0
        }
        
         
        if (spin || sidehitter) {                          // vvvvv    Update enemyflip for this
        if (type=koopa|| object_is_ancestor(type,koopa) || coll.flippable) { with enemyflip(coll) {y-=3 vspeed=-3 intangible_timer=30} return 4 }
            else if (type=beetle ) {enemystomp(coll) jump=1 jumpspd=0.5 vsp=-((abs(hsp)*1.25)+(abs(gm8exspd))) hsp/=1.5 return 2}
            else if (type=spinyegg) {if !coll.doesnthurt hurtplayer("enemy") return 0 }
            else {enemydie(coll) return 3}
        }
    
     
        if (type=spiny || coll.spiky_top) {
            if (!fall && vsp<0 && size!=5) {enemyexplode(coll) return 1}
            else {if !coll.doesnthurt hurtplayer("enemy") return 0}
        }
        if (type=spinyegg) {
            if (punch && punch<=10) {enemydie(coll) return 1} else {if !coll.doesnthurt hurtplayer("enemy") return 0}
        }               
                
        //shell or kickable enemies
        if ((type=shell || coll.kickable) && !coll.time) {          
            if ((coll.type="spiny" || coll.spiky_top) && (coll.vspeed-vsp)*coll.ysc<0) {
                if !coll.doesnthurt hurtplayer("enemy") return 0
            //stationary
            } else if (!coll.kicked || (coll.stop && (coll.owner=id || coll.vspeed>=0))) {
                if !((bkey || xkey) && can_carry && !carry && !spin && !sidehitter && !dropkick && !dive) {
                    if (coll.stop && !coll.kicked) doscore_p(8000)
                    else {seqcount=max(seqcount,2+scorelok1) doscore_p()}
                    if (jump) {
                        if (vsp>0) {
                            vsp=-3-akey*1.5
                            canstopjump=akey
                            if (fall=12) fall=5
                        }
                    }
                    if size!=5 {
                        kicksound(0)
                        instance_create(mean(x,coll.x),mean(y,coll.y),kickpart)
                        with (coll) {spd=max(3,abs(other.hsp)+1) hspeed=spd*esign(x-other.x,other.xsc) owner=other.id kicked=1 stop=0 phase=owner}
                    }
                }
                return 6
            //in motion
            } else {
                if (coll.kicked && !coll.stop && sign(hsp)=sign(coll.hspeed) && abs(hsp)>abs(coll.hspeed)) {
                    kicksound(0)
                    instance_create(mean(x,coll.x),mean(y,coll.y),kickpart)
                    coll.spd=max(3,abs(hsp)+1)
                    coll.owner=id
                    coll.phase=id
                    return 6
                } else if (coll.kicked && (!coll.stop || (coll.owner!=id && coll.vspeed<0)) && (vsp<0 || !jump)) {if !coll.doesnthurt hurtplayer("enemy") return 0}
                else  { //stops shells
                    if size!=5 with (coll) {hspeed=0 owner=noone phase=other.id stop=0 kicked=0 time=15}
                    vsp=-3-akey*1.5 canstopjump=akey sound("enemystomp") doscore_p() if (fall=12) fall=5 return 2
                }
            }                    
        }
        
        if (type=blooper) {
            if (jump && (!calcfall || !water) && vsp>0 && size!=5) {if (calcfall) {enemystomp(coll,5) return 2} else {enemyexplode(coll) return 1}}
            else if (size==5 && jump && (!calcfall || !water) && vsp>0) {
               vsp=-3-akey*1.5
               canstopjump=akey
               if (fall=12) fall=5
               playsfx(name+"jump",0,1.8)
               return 5
            }
            else {if !coll.doesnthurt hurtplayer("enemy") return 0}
        }
        
        if (type=cheepred || type=cheepwhite) {
            if (jump && !calcfall && size!=5) {enemyexplode(coll) return 1}
            else if (!calcfall && size==5 && jump) {
                if (vsp>0) {
                vsp=-3-akey*1.5
                canstopjump=akey
                if (fall=12) fall=5
                playsfx(name+"jump",0,1.8)
                return 5
                } else {if !coll.doesnthurt hurtplayer("enemy") return 0}
            }
            else {if !coll.doesnthurt hurtplayer("enemy") return 0}
        }
        
        if (jump) {
            if (type=koopa || type=beetle || type=rexbig || object_is_ancestor(type,koopa)) {
                if (vsp<0) {
                    if (calcfall || size==5) {if !coll.doesnthurt hurtplayer("enemy") return 0}
                    else {enemyexplode(coll) return 1}
                }
            } else {
                if (!calcfall && size!=5) {enemyexplode(coll) return 1}
                if (vsp<0) {if !coll.doesnthurt hurtplayer("enemy") return 0}
            }
            
            if (type=goomba && seqcount=1 && !scorelok4) {seqcount=0 scorelok4=1}    
            if ((type=koopa || type=redkoopa) && seqcount=1) scorelok1=1    
            if (type=hopkoopa || type=redhover) seqcount=max(seqcount,1)
            if (type=hammerbro) seqcount=max(5,seqcount)
            if (fall=12) fall=5
    
            if (size==5) {
                if (vsp>0) {
                    vsp=-3-akey*1.5
                    canstopjump=akey
                    if (fall=12) fall=5
                    playsfx(name+"jump",0,1.8)
                    return 5
                }
                else {if !coll.doesnthurt hurtplayer("enemy") return 0}
            }          
            else {enemystomp(coll) return 2 }   
        } else if (coll.vspeed<0 && coll.y>y+8) {jump=1 fall=1 vsp=-0.5 if size!=5 {enemystomp(coll) return 2} else {playsfx(name+"jump",0,1.8) return 5}}
        
        if !coll.doesnthurt hurtplayer("enemy") return 0  
    } else if (!star && !flash) {if !coll.doesnthurt hurtplayer("enemy") return 0}
}
