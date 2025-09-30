# Use the same base image as before
FROM mcr.microsoft.com/devcontainers/python:1-3.12-bullseye

USER vscode
# ensure binary destination exists
RUN mkdir -p $HOME/.local/bin
RUN mkdir -p $HOME/airflow
# Install Databricks CLI (moved from postStartCommand)
RUN curl -fsSL https://github.com/databricks/cli/releases/download/v0.268.0/databricks_cli_0.268.0_linux_amd64.zip -o /tmp/databricks.zip \
    && unzip -o /tmp/databricks.zip -d $HOME/.local/bin \
    && chmod +x $HOME/.local/bin/databricks \
    && rm /tmp/databricks.zip \
    && $HOME/.local/bin/databricks completion bash | sudo tee /etc/bash_completion.d/databricks

RUN curl -fsSL https://public.cdn.getdbt.com/fs/install/install.sh | sh -s -- --update \
    && $HOME/.local/bin/dbt --version
RUN pipx install snowflake-cli
RUN /bin/bash -c snow --install-completion

# Optionally set environment variables here, or keep them in devcontainer.json
# ENV AIRFLOW_HOME=/workspaces/dbt-lab/airflow