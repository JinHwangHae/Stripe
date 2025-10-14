class PaymentsController < ApplicationController
  before_action :authenticate_user!
  skip_before_action :verify_authenticity_token, only: :create_intent
  
  def create_intent
    # Create Stripe Payment Intent
    begin
      payment_intent = Stripe::PaymentIntent.create({
        amount: params[:amount].to_i, # Amount in cents
        currency: 'usd',
        # Explicitly allow Card and US bank account (ACH) in the Payment Element
        payment_method_types: ['card', 'us_bank_account'],
        payment_method_options: {
          us_bank_account: {
            verification_method: 'automatic'
          }
        },
        metadata: {
          user_id: current_user.id,
          user_email: current_user.email
        }
      })
      
      render json: { client_secret: payment_intent.client_secret }
    rescue Stripe::StripeError => e
      render json: { error: e.message }, status: :unprocessable_entity
    end
  end
  
  def confirm
    # Handle payment confirmation (Stripe redirects via GET with query params)
    begin
      intent_id = params[:payment_intent_id] || params[:payment_intent] || (params[:payment_intent_client_secret]&.split('_secret_')&.first)
      payment_intent = Stripe::PaymentIntent.retrieve(intent_id)
      
      if payment_intent.status == 'succeeded'
        # Payment successful - you can add logic here to update your database
        redirect_to dashboard_path, notice: "Payment successful! Thank you for your purchase."
      elsif payment_intent.status == 'processing' || payment_intent.status == 'requires_action'
        # ACH debits may take time or require micro-deposit verification
        redirect_to dashboard_path, notice: "Your payment is processing or requires additional verification. We'll update you when it's complete."
      else
        redirect_to dashboard_path, alert: "Payment failed. Please try again."
      end
    rescue Stripe::StripeError => e
      redirect_to dashboard_path, alert: "Payment error: #{e.message}"
    end
  end
  
  private
  
  def payment_params
    params.require(:payment).permit(:amount, :currency)
  end
end
