FROM debian:bookworm-slim

# ロケールとタイムゾーンの設定
ENV LANG=ja_JP.UTF-8
ENV LANGUAGE=ja_JP:ja
ENV LC_ALL=ja_JP.UTF-8
ENV TZ=Asia/Tokyo

# 必要なパッケージのインストール
RUN apt-get update && apt-get install -y \
    locales \
    tzdata \
    wget \
    curl \
    vim \
    git \
    ant \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

# ロケールの生成
RUN sed -i '/ja_JP.UTF-8/s/^# //g' /etc/locale.gen && \
    locale-gen ja_JP.UTF-8 && \
    update-locale LANG=ja_JP.UTF-8

# タイムゾーンの設定
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

# Java 8のインストール
RUN mkdir -p /opt/java && \
    curl -L https://download.java.net/openjdk/jdk8u40/ri/openjdk-8u40-b25-linux-x64-10_feb_2015.tar.gz | \
    tar -xz -C /opt/java && \
    ln -s /opt/java/java-se-8u40-ri /opt/java/jdk8

ENV JAVA_HOME=/opt/java/jdk8
ENV PATH=$JAVA_HOME/bin:$PATH

# Tomcat 9のインストール
RUN mkdir -p /opt/tomcat && \
    cd /opt/tomcat && \
    wget https://archive.apache.org/dist/tomcat/tomcat-9/v9.0.98/bin/apache-tomcat-9.0.98.tar.gz && \
    tar -xzf apache-tomcat-9.0.98.tar.gz && \
    rm apache-tomcat-9.0.98.tar.gz && \
    mv apache-tomcat-9.0.98 tomcat9 && \
    chmod +x /opt/tomcat/tomcat9/bin/*.sh

ENV CATALINA_HOME=/opt/tomcat/tomcat9
ENV PATH=$CATALINA_HOME/bin:$PATH

# PostgreSQL 16.4クライアントのバージョン確認（Debian bookwormには16が含まれる）
RUN psql --version

# 作業ディレクトリの設定
WORKDIR /workspace

# デフォルトコマンド
CMD ["/bin/bash"]
