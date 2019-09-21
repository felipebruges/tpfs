require 'rails_helper'

RSpec.describe Trainer, type: :model do
  context 'validations' do
    it { is_expected.to validate_presence_of(:first_names) }
    it { is_expected.to validate_presence_of(:last_names) }
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_presence_of(:document_id) }
    it { is_expected.to validate_presence_of(:password) }

    it { is_expected.to have_many(:clients) }
  end

  describe '#full_name' do
    let(:client) { create(:client, first_names: 'John', last_names: 'Jones') }

    it 'returns the full (first and last) names of the Trainer' do
      expect(client.full_name).to eq('John Jones')
    end
  end
end
