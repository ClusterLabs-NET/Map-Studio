FROM mambaorg/micromamba:2.5.0

RUN micromamba install --yes --name base \
      --channel conda-forge/label/qgis_ltr --channel conda-forge \
      qgis=3.44.15 python=3.13 libgdal-arrow-parquet shapely requests numpy \
    && micromamba clean --all --yes

ENV QT_QPA_PLATFORM=offscreen \
    QGIS_PREFIX_PATH=/opt/conda \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=10000 \
    MAP_STORE_WORKSPACE=/var/data \
    MAP_STORE_OUTPUT=/var/data/Exports

USER root
RUN mkdir -p /var/data /app && chown "$MAMBA_USER:$MAMBA_USER" /var/data /app
USER $MAMBA_USER

WORKDIR /app
COPY --chown=$MAMBA_USER:$MAMBA_USER map-studio-source.zip /tmp/map-studio-source.zip
RUN micromamba run --name base python -m zipfile -e /tmp/map-studio-source.zip /app \
    && chmod +x '/app/Start Map Store.command' \
    && rm /tmp/map-studio-source.zip

EXPOSE 10000
CMD ["python", "studio.py"]
