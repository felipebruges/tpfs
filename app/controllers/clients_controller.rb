class ClientsController < ApplicationController
  def index
    @clients = [
      OpenStruct.new({id: 1, email: 2}),
      OpenStruct.new({id: 10, sub_total: 10})
    ]
  end
end
