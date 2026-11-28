var ground = place_meeting(x,y+1,obj_solid)

hspeed = dir * vel;

if (dir != 0)
{
	image_xscale = dir;
}

if (place_meeting(x + hspeed,y,obj_solid))
{
	dir = dir * -1;
}


if(place_meeting(x + (dir * 16),y + 1,obj_solid))
{
	dir = dir * -1;
}

#region GRAVIDADE

if (!ground)
{
	vspd += grav
	vspd = clamp(vspd,-100,max_fall)
}

#endregion