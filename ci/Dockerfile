FROM us-east5-docker.pkg.dev/fugaro-sandbox/fugaro-ghcr/dimipaun/fugaro-base:0.49.0@sha256:83911ff0fdf9cde986936da5a2f0a4996f1fa35bc33f5134b3baa53c065b8717
COPY scripts/marker.sh /opt/team/scripts/marker.sh
USER root
RUN chmod u-s /usr/bin/sudo /usr/bin/su
USER fugaro
