require 'rails_helper'

RSpec.describe ClientsController, type: :controller do
  let(:user) { create(:user) }
  let(:client) { create(:client) }
  before { sign_in user }

  describe 'GET #index' do
    subject { get :index }

    it { expect(response).to have_http_status(:ok) }
    # it { expect(response).to render_template(:index) }
    # it { expect(subject).to assigns(:clients).to([Client.first]) }
  end

  describe 'GET #show' do
    subject { get :show, id: Client.first.id }

    it { expect(response).to have_http_status(:ok) }
    # it { expect(response).to render_template(:show) }
    # it { expect(subject).to assigns(:client).to(Client.first) }
  end

  # describe 'PUT #edit' do
  # end

  # describe 'PUT #update' do
  # end

  # describe 'DELETE #destroy' do
  # end
end
