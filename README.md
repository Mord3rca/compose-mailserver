# Compose Mailserver

Sets of scripts to generate mailserver configuration and send it to a Linux machine.

## TODO

It's mostly in order.

- [ ] Set of scripts to generate a basic config
  - [x] Postfix configuration
  - [x] Dovecot configuration
  - [ ] Web frontend (Apache or Nginx ...)
    - [ ] Roundcube
    - [ ] Autoconfig file
    - [ ] Auto SSL regen with Lets Encrypt
  - [x] Create DNS configuration (**named** format ?)
  - [x] OpenDKIM
  - [ ] OpenDMARC
  - [x] SPF
- [x] Lets put some `menuconfig` magic in this !
- [x] Deploy target
  - [ ] Via SSH scripts
  - [x] Via self contained archive ?
  - [ ] Via Ansible ?
  - [ ] API to contact / edit DNS provider directly and update mail related DNS entries (opendkim, dmarc, ...)
  - [ ] Multiple target deploiement (Postfix, web frontend, etc may be on different servers)
- [ ] Unit tests / stylecheck & github workflow
- [ ] Integrate some alternatives / more options
  - [ ] SpamAssassin
  - [ ] Squirrel Mail
  - [ ] Cyrus IMAP
- [ ] Client testing
- [ ] Create a tested set of defconfig
- [ ] Docker integration ?

## Contribution

Project will be public once the `menuconfig` target is available. Only libre software will be authorized here.

If you wish to add some Exchange/Proprietary shit ... A plugin/extension interface can be done ... Or just fork this repo.
