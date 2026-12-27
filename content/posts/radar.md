+++
draft = false
title = 'Radar'
description = "Radar viewers, live CONUS mosaic, VCP and dual-pol tables, beam height chart, and loops"
+++

<div class="wx-cols">
  <div class="wx-box">
    <div class="wx-box-title">Live radar and viewers</div>
    <div class="wx-box-body">
      <ul>
        <li><a href="https://radar.weather.gov/" target="_blank" rel="nofollow noopener noreferrer">NWS Radar</a></li>
        <li><a href="https://weather.cod.edu/satrad/?parms=continental-conus-comp_radar" target="_blank" rel="nofollow noopener noreferrer">College of DuPage Mosaic</a></li>
        <li><a href="https://mrms.nssl.noaa.gov/" target="_blank" rel="nofollow noopener noreferrer">NSSL MRMS</a> (multi-radar products)</li>
        <li><a href="https://mesonet.agron.iastate.edu/current/mcview.phtml" target="_blank" rel="nofollow noopener noreferrer">IEM NEXRAD Mosaic</a></li>
        <li><a href="https://github.com/dpaulat/supercell-wx" target="_blank" rel="nofollow noopener noreferrer">Supercell WX</a> (open-source desktop viewer)</li>
        <li><a href="https://www.grlevelx.com/" target="_blank" rel="nofollow noopener noreferrer">GRLevelX</a> (GR2Analyst and GRLevel3)</li>
      </ul>
    </div>
  </div>
  <div class="wx-box">
    <div class="wx-box-title">Archives, training, and raw data</div>
    <div class="wx-box-body">
      <ul>
        <li><a href="https://wx.erau.edu/faculty/mullerb/Wx365/Volume_coverage_patterns/vcp.html" target="_blank" rel="nofollow noopener noreferrer">An explanation of VCPs</a> <span class="muted">(broken HTTPS cert)</span></li>
        <li><a href="https://training.weather.gov/wdtd/" target="_blank" rel="nofollow noopener noreferrer">NWS WDTD</a> (Warning Decision Training)</li>
        <li><a href="https://mesonet.agron.iastate.edu/" target="_blank" rel="nofollow noopener noreferrer">Iowa State Mesonet (IEM)</a></li>
        <li><a href="https://mesonet.agron.iastate.edu/vtec/" target="_blank" rel="nofollow noopener noreferrer">IEM VTEC Browser</a> (warning history)</li>
        <li><a href="https://www.ncei.noaa.gov/products/radar/next-generation-weather-radar" target="_blank" rel="nofollow noopener noreferrer">NCEI NEXRAD Data</a> (Level II/III archive)</li>
        <li><a href="https://registry.opendata.aws/noaa-nexrad/" target="_blank" rel="nofollow noopener noreferrer">AWS Open Data NEXRAD</a> (Level II S3 bucket)</li>
        <li><a href="https://registry.opendata.aws/noaa-mrms-pds/" target="_blank" rel="nofollow noopener noreferrer">AWS Open Data MRMS</a></li>
      </ul>
    </div>
  </div>
</div>

## Live CONUS radar mosaic

<div class="wx-live-card">
  <a href="https://radar.weather.gov/" target="_blank" rel="nofollow noopener noreferrer">
    <img src="https://radar.weather.gov/ridge/standard/CONUS-LARGE_loop.gif" width="3400" height="1600" loading="lazy" decoding="async" alt="Live animated NWS CONUS radar mosaic" />
  </a>
  <div class="wx-live-cap">
    <span class="wx-caption-title">NWS CONUS base reflectivity loop</span>
    <span class="mono muted">live from radar.weather.gov</span>
  </div>
</div>

## NEXRAD volume coverage patterns (VCPs)

<div class="wx-table-wrap">
  <table class="wx-table">
    <thead>
      <tr>
        <th>VCP</th>
        <th class="num">Tilts</th>
        <th class="num">Scan time</th>
        <th>Use</th>
      </tr>
    </thead>
    <tbody>
      <tr><td class="mono nowrap">VCP 12</td><td class="mono num">14</td><td class="mono num">~4.5 min</td><td>Fast severe convective scanning (0.5&deg; to 19.5&deg;)</td></tr>
      <tr><td class="mono nowrap">VCP 212</td><td class="mono num">14</td><td class="mono num">~4.5 min</td><td>Same tilts as VCP 12 with SZ-2 range unfolding</td></tr>
      <tr><td class="mono nowrap">VCP 112</td><td class="mono num">14</td><td class="mono num">~5.5 min</td><td>Tropical systems and strong widespread winds (MPDA dealiasing)</td></tr>
      <tr><td class="mono nowrap">VCP 215</td><td class="mono num">15</td><td class="mono num">~6.5 min</td><td>General precipitation and winter storms</td></tr>
      <tr><td class="mono nowrap">VCP 35</td><td class="mono num">9</td><td class="mono num">~7.0 min</td><td>Default clear-air mode and light drizzle (0.5&deg; to 6.4&deg;)</td></tr>
      <tr><td class="mono nowrap">VCP 31</td><td class="mono num">5</td><td class="mono num">~10.0 min</td><td>Long-pulse clear-air mode for weak boundaries or light snow</td></tr>
    </tbody>
  </table>
</div>

## Dual-pol and velocity moments

<div class="wx-table-wrap">
  <table class="wx-table">
    <thead>
      <tr>
        <th>Product</th>
        <th>Units</th>
        <th>What to look for</th>
      </tr>
    </thead>
    <tbody>
      <tr><td class="mono nowrap">Z (REF)</td><td class="mono nowrap">dBZ</td><td>Precip intensity, hail core (&gt;60 dBZ), hook echo, BWER aloft</td></tr>
      <tr><td class="mono nowrap">V (VEL)</td><td class="mono nowrap">kt</td><td>Ground-relative radial wind, damaging straight-line outflow</td></tr>
      <tr><td class="mono nowrap">SRV</td><td class="mono nowrap">kt</td><td>Storm-relative velocity, low- and mid-level mesocyclone couplets</td></tr>
      <tr><td class="mono nowrap">ZDR</td><td class="mono nowrap">dB</td><td>Drop shape; ZDR arc on inflow edge, ZDR column marking updraft</td></tr>
      <tr><td class="mono nowrap">CC</td><td class="mono nowrap">0&ndash;1</td><td>Target uniformity; low CC (&lt;0.85) colocated with couplet flags debris (TDS)</td></tr>
      <tr><td class="mono nowrap">KDP</td><td class="mono nowrap">&deg;/km</td><td>Heavy liquid rain rate (insensitive to hail contamination)</td></tr>
      <tr><td class="mono nowrap">SW</td><td class="mono nowrap">kt</td><td>Velocity spread inside a gate; flags turbulence or folded areas</td></tr>
    </tbody>
  </table>
</div>

{{<wx-beam-diagram>}}

<div class="wx-box">
  <div class="wx-box-title">Quick storm interrogation steps</div>
  <div class="wx-box-body">
    <ol class="wx-checklist">
      <li>Check distance from the radar site first so you know how high the 0.5&deg; beam is slicing</li>
      <li>Look at base reflectivity for inflow notch, hook, bow, or broken-S signature</li>
      <li>Check SRV at 0.5&deg; for inbound/outbound gate-to-gate shear and storm-motion alignment</li>
      <li>Cross-check CC and ZDR on any tight couplet for a tornado debris signature or ZDR arc</li>
      <li>Step up through higher tilts (1.3&deg;, 2.4&deg;, 4.0&deg;) for mid-level rotation, BWER, and hail core</li>
    </ol>
  </div>
</div>

{{<wx-loops glob="images/radar/*.mp4" sortOrder="asc" heading="Saved radar loops">}}
