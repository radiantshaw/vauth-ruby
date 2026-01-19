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

  describe "#client" do
    it "returns the client used" do
      _(subject.client).must_be_same_as client
    end
  end

  describe "#state" do
    it "remains constant for the request" do
      request = ::Vauth::AuthorizationRequest.new(client)

      _(request.state).must_equal request.state
    end

    it "varies between different requests" do
      first_request = ::Vauth::AuthorizationRequest.new(client)
      second_request = ::Vauth::AuthorizationRequest.new(client)

      _(second_request.state).wont_equal first_request.state
    end

    it "can be overriden to represent a particular earlier request" do
      first_request = ::Vauth::AuthorizationRequest.new(client)
      second_request = ::Vauth::AuthorizationRequest.new(client, first_request.state)

      _(second_request.state).must_equal first_request.state
    end
  end
end
