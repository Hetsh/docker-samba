FROM hetsh/alpine:20261128-1
ARG LAST_UPGRADE="2026-12-13T16:11:25+01:00"
RUN apk upgrade --no-cache && \
	apk add --no-cache \
		samba-server=4.25.3-r0 \
		samba-common-tools=4.25.3-r0 && \
	addgroup --gid "873" "share"

ENTRYPOINT ["smbd", "--foreground", "--no-process-group"]
