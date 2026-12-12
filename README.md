# Map Studio

Map Studio is a browser-based print compositor backed by QGIS. Draw an area on the world map, style its terrain and linework, and export it for printing or editing in vector design software.

[Download the source package](map-studio-source.zip) to edit or run the application locally. The root Dockerfile builds directly from this package.

## Design a print

1. Pan, zoom, or search. Choose **Draw area** to drag a crop or **Use map view** to capture the visible area.
2. Set the paper size, margin, orientation, and crop shape. Presets include A-series paper, 30 × 40 cm, and 50 × 70 cm.
3. Choose a palette and switch map layers on or off. The relief slider sits under **Shaded relief**. Where the elevation coverage supports it, contours can be traced at 10, 20, 25, or 50 metre elevation intervals.
4. Set the crop with the scroll wheel, zoom slider, or an exact print scale. Drag the map to move it inside the fixed paper frame. Save a layout in **Saved maps** to reuse it.

## Export

| Format | Contents |
| --- | --- |
| SVG | Editable vector overlays at the print dimensions |
| PDF | Vector overlays with aligned raster relief |
| PNG | Flattened print at the selected resolution |
| Illustrator ZIP | SVG, lossless TIFF, PDF, screen proof, recipe, and source credits |

Choose 300, 600, or 1200 dpi for raster output. The elevation grid determines the underlying terrain detail. The contour interval controls the height difference between lines. Each job is written to a separate folder under `Exports`.

## Geographic data

Building footprints come from the [ODbL polygon release of Global Building Atlas](https://huggingface.co/datasets/zhu-xlab/GBA.ODbLPolygon). The studio keeps Atlas geometries as supplied and leaves gaps where Atlas coverage is unavailable. OpenStreetMap provides the street map and other available context features. Natural Earth supplies the world overview. Local elevation is drawn from Copernicus DEM, and large regional maps may use NOAA ETOPO. Source acknowledgements travel with the export.

## Run locally

Install QGIS 3.44 LTR with PyQGIS and GDAL, including the Parquet driver. The QGIS Python environment also needs NumPy, SciPy, Shapely, and Requests. Run:

```sh
python3 studio.py --open
```

Use `MAP_STORE_QGIS_PYTHON` to point to a separate PyQGIS interpreter. A prepared QGIS collection can be loaded with `--project /path/to/Master Map.qgz` when its adjacent `Data` folder follows the catalog structure. The world picker also works with a fresh installation.

## Deploy behind HTTPS

Build the supplied Dockerfile and run the service behind an HTTPS proxy that preserves the original Host header. Use a persistent volume at `/var/data` for saved maps, cached layers, and exports. The default port is 10000 in Docker and the health endpoint is `/healthz`.

| Environment variable | Purpose |
| --- | --- |
| `MAP_STUDIO_PUBLIC_ORIGIN` | Exact HTTPS address, such as `https://maps.example.org` |
| `MAP_STUDIO_ACCESS_CODE` | Private access code for the print workspace |
| `MAP_STUDIO_SESSION_SECRET` | Independent random secret of at least 32 bytes |
| `MAP_STORE_PROJECT` | Optional path to a mounted prepared QGIS collection |

Set secrets in the host environment. Point the domain’s DNS record to the host or tunnel after the proxy is ready.
