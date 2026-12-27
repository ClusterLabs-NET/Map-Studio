FROM mambaorg/micromamba:2.5.0 AS dwg-tools

USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential ca-certificates curl pkg-config \
    && rm -rf /var/lib/apt/lists/* \
    && curl --fail --location --retry 3 https://ftp.gnu.org/gnu/libredwg/libredwg-0.15.tar.gz -o /tmp/libredwg.tar.gz \
    && printf '%s  %s\n' 5e6ffef2d680079e25029a88058ca8a1ccae735924ce0bc576331107da740fe6 /tmp/libredwg.tar.gz | sha256sum -c - \
    && tar -xzf /tmp/libredwg.tar.gz -C /tmp \
    && cd /tmp/libredwg-0.15 \
    && ./configure --disable-shared --enable-static --disable-bindings --disable-docs \
    && make -j2 -C src \
    && make -j2 -C programs dxf2dwg \
    && programs/dxf2dwg --version \
    && install -D programs/dxf2dwg /out/dxf2dwg \
    && install -D -m644 COPYING /out/LibreDWG-COPYING

FROM mambaorg/micromamba:2.5.0

RUN micromamba install --yes --name base \
      --channel conda-forge/label/qgis_ltr --channel conda-forge \
      qgis=3.44.15 python=3.13 libgdal-arrow-parquet shapely requests numpy scipy curl \
    && micromamba clean --all --yes

RUN micromamba create --yes --name hydrology --channel conda-forge grass=8.5 \
    && micromamba clean --all --yes

ENV MAP_STUDIO_GRASS=/opt/conda/envs/hydrology/bin/grass \
    QT_QPA_PLATFORM=offscreen \
    QGIS_PREFIX_PATH=/opt/conda \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=10000 \
    MAP_STORE_WORKSPACE=/var/data \
    MAP_STORE_OUTPUT=/var/data/Exports

USER root
RUN mkdir -p /var/data /app && chown "$MAMBA_USER:$MAMBA_USER" /var/data /app
USER $MAMBA_USER

COPY --from=dwg-tools /out/dxf2dwg /usr/local/bin/dxf2dwg
COPY --from=dwg-tools /out/LibreDWG-COPYING /usr/share/doc/libredwg/COPYING

WORKDIR /app
COPY --chown=$MAMBA_USER:$MAMBA_USER map-studio-source.zip /tmp/map-studio-source.zip
RUN micromamba run --name base python -m zipfile -e /tmp/map-studio-source.zip /app \
    && rm /tmp/map-studio-source.zip

EXPOSE 10000
CMD ["python", "studio.py", "--bind", "0.0.0.0"]
