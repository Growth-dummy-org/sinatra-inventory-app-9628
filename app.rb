# Ruby Sinatra inventory app (build variant 5)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-inventory-123"

ITEMS = []

get "/inventorys" do
  ITEMS.join("\n")
end

post "/inventorys" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
