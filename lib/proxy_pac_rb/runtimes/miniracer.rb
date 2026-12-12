# frozen_string_literal: true
module ProxyPacRb
  # Mini Racer Runtime
  # little adaptation from execjs gem.
  # All credits go to execjs gem author
  class MiniRacerRuntime < Runtime
    # Context
    class Context < Runtime::Context
      def initialize(_runtime, source = '', _environment = nil)
        source = encode(source)

        self.context = ::MiniRacer::Context.new
        translate { context.eval(source) }
      end

      def include(environment)
        environment.available_methods.each do |name|
          context.attach(name.to_s, environment.method(name))
        end
      end

      def exec(source, options = {})
        source = encode(source)

        # rubocop:disable Security/Eval, Style/EvalWithLocation
        eval "(function(){#{source}})()", options if /\S/ =~ source
        # rubocop:enable Security/Eval, Style/EvalWithLocation
      end

      def eval(source, _options = {})
        source = encode(source)

        return nil unless /\S/ =~ source

        translate { context.eval("(#{source})") }
      end

      def call(properties, *args)
        args = args.map { |arg| arg.is_a?(String) ? encode(arg) : arg }

        translate { context.eval("#{properties}.apply(this, #{::JSON.generate(args)})") }
      end

      private

      # mini_racer omits functions within arrays and objects by itself, only a
      # function returned directly needs to be removed
      def translate
        value = yield
        value.is_a?(::MiniRacer::JavaScriptFunction) ? nil : value
      rescue ::MiniRacer::RuntimeError => e
        raise with_backtrace(ProgramError.new(e.message), e.backtrace.map { |line| clean(line) })
      rescue ::MiniRacer::ParseError => e
        raise with_backtrace(RuntimeError.new(e.message), ['(proxypac):1'] + e.backtrace)
      end

      def clean(line)
        return line unless line.include?('JavaScript at')

        line.sub('JavaScript at ', '').sub('<anonymous>', '(proxypac)').strip
      end

      def with_backtrace(error, backtrace)
        error.set_backtrace(backtrace)
        error
      end
    end

    def name
      'mini_racer (V8)'
    end

    def available?
      require 'mini_racer'
      true
    rescue LoadError
      false
    end
  end
end
