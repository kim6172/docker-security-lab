FROM ubuntu:20.04

# Mauvaises pratiques (exemple pédagogique)
RUN apt-get update && apt-get install -y curl netcat python3 && apt-get clean

# Exécution en root (mauvaise pratique)
USER root

# Exposition inutile du port 22
EXPOSE 22

CMD ["sleep", "infinity"]
