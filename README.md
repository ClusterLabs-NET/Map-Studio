# Map Studio | Basemaps for the World

Map Studio creates editable basemaps for architecture, design and research. Explore the world, select an area, and choose the layers you need for your site or neighbourhood. A [Cluster Labs](https://clusterlabs.net/) project.

## Build a basemap

A three-step quick guide opens on the first visit to the workspace. Close it with × or Escape, and reopen it anytime from **About Map Studio → Quick guide**.

1. **Area**. Drag to rotate the globe. Zoom in to see streets, search for a city or country, or enter latitude and longitude. Choose **Draw area** to draw a rectangle top-down, or **Use map view** for the current extent. Select **Create basemap** to open the editor.
2. **Layers**. This tab opens first. Set the palette and background in **Appearance**, then turn map layers on or off. Use **Layer styles** for per-layer colours and line weights.
3. **Layout**. New maps start in landscape. **Sheet size** offers paper presets, custom dimensions, and ratios including 16:9, 16:10, 21:9, 3:2, 4:3, and 1:1. Shape, crop, coordinates, scale, margins, and 300, 600, or 1200 dpi raster resolution are visible in the tab.
4. **Export**. Download an individual format or choose **ZIP** for the complete package. Use **Saved maps** to keep or reopen your settings.

The information button at the top right opens **About Map Studio**, with the build number and the Cluster Labs vector logo, which links to the publisher’s site from the header. The world view uses a high-resolution Natural Earth globe with [MapLibre GL JS](https://maplibre.org/maplibre-gl-js/docs/examples/display-a-globe-with-a-vector-map/). Configure a Map Studio public token to use the [Mapbox Outdoors globe](https://docs.mapbox.com/map-styles/reference/outdoors/) from Geography of Human Conflict, with Map Studio’s country boundary overlay. The local globe remains available when that provider is unavailable. Browsers without WebGL use the flat map. The editor renders lossless previews at the screen’s pixel density, up to a 2,800-pixel artboard. Export resolution is set separately.

### Terrain and contours

Under **Contours**, choose the terrain source for both contours and shaded relief. Select **Auto** to use the map's automatic interval, or choose 10, 20, 25, or 50 m where available. For example, **Google GEM-15 · 15 m** with a **10 m** contour interval traces lines at 10 m elevation steps using Google's 15 m horizontal elevation grid.

## Exports

| Format | Contents |
| --- | --- |
| DXF and DWG | Editable CAD model-space geometry in metres, with named layers and contour elevations when available |
| SVG | Editable vector map at the selected sheet size |
| PDF | Scaled map with vector layers and aligned relief |
| PNG | Composited map image at 300, 600, or 1200 dpi |
| Complete ZIP | DXF, DWG, individual SVG layers, PNG, PDF, TIFF relief tiles, two preview sizes, coordinate and recipe files, credits, and an Illustrator assembly script |

Extract the complete ZIP and open `Start here.txt`. `CAD coordinates.json` records the projected coordinate system, bounds, drawing units and layers. `Print recipe.json` can reopen the setup in Map Studio. `Assembly and credits.txt` lists the exported crop, relevant layer sources, and their citation and reuse terms. In Illustrator choose **File → Scripts → Other Script** and open **Assemble map in Illustrator.jsx**. Keep the Relief folder alongside the assembled document so its links continue to work.

## Geographic data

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
| `MAP_STUDIO_ACCESS_CODE` | Access code for the hosted workspace |
| `MAP_STUDIO_SESSION_SECRET` | Independent randomly generated session secret |
| `MAP_STORE_PROJECT` | Optional path to a mounted prepared map collection |
| `MAP_STUDIO_OSM_ARCHIVE` | Optional compatible PMTiles URL for street and context data |
| `MAP_STUDIO_GEM15_DIR` | Optional local GEM-15 catalog and tile directory |
| `MAP_STUDIO_DXF2DWG` | Optional path to the LibreDWG converter executable |

The hosted root serves a public product page with canonical metadata, a sharing image and WebApplication structured data. It serves `/robots.txt`, `/sitemap.xml`, and `/llms.txt` from the configured public origin. Sign-in, saved maps, exports and map generation still require workspace access.

Set application secrets in the host environment. The optional Mapbox public token is sent only to the authenticated workspace and used by the browser for map requests. Use separate workspaces for development and hosted use. For repeated orders in a region, store the corresponding map data close to the server and benchmark preview and export time at the intended crop sizes.

## Keeping the README current

Update this README and the displayed build number when publishing changes to the interface, supported formats, data sources, or setup. Include the matching README in `map-studio-source.zip` whenever publishing a new package.
