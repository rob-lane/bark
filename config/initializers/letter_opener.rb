if defined?(LetterOpener)
  LetterOpener.configure do |config|
    config.location = Rails.root.join("tmp", "mail_debug")
    config.message_template = :light
  end
end
