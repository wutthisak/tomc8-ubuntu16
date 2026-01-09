FROM ubuntu:16.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TOMCAT_VERSION=8.5.100

# -------------------------
# Install Java 8 + tools
# -------------------------
RUN apt-get update && \
    apt-get install -y openjdk-8-jdk wget curl unzip && \
    rm -rf /var/lib/apt/lists/*

ENV JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
ENV CATALINA_HOME=/opt/tomcat
ENV PATH=$PATH:$CATALINA_HOME/bin

# -------------------------
# Install Tomcat
# -------------------------
RUN wget https://archive.apache.org/dist/tomcat/tomcat-8/v${TOMCAT_VERSION}/bin/apache-tomcat-${TOMCAT_VERSION}.tar.gz && \
    tar -xzf apache-tomcat-${TOMCAT_VERSION}.tar.gz && \
    mv apache-tomcat-${TOMCAT_VERSION} /opt/tomcat && \
    rm apache-tomcat-${TOMCAT_VERSION}.tar.gz

# -------------------------
# Remove default apps
# -------------------------
#RUN rm -rf /opt/tomcat/webapps/*

# -------------------------
# Create app directory
# -------------------------
#RUN mkdir -p /opt/apps/myapp

# -------------------------
# Copy config & app
# -------------------------
#COPY server.xml /opt/tomcat/conf/
#COPY context.xml /opt/tomcat/conf/
#COPY myapp.xml /opt/tomcat/conf/Catalina/localhost/

# -------------------------
# Expose
# -------------------------
EXPOSE 8080

# -------------------------
# Start Tomcat
# -------------------------
CMD ["/opt/tomcat/bin/catalina.sh", "run"]
