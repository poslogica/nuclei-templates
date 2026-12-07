ARG ALPINE_BASE=basewarden-alpine:basewarden

FROM ${ALPINE_BASE}

# Data image: the compose init service copies /templates into the shared
# nuclei-templates-data volume. The basewarden build pins the template tree by
# git commit, so nuclei never needs to fetch templates from the network.
COPY . /templates
RUN mkdir -p /out

CMD ["cp", "-a", "/templates/.", "/out/"]
