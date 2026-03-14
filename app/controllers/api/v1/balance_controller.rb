module Api
  module V1
    class BalanceController < ApplicationController
      def show
        account = BankAccount.find_by(account_number: params[:account_number])

        if account
          render json: { balance: account.balance }
        else
          render json: { error: "Account not found" }, status: :not_found
        end
      end
    end
  end
end