# frozen_string_literal: true

D = Steep::Diagnostic

target :lib do
  signature 'sig'
  check 'lib'

  library 'net-http', 'uri', 'json', 'cgi'

  configure_code_diagnostics(D::Ruby.default)
end
