# Skyworth E900V21E vendor properties (complete set derived from stock A7 build.prop)

# Platform & Display
PRODUCT_PROPERTY_OVERRIDES += \
    ro.vendor.platform.has.mbxuimode=true \
    ro.vendor.platform.has.realoutputmode=true \
    ro.vendor.platform.need.display.hdmicec=true \
    ro.vendor.platform.support.dolby=true \
    ro.vendor.platform.support.dts=true \
    ro.vendor.platform.disable.audiorawout=false \
    ro.hdmi.device_type=4 \
    ro.sf.lcd_density=240 \
    ro.sf.full_activemode=false \
    sys.fb.bits=32 \
    sys.open.deepcolor=true \
    sys.ignore.inativecec=true \
    ro.sys.hdmiin.enable=true \
    mbx.hdmiin.switchfull=false \
    mbx.hdmiin.videolayer=false \
    persist.sys.hdmi.keep_awake=false \
    persist.sys.dts.edid=false \
    debug.sf.latch_unsignaled=1 \
    debug.hwui.render_dirty_regions=false \
    ro.hwui.texture_cache_size=64.0f

# Network / WiFi / BT / PPPoE
PRODUCT_PROPERTY_OVERRIDES += \
    ro.radio.noril=true \
    wifi.interface=wlan0 \
    ro.wifi.channels=11 \
    config.disable_bluetooth=false \
    ro.net.pppoe=true \
    ro.platform.has.pppoe=true \
    net.tethering.noprovisioning=true \
    ro.autoconnectbt.isneed=true \
    ro.autoconnectbt.macprefix=00:CD:FF \
    ro.autoconnectbt.btclass=50c \
    ro.autoconnectbt.nameprefix=Amlogic_RC

# Media / Codecs / Player
PRODUCT_PROPERTY_OVERRIDES += \
    media.amplayer.enable=true \
    media.amplayer.seekkeyframe=true \
    media.amplayer.enable-acodecs=ac3,eac3,rm,dts \
    media.amplayer.thumbnail=true \
    media.amplayer.dsource4local=1 \
    media.amplayer.dropwaitxms=100 \
    media.amsuperplayer.enable=true \
    media.amsuperplayer.m4aplayer=STAGEFRIGHT_PLAYER \
    media.amsuperplayer.defplayer=PV_PLAYER \
    media.arm.audio.decoder=ape,flac,dts,ac3,eac3,wma,wmapro,mp3,aac,vorbis,raac,cook,amr,pcm,adpcm,aac_latm,rm \
    media.omx.display_mode=1 \
    media.libplayer.seek.fwdsearch=1 \
    media.libplayer.curlenable=true \
    media.libplayer.modules=vhls_mod,dash_mod,curl_mod,prhls_mod,vm_mod,bluray_mod \
    libplayer.livets.softdemux=1 \
    libplayer.netts.recalcpts=1 \
    libplayer.slowsync.disable=true \
    media.wfd.use-pcm-audio=false \
    media.wfd.videoresolution-type=1 \
    media.wfd.videoresolution-group=0 \
    media.wfd.videoframerate=24 \
    media.wfd.video-bitrate=2000000 \
    media.html5videowin.enable=1 \
    ro.audio.mapvalue=0,0,0,0 \
    drm.service.enabled=1 \
    service.bootvideo=0

# Camera (USB only)
PRODUCT_PROPERTY_OVERRIDES += \
    camera.disable_zsl_mode=1 \
    rw.camera.usb.faceback=true \
    ro.media.camera_preview.maxsize=1920x1080 \
    ro.media.camera_preview.limitedrate=1920x1080x30,1280x720x30,640x480x30,320x240x28 \
    ro.media.camera_preview.usemjpeg=1

# Storage & 1GB DDR3 memory tuning
PRODUCT_PROPERTY_OVERRIDES += \
    persist.fw.force_adoptable=true \
    ro.lmk.critical=800 \
    ro.config.low_ram=true

# ADB over network / debugging
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    ro.adb.secure=0

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.debuggable=1

PRODUCT_PROPERTY_OVERRIDES += \
    service.adb.tcp.port=5555

