require 'spec_helper'

describe Fastlane::Actions::WecomAction do
  describe '#run' do
    it 'sends a wecom notification' do
      webhook_url = 'https://qyapi.weixin.qq.com/cgi-bin/webhook/send?key=your_key'
      message = 'Test message'

      stub_request(:post, webhook_url).
        with(
          body: {
            msgtype: 'text',
            text: {
              content: message
            }
          }.to_json,
          headers: {
            'Content-Type'=>'application/json'
          }).
        to_return(status: 200, body: "", headers: {})

      Fastlane::Actions::WecomAction.run(
        webhook_url: webhook_url,
        message: message
      )
    end
  end
end
