require "rails_helper"

RSpec.describe "User Login", type: :request do
  describe "GET /users/sign_in" do
    it "returns a successful response" do
      get new_user_session_path

      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /users/sign_in" do
    subject(:sign_in_user) do
      post user_session_path, params: params
    end

    let!(:user) do
      create(
        :user,
        email: "john@example.com",
        password: "password123",
        password_confirmation: "password123"
      )
    end

    context "with valid credentials" do
      let(:params) do
        {
          user: {
            email: user.email,
            password: "password123"
          }
        }
      end

      it "authenticates the user" do
        sign_in_user

        expect(controller.current_user).to eq(user)
      end

      it "redirects to the home page" do
        sign_in_user

        expect(response).to redirect_to(root_path)
      end
    end

    context "with invalid credentials" do
      let(:params) do
        {
          user: {
            email: user.email,
            password: "invalid_password"
          }
        }
      end

      it "does not authenticate the user" do
        sign_in_user

        expect(controller.current_user).to be_nil
      end

      it "re-renders the sign in page" do
        sign_in_user

        expect(response).to have_http_status(:unprocessable_content)
      end
    end
  end
end