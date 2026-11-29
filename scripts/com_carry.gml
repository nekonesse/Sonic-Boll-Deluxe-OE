///com_carry(carry_input, can_carry)
// Common handler for carrying carryable objects in Charms, if applicable
var _can_carry, _check_input, _coll;
_coll = noone;
_check_input = argument[0];
_can_carry = argument[1];

if (_check_input && _can_carry) && !(carry) { //Picking Up
    _coll=instance_place(x+(abs(hsp)+2)*xsc,y,shell)
    if !(_coll) {
        _coll=instance_place(x+(abs(hsp)+2)*xsc,y,customobjectenemy)
        if !(_coll) {
            _coll=instance_place(x+(abs(hsp)+2)*xsc,y,enemydummy)
            if !(_coll) {
                _coll=instance_place(x+(abs(hsp)+2)*xsc,y,enemy)
            }
        }

        if !(_coll.carryable) {
            _coll = noone;
        }
    }

    if (_coll && !_coll.time) {
        if (_coll.type="spiny" && (_coll.vspeed-vsp)*_coll.ysc<0) {
            //hurt player, handled in enemycoll
        } else if (!_coll.kicked || (_coll.stop && (_coll.owner=id || _coll.vspeed>=0))) {
            _coll.carry = id;
            _coll.owner = id;
            if (_coll.object_index == shell) {
                _coll.alarm[1] = 600;
                _coll.alarm[2] = -1;
            }
            carryid = _coll;
            carry=1
            skidding=0
            playsfx(name+"carry")
            updatecarry();

            if (_coll.object_index == customobjectenemy) {
                with(_coll) event_user(6);
            }
        }
        exit;
    }

    if !(_coll) {
        _coll=instance_place(x+(abs(hsp)+2)*xsc,y,cork);
        if !(_coll) {
            _coll=instance_place(x+(abs(hsp)+2)*xsc,y,litbobomb);
            if !(_coll) {
                _coll=instance_place(x+(abs(hsp)+2)*xsc,y,customobjectcarryable);
            }
        }
    }

    if (_coll && !_coll.time) {
        _coll.carry = id;
        _coll.owner = id;
        carryid = _coll;
        carry = 1;
        skidding = 0;
        playsfx(name+"carry")
        updatecarry();

        if (_coll.object_index == customobjectcarryable) {
            with(_coll) event_user(6);
        }
        exit;
    }
}

if (carry) && (carryid != noone) && (!_coll.time) {
    if !(_check_input) {
        if (carry) { //Throwing
            updatecarry();
            if (!down) {
                throw = 16;
                instance_create(carryid.x, carryid.y, kickpart);
                sound("enemykick");
            }
            with (carryid) event_user(0);
            carryid = noone;
            carry = 0;
            playsfx(name+"throw");
        }
    }
}
