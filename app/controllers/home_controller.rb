class HomeController < ApplicationController
  def index
    @quots = [
      OpenStruct.new({num: 1, sub_total: 2, total: 3}),
      OpenStruct.new({num: 10, sub_total: 10, total: 10})
    ]
  end
end
