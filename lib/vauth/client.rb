# frozen_string_literal: true

require "uri"

module Vauth
  Client = Struct.new(:id, :secret, :authorization_uri, :token_uri) do
    def token_uri
      URI(self[:token_uri])
    end
  end
end
