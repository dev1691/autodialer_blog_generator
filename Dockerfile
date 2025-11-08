FROM ruby:3.2.2

RUN apt-get update -qq && apt-get install -y \
  nodejs \
  postgresql-client \
  npm \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .

# ADD THIS LINE - reinstall after copying all files
RUN bundle install

EXPOSE 3000

CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0"]