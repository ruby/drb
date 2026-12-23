# News

## 2.3.2 - 2026-12-23

### Fixes

  * Fixed a bug that a client waits for a reply forever when
    marshalling the reply on a server raises an exception that isn't
    a `StandardError` such as `SystemStackError`. The connection is
    closed and the client gets `DRb::DRbConnError` now.
    * GH-69
    * GH-78
    * Patch by Tobias Vetter

### Thanks

  * Tobias Vetter

## 2.3.1 - 2026-12-22

### Improvements

  * Changed to send keyword arguments as `DRb::DRbKeywords` instead
    of a `Hash` flagged by `ruby2_keywords`. `ruby2_keywords` will be
    removed in a future Ruby. This also fixes keyword arguments on
    JRuby and TruffleRuby. A server accepts keyword arguments from a
    client of drb 2.3.0 or older. But keyword arguments from a client
    of drb 2.3.1 or later aren't accepted by a server of drb 2.3.0 or
    older. You need to update both of a client and a server to use
    keyword arguments.
    * GH-70
    * Patch by Akira Matsuda

  * Dropped support for Ruby 2.7.
    * GH-70
    * Patch by Akira Matsuda

  * docs: SSL: Described post-quantum cryptography (PQC) support.
    * GH-67
    * GH-75
    * Patch by Jun Aruga

  * sample: SSL: Changed `sample/drbssl_s.rb` to use `:SSLContext`
    config option instead of generating an RSA key.
    * GH-66
    * Patch by Jun Aruga

### Fixes

  * Fixed a bug that keyword arguments are passed as a positional
    argument when one of their values can't be marshalled.
    * GH-71

  * SSL, UNIX: Fixed a bug that a socket is leaked and a UNIX socket
    file is left when setting up a connection fails.
    * GH-58
    * Patch by Oskar Eichler

  * UNIX: Fixed a bug that `DRb::DRbUNIXSocket#close` raises
    `Errno::ENOENT` when the UNIX socket file has been removed.
    * GH-58
    * Patch by Oskar Eichler

  * Fixed a bug that `DRb::DRbIdConv#to_obj` returns `nil` instead of
    raising `RangeError` for a crafted reference that equals
    `nil.__id__`.
    * GH-59
    * GH-72
    * Reported by Oskar Eichler

  * `DRb::ExtServManager`: Fixed a bug that only one of the threads
    waiting for an external service is woken up when the service is
    registered. The other threads may wait forever.
    * GH-60
    * Patch by Oskar Eichler

### Thanks

  * Akira Matsuda
  * Jun Aruga
  * Oskar Eichler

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
