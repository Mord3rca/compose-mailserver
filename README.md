# Compose Mailserver

Sets of scripts to generate mailserver configuration and send it to a Linux machine.

## Usage

Use `make menuconfig` to create your mailserver configuration.

Once it is done, just run `make` (or call `./run.sh` directly) to generate all configuration files

If you have selected the makeself output, send it to your server and run it.

## TODO

It's mostly in order.

- [ ] Set of scripts to generate a basic config
  - [x] Postfix configuration
  - [x] Dovecot configuration
  - [ ] Web frontend (Apache or Nginx ...)
    - [ ] Roundcube
    - [ ] Autoconfig file
    - [ ] Auto SSL regen with Lets Encrypt
  - [x] List DNS entries required
  - [x] OpenDKIM
  - [x] OpenDMARC
  - [x] SPF
- [x] Lets put some `menuconfig` magic in this !
- [x] Defconfig
  - [ ] Openrelay
  - [x] Postfix / Dovecot minimal
  - [ ] Postfix / Dovecot w/ web frontend
- [x] Deploy target
  - [x] Via self contained archive ?
  - [ ] Via Ansible ?
  - [ ] API to contact / edit DNS provider directly
- [ ] Unit tests / stylecheck & github workflow
- [ ] Integrate some alternatives / more options
  - [ ] SpamAssassin
  - [ ] Squirrel Mail
  - [ ] Cyrus IMAP
- [ ] Client testing
- [ ] Regulary test a subset of defconfigs provided
- [ ] Docker integration

## Contribution

Project will be public once the `menuconfig` target is available. Only libre software will be authorized here.

If you wish to add some Exchange/Proprietary shit ... A plugin/extension interface can be done ... Or just fork this repo.
