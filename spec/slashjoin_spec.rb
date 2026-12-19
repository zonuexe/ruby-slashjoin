# frozen_string_literal: true

require 'spec_helper'

module SlashjoinDefaultHelper
  using Slashjoin

  module_function

  def join(left, right)
    left / right
  end
end

module SlashjoinPathnameHelper
  using Slashjoin::Pathname

  module_function

  def join(left, right)
    left / right
  end
end

RSpec.describe Slashjoin do
  describe 'without using Slashjoin' do
    it 'does not refine String#/' do
      expect { '/home' / 'megurine' }.to raise_error(NoMethodError)
    end

    it 'does not refine URI::Generic#/' do
      expect { URI.parse('https://github.com/') / 'zonuexe/' }.to raise_error(NoMethodError)
    end
  end

  describe 'using Slashjoin' do
    context 'when joining URI paths' do
      let(:base) { 'https://github.com/' }
      let(:user) { 'zonuexe/' }
      let(:project) { 'ruby-slashjoin' }

      it 'returns a URI when joining a URI string' do
        user_uri = SlashjoinDefaultHelper.join(base, user)
        expect(user_uri).to eq(URI.parse('https://github.com/zonuexe/'))
        expect(user_uri).to be_a(URI::HTTPS)
      end

      it 'chains URI joining via URI::Generic#/' do
        user_uri = SlashjoinDefaultHelper.join(base, user)
        proj_uri = SlashjoinDefaultHelper.join(user_uri, project)
        expect(proj_uri).to eq(URI.parse('https://github.com/zonuexe/ruby-slashjoin'))
      end
    end

    context 'when joining UNIX-like file paths' do
      it 'returns a String joined with File.join' do
        result = SlashjoinDefaultHelper.join('/home', 'megurine')
        expect(result).to eq('/home/megurine')
        expect(result).to be_a(String)
      end
    end
  end

  describe 'using Slashjoin::Pathname' do
    it 'returns a URI when joining a URI string' do
      user_uri = SlashjoinPathnameHelper.join('https://github.com/', 'zonuexe/')
      expect(user_uri).to eq(URI.parse('https://github.com/zonuexe/'))
      expect(user_uri).to be_a(URI::HTTPS)
    end

    it 'chains URI joining via URI::Generic#/' do
      user_uri = SlashjoinPathnameHelper.join('https://github.com/', 'zonuexe/')
      proj_uri = SlashjoinPathnameHelper.join(user_uri, 'ruby-slashjoin')
      expect(proj_uri).to eq(URI.parse('https://github.com/zonuexe/ruby-slashjoin'))
    end

    it 'returns a Pathname when joining file paths' do
      result = SlashjoinPathnameHelper.join('/home', 'megurine')
      expect(result).to eq(Pathname.new('/home/megurine'))
      expect(result).to be_a(Pathname)
    end
  end

  describe Pathname do
    it 'joins paths with the standard Pathname#/' do
      result = Pathname.new('/home') / 'megurine'
      expect(result).to eq(Pathname.new('/home/megurine'))
      expect(result).to be_a(Pathname)
    end
  end
end
