# Map Studio | Basemaps for the World

Map Studio creates editable basemaps for architecture, design and research. Explore the world, select an area, and choose the layers you need for your site or neighbourhood. A [Cluster Labs](https://clusterlabs.net/) project.

## Build a basemap

A three-step quick guide opens on the first visit to the workspace. Close it with × or Escape, and reopen it anytime from **About Map Studio → Quick guide**.

1. **Area**. Drag to rotate the globe. Zoom in to see streets with English labels, search for a city or country, or enter latitude and longitude. The scale bar sits at the lower right and updates as you move and zoom. The locator emphasizes streets and place names. Building footprints remain available in the editor. Choose **Draw area**, press at the first corner, drag, and release to select. A short click can pin the first corner for a follow-up drag. The × above the top-right corner of the selected box clears it and returns to Draw area. Right-click the map outside the selected box to clear it and exit Draw area. Right-clicking during an unfinished draw cancels it. Choose **Use map view** to select the current extent. Select **Create basemap** to open the editor.
2. **Layers**. This tab opens first. Set the palette and background in **Appearance**, then turn map layers on or off. Use **Layer styles** for per-layer colours and line weights.
3. **Layout**. Choose **Clean B&W** or **Soft colour** as a print starting point. Both keep the current crop, sheet and layer settings available for further editing. New maps start in landscape. **Sheet size** offers paper presets, custom dimensions, and ratios including 16:9, 16:10, 21:9, 3:2, 4:3, and 1:1. Set the shape, crop, centre, print scale, margins, scale bar, reference grid, and raster resolution in this tab. The editor keeps the crop inside available map data as you pan, zoom, or change the layout. Saved maps and exports use the fitted crop.
4. **Export**. Download an individual format or choose **ZIP** for the complete package. Use **Saved maps** to keep or reopen your settings.

The information button at the top right opens **About Map Studio**, with the build number and the Cluster Labs vector logo, which links to the publisher’s site from the header. The world view uses a high-resolution Natural Earth globe with [MapLibre GL JS](https://maplibre.org/maplibre-gl-js/docs/examples/display-a-globe-with-a-vector-map/). Configure a Map Studio public token to use the [Mapbox Outdoors globe](https://docs.mapbox.com/map-styles/reference/outdoors/) from Geography of Human Conflict, with Map Studio’s country boundary overlay. The local globe remains available when that provider is unavailable. Browsers without WebGL use the flat map. The editor renders lossless previews at the screen’s pixel density, up to a 2,800-pixel artboard. Export resolution is set separately.

### Terrain and contours

Under **Contours**, choose the terrain source for both contours and shaded relief. Select **Auto** to use the map's automatic interval, or choose 5, 10, 20, 25, 50, 100, or 200 m where available. For example, **Google GEM-15 · 15 m** with a **10 m** contour interval traces lines at 10 m elevation steps using Google's 15 m horizontal elevation grid.

Small enclosed voids in the Google terrain grid are interpolated in the derived working surface. For a prepared Master Map with older Google layers, `repair_gem_project.py` stages matching replacement elevation, relief and contour files for inspection. Large gaps and gaps connected to the edge are preserved. Contours follow a gently smoothed working elevation surface, and retain their elevation values in CAD.

### Scale bar and grid

Set the **Division** to Auto or choose a fixed interval such as 100 m, 500 m or 1 km. Use Custom for another distance in metres. Metres or kilometres can be used for the displayed units independently of the division. The **Reference grid** fits complete rows and columns to the crop by default. The spacing field is a target in this mode, and the layout reports the actual cell dimensions. Select **Fixed spacing** for exact intervals in projected metres. Choose latitude and longitude labels in decimal degrees, column letters and row numbers, or no labels. Coordinate precision and grid colour are adjustable. Grid lines and grid labels export as separate Illustrator vector layers.

### Context layers

Switch on **Railways · OSM** and **Land use · OSM** when you need transport corridors and mapped residential, commercial, industrial, agricultural or institutional context. These use the Protomaps OpenStreetMap archive and appear as separate Illustrator layers when present in the crop. Mapped land use describes observed or tagged use.

### Terrain analysis

**Mapped water** shows the source used for the area, with separate switches for water bodies and waterways. Enable **Terrain flow paths** for modeled surface drainage. Use **Minimum upstream area**, in square kilometres, to control detail. Smaller values include more branches. The paths are gently rounded at raster steps and their junctions stay fixed. Analysis uses the selected elevation grid at site or neighbourhood scale up to 40 km on either axis, with a buffer around the crop.

The flow engine uses [GRASS GIS r.watershed](https://grass.osgeo.org/grass-stable/manuals/r.watershed.html). Set `MAP_STUDIO_GRASS` to a GRASS GIS 8 executable if it is outside the standard app folder or PATH.

### Street hierarchy

When these classifications are present in the source, motorway and trunk, primary, secondary, tertiary and local streets export as separate CAD and Illustrator layers. Older street layers without road classifications retain their original main and local groups.

Under **Layers → Streets → Street detail**, **Mapped detail** keeps the mapped carriageways, junctions and service roads. **Centerlines** is the simplified street network. It hides mapped service roads and combines clearly parallel carriageways along shared sections, even when the mapped ways begin or end at different points. Unmatched roads and the unmerged ends of paired roads keep their mapped geometry. Older data without street classes keeps its original geometry. The editor reports whether it matched divided roads in the crop. The preview and all exports use the same setting and preserve the existing street-class layers.

## Exports

Confirm the **Map title** before generating a file. Map Studio uses it on the download and the assembled Illustrator document, with a numbered suffix if an AI file with the same name already exists.

| Format | Contents |
| --- | --- |
| DXF and DWG | Editable CAD model-space geometry in metres, with named layers and contour elevations when available |
| SVG | Editable vector map at the selected sheet size |
| PDF | Scaled map with vector layers and aligned relief |
| PNG | Composited map image at 300, 600, or 1200 dpi |
| Complete ZIP | DXF, DWG, individual SVG layers, PNG, PDF, TIFF relief tiles, two preview sizes, coordinate and recipe files, credits, an Illustrator assembly script, and a QGIS-ready terrain analysis GeoPackage when enabled |

Extract the complete ZIP and open `Start here.txt`. `CAD coordinates.json` records the projected coordinate system, bounds, drawing units and layers. `Print recipe.json` can reopen the setup in Map Studio. `Assembly and credits.txt` lists the exported crop, relevant layer sources, and their citation and reuse terms. In Illustrator choose **File → Scripts → Other Script** and open **Assemble map in Illustrator.jsx**. Keep the Relief folder alongside the assembled document so its links continue to work.

## Geographic data

The Area locator uses [OpenFreeMap](https://openfreemap.org/) street tiles built from OpenStreetMap and OpenMapTiles. At street zoom, it uses English names and available Latin-script spellings. Places without either are left without a label. The flat compatibility view keeps the world outline and area selection available when WebGL is unavailable.

Building footprints use the [ODbL subset of Global Building Atlas](https://huggingface.co/datasets/zhu-xlab/GBA.ODbLPolygon). OpenStreetMap supplies streets and other context through Protomaps. The **Retry street data** action is available after a street fetch fails. [Natural Earth](https://www.naturalearthdata.com/downloads/50m-raster-data/50m-natural-earth-1/) supplies the globe’s shaded land cover and its country boundaries. OpenStreetMap supplies the street view for site selection. Elevation sources include Copernicus DEM, Google GEM-15 and, for some wide areas, NOAA ETOPO.

This dataset is produced by Google. GEM-15 v1.1 is licensed under CC BY 4.0.

## Run locally

[Download and extract the source package](https://github.com/ClusterLabs-NET/Map-Studio/raw/main/map-studio-source.zip). Install QGIS 3.44 LTR with PyQGIS and GDAL, including the Parquet driver. The environment also needs NumPy, SciPy, Shapely, Requests, and curl. Run:

```sh
python3 studio.py --open
```

For DWG export, install [GNU LibreDWG](https://www.gnu.org/software/libredwg/) 0.15 so `dxf2dwg` is on PATH. On macOS, Homebrew provides `brew install libredwg`. The Docker build includes the converter. ZIP exports identify when DWG is unavailable.

Use `MAP_STORE_QGIS_PYTHON` to specify a separate interpreter. Optionally pass `--project /path/to/Master Map.qgz` to load a prepared collection with its adjacent `Data` folder.

## Run on a server

Build the supplied Dockerfile and run it behind HTTPS with a persistent volume at `/var/data`. The container listens on port 10000 and exposes `/healthz` for health checks. The reverse proxy should preserve the original Host header.

| Environment variable | Purpose |
| --- | --- |
| `MAP_STUDIO_PUBLIC_ORIGIN` | Exact HTTPS address, such as `https://maps.example.org` |
| `MAP_STUDIO_ACCESS_CODE` | Randomly generated private workspace password, minimum 16 characters |
| `MAP_STUDIO_SESSION_SECRET` | Independent randomly generated session secret |
| `MAP_STORE_PROJECT` | Optional path to a mounted prepared map collection |
| `MAP_STUDIO_OSM_ARCHIVE` | Optional compatible PMTiles URL for street and context data |
| `MAP_STUDIO_GRASS` | Optional absolute path to the GRASS GIS executable for terrain flow paths |
| `MAP_STUDIO_GEM15_DIR` | Optional local GEM-15 catalog and tile directory |
| `MAP_STUDIO_DXF2DWG` | Optional path to the LibreDWG converter executable |

Run the native backend on its default loopback interface behind a trusted HTTPS reverse proxy or outbound tunnel. Use `--public-origin` for the public HTTPS address and pass the original Host header through the proxy. For a private deployment, restrict the tunnel to approved identities before forwarding requests. Use `--bind 0.0.0.0` only inside an isolated container network behind a proxy. Keep the app port private and use a dedicated workspace for hosted maps and exports.

The hosted root serves a public product page with canonical metadata, a sharing image and WebApplication structured data. It serves `/robots.txt`, `/sitemap.xml`, and `/llms.txt` from the configured public origin. Sign-in, saved maps, exports and map generation still require workspace access.

Set application secrets in the host environment. The optional Mapbox public token is sent only to the authenticated workspace and used by the browser for map requests. Use separate workspaces for development and hosted use. For repeated orders in a region, store the corresponding map data close to the server and benchmark preview and export time at the intended crop sizes.

## Keeping the README current

Update this README and the displayed build number when publishing changes to the interface, supported formats, data sources, or setup. Include the matching README in `map-studio-source.zip` whenever publishing a new package.
