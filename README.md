# Slashjoin

Adds `String#/` and `URI::Generic#/` via Ruby Refinements to join file or URI paths, inspired by MortScript's `\` operator.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'slashjoin'
```

And then execute:

```sh
bundle install
```

Or install it yourself as:

```sh
gem install slashjoin
```

## Usage

Enable the refinements with `using Slashjoin`:

```ruby
require 'slashjoin'

using Slashjoin

'/home' / 'megurine'
# => "/home/megurine"

'https://github.com/' / 'zonuexe/' / 'ruby-slashjoin'
# => #<URI::HTTPS https://github.com/zonuexe/ruby-slashjoin>
```

If you want file path joining to return a `Pathname` instead of a `String`, use `Slashjoin::Pathname`:

```ruby
require 'slashjoin'

using Slashjoin::Pathname

'/home' / 'megurine'
# => #<Pathname:/home/megurine>

'https://github.com/' / 'zonuexe/' / 'ruby-slashjoin'
# => #<URI::HTTPS https://github.com/zonuexe/ruby-slashjoin>
```

> **Note:** Since `Slashjoin` relies on `URI.join`, segments without a trailing slash behave according to RFC 3986 / `URI.join` semantics. See [FAQ.ja.md](FAQ.ja.md) for details.

## Requirements

- Ruby >= 3.2.0

## Development

```sh
bundle install
bundle exec rake
```

## License

This gem is available under the **WTFPL**. See [LICENSE](LICENSE).
