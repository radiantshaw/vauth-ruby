# frozen_string_literal: true

require "uri"

module Vauth
  class AuthorizationRequest # :nodoc:
    def initialize(client, state = nil)
      @client = client
      @state = state
    end

    attr_reader :client

    def url(redirect_to:)
      auth_uri = URI(client.authorization_uri)
      auth_uri.query = URI.encode_www_form([
        %w[response_type code],
        ["client_id", client.id],
        ["redirect_uri", redirect_to],
        %w[scope openid],
        ["state", state],
      ])

      String(auth_uri)
    end

    def state
      @state ||= SecureRandom.hex(16)
    end
  end
end
