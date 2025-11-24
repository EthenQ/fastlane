# wecom

## 1. Description

Send a notification to WeCom (Enterprise WeChat).

## 2. Usage

To send a notification to WeCom, add the following to your `Fastfile`:

```ruby
wecom(
  webhook_url: "your_wecom_webhook_url",
  message: "Your message content"
)
```

## 3. Parameters

- `webhook_url`: The webhook URL for your WeCom bot.
- `message`: The message to send to WeCom.

## 4. Examples

```ruby
lane :notify do
  wecom(
    webhook_url: "https://qyapi.weixin.qq.com/cgi-bin/webhook/send?key=your_key",
    message: "Build successful!"
  )
end
```
