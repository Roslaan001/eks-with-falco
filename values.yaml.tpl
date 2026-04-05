controller:
  kind: daemonset

falcosidekick:
  enabled: true
  config:
    telegram:
      chatid: "" # Telegram Identifier of the shared chat, if not empty, Telegram is enabled
      token: "" # Telegram bot authentication token
