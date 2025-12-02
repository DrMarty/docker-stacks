FROM continuumio/miniconda3
# FROM python:3

ARG USERNAME=devuser
ARG USER_UID=1000
ARG USER_GID=1000
# ARG PROJECT_NAME=project

# System utilities - Make sure apt & conda are up to date
RUN apt-get update && \
    apt-get install -y sudo curl gnupg jq && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Create user
RUN groupadd --gid ${USER_GID} ${USERNAME} && \
    useradd -m -s /bin/bash --uid ${USER_UID} --gid ${USER_GID} ${USERNAME} && \
    echo "${USERNAME} ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Allow user to modify (update) conda installation
RUN chown -R ${USERNAME}:${USERNAME} /opt/conda
 
USER ${USERNAME}
WORKDIR /home/${USERNAME}/workspace

RUN conda update conda -y && \
    conda update --all -y && \
    conda init

# # Install VSCode code-server
RUN curl -fsSL https://code-server.dev/install.sh | sh
# 
# 
# # Create and activate a conda environment based on project folder name
# RUN conda create -y -n ${PROJECT_NAME} python=3.11 && \
#     echo "conda activate ${PROJECT_NAME}" >> ~/.bashrc
# 
# # Install JupyterLab inside the environment
# RUN bash -c "source /opt/conda/etc/profile.d/conda.sh && \
#              conda activate ${PROJECT_NAME} && \
#              conda install -y jupyterlab"
# 
# # Expose ports for code-server
EXPOSE 8080
# # Expose ports for jupyterlab
# EXPOSE 8888
# 
CMD ["code-server", "--host", "0.0.0.0", "--port", "8080", "--auth", "none"]
# CMD ["bash"]