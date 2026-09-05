#! /bin/bash
# a small script that should run daily (hourly?) to update any images that may need to be updated. there are several use cases for this. i will not get into any of them here. figure it out.

export MAIN=/home/jack/Projects/web/wx.jacksovern.xyz/

wget https://tropic.ssec.wisc.edu/real-time/mtpw2/webAnims/tpw_nrl_colors/global2/mimictpw_global2_latest.gif --output-document ./assets/images/satellite/mimictpw_global2_latestfp.gif
