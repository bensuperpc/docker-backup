ARG BASE_IMAGE=alpine:3.21
FROM ${BASE_IMAGE} AS base

RUN apk add --no-cache bash restic

COPY --from=root-project common/rustic_backup.sh /usr/local/bin/rustic_backup.sh
RUN chmod +x /usr/local/bin/rustic_backup.sh

COPY --from=root-project common/rustic_forget.sh /usr/local/bin/rustic_forget.sh
RUN chmod +x /usr/local/bin/rustic_forget.sh

COPY --from=root-project common/rustic_check.sh /usr/local/bin/rustic_check.sh
RUN chmod +x /usr/local/bin/rustic_check.sh

FROM base AS final

ARG BUILD_DATE=${BUILD_DATE}
ARG VCS_REF=""
ARG VCS_URL="https://github.com/bensuperpc/docker-backuo"
ARG OUTPUT_IMAGE_NAME=${OUTPUT_IMAGE_NAME}
ARG AUTHOR="Bensuperpc"
ARG URL="https://github.com/bensuperpc"

ARG IMAGE_VERSION="1.0.0"
ENV IMAGE_VERSION=${IMAGE_VERSION}

ENV TERM=xterm-256color

LABEL maintainer="Bensuperpc"
LABEL author="Bensuperpc"
LABEL description="Docker image with backuo tools"

LABEL org.label-schema.schema-version="1.0" \
      org.label-schema.build-date=${BUILD_DATE} \
      org.label-schema.name=${OUTPUT_IMAGE_NAME} \
      org.label-schema.description="backuo tools" \
      org.label-schema.version=${IMAGE_VERSION} \
      org.label-schema.vendor=${AUTHOR} \
      org.label-schema.url=${URL} \
      org.label-schema.vcs-url=${VCS_URL} \
      org.label-schema.vcs-ref=${VCS_REF} \
      org.label-schema.docker.cmd=""

VOLUME [ "/work" ]
WORKDIR /work

COPY --from=root-project common/entrypoint.sh /entrypoint.sh
RUN chmod 755 /entrypoint.sh && chown root:root /entrypoint.sh

COPY --from=root-project common/run.sh /run.sh
RUN chmod 755 /run.sh && chown root:root /run.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["/run.sh"]
