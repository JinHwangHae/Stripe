# Stripe Configuration
# Add your Stripe keys to config/credentials.yml.enc
# Run: rails credentials:edit
# Add:
# stripe:
#   public_key: pk_test_your_public_key_here
#   secret_key: sk_test_your_secret_key_here

# Load Stripe keys from credentials or ENV
secret_key = Rails.application.credentials.dig(:stripe, :secret_key) || ENV["STRIPE_SECRET_KEY"]
public_key = Rails.application.credentials.dig(:stripe, :public_key) || ENV["STRIPE_PUBLIC_KEY"]

# Configure Stripe server-side secret
Stripe.api_key = secret_key if secret_key.present?

# Expose keys to the app configuration (publishable is safe for client-side)
Rails.configuration.stripe = {
  secret_key: secret_key,
  public_key: public_key
}
