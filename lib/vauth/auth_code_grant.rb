# frozen_string_literal: true

require "json"
require "net/http"
require "vauth/identity_token"

module Vauth
  class AuthCodeGrant # :nodoc:
    def initialize(client, code)
      @client = client
      @code = code
    end

    def identity_token
      ::Vauth::IdentityToken.new(parsed_response["id_token"])
    end

    private

    attr_reader :client, :code

    def parsed_response
      @parsed_response = JSON.parse(
        ::Net::HTTP.post_form(client.token_uri, {
          client_id: client.id,
          client_secret: client.secret,
          scope: "openid",
          code: code,
        }).body,
      )
    end
  end
end
