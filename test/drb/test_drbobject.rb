require_relative '../lib/helper'
require 'envutil'
require 'drb'
require 'drb/timeridconv'
require 'drb/weakidconv'

module DRbObjectTest
  class Foo
    def initialize
      @foo = 'foo'
    end
  end

  def teardown
    DRb.stop_service
    DRb::DRbConn.stop_pool
  end

  def drb_eq(obj)
    proxy = DRbObject.new(obj)
    assert_equal(obj, DRb.to_obj(proxy.__drbref))
  end

  class Bar
    def kw(*args, **opt)
      [args, opt]
    end
  end

  def test_DRbObject_here_keyword_and_positional_hash
    proxy = DRbObject.new(Bar.new)
    assert_equal([[], {}], proxy.kw)
    assert_equal([[1], {:a=>1}], proxy.kw(1, a: 1))
    assert_equal([[{:a=>1}], {}], proxy.kw({:a=>1}))
  end

  # A client protocol that records the request instead of sending it.
  module RecordingProtocol
    URI = 'drbrecord://keywords'
    class << self
      attr_accessor :last_request

      def open(uri, config)
        raise DRb::DRbBadScheme, uri unless uri == URI
        self
      end

      def open_server(uri, config)
        raise DRb::DRbBadScheme, uri
      end

      def uri_option(uri, config)
        raise DRb::DRbBadScheme, uri
      end

      def send_request(ref, msg_id, arg, block)
        self.last_request = [msg_id, arg, block]
      end

      def recv_reply
        [true, nil]
      end

      def alive?
        false
      end

      def close
      end
    end
  end
  DRb::DRbProtocol.add_protocol(RecordingProtocol)

  def test_DRbObject_sends_keywords_as_DRbKeywords
    proxy = DRbObject.new_with(RecordingProtocol::URI, 1)

    proxy.kw(1, a: 1)
    msg_id, arg, = RecordingProtocol.last_request
    assert_equal(:kw, msg_id)
    assert_equal(2, arg.size)
    assert_equal(1, arg[0])
    assert_instance_of(DRb::DRbKeywords, arg[1])
    assert_equal({:a=>1}, arg[1].to_h)

    proxy.kw({:a=>1})
    arg = RecordingProtocol.last_request[1]
    assert_equal([{:a=>1}], arg)
    if Hash.respond_to?(:ruby2_keywords_hash?)
      assert_false(Hash.ruby2_keywords_hash?(arg[0]))
    end

    proxy.kw
    assert_equal([], RecordingProtocol.last_request[1])
  end

  def test_DRbObject_id_dereference
    drb_eq(Foo.new)
    drb_eq(Foo)
    drb_eq(File)
    drb_eq(Enumerable)
    drb_eq(nil)
    drb_eq(1)
    drb_eq($stdout)
    drb_eq([])
  end
end

class TestDRbObject < Test::Unit::TestCase
  include DRbObjectTest

  def setup
    DRb.start_service
  end

  def test_to_obj_missing_nil_id
    assert_raise(RangeError) do
      DRb.to_obj(nil.__id__)
    end
  end
end

class TestDRbObjectTimerIdConv < Test::Unit::TestCase
  include DRbObjectTest

  def setup
    @idconv = DRb::TimerIdConv.new
    DRb.start_service(nil, nil, {:idconv => @idconv})
  end

  def teardown
    super
    # stop DRb::TimerIdConv::TimerHolder2#on_gc
    @idconv.instance_eval do
      @holder.instance_eval do
        @expires = nil
      end
    end
    GC.start
  end
end

class TestDRbObjectWeakIdConv < Test::Unit::TestCase
  include DRbObjectTest

  def setup
    idconv = EnvUtil.suppress_warning {DRb::WeakIdConv.new}
    DRb.start_service(nil, nil, {:idconv => idconv})
  end
end
