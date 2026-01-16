# frozen_string_literal: true

require "test_helper"
require "vauth/authorization_request"

describe ::Vauth::AuthorizationRequest do
  subject { ::Vauth::AuthorizationRequest.new(client) }

  let(:client) do
    ::Vauth::Client.new(
      "oauth2-server-client-id",
      "oauth2-server-client-secret",
      "https://oauth2-server.com/auth",
      "https://oauth2-server.com/token",
    )
  end

  describe "#url" do
    it "returns the URL that the Resource Owner needs to navigate to" do
      expected = "https://oauth2-server.com/auth?" +
        URI.encode_www_form([
          ["response_type", "code"],
          ["client_id", "oauth2-server-client-id"],
          ["redirect_uri", "https://example.com/session"],
          ["scope", "openid"],
          ["state", subject.state],
        ])

      _(subject.url(redirect_to: "https://example.com/session")).must_equal(expected)
    end
  end
end
