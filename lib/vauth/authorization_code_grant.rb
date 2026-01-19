# frozen_string_literal: true

require "json"
require "net/http"
require "vauth/identity_token"

module Vauth
  class AuthorizationCodeGrant # :nodoc:
    def initialize(request, code, state)
      @request = request
      @code = code

      verify_state!(request.state, state)
    end

    def identity_token
      ::Vauth::IdentityToken.new(parsed_response["id_token"])
    end

    private

    attr_reader :request, :code

    def client
      request.client
    end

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

    def verify_state!(sent, received)
      raise ::Vauth::StateMismatchError, "Cannot grant access due to state mismatch!" unless sent == received
    end
  end
end
