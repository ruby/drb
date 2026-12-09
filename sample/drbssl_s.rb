#!/usr/bin/env ruby

require 'drb'
require 'drb/ssl'

here = ARGV.shift || "drbssl://localhost:3456"

class HelloWorld
  include DRbUndumped

  def hello(name)
    "Hello, #{name}."
  end
end

config = Hash.new
config[:verbose] = true
ctx = OpenSSL::SSL::SSLContext.new
key = OpenSSL::PKey.read(File.read("sample.key"))
cert = OpenSSL::X509::Certificate.new(File.read("sample.crt"))
ctx.add_certificate(cert, key)
config[:SSLContext] = ctx

DRb.start_service(here, HelloWorld.new, config)
puts DRb.uri
DRb.thread.join
