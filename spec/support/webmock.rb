require "webmock/rspec"

# Block all external HTTP requests in tests
WebMock.disable_net_connect!(allow_localhost: true)
