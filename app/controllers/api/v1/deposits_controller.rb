module Api
  module V1
    class DepositsController < ApplicationController
      def create
        account = BankAccount.find_by(account_number: params[:account_number])
        return render json: { error: "Account not found" }, status: :not_found unless account

        amount = params[:amount]

        # Check if amount is numeric
        unless amount.to_s.match?(/\A\d+(\.\d+)?\z/)
          return render json: { error: "Invalid amount" }, status: :unprocessable_entity
        end

        amount = amount.to_f

        # Check positive value
        if amount <= 0
          return render json: { error: "Amount must be greater than 0" }, status: :unprocessable_entity
        end

        account.balance += amount
        account.save!

        render json: { balance: account.balance }
      end
    end
  end
end