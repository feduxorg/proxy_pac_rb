4.0.0:
  Breaking changes:
  * Ruby 3.3 or newer is required
  * The therubyracer runtime has been removed, its V8 does not build anymore.
    Use mini_racer instead.
  * uglifier has been replaced by terser. Custom compressor options need to be
    valid terser options.
  * activesupport 7.2+, excon 1.3+, thor 1.5+ and contracts 0.17+ are required
  * "pprb" exits with status 1 on usage errors
  * proxy.pac files which are not valid UTF-8 (e.g. Latin-1) are rejected
  * On JRuby compressing needs Node.js and EXECJS_RUNTIME=Node
  New:
  * Support the mini_racer runtime (#9)
  * Docker image on ghcr.io/feduxorg/proxy_pac_rb
  Fixes:
  * Every evaluation of a proxy.pac failed with "uninitialized constant
    ProxyPacRb::Encoding::UTF_8"
  * proxy.pac files with non-ASCII characters loaded via HTTP (#7)
  * Allow to be used with current Rails versions (#2)
  * Parser.new without arguments failed
  * The rack middlewares closed the bodies of responses which are no proxy.pac
  * The rack middlewares ignored the lower case headers of rack 3
  * The rack middlewares treated a response body looking like a path or url as
    location to load the proxy.pac from
  * Every download added another redirect follower to the excon defaults
  * The middleman skeleton of "pprb init" did not build

0.9.0:
  * Don't mangle the variable names to make testing reproducible
