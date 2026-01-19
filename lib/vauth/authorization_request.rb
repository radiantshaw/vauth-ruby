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
      authorization_uri.query = URI.encode_www_form([
        %w[response_type code],
        ["client_id", client.id],
        ["redirect_uri", redirect_to],
        %w[scope openid],
        ["state", state],
      ])

      String(authorization_uri)
    end

    def state
      @state ||= SecureRandom.hex(16)
    end

    private

    def authorization_uri
      @authorization_uri ||= client.authorization_uri
    end
  end
end
