# Compose Mailserver

Sets of scripts to generate mailserver configuration and send it to a Linux machine.

## Requirement

To use this software you will need to be on a Linux-like Operating System and have the following software installed:

* Bash
* Coreutils
* GCC Toolchain
* Make
* Makeself (if your enable Makeself output)
* OpenSSL (if you enable SSL support)

Currently, all test are done on Debian 13 .. Support for other distros will come.

## Usage

### Use pre-existing configuration

Pre-existing configuration exist in **configs/**, to use them run:

```sh
$ make <defconfig_file>
$ make menuconfig  # You still have to customize at least General setup (domain & ip)
$ make
```

List of defconfigs:

* *postfix_dovecot_minimal_defconfig*: A minimal postfix / dovecot server with no web frontend using PAM auth

### From scratch

You can also configure your own setup by skipping the defconfig part:

```sh
$ make menuconfig
$ make
```

## Serverside installation

Once you have configured and generated your **artifacts**, you can send them to your server.

List of artifacts:

* tarball: A simple tarball with your configuration. Currently, permission are invalid since all of them are own by root:root

* makeself: A self installer which can be executed on your server (with root perm) to install everything.
Once done, just `reboot` and you have a fully fonctional mailserver.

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
