# Map Studio

Map Studio creates editable basemaps for architecture, design and research. Search for a city or enter coordinates, select an area, and choose the layers you need for your site or neighbourhood.

## Build a basemap

1. **Area**. Select an area on the map. Use **Draw area** for a custom boundary or **Use map view** for the current extent.
2. **Layers**. Choose a palette and enable the map layers you want. Under **Contours**, select the terrain source and contour interval. GEM-15 supplies a 15 m horizontal elevation grid, and a 10 m contour interval means 10 m of elevation change between lines. Auto selects an interval for the crop. Use **Layer styles** for line weights and colours.
3. **Layout**. New maps start in landscape. Choose a paper size, aspect ratio, or custom dimensions. The tab also exposes crop, coordinates, scale, and raster resolution. Save map settings to return to them later.
4. **Export**. Download the map as individual files or as a layered Illustrator package.

| Format | Contents |
| --- | --- |
| DXF and DWG | Editable CAD model-space geometry in metres, with named layers and contour elevations when available |
| SVG | Editable vector map at the selected sheet size |
| PDF | Scaled map with vector layers and aligned relief |
| PNG | Composited map image at 300, 600, or 1200 dpi |
| Complete ZIP | DXF, DWG, individual SVG layers, PNG, PDF, TIFF relief tiles, two preview sizes, coordinate and recipe files, credits, and an Illustrator assembly script |

Extract the complete ZIP and open `Start here.txt`. `CAD coordinates.json` records the projected CRS, bounds and units. In Illustrator choose **File → Scripts → Other Script** and open **Assemble map in Illustrator.jsx**. Keep the Relief folder alongside the assembled document so its links continue to work.

## Geographic data

Building footprints use the [ODbL subset of Global Building Atlas](https://huggingface.co/datasets/zhu-xlab/GBA.ODbLPolygon). OpenStreetMap supplies streets and other context through Protomaps. The **Retry street data** action is available after a street fetch fails. Natural Earth supplies the world overview. Elevation sources include Copernicus DEM, Google GEM-15 and, for some wide areas, NOAA ETOPO. Export credits identify the selected crop and layers, along with their source citations and rights.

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

Set secrets in the host environment. Use separate workspaces for development and hosted use. For repeated orders in a region, store the corresponding map data close to the server and benchmark preview and export time at the intended crop sizes.
