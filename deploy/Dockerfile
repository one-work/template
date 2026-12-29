FROM ccr.ccs.tencentyun.com/kamal/ruby:4.1-bookworm AS base

# Rails App 所在位置
WORKDIR /rails
ENV RAILS_ENV='production' BUNDLE_PATH='/usr/local/bundle'

FROM base AS build
RUN apt update
RUN apt install -y --no-install-recommends libpq-dev libvips-dev libyaml-dev libffi-dev

# 安装 Ruby 依赖
COPY Gemfile Gemfile.lock ./
COPY vendor/package engine
RUN bundle config set --local mirror.https://rubygems.org https://mirrors.ustc.edu.cn/rubygems/
RUN bundle config set --local path ${BUNDLE_PATH}
RUN bundle config set --local without development
RUN bundle install --jobs 4 --retry 3 && rm -rf ~/.bundle/ ${BUNDLE_PATH}/ruby/*/cache ${BUNDLE_PATH}/ruby/*/bundler/gems/*/.git

COPY . .

FROM base
RUN apt update
RUN apt install -y --no-install-recommends libvips42 libpoppler-glib8 sqlite3 fish
RUN git config --global protocol.file.allow always
RUN git config --global init.defaultBranch main
RUN mkdir -p /home/user
RUN chsh -s /usr/bin/fish

COPY --from=ccr.ccs.tencentyun.com/kamal/node:bookworm /usr/local/bin/node /usr/local/bin/node
COPY --from=ccr.ccs.tencentyun.com/kamal/node:bookworm /usr/local/lib/node_modules /usr/local/lib/node_modules
RUN ln -s /usr/local/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm
RUN npm config set registry https://mirrors.cloud.tencent.com/npm/
RUN npm i -g @opencode/cli@2.6.7

COPY --from=build /usr/local/bundle /usr/local/bundle
COPY --from=build /rails /rails
COPY --from=ccr.ccs.tencentyun.com/ags-image/envd:v0.5.14 --chmod=755 /usr/bin/envd /usr/bin/envd
COPY deploy/.config/opencode /root/.config/opencode

RUN mkdir -p /workspace && chmod 777 /workspace
RUN bundle config set --global path ${BUNDLE_PATH}
RUN bundle config set --global without development
RUN git config --global user.email 'bot@one.work'
RUN git config --global user.name 'Bot'
RUN chmod +x deploy/entrypoint_rails.sh

EXPOSE 3000

CMD ["deploy/entrypoint_rails.sh"]
