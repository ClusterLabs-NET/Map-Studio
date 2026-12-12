# Map Studio

Choose an area on the world map and compose a print in your browser. The Studio uses the QGIS installation and Master Map project on this Mac.

## Source and local use

The complete editable application is in [map-studio-source.zip](map-studio-source.zip). It includes the Python QGIS worker, browser interface, third-party licences, and its own Dockerfile. Unzip it to work on the application. The root Dockerfile builds directly from the checked-in archive.

## Start the Studio

Double-click **Start Map Store.command** and keep its Terminal window open while you work. The Studio opens at <http://127.0.0.1:8765>. Press Control-C in Terminal to stop it.

## Compose and save a map

1. Search for a country, a Master Map city, or coordinates. Zoom to the place you want, then click to centre a selection, drag a rectangle with **Draw area**, or select **Use map view**.
2. Choose **Continue to print**. QGIS reuses prepared Master Map data where it covers the selection. For a new area it prepares and caches the available map data.
3. Pick a paper size such as A3, A2, 30 × 40 cm, or 50 × 70 cm. You can enter custom dimensions. Set the orientation and map crop separately from the paper size, then pan, zoom, draw a tighter crop, or enter an exact scale.
4. Set the palette, paper colour, relief strength, and visible layers. The data panel identifies the actual building, street, water, green-space, and elevation sources available for the area. Detailed new city crops use OpenStreetMap and eligible Global Building Atlas footprints where available, with Overture as a fallback. Wide regional crops use Natural Earth for features appropriate to that scale.
5. Use **Save map** to name the print and reopen it from **Saved maps**. The Studio keeps saved recipes across browser and server restarts. You can also open a recipe JSON from an export.

## Export for print

Choose **300**, **600**, or **1200 dpi**. The starting setting is 600 dpi. DPI sets the pixel density of the paper and relief. The original elevation source determines ground detail. Streets, buildings, contour lines, and other vector features stay sharp at any print resolution.

- **Illustrator ZIP** includes editable SVG linework, a full-artboard lossless TIFF at the selected dpi, a combined print PDF, a smaller visual proof, the recipe, and source credits.
- **SVG** contains the grouped vector layers at the chosen artboard size.
- **PDF** combines the selected-resolution paper and relief with vector features.
- **PNG** contains the flattened map at full artboard size and the selected dpi.

Each download is also available in its own folder under **Exports**. To assemble the ZIP in Illustrator, open the SVG, place the TIFF behind the vectors at the full artboard size, and align both to the top-left corner. Use the included proof to check alignment. Preserve the artboard size when printing to keep the map scale.

New areas can fetch public geographic data over the internet. Rendering and storage run locally, without model calls.

## Host Map Studio

Build the Docker image on a Linux host or use a Docker web service. Run a single instance with persistent storage at `/var/data`. Put the service behind an HTTPS proxy that preserves the requested Host header. The container listens on port 10000 by default and returns an unauthenticated health check at `/healthz`.

Set these values in the host’s environment settings.

| Setting | Value |
| --- | --- |
| `MAP_STUDIO_PUBLIC_ORIGIN` | The exact HTTPS origin, such as `https://mapstudio.clusterlabs.net` |
| `MAP_STUDIO_ACCESS_CODE` | The private access code |
| `MAP_STUDIO_SESSION_SECRET` | A separate random secret of at least 32 bytes |
| `MAP_STORE_PROJECT` | Optional path to a mounted `Master Map.qgz` and its adjacent `Data` folder |

Keep the two secrets in your host’s secret settings. Generate the session secret with `openssl rand -hex 32`. The Studio limits failed access attempts and grants a 12-hour browser session after sign-in. Changing either secret invalidates existing sessions.

A fresh deployment starts with the world picker and prepares data for each selection. Mount Master Map as read-only storage to bring across the existing city collection. Saved maps, area caches, and export files are written to the persistent volume. You can continue to use the Mac Studio through its launcher, or set `MAP_STORE_PROJECT` when the Master Map project is elsewhere.

Once the host has assigned an address, add `mapstudio.clusterlabs.net` as a custom domain there. In the Squarespace DNS settings for `clusterlabs.net`, add the host-provided record for `mapstudio`. Wait for the host to verify DNS and issue its certificate, then test sign-in and an export through the custom domain.
