ARG IMAGE=debian:trixie
FROM ${IMAGE}
# What a fresh machine has before the README steps: a sudo user and git
RUN apt-get update && apt-get install -y sudo git curl ca-certificates
RUN useradd -m -s /bin/bash tester && echo 'tester ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/tester
USER tester
ENV USER=tester
COPY --chown=tester:tester . /home/tester/dotfiles
WORKDIR /home/tester/dotfiles
