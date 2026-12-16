#!/bin/sh
if ! raspi-config nonint is_pi || raspi-config nonint is_kms ; then
# if xrandr --output HDMI-1 --primary --mode 640x480 --fb 400x390 --transform 1,0,-30,0,1,-30,0,0,1 --rate 60.000 --pos 0x0 --rotate inverted --dryrun; then 
# xrandr --output HDMI-1 --primary --mode 640x480 --fb 600x460 --transform 1,0,-20,0,1,-10,0,0,1 --rate 60.000 --pos 0x0 --rotate inverted --off 

#xrandr --output HDMI-1 --primary --mode 640x480 --rate 60.000 --pos 0x0 --rotate inverted --off 
#xrandr --output HDMI-1 --primary --mode 640x480 --rate 60.000 --panning 600x400 --transform 1,0,-40,0,1,-60,0,0,1 --pos 0x0 --rotate inverted --off 

echo "reset 1"
xrandr --output HDMI-1 --primary --mode 640x480 --rate 60.000 --pos 0x0 --rotate inverted --off --panning 640x480
sleep 1
echo "reset 2"
xrandr --output HDMI-1 --primary --mode 640x480 --rate 60.000 --pos 0x0 --rotate inverted --off --panning 640x480
sleep 1
echo "setting 1"
xrandr --verbose --output HDMI-1 --primary --mode 640x480 --rate 60.000 --pos 0x0 --fb 580x460 --rotate inverted --off --panning 580x450+30+0 --transform 1,0,-30,0,1,-10,0,0,1 
# xrandr --output HDMI-1 --primary --panning 600x480+20+0 

# fi
fi
if [ -e /usr/share/tssetup.sh ] ; then
. /usr/share/tssetup.sh
fi
if [ -e /usr/share/ovscsetup.sh ] ; then
. /usr/share/ovscsetup.sh
fi
exit 0
