#!/usr/bin/env bash

# Criar a partição.
# cfdisk /dev/sd*

# Formatar com o novo sistema de arquivos.
# Aqui é gerado o UUID.
# mkfs.ext4 -L hdd /dev/sd*

# Então, usar lsblk -f para conseguir o UUID e usá-lo no /etc/fstab.
