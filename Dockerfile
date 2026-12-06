FROM ruby:3.4-slim AS gems
RUN apt-get update && apt-get install -y --no-install-recommends build-essential git && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY Gemfile Gemfile.lock ./
RUN BUNDLE_FROZEN=true bundle install --jobs 4 --retry 3

FROM ruby:3.4-slim
RUN apt-get update && apt-get install -y --no-install-recommends git && rm -rf /var/lib/apt/lists/*
COPY --from=gems /usr/local/bundle /usr/local/bundle
LABEL org.opencontainers.image.source="https://github.com/Romea/Romea.github.io"
ENV BUNDLE_APP_CONFIG=/tmp/bundle BUNDLE_USER_HOME=/tmp/bundle-user BUNDLE_FROZEN=true
WORKDIR /site
EXPOSE 4000 35729
ENTRYPOINT ["bundle", "exec", "jekyll"]
CMD ["serve", "--host", "0.0.0.0", "--livereload", "--force_polling"]
