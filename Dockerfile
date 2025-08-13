FROM kalilinux/kali-rolling

# Evita domande interattive da apt
ENV DEBIAN_FRONTEND=noninteractive

# Aggiorna e installa i tool richiesti
RUN apt update && \
    apt -y install kali-linux-headless \
      kali-tools-wireless \
      kali-tools-sniffing-spoofing \
      kali-tools-exploitation \
      kali-tools-post-exploitation \
      kali-tools-information-gathering \
      kali-tools-passwords \
      kali-tools-web \
      kali-tools-reporting \
      kali-tools-vulnerability \
      kali-tools-fuzzing && \
    apt clean

ENTRYPOINT ["/bin/bash"]

