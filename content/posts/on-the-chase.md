+++
draft = false
title = 'On the chase'
description = "METAR lookup, surface obs, text products, METAR codes, and past-event archives"
+++

{{<wx-metar>}}

<div class="wx-cols">
  <div class="wx-box">
    <div class="wx-box-title">Live obs and field tools</div>
    <div class="wx-box-body">
      <ul>
        <li><a href="https://weather.rap.ucar.edu/" target="_blank" rel="nofollow noopener noreferrer">Live Surface Maps from UCAR</a></li>
        <li><a href="https://www.wpc.ncep.noaa.gov/sfc/sfcobs/sfcobs.shtml" target="_blank" rel="nofollow noopener noreferrer">WPC Surface Observations</a></li>
        <li><a href="https://aviationweather.gov/data/metar/" target="_blank" rel="nofollow noopener noreferrer">Aviation Weather METARs</a></li>
        <li><a href="https://www.weather.gov/wrh/timeseries" target="_blank" rel="nofollow noopener noreferrer">NWS Time Series</a></li>
        <li><a href="https://mesonet.agron.iastate.edu/wx/afos/" target="_blank" rel="nofollow noopener noreferrer">Iowa State AFOS</a> (NWS text products)</li>
        <li><a href="https://mesonet.agron.iastate.edu/lsr/" target="_blank" rel="nofollow noopener noreferrer">IEM LSR Map</a> (local storm reports)</li>
        <li><a href="https://www.spotternetwork.org/" target="_blank" rel="nofollow noopener noreferrer">Spotter Network</a></li>
        <li><a href="https://www.lightningmaps.org/" target="_blank" rel="nofollow noopener noreferrer">LightningMaps</a></li>
        <li><a href="https://www.weather.gov/skywarn" target="_blank" rel="nofollow noopener noreferrer">NWS Skywarn</a></li>
      </ul>
    </div>
  </div>
  <div class="wx-box">
    <div class="wx-box-title">Archives and verification</div>
    <div class="wx-box-body">
      <ul>
        <li><a href="https://www.spc.noaa.gov/exper/archive/" target="_blank" rel="nofollow noopener noreferrer">SPC Event Archive</a></li>
        <li><a href="https://www.spc.noaa.gov/climo/online/" target="_blank" rel="nofollow noopener noreferrer">SPC Storm Reports</a></li>
        <li><a href="https://www.spc.noaa.gov/climo/" target="_blank" rel="nofollow noopener noreferrer">SPC Severe Weather Climatology</a></li>
        <li><a href="https://www.spc.noaa.gov/climo/dataviewer/" target="_blank" rel="nofollow noopener noreferrer">SPC Hazards Climatology</a></li>
        <li><a href="https://www.spc.noaa.gov/exper/compmap/" target="_blank" rel="nofollow noopener noreferrer">SPC Compmap</a></li>
        <li><a href="https://apps.dat.noaa.gov/stormdamage/damageviewer/" target="_blank" rel="nofollow noopener noreferrer">NOAA Damage Assessment Toolkit</a> (DAT tornado surveys)</li>
        <li><a href="https://mesonet.agron.iastate.edu/cow/" target="_blank" rel="nofollow noopener noreferrer">IEM Cow</a> (NWS warning verification)</li>
      </ul>
    </div>
  </div>
</div>

## Common METAR shorthand

<div class="wx-table-wrap">
  <table class="wx-table">
    <thead>
      <tr>
        <th>Code</th>
        <th>Meaning</th>
        <th>Code</th>
        <th>Meaning</th>
      </tr>
    </thead>
    <tbody>
      <tr><td class="mono nowrap">TS / +TSRA</td><td>Thunderstorm / heavy rain with thunder</td><td class="mono nowrap">VCTS</td><td>Thunderstorm in vicinity (5&ndash;10 sm)</td></tr>
      <tr><td class="mono nowrap">GR / GS</td><td>Hail (&ge;5 mm) / small hail or graupel</td><td class="mono nowrap">CB / TCU</td><td>Cumulonimbus / towering cumulus</td></tr>
      <tr><td class="mono nowrap">FC / +FC</td><td>Funnel cloud / tornado or waterspout</td><td class="mono nowrap">BKN / OVC</td><td>Broken (5/8&ndash;7/8) / overcast (8/8)</td></tr>
      <tr><td class="mono nowrap">SQ</td><td>Squall (sudden wind jump &ge;16 kt)</td><td class="mono nowrap">PK WND</td><td>Peak wind gust since last report</td></tr>
      <tr><td class="mono nowrap">BR / HZ</td><td>Mist / haze</td><td class="mono nowrap">PRESFR</td><td>Pressure falling rapidly</td></tr>
    </tbody>
  </table>
</div>

<div class="wx-box">
  <div class="wx-box-title">Surface obs check order</div>
  <div class="wx-box-body">
    <ol class="wx-checklist">
      <li>Find the dryline, warm front, or outflow boundaries from wind shifts and dewpoint drops</li>
      <li>Look for dewpoint pooling and tight temp/dewpoint spreads (lower LCLs)</li>
      <li>Watch for backed surface winds (SE/E) near the warm front or triple point</li>
      <li>Check remarks for <code>PRESFR</code> (falling pressure) and gusty outflow shifts</li>
      <li>Match obs against Band 2 visible satellite to see where agitated cumulus is building</li>
    </ol>
  </div>
</div>
