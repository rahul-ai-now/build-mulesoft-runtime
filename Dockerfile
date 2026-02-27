FROM eclipse-temurin:17-jre

ENV MULE_VERSION=4.8.0
ENV MULE_HOME=/opt/mule

RUN apt-get update && apt-get install -y curl tar && \
    mkdir -p $MULE_HOME && \
    curl -L "https://repository.mulesoft.org/nexus/content/repositories/releases/org/mule/distributions/mule-standalone/${MULE_VERSION}/mule-standalone-${MULE_VERSION}.tar.gz" \
    -o /tmp/mule.tar.gz && \
    tar -xzf /tmp/mule.tar.gz -C /opt/ && \
    mv /opt/mule-standalone-${MULE_VERSION}/* $MULE_HOME && \
    rm /tmp/mule.tar.gz

EXPOSE 8081 8082
CMD ["sh", "-c", "$MULE_HOME/bin/mule"]
