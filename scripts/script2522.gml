coll=instance_place(x+(abs(hsp)+2)*xsc,y,cork)
if (coll || carryid.object_index==cork) && (!coll.time) {
	if ((bkey || xkey) && !carry && !spin && !dropkick && !dive && size!=5) {
		coll.carry=id coll.owner=id carryid=coll
		carry=1
		skidding=0
		updatecarry()
	} else if !((bkey || xkey)) {
		if (carry) {
			updatecarry()
			if (!down) {throw=16 instance_create(carryid.x,carryid.y,kickpart) sound("enemykick")}
			with (carryid) event_user(0)
			carryid=noone
			carry=0
		}
    }
}

coll=instance_place(x+(abs(hsp)+2)*xsc,y,litbobomb)
if (coll || carryid.object_index==litbobomb) && (!coll.time) {
	if ((bkey || xkey) && !carry && !spin && !dropkick && !dive && size!=5) {
		coll.carry=id coll.owner=id carryid=coll
		carry=1
		skidding=0
		updatecarry()
	} else if !((bkey || xkey)) {
		if (carry) {
			updatecarry()
			if (!down) {throw=16 instance_create(carryid.x,carryid.y,kickpart) sound("enemykick")}
			with (carryid) event_user(0)
			carryid=noone
			carry=0
		}
    }
}
