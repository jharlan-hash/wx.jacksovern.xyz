+++
draft = false
title = 'LearnGen'
description = "NWS warning practice web app and ChaseSync footage geolocation tool"
+++

LearnGen is a desktop web app I'm building to practice being an NWS forecaster. You pick an archived storm event, watch the radar and environment data come in without knowing what happened ahead of time, and issue Tornado and Severe Thunderstorm warning polygons. The forecasts are graded, and the storms thankfully aren't real.

It runs at [learn.jacksovern.xyz](https://learn.jacksovern.xyz/) <span class="muted">(behind Cloudflare Access for now while I keep tuning the grading math and continuous clock)</span>.

## How a session works

<div class="wx-cols">
  <div class="wx-box">
    <div class="wx-box-title">Briefing</div>
    <div class="wx-box-body">
      <p>Scenarios only show the office and date (like <code>DMX, 21 May 2024</code>) so the outcome isn't spoiled. Before the clock starts, you get the pre-event SPC Day 1 outlook, mesoscale discussions, and Skew-T/hodograph soundings from HRRR/RAP and observed RAOBs with MLCAPE, MLCIN, 0-1 km SRH, and STP.</p>
    </div>
  </div>
  <div class="wx-box">
    <div class="wx-box-title">Warning operations</div>
    <div class="wx-box-body">
      <p>A server-owned clock steps through the case volume by volume (untimed or timed, with continuous sweep-by-sweep playback in progress). Everything is gated by realistic broadcast latency so later scans, LSRs, or radar outages (like Mayfield 2021) never leak early.</p>
    </div>
  </div>
</div>

The workspace is desktop-only and keyboard-driven, modeled after AWIPS and WarnGen:

- 1-panel and 4-panel synchronized radar views with `REF`, `VEL`, `SRV`, `CC`, `ZDR`, `SW`, plus NEXRAD Level III products (`NROT`, `EET`, `VIL`, `KDP`, `HCA`), storm attributes (`TVS`, `HI`, `MD`, `STI`), backup radar switching, and vertical cross-sections (`RHI`)
- 2-minute MRMS overlays (`MESH`, 0-2 km `AzShear`), 5-minute GOES Visible and Clean IR, ASOS/METAR surface obs, hourly HRRR/RAP mesoanalysis contours, and live beam-intersection 0 &deg;C / -20 &deg;C isotherms
- Click-by-click polygon drawing and WarnGen track boxes (single cell or line mode), clipped to the CWA in `EPSG:5070`, with full issue, trim, upgrade, and cancel lifecycle
- Practice runs (can toggle the real WFO's warnings as they arrive) and Scored runs (official warnings stay hidden until Debrief)
- Debrief replay comparing your polygons against the real WFO on the same timeline, with MRMS swaths and NOAA DAT surveyed damage tracks, EF contours, and survey photos

It also has a separate Surface Analysis minigame (`/surface/`) where you draw fronts and highs/lows over METAR plots and get scored 0 to 100 against archived WPC `CODSUS` bulletins.

## How grading works

Warnings are graded against real verification data (NOAA DAT surveyed tornado tracks, LSRs, MRMS swaths, and NCEI Storm Data), not against official warnings. The real WFO's warnings go through the exact same grader as a benchmark, and I don't tune the constants to push NWS scores to 100.

Formula: `S = 100 * R * (1 - Phi) + G`

<div class="wx-table-wrap">
  <table class="wx-table">
    <thead>
      <tr>
        <th>Term</th>
        <th>What it measures</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td class="mono nowrap">Recall (R)</td>
        <td>Time-resolved coverage weighted by truth confidence and EF tier (1 / 3 / 8 for EF0-1 / EF2-3 / EF4-5). Under-warning hurts more than over-warning, and full lead credit starts at 15 min for tornadoes and 20 min for severe thunderstorms</td>
      </tr>
      <tr>
        <td class="mono nowrap">False alarm (Phi)</td>
        <td>Unverified warning space-time area (km&sup2;&middot;min) outside spatial/temporal verification buffers (8 km / 10 min for TOR, 15 km / 15 min for SVR), passed through a saturating Hill curve so blanketing the whole CWA scores under 5</td>
      </tr>
      <tr>
        <td class="mono nowrap">Gap catch (G)</td>
        <td>Up to 15 bonus points if you earn solid credit on a high-confidence hazard the real WFO missed or caught late, scaled by <code>1 - Phi</code> so spraying warnings can't farm it</td>
      </tr>
    </tbody>
  </table>
</div>

## Cases and stack

20+ archived U.S. events across 4 difficulty tiers, including Greenfield (2024), Elkhorn (2024), Iowa Derecho (2020), Mayfield (2021), Rolling Fork (2023), Andover (2022), Nashville (2020), Houston (2024), Ida NJ (2021), plus null/bust days like Lubbock (2024) and a 7-step tutorial case. Each case bundle runs roughly 15 to 35 GB of archived radar and environment data, all self-hosted on my homelab.

<div class="wx-table-wrap">
  <table class="wx-table">
    <thead>
      <tr>
        <th>Layer</th>
        <th>Stack</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td class="nowrap">Frontend</td>
        <td>TypeScript, Vite, MapLibre GL JS, custom WebGL2 polar radar renderer (Py-ART 4/3-Earth beam model, 256 MB GPU texture cache, optional offline Natural Earth basemap)</td>
      </tr>
      <tr>
        <td class="nowrap">Backend</td>
        <td>Python 3.12+ stdlib <code>http.server</code> (no web framework), SQLite, Shapely, PyProj (<code>EPSG:5070</code>), NumPy, Py-ART, MetPy, and a Textual ingest TUI</td>
      </tr>
      <tr>
        <td class="nowrap">Data sources</td>
        <td>AWS NEXRAD Level II, GCP/NCEI Level III, AWS MRMS, GOES ABI L2, HRRR/RAP GRIB2, Iowa Environmental Mesonet (SBW/VTEC, LSRs, RAOBs, ASOS, MDs, CODSUS), NOAA DAT, SPC, and NCEI Storm Data</td>
      </tr>
    </tbody>
  </table>
</div>

## ChaseSync (companion tool)

ChaseSync is a local tool I'm building to reconstruct where, when, and which way storm-chase footage was filmed. You scrub a video frame by frame, pin the camera on a map where you know the spot, add heading and UTC time anchors, and export a `.chasesync.json` file that LearnGen can play back synced with the Debrief timeline.

It refuses to guess past what you told it:

- Measured position at an anchor (solid green marker)
- Derived position between anchors, shown as the 30 m/s reachable area (hollow amber marker, no straight-line guess)
- Unknown whenever that reachable area gets wider than 2 km (no marker shown)

Everything stays local on disk (Python 3.11+, `uv`, `ffprobe`, local web UI) and videos are referenced by path and SHA-256 instead of being uploaded.
