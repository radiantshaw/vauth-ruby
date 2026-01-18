# frozen_string_literal: true

require "test_helper"
require "jwt"

require "vauth/identity_token"

describe ::Vauth::IdentityToken do
  let(:id_token_jwt) do
    JWT.encode({
      iss: "some-issuer-from-oauth2-provider",
      sub: "some-subject-from-oauth2-provider",
    }, nil, "none")
  end

  subject { ::Vauth::IdentityToken.new(id_token_jwt) }

  describe "#issuer" do
    it 'returns the "iss" value from the decoded JWT' do
      _(subject.issuer).must_equal "some-issuer-from-oauth2-provider"
    end
  end

  describe "#subject" do
    it 'returns the "sub" value from the decoded JWT' do
      _(subject.subject).must_equal "some-subject-from-oauth2-provider"
    end
  end
end
