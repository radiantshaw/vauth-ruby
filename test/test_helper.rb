# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path("../lib", __dir__)
require "vauth"

require "minitest/autorun"

require "json"
require "jwt"
require "net/http"
require "uri"
