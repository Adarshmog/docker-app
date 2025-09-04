FROM alpine:3.18
ARG APP_VERSION=unset
ENV APP_VERSION=$APP_VERSION 
LABEL version="$APP_VERSION"
RUN sh -c "echo Hello from image version $APP_VERSION > /usr/share/version.txt" 
CMD ["cat", "/usr/share/version.txt"]
