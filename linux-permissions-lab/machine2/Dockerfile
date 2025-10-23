FROM fedora:latest

RUN dnf update -y && \
    dnf install -y \
    sudo \
    policycoreutils \
    policycoreutils-python-utils \
    setools \
    setroubleshoot \
    audit \
    httpd \
    vsftpd \
    nfs-utils \
    samba \
    samba-client \
    which \
    vim \
    tree \
    net-tools \
    iputils \
    && dnf clean all

RUN if [ -f /etc/selinux/config ]; then \
      sed -i 's/^SELINUX=.*/SELINUX=enforcing/' /etc/selinux/config; \
    else \
      echo "SELINUX=enforcing" > /etc/selinux/config; \
    fi

RUN groupadd -g 2001 auditors && \
    groupadd -g 2002 guests && \
    useradd -u 2001 -G auditors -m david && \
    useradd -u 2002 -G guests -m eve && \
    useradd -u 2003 -G auditors,guests -m fank && \
    echo "david:password" | chpasswd && \
    echo "eve:password" | chpasswd && \
    echo "fank:password" | chpasswd

COPY scripts/init.sh /scripts/init.sh
RUN chmod +x /scripts/init.sh

WORKDIR /root
CMD ["/bin/bash"]