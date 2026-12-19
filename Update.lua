-- Smart Radio TV v1.2 for Jieshuo (Commentary Screen Reader)
-- Developed by All Technology Update
--
-- Pakistan, India and Sports live TV channels in one accessible tool.
-- Channel lists come from the Smart Radio TV GitHub repository:
--   Pakistan.txt, India.txt, Sports.txt
-- Format of every line: Channel Name | Category | Stream URL
-- The lists below are a built-in copy so the tool also opens offline
-- and on first run. Refresh Channels downloads the newest lists and
-- saves them in Download/SmartRadioTVData for offline use.
-- Only free-to-air verified working streams are included.
-- A channel can stop or change by its owner at any time.
--
-- How to use: open the tool, choose Pakistan, India or Sports, choose
-- a category group, then tap a channel to play it. Stop stops the
-- sound. Back goes to the previous screen. Search finds a channel by
-- name in all lists. Internet is needed to play a channel.

require "import"
import "android.widget.*"
import "android.view.*"
import "android.app.*"
import "android.media.*"
import "android.content.*"
import "android.os.*"
import "android.net.Uri"
import "java.io.File"
import "java.io.FileInputStream"
import "java.io.FileOutputStream"
import "java.lang.String"
import "java.lang.Thread"
import "java.lang.Runnable"
import "java.net.URL"
import "java.io.BufferedReader"
import "java.io.InputStreamReader"
pcall(function() import "com.androlua.Http" end)

local VERSION = "1.2"
local BASE = "https://raw.githubusercontent.com/nomanshihzada-lang/Smart-Radio-TV/main/"
local SECTIONS = {
  { key = "Pakistan", file = "Pakistan.txt" },
  { key = "India", file = "India.txt" },
  { key = "Sports", file = "Sports.txt" },
}
local CACHE_DIR = "/storage/emulated/0/Download/SmartRadioTVData/"

-- Built-in copy of the channel lists (offline / first-run fallback).
local FALLBACK = {}
FALLBACK["Pakistan"] = [==[
# Smart Radio TV - Pakistan Channels
# Developed by All Technology Update
# Server manifest+segment tested 19 Dec 2026. Phone playback not guaranteed:
# mjunoon.tv:8087 streams bind their session to the client IP (segments return
# 403 if the phone network changes IP between connections), so they may fail
# on mobile data even though they play server-side.
# Phone test 19 Dec 2026: A-Plus TV IS playing on Ali's phone, so it stays
# active below. Bol Entertainment, ARY Digital, AVT Khyber, KTN, See TV,
# Waseb TV and PTV Home failed on his phone and are commented out below; no
# working alternative stream was found for them. Uncomment only after a
# phone test passes.
# Format: Channel Name | Category | Stream URL

ARY QTV | Pakistan - Backup | https://aryqtvm.aryzap.com/v1/0183ea2a0eec0b8ed5941a38bc76/0183ea2a4e470b8ed5aa4d793457/ARYQTVH264_720p.m3u8
Falak TV | Pakistan - Entertainment | https://falak.rst.ae/index.m3u8
92 News HD (720p) | Pakistan - News | http://92news.vdn.dstreamone.net/92newshd/92hd/playlist.m3u8
Dunya News (720p) [Not 24/7] | Pakistan - News | https://imob.dunyanews.tv/livehd/ngrp:dunyalivehd_2_all/playlist.m3u8
Lahore News (720p) [Not 24/7] | Pakistan - News | https://vcdn.dunyanews.tv/lahorelive/ngrp:lnews_1_all/playlist.m3u8
ABN Urdu (540p) | Pakistan - Religious | https://mediaserver.abnvideos.com/streams/abnurdu.m3u8
Madani Channel English (720p) | Pakistan - Religious | https://streaming.madanichannel.tv/static/streaming-playlists/hls/c6a600b0-82cb-454a-8953-2bb2bb372edc/master.m3u8
Zindagi TV (576p) [Not 24/7] | Pakistan - Undefined | https://5ad386ff92705.streamlock.net/live_transcoder/ngrp:zindagitv.stream_all/chunklist.m3u8
PTV Sports | Pakistan - Sports | http://103.16.24.4:8083/4.m3u8
HUM Sitaray | Pakistan - Entertainment | https://drk6xq0vhn.gpcdn.net/hls/hum_sitaray.m3u8
Hum TV | Pakistan - Entertainment | https://drk6xq0vhn.gpcdn.net/hls/hum_tv.m3u8
Masala TV | Pakistan - Cooking | https://cdn4.mjunoon.tv:8087/streamtest/81M/chunks.m3u8
A-Plus TV | Pakistan - Entertainment | https://cdn4.mjunoon.tv:8087/streamtest/118M/chunks.m3u8
# PHONE-TEST-FAILED 19 Dec 2026, no playable alternative found: Bol Entertainment HD (720p) | Pakistan - Entertainment | https://vodzong.mjunoon.tv:8087/streamtest/Channel5-159-4/playlist.m3u8
# PHONE-TEST-FAILED 19 Dec 2026, no playable alternative found: ARY Digital | Pakistan - Entertainment | https://cdn4.mjunoon.tv:8087/streamtest/84M/chunks.m3u8
# PHONE-TEST-FAILED 19 Dec 2026, no playable alternative found: AVT Khyber | Pakistan - Entertainment | https://vodzong.mjunoon.tv:8087/streamtest/AVTKhyber-114/playlist.m3u8
# PHONE-TEST-FAILED 19 Dec 2026, no playable alternative found: KTN TV | Pakistan - Entertainment | https://vodzong.mjunoon.tv:8087/streamtest/KTN-149/playlist.m3u8
# PHONE-TEST-FAILED 19 Dec 2026, no playable alternative found: See TV | Pakistan - Entertainment | https://vodzong.mjunoon.tv:8087/streamtest/SeeTV-156/playlist.m3u8
# PHONE-TEST-FAILED 19 Dec 2026, no playable alternative found: Waseb TV | Pakistan - Entertainment | https://vodzong.mjunoon.tv:8087/streamtest/WASEB-130/playlist.m3u8
# PHONE-TEST-FAILED 19 Dec 2026, no playable alternative found: PTV Home | Pakistan - Entertainment | http://103.86.132.58:9981/stream/service/2c87c87feb544ce8d317aa60f5cafa62
Jeremiah TV (720p) | Pakistan - General | https://x.streamablecloud.com/stream/hls/jeremiahtv/index.m3u8
JooMusic (720p) | Pakistan - Music | https://livecdn.live247stream.com/joomusic/tv/playlist.m3u8
Jalwa TV | Pakistan - Music | https://vodzong.mjunoon.tv:8087/streamtest/JalwaTV-135/live/135M/chunks.m3u8
8XM | Pakistan - Music | https://vodzong.mjunoon.tv:8087/streamtest/8XM-131/playlist.m3u8
Tag TV | Pakistan - Music | http://cdn11.live247stream.com/tag/tv/playlist.m3u8
24 News HD | Pakistan - News | https://cdn4.mjunoon.tv:8087/streamtest/146M/chunks.m3u8
365 News | Pakistan - News | https://cdn4.mjunoon.tv:8087/streamtest/140M/chunks.m3u8
ABN News (360p) | Pakistan - News | https://vodzong.mjunoon.tv:8087/streamtest/ABN-161/playlist.m3u8
Capital TV | Pakistan - News | https://cdn4.mjunoon.tv:8087/streamtest/111M/chunks.m3u8
M News (1080p) | Pakistan - News | https://cdn.rabta.stream/M-News/index.m3u8
Neo News (720p) | Pakistan - News | https://vodzong.mjunoon.tv:8087/streamtest/Neo-110/playlist.m3u8
Such TV (1080p) | Pakistan - News | https://video.primexsports.com/suchnews/live/playlist.m3u8
Samaa TV (720p) | Pakistan - News | https://vodzong.mjunoon.tv:8087/streamtest/SAMAA-173/playlist.m3u8
Fazal TV (1080p) | Pakistan - Religious | http://cdn9.live247stream.com/punjabitvcanada/tv/playlist.m3u8
Grace Network (720p) | Pakistan - Religious | https://livecdn.live247stream.com/grace/tv/playlist.m3u8
Isaac TV (720p) | Pakistan - Religious | https://livecdn.live247stream.com/isaac/tv/playlist.m3u8
Joshua TV (720p) | Pakistan - Religious | https://livecdn.live247stream.com/joshua/tv/playlist.m3u8
King TV (720p) [Not 24/7] | Pakistan - Religious | https://streamer12.vdn.dstreamone.net/kingtv/kingtv/playlist.m3u8
Paigham Television (576p) | Pakistan - Religious | https://samitaorigin.tangotv.in/PAIGAMTV/SAMITAORIGIN/index.m3u8
PMI TV (720p) [Not 24/7] | Pakistan - Religious | https://cdn.live247stream.com/pmi/tv/playlist.m3u8
Praise TV (720p) | Pakistan - Religious | https://livecdn.live247stream.com/praise/tv/playlist.m3u8
M Sports (1080p) | Pakistan - Sports | https://cdn.rabta.stream/M-Sports/index.m3u8
Discover Pakistan (1080p) | Pakistan - Travel | https://livecdn.live247stream.com/discoverpakistan/web/playlist.m3u8
]==]
FALLBACK["India"] = [==[
# Smart Radio TV - India Channels
# Developed by All Technology Update
# Official / free-to-air verified working channels only. Checked 19 Dec 2026.
# Format: Channel Name | Category | Stream URL

Animax Asia India (1080p) [Geo-blocked] | India - Animation | https://amg02159-kcglobal-amg02159c1-samsung-in-521.playouts.now.amagi.tv/playlist/amg02159-kcglobal-animax-samsungin/playlist.m3u8
9X Jalwa | India - Backup | https://fta.ektv.in/live/161/master.m3u8
E24 | India - Backup | https://fta.ektv.in/live/159/master.m3u8
Insync | India - Backup | https://fta.ektv.in/live/160/master.m3u8
Shubh Cinema TV | India - Backup | https://fta.ektv.in/live/49/49_0.m3u8
History TV18 HD (1080p) [Geo-blocked] | India - Documentary | https://amg01448-amg01448c16-samsung-in-3495.playouts.now.amagi.tv/playlist/amg01448-samsungindia-historychannelenglish-samsungin/playlist.m3u8
India TV Aap Ki Adalat (1080p) | India - Documentary | https://amg01550-amg01550c6-samsung-in-4679.playouts.now.amagi.tv/playlist/amg01550-indiatvfast-indiatvakasamsung-samsungin/playlist.m3u8
Safari TV (576p) | India - Documentary | https://fta.ektv.in/live/410/master.m3u8
Asianet Middle East (576p) | India - Entertainment | https://fta.ektv.in/live/697/master.m3u8
Cine Jomjomat (1080p) | India - Entertainment | https://amg13779-amg13779c1-amgplt0016.playout.now3.amagi.tv/ts-eu-w1-n2/playlist/amg13779-amg13779c1-amgplt0016/playlist.m3u8
DD Malayalam (576p) | India - Entertainment | https://fta.ektv.in/live/680/master.m3u8
DD National HD (1080p) | India - Entertainment | https://fta.ektv.in/live/15/master.m3u8
E 24 (720p) | India - Entertainment | https://amg13643-amg13643c2-amgplt0016.playout.now3.amagi.tv/ts-eu-w1-n2/playlist/amg13643-amg13643c2-amgplt0016/playlist.m3u8
Enterr 10 Bangla (720p) | India - Entertainment | https://amg01448-samsungin-enterr10bangla-samsungin-ad-gg.amagi.tv/playlist/amg01448-samsungin-enterr10bangla-samsungin/playlist.m3u8
Epic Bharat (576p) | India - Entertainment | https://fta.ektv.in/live/471/master.m3u8
Fakt Marathi (576p) | India - Entertainment | https://fta.ektv.in/live/188/master.m3u8
Jaihind TV (576p) | India - Entertainment | https://fta.ektv.in/live/700/master.m3u8
Khushboo Bangla (576p) | India - Entertainment | https://fta.ektv.in/live/375/master.m3u8
Mango Mobile TV (1080p) | India - Entertainment | https://amg01911-mangotv-amg01911c1-xiaomi-in-1270.playouts.now.amagi.tv/playlist/amg01911-mangomassmedia-mangotv-xiaomiin/playlist.m3u8
Manoranjan TV | India - Entertainment | https://fta.ektv.in/live/23/master.m3u8
Mazhavil Manorama HD (1080p) | India - Entertainment | https://fta.ektv.in/live/245/master.m3u8
Swastik Stories (1080p) | India - Entertainment | https://amg14122-amg14122c1-amgplt0835.playout.now3.amagi.tv/playout/amg14122/amg14122c1/amgplt0835/amgplt0835.m3u8
Vasanth TV (576p) | India - Entertainment | https://fta.ektv.in/live/228/master.m3u8
Vendhar TV (576p) | India - Entertainment | https://fta.ektv.in/live/223/master.m3u8
DD Goa (576p) | India - General | https://fta.ektv.in/live/367/master.m3u8
DD Haryana (576p) | India - General | https://fta.ektv.in/live/580/master.m3u8
DD India (1080p) | India - General | https://fta.ektv.in/live/119/119_0.m3u8
DD Madhya Pradesh (576p) | India - General | https://fta.ektv.in/live/578/master.m3u8
DD Odia (576p) | India - General | https://fta.ektv.in/live/384/master.m3u8
DD Sahyadri (576p) | India - General | https://fta.ektv.in/live/187/master.m3u8
DD Tamil (576p) | India - General | https://fta.ektv.in/live/679/master.m3u8
DD Uttarakhand (576p) | India - General | https://fta.ektv.in/live/576/master.m3u8
DD Yadagiri (576p) | India - General | https://fta.ektv.in/live/678/master.m3u8
News 11 (576p) | India - General | https://fta.ektv.in/live/307/master.m3u8
Dhoom Music | India - Indian Bangla | https://fta.ektv.in/live/378/master.m3u8
Unique TV (576p) | India - Kids | https://fta.ektv.in/live/688/master.m3u8
Sansad TV 2 (1080p) | India - Legislative | https://fta.ektv.in/live/298/master.m3u8
All Time Movies (576p) | India - Movies | https://fta.ektv.in/live/54/54_0.m3u8
B4U Movies (576p) | India - Movies | https://fta.ektv.in/live/43/43_0.m3u8
Bhojpuri Cinema (1080p) | India - Movies | https://amg01448-samsungin-enterr10bhojpuri-samsungin-ad-fv.amagi.tv/playlist/amg01448-samsungin-enterr10bhojpuri-samsungin/playlist.m3u8
Epic Bhojpuri (576p) | India - Movies | https://fta.ektv.in/live/467/master.m3u8
Goldmines Action (576p) | India - Movies | https://fta.ektv.in/live/584/master.m3u8
KCM India (1080p) [Geo-blocked] | India - Movies | https://amg02159-amg02159c7-samsung-in-4001.playouts.now.amagi.tv/playlist/amg02159-kcglobal-kcm-samsungin/playlist.m3u8
Maha Movie (576p) | India - Movies | https://fta.ektv.in/live/48/48_0.m3u8
Manoranjan Movies (576p) | India - Movies | https://fta.ektv.in/live/47/47_0.m3u8
MH One Movies (576p) | India - Movies | https://fta.ektv.in/live/639/master.m3u8
Public Movies (576p) | India - Movies | https://fta.ektv.in/live/239/master.m3u8
Studio One + (576p) | India - Movies | https://fta.ektv.in/live/213/master.m3u8
9X Jhakaas (1080p) | India - Music | https://amg01281-9xmediapvtltd-9xjhakaas-samsungin-ci2cs.amagi.tv/playlist/amg01281-9xmediapvtltd-9xjhakaas-samsungin/playlist.m3u8
Epic Music (576p) | India - Music | https://fta.ektv.in/live/469/master.m3u8
ETV Beats (1080p) | India - Music | https://amg00871-amg00871c3-amgplt0173.playout.now3.amagi.tv/ts-eu-w1-n2/playlist/amg00871-amg00871c3-amgplt0173/playlist.m3u8
Music India (576p) | India - Music | https://fta.ektv.in/live/158/master.m3u8
Public Music (576p) | India - Music | https://fta.ektv.in/live/240/master.m3u8
Saga Music Haryanvi | India - Music | https://amg01412-xiaomiasia-sagamusicharyanvi-xiaomi-0v34j.amagi.tv/playlist/amg01412-xiaomiasia-sagamusicharyanvi-xiaomi/playlist.m3u8
Sangeet Marathi (576p) | India - Music | https://fta.ektv.in/live/712/master.m3u8
YRF Music | India - Music | https://amg01412-xiaomiasia-yrfmusic-xiaomi-1rmk2.amagi.tv/playlist/amg01412-xiaomiasia-yrfmusic-xiaomi/playlist.m3u8
ABP Sanjha (576p) | India - News | https://fta.ektv.in/live/641/master.m3u8
Asianet News (1080p) | India - News | https://amg13737-amg13737c1-amgplt0016.playout.now3.amagi.tv/playlist/amg13737-amg13737c1-amgplt0016/playlist.m3u8
DNN (576p) | India - News | https://fta.ektv.in/live/592/master.m3u8
First India News (576p) | India - News | https://fta.ektv.in/live/596/master.m3u8
Gulistan News (576p) | India - News | https://fta.ektv.in/live/427/master.m3u8
Hornbill TV (576p) | India - News | https://fta.ektv.in/live/710/master.m3u8
Ind 24 (576p) | India - News | https://fta.ektv.in/live/98/98_0.m3u8
India News (576p) | India - News | https://fta.ektv.in/live/297/master.m3u8
India News Haryana (576p) | India - News | https://fta.ektv.in/live/590/master.m3u8
India News Punjab/Himachal (576p) | India - News | https://fta.ektv.in/live/642/master.m3u8
India News Uttar Pradesh (576p) | India - News | https://fta.ektv.in/live/304/master.m3u8
INH 24x7 (576p) | India - News | https://fta.ektv.in/live/99/99_0.m3u8
Janta TV (576p) | India - News | https://fta.ektv.in/live/106/106_0.m3u8
K News India (576p) | India - News | https://fta.ektv.in/live/100/100_0.m3u8
Khabrain Abhi Tak (576p) | India - News | https://fta.ektv.in/live/308/master.m3u8
Madhimugam TV (576p) | India - News | https://fta.ektv.in/live/711/master.m3u8
Malai Murasu TV (1080p) | India - News | https://amg17783-amg17783c1-amgplt0173.playout.now3.amagi.tv/playlist/amg17783-amg17783c1-amgplt0173/playlist.m3u8
Mh 1 News (576p) | India - News | https://fta.ektv.in/live/643/master.m3u8
NE News (576p) | India - News | https://fta.ektv.in/live/681/master.m3u8
News 1 India (576p) | India - News | https://fta.ektv.in/live/102/102_0.m3u8
News 24 MP & Chhattisgarh (576p) | India - News | https://fta.ektv.in/live/303/master.m3u8
News Daily 24 (576p) | India - News | https://fta.ektv.in/live/316/master.m3u8
News9Live (1080p) | India - News | https://amg01106-amg01106c3-amgplt0747.playout.now3.amagi.tv/amg01106c3/hls.m3u8
PTC News (576p) | India - News | https://fta.ektv.in/live/182/master.m3u8
Republic TV (1080p) | India - News | https://samsung-republictv.amagi.tv/ts-ap-s1-n1/playlist/samsungin-republictv-samsungindia/playlist.m3u8
Samachar Plus 24x7 (576p) | India - News | https://fta.ektv.in/live/589/master.m3u8
Swadesh News (576p) | India - News | https://fta.ektv.in/live/588/master.m3u8
TV9 Bangla (1080p) | India - News | https://amg01106-amg01106c1-amgplt0747.playout.now3.amagi.tv/amg01106c1/hls.m3u8
TV9 Bharatvarsh (1080p) | India - News | https://amg01106-amg01106c2-amgplt0747.playout.now3.amagi.tv/amg01106c2/hls.m3u8
TV9 Gujarati (1080p) | India - News | https://amg01106-amg01106c6-amgplt0747.playout.now3.amagi.tv/amg01106c6/hls.m3u8
TV9 Kannada (1080p) | India - News | https://amg01106-amg01106c5-amgplt0747.playout.now3.amagi.tv/amg01106c5/hls.m3u8
TV9 Marathi (1080p) | India - News | https://amg01106-amg01106c7-amgplt0747.playout.now3.amagi.tv/amg01106c7/hls.m3u8
TV9 Telugu (1080p) | India - News | https://amg01106-amg01106c4-amgplt0747.playout.now3.amagi.tv/amg01106c4/hls.m3u8
Aastha Telugu (576p) | India - Religious | https://fta.ektv.in/live/702/master.m3u8
ABN TV India (540p) | India - Religious | https://mediaserver.abnvideos.com/streams/abntvindia.m3u8
Awakening TV (576p) | India - Religious | https://fta.ektv.in/live/633/master.m3u8
CVR OM Spiritual (576p) | India - Religious | https://fta.ektv.in/live/705/master.m3u8
Goodness TV (576p) | India - Religious | https://fta.ektv.in/live/704/master.m3u8
iPlus TV | India - Religious | https://5dd3981940faa.streamlock.net/iplustv/iplustv/chunklist_w1445132565.m3u8
Mercy TV (India) (1080p) | India - Religious | https://5dd3981940faa.streamlock.net/mercytv/mercytv/playlist.m3u8
MH One Shraddha (576p) | India - Religious | https://fta.ektv.in/live/344/master.m3u8
Nireekshana TV (576p) | India - Religious | https://fta.ektv.in/live/706/master.m3u8
Paras Gold (576p) | India - Religious | https://fta.ektv.in/live/167/master.m3u8
Peace of Mind TV (576p) | India - Religious | https://fta.ektv.in/live/170/master.m3u8
Travelxp HD (1080p) [Geo-blocked] | India - Travel | https://amg00416-amg00416c9-samsung-in-4882.playouts.now.amagi.tv/playlist/amg00416-travelxp-travelxphd-samsungin/playlist.m3u8
Prarthana Bhawan TV (576p) | India - Undefined | https://fta.ektv.in/live/623/master.m3u8
Raftaar Media (576p) | India - Undefined | https://fta.ektv.in/live/306/master.m3u8
Rengoni (576p) | India - Undefined | https://fta.ektv.in/live/709/master.m3u8
Saam TV (576p) | India - Undefined | https://fta.ektv.in/live/650/master.m3u8
Sarv Dharm Sangam (576p) | India - Undefined | https://fta.ektv.in/live/630/master.m3u8
TV 100 (India) (576p) | India - Undefined | https://fta.ektv.in/live/310/master.m3u8
]==]
FALLBACK["Sports"] = [==[
# Smart Radio TV - Sports Channels
# Developed by All Technology Update
# Free-to-air verified working channels only. Play-tested 19 Dec 2026.
# Format: Channel Name | Category | Stream URL

Bahrain Sports 1 | Sports - Sports | https://5c7b683162943.streamlock.net/live/ngrp:sportsone_all/playlist.m3u8
Bahrain Sports 2 | Sports - Sports | https://5c7b683162943.streamlock.net/live/ngrp:bahrainsportstwo_all/playlist.m3u8
FloHockey | Sports - Sports | https://amg02278-amg02278c2-flosports-worldwide-9916.playouts.now.amagi.tv/playlist.m3u8
HOOP TV | Sports - Sports | https://amg00585-amg00585c9-sportstribal-emea-5518.playouts.now.amagi.tv/ts-eu-w1-n2/playlist/amg00585-sportstribaltvfast-hooptv-sportstribalemea/playlist.m3u8
InTrouble | Sports - Sports | https://amg00861-amg00861c6-stirr-us-8229.playouts.now.amagi.tv/playlist.m3u8
MTRSPT1 | Sports - Sports | https://amg02873-kravemedia-mtrspt1-sportstribal-ajosc.amagi.tv/playlist/amg02873-kravemedia-mtrspt1-sportstribal/playlist.m3u8
Pac-12 Insider | Sports - Sports | https://pac12-firetv.amagi.tv/playlist.m3u8
RACER International | Sports - Sports | https://amg00378-mavtv-amg00378c2-rakuten-us-1048.playouts.now.amagi.tv/playlist/amg00378-mavtvfast-motorsportsnetwork-rakutenus/playlist.m3u8
Solo Calcio Italia | Sports - Sports | https://italiansport-solocalcio-samsung.amagi.tv/playlist.m3u8
Tennis Channel | Sports - Sports | https://amg01444-tennischannelth-tennischannelnl-samsungnl-x3dq1.amagi.tv/playlist/amg01444-tennischannelth-tennischannelnl-samsungnl/playlist.m3u8
TYC Sports | Sports - Sports | https://amg26268-amg26268c14-freelivesports-emea-10267.playouts.now.amagi.tv/ts-us-e2-n2/playlist/amg26268-sportsstudio-tycsports-freelivesportsemea/playlist.m3u8
PTV Sports | Sports - Sports | http://103.16.24.4:8083/4.m3u8
M Sports (1080p) | Sports - Sports | https://cdn.rabta.stream/M-Sports/index.m3u8
]==]

local ctx = this or activity or service
local channels = { Pakistan = {}, India = {}, Sports = {} }
local hadCache = false
local player = nil
local playingChannel = nil
local playGeneration = 0
local currentDlg = nil
local refreshing = false

local function speak(t)
  pcall(function() if service then service.speak(tostring(t)) end end)
end

local function toast(t)
  pcall(function() Toast.makeText(ctx, tostring(t), 0).show() end)
end

local function trim(s)
  return (tostring(s or ""):gsub("^%s*(.-)%s*$", "%1"))
end

-- Parse "Name | Category | URL" lines. Comment lines starting with
-- # and empty lines are skipped. Bad lines are skipped, never crash.
local function parseChannels(text, sectionKey)
  local list = {}
  if not text then return list end
  for line in (tostring(text) .. "\n"):gmatch("(.-)\r?\n") do
    local s = trim(line)
    if s ~= "" and s:sub(1, 1) ~= "#" then
      local name, category, url =
        s:match("^(.-)%s*|%s*(.-)%s*|%s*(%S+)%s*$")
      if name and url and (url:match("^https?://")) then
        name = trim(name)
        category = trim(category)
        if category == "" then category = sectionKey end
        local group = category:match("^.-%s*-%s*(.+)$") or category
        group = trim(group)
        if group == "" then group = "General" end
        list[#list + 1] = {
          name = name, category = category, group = group,
          url = url, section = sectionKey,
        }
      end
    end
  end
  return list
end

local function totalCount()
  local n = 0
  for _, sec in ipairs(SECTIONS) do n = n + #channels[sec.key] end
  return n
end

local function groupsFor(sectionKey)
  local order, map = {}, {}
  for _, ch in ipairs(channels[sectionKey]) do
    if not map[ch.group] then
      map[ch.group] = {}
      order[#order + 1] = ch.group
    end
    local g = map[ch.group]
    g[#g + 1] = ch
  end
  table.sort(order)
  return order, map
end

local function readFile(path)
  local res = nil
  pcall(function()
    local f = File(path)
    if not f.exists() then return end
    local fis = FileInputStream(f)
    local len = f.length()
    local buf = byte[len]
    local total = 0
    while total < len do
      local r = fis.read(buf, total, len - total)
      if r == -1 then break end
      total = total + r
    end
    fis.close()
    res = tostring(String(buf, 0, total, "UTF-8"))
  end)
  return res
end

local function writeFile(path, data)
  local ok = false
  pcall(function()
    local f = File(path)
    local parent = f.getParentFile()
    if parent and not parent.exists() then parent.mkdirs() end
    if f.exists() then f.delete() end
    local fos = FileOutputStream(f, false)
    fos.write(String(data).getBytes("UTF-8"))
    fos.flush()
    fos.close()
    ok = true
  end)
  return ok
end

local function loadData()
  hadCache = false
  for _, sec in ipairs(SECTIONS) do
    local list = {}
    local cached = readFile(CACHE_DIR .. sec.file)
    if cached then list = parseChannels(cached, sec.key) end
    if #list > 0 then
      hadCache = true
    else
      list = parseChannels(FALLBACK[sec.key], sec.key)
    end
    channels[sec.key] = list
  end
end

local function showDlg(dlg)
  if service and dlg then
    pcall(function()
      dlg.getWindow().setType(
        WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY)
    end)
  end
  dlg.show()
end

local function errorDialog(title, msg)
  local text = tostring(msg or "Unknown error")
  pcall(function()
    local dlg = AlertDialog.Builder(ctx)
      .setTitle(title or "Smart Radio TV Error")
      .setMessage(text)
      .setPositiveButton("Copy Error", function()
        pcall(function()
          local cb = ctx.getSystemService(Context.CLIPBOARD_SERVICE)
          cb.setPrimaryClip(ClipData.newPlainText(
            "Smart Radio TV Error", text))
          toast("Error copied")
        end)
      end)
      .setNegativeButton("Close", nil)
      .create()
    showDlg(dlg)
  end)
  speak((title or "Error") .. ". " .. text)
end

-- Fetch one text file. Callback always runs: cb(true, text) or
-- cb(false, errorText). HTTPS only for our repository files.
local function fetchText(url, cb)
  local done = false
  local function finish(ok, data)
    if done then return end
    done = true
    cb(ok, data)
  end
  local usedHttp = false
  pcall(function()
    if Http and Http.get then
      usedHttp = true
      Http.get(url .. "?t=" .. tostring(os.time()),
        function(code, response)
          if code == 200 and response and tostring(response) ~= "" then
            finish(true, tostring(response))
          else
            finish(false, "HTTP " .. tostring(code))
          end
        end)
    end
  end)
  if usedHttp then return end
  local okThread, errThread = pcall(function()
    Thread(Runnable{ run = function()
      local ok, data = pcall(function()
        local conn = URL(url).openConnection()
        conn.setConnectTimeout(15000)
        conn.setReadTimeout(20000)
        conn.setRequestProperty("User-Agent", "SmartRadioTV/" .. VERSION)
        local reader = BufferedReader(
          InputStreamReader(conn.getInputStream(), "UTF-8"))
        local parts = {}
        while true do
          local line = reader.readLine()
          if not line then break end
          parts[#parts + 1] = tostring(line)
        end
        reader.close()
        return table.concat(parts, "\n")
      end)
      Handler(Looper.getMainLooper()).post(Runnable{ run = function()
        if ok and data and data ~= "" then finish(true, data)
        else finish(false, tostring(data)) end
      end })
    end }).start()
  end)
  if not okThread then finish(false, tostring(errThread)) end
end

-- Download Pakistan.txt, India.txt and Sports.txt one by one.
-- A list is replaced and saved only when the download parses to at
-- least one channel, so a bad download never empties the tool.
local function refreshChannels(announce, after)
  if refreshing then
    if announce then speak("Refresh is already running. Please wait") end
    return
  end
  refreshing = true
  if announce then speak("Refreshing channels. Please wait") end
  local index, okCount, before = 1, 0, totalCount()
  local function step()
    if index > #SECTIONS then
      refreshing = false
      local now = totalCount()
      if announce then
        if okCount == #SECTIONS then
          speak("Channels refreshed. " .. now .. " channels. Pakistan "
            .. #channels.Pakistan .. ", India " .. #channels.India
            .. ", Sports " .. #channels.Sports)
        elseif okCount > 0 then
          speak("Refresh partly done. " .. okCount .. " of "
            .. #SECTIONS .. " lists updated. " .. now
            .. " channels in total")
        else
          speak("Refresh failed. Check internet. Showing saved "
            .. "channels. " .. now .. " channels")
        end
      elseif now ~= before then
        speak("Channel lists updated. " .. now .. " channels")
      end
      if after then after(okCount) end
      return
    end
    local sec = SECTIONS[index]
    index = index + 1
    fetchText(BASE .. sec.file, function(ok, data)
      if ok then
        local list = parseChannels(data, sec.key)
        if #list > 0 then
          channels[sec.key] = list
          writeFile(CACHE_DIR .. sec.file, data)
          okCount = okCount + 1
        end
      end
      step()
    end)
  end
  step()
end

local function stopPlayer(announce)
  playGeneration = playGeneration + 1
  if player then
    local name = playingChannel and playingChannel.name or "channel"
    pcall(function() player.stop() end)
    pcall(function() player.release() end)
    player = nil
    playingChannel = nil
    if announce then speak("Stopped " .. name) end
    return true
  end
  if playingChannel then
    local name = playingChannel.name
    playingChannel = nil
    if announce then speak("Stopped " .. name) end
    return true
  end
  if announce then speak("Nothing is playing") end
  return false
end

-- Play the HLS stream sound inside the tool with MediaPlayer.
-- Auto-retry: up to 3 attempts in total. If it still fails, the
-- MediaPlayer error code and extra code are spoken so the failure
-- can be reported exactly. Stop cancels a pending retry.
local function playChannel(ch, setStatus, attempt)
  attempt = attempt or 1
  stopPlayer(false)
  playGeneration = playGeneration + 1
  local myGen = playGeneration
  playingChannel = ch
  if attempt > 1 then
    if setStatus then
      setStatus("Retrying " .. ch.name .. ". Attempt " .. attempt
        .. " of 3. Please wait")
    end
    speak("Retrying " .. ch.name .. ". Attempt " .. attempt .. " of 3")
  else
    if setStatus then
      setStatus("Connecting to " .. ch.name .. ". Please wait")
    end
    speak("Connecting to " .. ch.name .. ". Please wait")
  end
  local function errorText(what, extra)
    local hint = ""
    if extra == -1004 then hint = " Network input output error."
    elseif extra == -1007 then hint = " Stream format not recognised."
    elseif extra == -1010 then hint = " Stream type not supported."
    elseif extra == -110 then hint = " Connection timed out."
    elseif what == 100 then hint = " Server connection lost." end
    return "Error code " .. tostring(what)
      .. ", extra code " .. tostring(extra) .. "." .. hint
  end
  local function failOrRetry(what, extra)
    if myGen ~= playGeneration then return end
    player = nil
    if attempt < 3 then
      local msg = ch.name .. " could not play. "
        .. errorText(what, extra)
        .. " Retrying automatically."
      if setStatus then setStatus(msg) end
      speak(msg)
      Handler(Looper.getMainLooper()).postDelayed(Runnable{
        run = function()
          if myGen ~= playGeneration then return end
          playChannel(ch, setStatus, attempt + 1)
        end }, 1500)
    else
      playingChannel = nil
      local msg = ch.name .. " could not play after 3 attempts. "
        .. errorText(what, extra)
        .. " It may be offline, geo blocked, or changed by its "
        .. "owner. Try Play Again, Watch Video, or another channel"
      if setStatus then setStatus(msg) end
      speak(msg)
    end
  end
  local ok, err = pcall(function()
    player = MediaPlayer()
    pcall(function()
      player.setAudioStreamType(AudioManager.STREAM_MUSIC)
    end)
    pcall(function()
      player.setWakeMode(ctx, PowerManager.PARTIAL_WAKE_LOCK)
    end)
    local headers = luajava.newInstance("java.util.HashMap")
    headers.put("User-Agent",
      "Mozilla/5.0 (Linux; Android) SmartRadioTV/" .. VERSION)
    headers.put("Accept", "*/*")
    local dsOk = pcall(function()
      player.setDataSource(ctx, Uri.parse(ch.url), headers)
    end)
    if not dsOk then player.setDataSource(ch.url) end
    local bufferingSpoken = false
    player.setOnPreparedListener(
      MediaPlayer.OnPreparedListener{ onPrepared = function(p)
        if myGen ~= playGeneration then
          pcall(function() p.release() end)
          return
        end
        local started, startErr = pcall(function() p.start() end)
        if started then
          if setStatus then setStatus("Now playing " .. ch.name) end
          speak(ch.name .. " playing")
        else
          pcall(function() p.release() end)
          if setStatus then
            setStatus(ch.name .. " could not start. "
              .. tostring(startErr))
          end
          failOrRetry(1, 0)
        end
      end })
    player.setOnErrorListener(
      MediaPlayer.OnErrorListener{ onError = function(p, what, extra)
        if myGen ~= playGeneration then return true end
        pcall(function() p.release() end)
        failOrRetry(what, extra)
        return true
      end })
    player.setOnInfoListener(
      MediaPlayer.OnInfoListener{ onInfo = function(p, what, extra)
        if myGen ~= playGeneration then return true end
        if what == 701 and not bufferingSpoken then
          bufferingSpoken = true
          if setStatus then setStatus("Buffering " .. ch.name) end
          speak("Buffering")
        elseif what == 702 then
          bufferingSpoken = false
          if setStatus then setStatus("Now playing " .. ch.name) end
        end
        return true
      end })
    player.setOnCompletionListener(
      MediaPlayer.OnCompletionListener{ onCompletion = function(p)
        if myGen ~= playGeneration then return end
        player = nil
        playingChannel = nil
        pcall(function() p.release() end)
        if setStatus then setStatus(ch.name .. " stream ended") end
        speak(ch.name .. " stream ended")
      end })
    player.prepareAsync()
  end)
  if not ok then
    player = nil
    if attempt < 3 then
      if setStatus then
        setStatus(ch.name .. " could not start. Retrying")
      end
      speak(ch.name .. " could not start. Retrying automatically")
      Handler(Looper.getMainLooper()).postDelayed(Runnable{
        run = function()
          if myGen ~= playGeneration then return end
          playChannel(ch, setStatus, attempt + 1)
        end }, 1500)
    else
      playingChannel = nil
      if setStatus then setStatus(ch.name .. " could not start") end
      errorDialog("Play Error - " .. ch.name,
        "Could not start this channel after 3 attempts.\n\n"
        .. tostring(err) .. "\n\nURL: " .. ch.url)
    end
  end
end

local function watchVideo(ch)
  speak("Opening " .. ch.name .. " video")
  local ok, err = pcall(function()
    local intent = Intent(Intent.ACTION_VIEW)
    intent.setDataAndType(Uri.parse(ch.url), "video/*")
    intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
    ctx.startActivity(intent)
  end)
  if not ok then
    errorDialog("Video Error - " .. ch.name,
      "No video player opened this stream. Play inside Smart Radio "
      .. "TV still works for sound.\n\n" .. tostring(err))
  end
end

-- Screen helpers. Every screen is one dialog with big buttons in a
-- scroll view, so TalkBack / Jieshuo can swipe through them in order.
local showHome, showGroups, showChannelList, showSearch, showAbout,
  showPlayer

local function makeScreen(title, build)
  local scroll = ScrollView(ctx)
  local layout = LinearLayout(ctx)
  layout.setOrientation(1)
  layout.setPadding(24, 16, 24, 16)
  scroll.addView(layout)
  local dlg = LuaDialog(ctx)
  dlg.setTitle(title)
  build(layout)
  dlg.View = scroll
  dlg.setButton("Close", function() stopPlayer(false) end)
  local old = currentDlg
  currentDlg = dlg
  showDlg(dlg)
  if old and old ~= dlg then pcall(function() old.dismiss() end) end
  return dlg
end

local function addHeading(layout, text)
  local tv = TextView(ctx)
  tv.setText(text)
  tv.setTextSize(22)
  tv.setPadding(8, 12, 8, 12)
  tv.setContentDescription(text)
  layout.addView(tv)
  return tv
end

local function addText(layout, text)
  local tv = TextView(ctx)
  tv.setText(text)
  tv.setTextSize(18)
  tv.setPadding(8, 8, 8, 8)
  tv.setContentDescription(text)
  layout.addView(tv)
  return tv
end

local function addButton(layout, label, desc, fn)
  local b = Button(ctx)
  b.setText(label)
  b.setTextSize(20)
  b.setPadding(16, 20, 16, 20)
  b.setContentDescription(desc or label)
  b.onClick = function()
    local ok, err = pcall(fn)
    if not ok then
      errorDialog("Smart Radio TV Error", tostring(err))
    end
  end
  layout.addView(b)
  return b
end

local function addStopButton(layout, rebuild)
  if playingChannel then
    local name = playingChannel.name
    addButton(layout, "Stop Playing - " .. name,
      "Stop Playing. Stops " .. name, function()
        stopPlayer(true)
        if rebuild then rebuild() end
      end)
  end
end

showPlayer = function(ch, backFn)
  local statusView = nil
  local function setStatus(t)
    pcall(function()
      if statusView then
        statusView.setText(t)
        statusView.setContentDescription(t)
      end
    end)
  end
  makeScreen(ch.name, function(layout)
    addHeading(layout, ch.name)
    addText(layout, ch.section .. " - " .. ch.group)
    statusView = addText(layout, "Connecting. Please wait")
    addButton(layout, "Stop",
      "Stop. Stops " .. ch.name, function()
        stopPlayer(true)
        setStatus("Stopped " .. ch.name)
      end)
    addButton(layout, "Play Again",
      "Play Again. Plays " .. ch.name .. " again", function()
        playChannel(ch, setStatus)
      end)
    addButton(layout, "Watch Video",
      "Watch Video. Opens " .. ch.name .. " in a video player app",
      function() watchVideo(ch) end)
    addButton(layout, "Back",
      "Back. Goes back to the channel list. Sound keeps playing",
      function() backFn() end)
  end)
  playChannel(ch, setStatus)
end

showChannelList = function(title, list, backFn, spokenIntro)
  makeScreen(title, function(layout)
    addHeading(layout, title .. ". " .. #list .. " channels")
    addButton(layout, "Back", "Back. Goes to the previous screen",
      function() backFn() end)
    addStopButton(layout, function()
      showChannelList(title, list, backFn, spokenIntro)
    end)
    if #list == 0 then
      addText(layout, "No channels found here. Try Refresh Channels "
        .. "on the home screen")
    end
    for i, ch in ipairs(list) do
      local channel = ch
      addButton(layout, channel.name,
        "Channel " .. i .. " of " .. #list .. ". " .. channel.name
        .. ". " .. channel.section .. ", " .. channel.group
        .. ". Tap to play",
        function()
          showPlayer(channel, function()
            showChannelList(title, list, backFn, spokenIntro)
          end)
        end)
    end
  end)
  if spokenIntro then speak(spokenIntro) end
end

showGroups = function(sectionKey)
  local order, map = groupsFor(sectionKey)
  makeScreen(sectionKey .. " Channels", function(layout)
    addHeading(layout, sectionKey .. " Channels. "
      .. #channels[sectionKey] .. " channels")
    addButton(layout, "Back", "Back. Goes to Smart Radio TV home",
      function() showHome() end)
    addStopButton(layout, function() showGroups(sectionKey) end)
    for i, group in ipairs(order) do
      local g, list = group, map[group]
      addButton(layout, g .. " - " .. #list .. " channels",
        "Category " .. i .. " of " .. #order .. ". " .. sectionKey
        .. " " .. g .. ". " .. #list .. " channels. Tap to open",
        function()
          showChannelList(sectionKey .. " - " .. g, list,
            function() showGroups(sectionKey) end,
            sectionKey .. " " .. g .. ". " .. #list
            .. " channels. Tap a channel to play")
        end)
    end
  end)
  speak(sectionKey .. " Channels. " .. #channels[sectionKey]
    .. " channels in " .. #order .. " categories")
end

showSearch = function()
  local input = nil
  makeScreen("Search Channels", function(layout)
    addHeading(layout, "Search Channels")
    addText(layout, "Type a channel name, then tap Search. "
      .. "Search looks in Pakistan, India and Sports")
    input = EditText(ctx)
    input.setHint("Channel name, for example News")
    input.setTextSize(20)
    input.setSingleLine(true)
    input.setContentDescription(
      "Search box. Type a channel name here")
    layout.addView(input)
    addButton(layout, "Search",
      "Search. Finds channels matching the typed name", function()
        local query = trim(tostring(input.getText()))
        if query == "" then
          speak("Type a channel name first")
          return
        end
        local q = query:lower()
        local results = {}
        for _, sec in ipairs(SECTIONS) do
          for _, ch in ipairs(channels[sec.key]) do
            local hay = (ch.name .. " " .. ch.category .. " "
              .. ch.section):lower()
            if hay:find(q, 1, true) then
              results[#results + 1] = ch
            end
          end
        end
        showChannelList("Search - " .. query, results,
          function() showSearch() end,
          #results .. " channels found for " .. query)
      end)
    addButton(layout, "Back", "Back. Goes to Smart Radio TV home",
      function() showHome() end)
    addStopButton(layout, function() showSearch() end)
  end)
  speak("Search Channels. Type a channel name, then tap Search")
end

showAbout = function()
  makeScreen("About Smart Radio TV", function(layout)
    addHeading(layout, "Smart Radio TV")
    addText(layout, "Version " .. VERSION)
    addText(layout, "Developed by All Technology Update")
    addText(layout, "Pakistan channels: " .. #channels.Pakistan
      .. ". India channels: " .. #channels.India
      .. ". Sports channels: " .. #channels.Sports
      .. ". Total: " .. totalCount() .. " channels")
    addText(layout, "How to use: choose Pakistan, India or Sports, "
      .. "choose a category, then tap a channel to play it. "
      .. "Stop stops the sound. Back goes to the previous screen. "
      .. "Search finds a channel by name. Refresh Channels "
      .. "downloads the newest channel lists")
    addText(layout, "Only official and free-to-air verified working "
      .. "streams are included. A channel can stop, move or become "
      .. "geo blocked by its owner at any time. Internet is needed "
      .. "to play a channel")
    addButton(layout, "Back", "Back. Goes to Smart Radio TV home",
      function() showHome() end)
  end)
  speak("About Smart Radio TV. Version " .. VERSION
    .. ". Developed by All Technology Update. " .. totalCount()
    .. " channels")
end

showHome = function()
  makeScreen("Smart Radio TV", function(layout)
    addHeading(layout, "Smart Radio TV")
    addText(layout, totalCount() .. " channels. "
      .. "Developed by All Technology Update")
    addStopButton(layout, function() showHome() end)
    for _, sec in ipairs(SECTIONS) do
      local key = sec.key
      addButton(layout,
        key .. " Channels - " .. #channels[key] .. " channels",
        key .. " Channels. " .. #channels[key]
        .. " channels. Tap to open categories",
        function() showGroups(key) end)
    end
    addButton(layout, "Search Channels",
      "Search Channels. Find a channel by name in all lists",
      function() showSearch() end)
    addButton(layout, "Refresh Channels",
      "Refresh Channels. Downloads the newest Pakistan, India and "
      .. "Sports lists", function()
        refreshChannels(true, function() showHome() end)
      end)
    addButton(layout, "About",
      "About Smart Radio TV. Version and developer information",
      function() showAbout() end)
  end)
end

-- Test hook for offline simulation only. On the phone this global is
-- never set, so the tool opens normally.
if SMART_RADIO_TV_TEST then
  loadData()
  return {
    version = VERSION, base = BASE, parseChannels = parseChannels,
    groupsFor = groupsFor, channels = channels,
    totalCount = totalCount, fallback = FALLBACK,
  }
end

if not ctx then return true end

local okMain, errMain = pcall(function()
  loadData()
  showHome()
  speak("Smart Radio TV opened. " .. totalCount()
    .. " channels. Pakistan " .. #channels.Pakistan .. ", India "
    .. #channels.India .. ", Sports " .. #channels.Sports
    .. ". Choose a category")
  -- Quietly get the newest lists in the background. The saved or
  -- built-in lists above are used right away, so opening never waits.
  Handler(Looper.getMainLooper()).postDelayed(Runnable{ run = function()
    refreshChannels(false, nil)
  end }, 1200)
end)
if not okMain then
  errorDialog("Smart Radio TV could not open", tostring(errMain))
end

return true
