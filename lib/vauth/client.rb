# frozen_string_literal: true

require "uri"

module Vauth
  class Client < Struct.new(:id, :secret, :authorization_uri, :token_uri)
    def authorization_uri
      URI(self[:authorization_uri])
    end

    def token_uri
      URI(self[:token_uri])
    end
  end
end
