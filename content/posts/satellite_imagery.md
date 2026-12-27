+++
draft = false
title = 'Satellite imagery'
description = "GOES live views, ABI band table, microwave/TPW tools, archives, and saved loops"
+++

<div class="wx-cols">
  <div class="wx-box">
    <div class="wx-box-title">Live viewers</div>
    <div class="wx-box-body">
      <ul>
        <li><a href="https://www.star.nesdis.noaa.gov/goes/" target="_blank" rel="nofollow noopener noreferrer">NOAA NESDIS GOES Imagery</a></li>
        <li><a href="https://rammb-slider.cira.colostate.edu/" target="_blank" rel="nofollow noopener noreferrer">RAMMB SLIDER</a> (live GOES and Himawari)</li>
        <li><a href="https://weather.cod.edu/satrad/" target="_blank" rel="nofollow noopener noreferrer">College of DuPage SatRad</a></li>
        <li><a href="https://realearth.ssec.wisc.edu/" target="_blank" rel="nofollow noopener noreferrer">SSEC RealEarth</a></li>
        <li><a href="https://worldview.earthdata.nasa.gov/" target="_blank" rel="nofollow noopener noreferrer">NASA Worldview</a> (TEMPO, OMPS, TROPOMI, VIIRS)</li>
        <li><a href="https://tropic.ssec.wisc.edu/real-time/mimtc2/tc.shtml" target="_blank" rel="nofollow noopener noreferrer">Morphed Integrated Microwave Imagery at CIMSS</a></li>
        <li><a href="https://tropic.ssec.wisc.edu/real-time/mtpw2/product.php?color_type=tpw_nrl_colors&prod=global2&timespan=24hrs&anim=anigf" target="_blank" rel="nofollow noopener noreferrer">MIMIC-Total Precipitable Water</a></li>
      </ul>
    </div>
  </div>
  <div class="wx-box">
    <div class="wx-box-title">Archives and reading</div>
    <div class="wx-box-body">
      <ul>
        <li><a href="https://mesonet.agron.iastate.edu/archive/codsat" target="_blank" rel="nofollow noopener noreferrer">Iowa State Satellite Archive</a></li>
        <li><a href="https://registry.opendata.aws/noaa-goes/" target="_blank" rel="nofollow noopener noreferrer">AWS Open Data GOES</a> (ABI L2 archive)</li>
        <li><a href="https://cimss.ssec.wisc.edu/satellite-blog/" target="_blank" rel="nofollow noopener noreferrer">CIMSS Satellite Blog</a></li>
        <li><a href="https://www.aoml.noaa.gov/hrd/iwtc/0-3Velden-Hawkins.html" target="_blank" rel="nofollow noopener noreferrer">The Increasing Role of Weather Satellites in Tropical Cyclone Analysis and Forecasting</a></li>
      </ul>
    </div>
  </div>
</div>

## Live GOES GeoColor (CONUS)

<div class="wx-cols">
  <div class="wx-live-card">
    <a href="https://www.star.nesdis.noaa.gov/goes/conus.php?sat=G19" target="_blank" rel="nofollow noopener noreferrer">
      <img src="https://cdn.star.nesdis.noaa.gov/GOES19/ABI/CONUS/GEOCOLOR/1250x750.jpg" alt="Live GOES-19 East CONUS GeoColor satellite image" />
    </a>
    <div class="wx-live-cap">
      <span class="wx-caption-title">GOES-19 (East) GeoColor</span>
      <span class="mono muted">live from star.nesdis.noaa.gov</span>
    </div>
  </div>
  <div class="wx-live-card">
    <a href="https://www.star.nesdis.noaa.gov/goes/conus.php?sat=G18" target="_blank" rel="nofollow noopener noreferrer">
      <img src="https://cdn.star.nesdis.noaa.gov/GOES18/ABI/CONUS/GEOCOLOR/1250x750.jpg" alt="Live GOES-18 West CONUS GeoColor satellite image" />
    </a>
    <div class="wx-live-cap">
      <span class="wx-caption-title">GOES-18 (West) GeoColor</span>
      <span class="mono muted">live from star.nesdis.noaa.gov</span>
    </div>
  </div>
</div>

## Key GOES-R ABI bands

<div class="wx-table-wrap">
  <table class="wx-table">
    <thead>
      <tr>
        <th class="num">Band</th>
        <th class="num">&lambda; (&mu;m)</th>
        <th class="num">Nadir res</th>
        <th>Name</th>
        <th>Main use</th>
      </tr>
    </thead>
    <tbody>
      <tr><td class="mono num">2</td><td class="mono num">0.64</td><td class="mono num">0.5 km</td><td>Red visible</td><td>Daytime cu fields, boundaries, overshooting tops</td></tr>
      <tr><td class="mono num">3</td><td class="mono num">0.86</td><td class="mono num">1.0 km</td><td>Veggie (NIR)</td><td>Land/water contrast, burn scars, daytime fog</td></tr>
      <tr><td class="mono num">5</td><td class="mono num">1.61</td><td class="mono num">1.0 km</td><td>Snow / ice</td><td>Separating liquid clouds from ice and snow cover</td></tr>
      <tr><td class="mono num">7</td><td class="mono num">3.90</td><td class="mono num">2.0 km</td><td>Shortwave IR</td><td>Nighttime low stratus/fog and fire hot spots</td></tr>
      <tr><td class="mono num">8</td><td class="mono num">6.19</td><td class="mono num">2.0 km</td><td>Upper water vapor</td><td>Upper-level troughs, jet streams, dry slots</td></tr>
      <tr><td class="mono num">9</td><td class="mono num">6.95</td><td class="mono num">2.0 km</td><td>Mid water vapor</td><td>Mid-level moisture and shortwave tracking</td></tr>
      <tr><td class="mono num">10</td><td class="mono num">7.34</td><td class="mono num">2.0 km</td><td>Lower water vapor</td><td>Lower-tropospheric dry air and elevated mixed layers</td></tr>
      <tr><td class="mono num">13</td><td class="mono num">10.35</td><td class="mono num">2.0 km</td><td>Clean IR longwave</td><td>Cloud-top temperatures and convective initiation</td></tr>
      <tr><td class="mono num">14</td><td class="mono num">11.20</td><td class="mono num">2.0 km</td><td>IR longwave</td><td>Standard IR cloud imagery and SSTs</td></tr>
      <tr><td class="mono num">15</td><td class="mono num">12.30</td><td class="mono num">2.0 km</td><td>Dirty IR longwave</td><td>Low-level moisture gradients and dust/ash</td></tr>
    </tbody>
  </table>
</div>

{{<wx-loops glob="images/satellite/*.mp4" sortOrder="desc" heading="Saved satellite loops">}}
