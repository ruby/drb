# News

## 2.3.0 - 2026-12-08

### Improvements

  * SSL: Added support for `:SSLContext` config option to use
    `OpenSSL::SSL::SSLContext` as-is. It's useful to use
    `OpenSSL::SSL::SSLContext` features that aren't covered by the
    `:SSL*` config options such as `#add_certificate` and
    `#groups=`. If `:SSLContext` is specified, the other `:SSL*`
    config options are ignored.
    * GH-52
    * GH-62

  * SSL: Added `DRb::DRbSSLSocket::BasicSSLConfig`. It can be passed
    to `DRb::DRbSSLSocket.open` and `DRb::DRbSSLSocket.open_server`
    like `DRb::DRbSSLSocket::SSLConfig`.
    * GH-62

  * Stopped requiring `io/wait` on Ruby 3.2 or later to avoid
    deprecation warnings from io-wait 1.0.0 or later.
    * GH-61
    * Patch by Charles Oliver Nutter

  * docs: Imported the secure programming guide from ruby/ruby.
    * GH-43

  * docs: Imported `sample/drb/*` from ruby/ruby.
    * GH-42

  * docs: Updated server/client code in README.
    * GH-51
    * Patch by Jun Aruga

### Fixes

  * SSL: Fixed a bug that key generation in
    `DRb::DRbSSLSocket::SSLConfig#setup_certificate` may fail
    intermittently with ZJIT. Progress output in verbose mode is
    removed by this change.
    * GH-48

  * docs: Removed a dangling reference to the dRuby home page.
    * GH-32
    * GH-49

### Thanks

  * Charles Oliver Nutter
  * Jun Aruga

## 2.2.3 - 2025-05-21

### Improvements

  * Added support for "Changelog" link in RubyGems.org page.
    * GH-30
    * Patch by Mark Young

  * Dropped `ObjectSpace._id2ref` dependency because
    `ObjectSpace._id2ref` is deprecated. `Drb::WeakIdConv` is
    meaningless by this. So it's deprecated. Use the default ID
    converter instead.
    * GH-35
    * https://bugs.ruby-lang.org/issues/15711

### Fixes

  * SSL: Fixed wrong certificate version.
    * GH-29

### Thanks

  * Mark Young
