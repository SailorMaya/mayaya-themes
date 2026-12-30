#!/bin/bash
# mayaya theme for the Unraid web GUI (Unraid 7.x).
#
# Setup: copy mayaya-unraid.css and mayaya-login.css to /boot/config/mayaya-theme/
# on the flash drive, then add this as a User Script (User Scripts plugin) with
# the schedule "At Startup of Array", and run it once. The web GUI lives in RAM,
# so the script re-applies the theme at every boot; it is safe to run again any
# time (e.g. after editing the CSS). To go back to stock: delete the script and
# reboot. If an Unraid update changes the files it hooks into, it skips them and
# the stock look stays.
SRC=/boot/config/mayaya-theme/mayaya-unraid.css
DST=/usr/local/emhttp/webGui/styles/mayaya-unraid.css
LAYOUT=/usr/local/emhttp/plugins/dynamix/include/DefaultPageLayout.php
ANCHOR='autov("/webGui/styles/themes/{$theme}.css") ?>">'
LINE='  <link type="text/css" rel="stylesheet" href="<?php autov("/webGui/styles/mayaya-unraid.css") ?>"><!-- mayaya theme -->'

[ -f "$SRC" ] || { echo "missing $SRC"; exit 1; }
install -m 644 "$SRC" "$DST"
echo "copied CSS to $DST"

if grep -q 'mayaya-unraid.css' "$LAYOUT"; then
    echo "layout already links the theme"
elif grep -qF "$ANCHOR" "$LAYOUT"; then
    # insert our <link> on the line after the theme stylesheet
    awk -v anchor="$ANCHOR" -v line="$LINE" '{print} index($0, anchor) {print line}' "$LAYOUT" > "$LAYOUT.mayaya.tmp" \
        && cat "$LAYOUT.mayaya.tmp" > "$LAYOUT" && rm -f "$LAYOUT.mayaya.tmp"
    grep -q 'mayaya-unraid.css' "$LAYOUT" && echo "linked theme in DefaultPageLayout.php" || echo "FAILED to link theme"
else
    echo "theme anchor not found in $LAYOUT (Unraid update?), leaving the stock look"
fi

# Dashboard charts are drawn on a canvas with colours written into
# DashStats.page, so CSS cannot reach them: swap the orange/red ones for pink.
DASH=/usr/local/emhttp/plugins/dynamix/DashStats.page
if [ -f "$DASH" ] && grep -q "strokeStyle: '#ff8c2f'" "$DASH"; then
    sed -i -e "s/cpuchart.addTimeSeries(cpuTimeSeries, { strokeStyle: '#ff8c2f'/cpuchart.addTimeSeries(cpuTimeSeries, { strokeStyle: '#EEC1EB'/" \
           -e "s/netchart.addTimeSeries(rxTimeSeries, { strokeStyle: '#e22828'/netchart.addTimeSeries(rxTimeSeries, { strokeStyle: '#EEC1EB'/" \
           -e "s/netchart.addTimeSeries(txTimeSeries, { strokeStyle: '#ff8c2f'/netchart.addTimeSeries(txTimeSeries, { strokeStyle: '#8e6a8b'/" \
           -e "s/'<?=\$c1?>','#d77e0d',/'<?=\$c1?>','#EEC1EB',/" "$DASH"
    echo "recoloured dashboard charts"
else
    echo "dashboard charts already recoloured (or DashStats.page changed)"
fi

# Login page: it may only load whitelisted files before login, so the CSS is
# inlined with a PHP readfile() right after its own stylesheet link.
LSRC=/boot/config/mayaya-theme/mayaya-login.css
LDST=/usr/local/emhttp/webGui/styles/mayaya-login.css
LOGIN=/usr/local/emhttp/plugins/dynamix/include/.login.php
LANCHOR='autov("/webGui/styles/default-cases.css") ?>">'
LLINE="    <style><?php @readfile('$LDST'); ?></style><!-- mayaya theme -->"
if [ -f "$LSRC" ]; then
    install -m 644 "$LSRC" "$LDST"
    if grep -q 'mayaya-login.css' "$LOGIN"; then
        echo "login page already includes the theme"
    elif grep -qF "$LANCHOR" "$LOGIN"; then
        awk -v anchor="$LANCHOR" -v line="$LLINE" '{print} index($0, anchor) {print line}' "$LOGIN" > "$LOGIN.mayaya.tmp" \
            && cat "$LOGIN.mayaya.tmp" > "$LOGIN" && rm -f "$LOGIN.mayaya.tmp"
        grep -q 'mayaya-login.css' "$LOGIN" && echo "themed login page" || echo "FAILED to theme login page"
    else
        echo "login anchor not found (Unraid update?), login page stays stock"
    fi
fi
