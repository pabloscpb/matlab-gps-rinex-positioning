3D GPS Positioning from RINEX Files (MATLAB)

Computes the 3D position and receiver clock bias of a GPS receiver using real RINEX v2 observation (.17o) and navigation (.17n) files from the Calar Alto station (Spain):
- RINEX parsing: Reads broadcast satellite ephemerides, approximate receiver ECEF coordinates, and epoch-by-epoch C1/P2 pseudorange measurements (1 Hz over 1 hour).
- Satellite and receiver state estimation: Computes satellite ECEF coordinates and clock corrections, then solves for 3D user position and receiver clock offset (tu) using at least 4 visible satellites.
- Geodetic conversion and visualization: Converts ECEF coordinates to geodetic latitude, longitude, and altitude (cart2geo) and plots the estimated position over a map of Spain alongside reference cities.

Requirements:
- MATLAB with Mapping Toolbox (worldmap, shaperead, geoshow)
- RINEX parser and solver functions (leerinexn_navegacion, leerinexo_appPos, leerinexo_observaciones, CalcularCoordenadasSatelite, CalcularCoordenadasReceptor, cart2geo)
