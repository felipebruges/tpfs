require 'rails_helper'

RSpec.describe Client, type: :model do
  context 'validations' do
    it { is_expected.to validate_presence_of(:first_names) }
    it { is_expected.to validate_presence_of(:last_names) }
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_presence_of(:document_id) }

    it { is_expected.to validate_uniqueness_of(:email) }
    it { is_expected.to validate_uniqueness_of(:document_id) }

    it { is_expected.to belong_to(:trainer).optional }
  end

  describe '#full_name' do
    let(:client) { create(:client, first_names: 'Pedro', last_names: 'Perez') }

    it 'returns the full (first and last) names of the Client' do
      expect(client.full_name).to eq('Pedro Perez')
    end
  end
end
