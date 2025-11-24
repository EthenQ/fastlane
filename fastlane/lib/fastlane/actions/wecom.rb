require 'fastlane/actions/base_action'
require 'net/http'
require 'uri'
require 'json'

module Fastlane
  module Actions
    class WecomAction < Action
      def self.run(params)
        uri = URI.parse(params[:webhook_url])
        http = Net::HTTP.new(uri.host, uri.port)
        http.use_ssl = true if uri.scheme == 'https'

        request = Net::HTTP::Post.new(uri.request_uri, { 'Content-Type' => 'application/json' })
        request.body = {
          msgtype: 'text',
          text: {
            content: params[:message]
          }
        }.to_json

        response = http.request(request)

        if response.code == '200'
          UI.success('Successfully sent WeCom notification')
        else
          UI.error("Failed to send WeCom notification: #{response.body}")
        end
      end

      def self.description
        "Send a notification to WeCom (Enterprise WeChat)"
      end

      def self.authors
        ["Jules"]
      end

      def self.available_options
        [
          FastlaneCore::ConfigItem.new(key: :webhook_url,
                                       env_name: "FL_WECOM_WEBHOOK_URL",
                                       description: "The webhook URL for your WeCom bot",
                                       sensitive: true,
                                       verify_block: proc do |value|
                                         UI.user_error!("Invalid URL, must start with https://") unless value.start_with?("https://")
                                       end),
          FastlaneCore::ConfigItem.new(key: :message,
                                       env_name: "FL_WECOM_MESSAGE",
                                       description: "The message to send to WeCom",
                                       optional: false)
        ]
      end

      def self.is_supported?(platform)
        true
      end
    end
  end
end
