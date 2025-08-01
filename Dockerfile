FROM ubuntu:22.04
RUN apt-get update && apt-get install -y squid apache2-utils
COPY squid.conf /etc/squid/squid.conf
COPY passwords /etc/squid/passwords
CMD ["squid", "-f", "/etc/squid/squid.conf", "-NYCd", "1"]

