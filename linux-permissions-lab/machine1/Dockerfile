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

RUN groupadd -g 1001 developers && \
    groupadd -g 1002 admins && \
    useradd -u 1001 -G developers -m alice && \
    useradd -u 1002 -G developers -m bob && \
    useradd -u 1003 -G admins -m charlie && \
    echo "alice:password" | chpasswd && \
    echo "bob:password" | chpasswd && \
    echo "charlie:password" | chpasswd

COPY scripts/init.sh /scripts/init.sh
RUN chmod +x /scripts/init.sh

WORKDIR /root
CMD ["/bin/bash"]