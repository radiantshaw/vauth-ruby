# frozen_string_literal: true

require "test_helper"
require "vauth/client"
require "vauth/authorization_code_grant"
require "vauth/identity_token"
require "vauth/authorization_request"

describe ::Vauth::AuthorizationCodeGrant do
  subject { ::Vauth::AuthorizationCodeGrant.new(request, code, state) }

  let(:request) { ::Vauth::AuthorizationRequest.new(client) }
  let(:client) { ::Vauth::Client.new(client_id, client_secret, authorization_uri, token_uri) }
  let(:code) { "code-for-auth-code-grant" }
  let(:state) { request.state }

  let(:authorization_uri) { "https://oauth2-server.com/auth" }
  let(:token_uri) { "https://oauth2-server.com/auth/token" }
  let(:client_id) { "oauth2-server-given-client-id" }
  let(:client_secret) { "oauth2-server-given-client-secret" }
  let(:identity_token) { subject.identity_token }

  describe ".new" do
    it "doesn't throw an error when state is valid" do
      request = ::Vauth::AuthorizationRequest.new(client)
      received_state = request.state

      _ { ::Vauth::AuthorizationCodeGrant.new(request, code, received_state) }.must_be_silent
    end

    it "raises an error when the state is mismatched" do
      request = ::Vauth::AuthorizationRequest.new(client)
      received_state = "abc123"

      _ { ::Vauth::AuthorizationCodeGrant.new(request, code, received_state) }.must_raise ::Vauth::StateMismatchError
    end
  end

  describe "#identity_token" do
    it "returns the Identity Token with the issuer and the subject" do
      response_mock = Minitest::Mock.new
      response_mock.expect(:body, JSON.dump({
        id_token: JWT.encode({
          iss: "issuer-from-identity-token",
          sub: "subject-from-identity-token",
        }, nil, "none"),
      }))
      net_http_mock = Minitest::Mock.new
      net_http_mock.expect(:call, response_mock, [
        URI(token_uri),
        {
          client_id: client_id,
          client_secret: client_secret,
          scope: "openid",
          code: code,
        },
      ])

      ::Net::HTTP.stub :post_form, net_http_mock do
        _(identity_token).must_be_kind_of ::Vauth::IdentityToken

        _(identity_token.issuer).must_equal "issuer-from-identity-token"
        _(identity_token.subject).must_equal "subject-from-identity-token"
      end

      net_http_mock.verify
      response_mock.verify
    end
  end
end
