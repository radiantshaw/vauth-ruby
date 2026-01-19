# frozen_string_literal: true

require "test_helper"
require "uri"

require "vauth/client"

describe ::Vauth::Client do
  subject do
    ::Vauth::Client.new(
      "oauth2-server-given-client-id",
      "oauth2-server-given-client-secret",
      "https://oauth2-server.com/auth",
      "https://oauth2-server.com/token",
    )
  end

  describe "#authorization_uri" do
    it "returns the passed Authorization URI" do
      _(subject.authorization_uri).must_equal URI("https://oauth2-server.com/auth")
    end
  end

  describe "#token_uri" do
    it "returns the passed Token URI" do
      _(subject.token_uri).must_equal URI("https://oauth2-server.com/token")
    end
  end
end
