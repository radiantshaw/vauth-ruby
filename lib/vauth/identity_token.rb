# frozen_string_literal: true

require "jwt"

module Vauth
  class IdentityToken # :nodoc:
    def initialize(jwt_id_token)
      @jwt_id_token = jwt_id_token
    end

    def issuer
      JWT.decode(jwt_id_token, nil, true, { algorithm: "none" })[0]["iss"]
    end

    def subject
      JWT.decode(jwt_id_token, nil, true, { algorithm: "none" })[0]["sub"]
    end

    private

    attr_reader :jwt_id_token
  end
end
