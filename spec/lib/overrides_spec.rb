# frozen_string_literal: true

require "rails_helper"

# We make sure that the checksum of the file overridden is the same
# as the expected. If this test fails, it means that the overridden
# file should be updated to match any change/bug fix introduced in the core
checksums = [
  {
    package: "decidim-core",
    files: {
      # views
      "/app/views/layouts/decidim/footer/_mini.html.erb" => "c67cc97db27cdcf926f60682e399f688"
    }
  },
  {
    package: "decidim-accountability",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "84747bbb8dab02e7d20889b9c2e45d1b"
    }
  },
  {
    package: "decidim-admin",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "4179578b2cb38d8fd2cc5ec3a1cb7b04"
    }
  },
  {
    package: "decidim-assemblies",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "8750f991f24595a6556601636ef1c81e"
    }
  },
  {
    package: "decidim-blogs",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "4648c80b07421d9e00ababa1d353fd1c"
    }
  },
  {
    package: "decidim-budgets",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "67da89fa0a87ffcf1719f0f0858427e6"
    }
  },
  {
    package: "decidim-comments",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "989ae03d44d2d1da3c6dfa08aad0b0bb"
    }
  },
  {
    package: "decidim-core",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "de5d95a0bdd57192ca5915d435d719ea"
    }
  },
  {
    package: "decidim-debates",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "4648c80b07421d9e00ababa1d353fd1c"
    }
  },
  {
    package: "decidim-dev",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "4648c80b07421d9e00ababa1d353fd1c"
    }
  },
  {
    package: "decidim-forms",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "4648c80b07421d9e00ababa1d353fd1c"
    }
  },
  {
    package: "decidim-meetings",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "6aba80d17069aa3b654e66a6e0ff6fad"
    }
  },
  {
    package: "decidim-pages",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "4648c80b07421d9e00ababa1d353fd1c"
    }
  },
  {
    package: "decidim-proposals",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "a1dc178eedae01c8be4f29d78da7c9d3"
    }
  },
  {
    package: "decidim-surveys",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "4648c80b07421d9e00ababa1d353fd1c"
    }
  },
  {
    package: "decidim-system",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "1455fe8c075efd5b68d20c415ddf7d01"
    }
  },
  {
    package: "decidim-templates",
    files: {
      # locales
      "/config/locales/sr-CS.yml" => "4648c80b07421d9e00ababa1d353fd1c"
    }
  }
]

describe "Overridden files", type: :view do
  checksums.each do |item|
    # rubocop:disable RSpec/LeakyLocalVariable -- the gem path is looked up once, when the file loads
    spec = Gem::Specification.find_by_name(item[:package])
    # rubocop:enable RSpec/LeakyLocalVariable
    item[:files].each do |file, signature|
      next unless spec

      it "#{spec.gem_dir}#{file} matches checksum" do
        expect(md5("#{spec.gem_dir}#{file}")).to eq(signature)
      end
    end
  end

  private

  def md5(file)
    Digest::MD5.hexdigest(File.read(file))
  end
end
