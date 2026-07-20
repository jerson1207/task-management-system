require "rails_helper"

RSpec.describe "User Registration", type: :request do
  describe "GET /users/sign_up" do
    it "returns a successful response" do
      get new_user_registration_path

      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /users" do
    subject(:register_user) do
      post user_registration_path, params: params
    end

    context "with valid attributes" do
      let(:params) { valid_registration_params }

      it "creates a new user" do
        expect { register_user }.to change(User, :count).by(1)
      end

      it "redirects to the home page" do
        register_user

        expect(response).to redirect_to(root_path)
      end
    end

    context "with invalid attributes" do
      let(:params) do
        valid_registration_params(
          email: "",
          password: "123",
          password_confirmation: "456"
        )
      end

      it "does not create a new user" do
        expect { register_user }.not_to change(User, :count)
      end

      it "re-renders the registration form with validation errors" do
        register_user

        expect(response).to have_http_status(:unprocessable_content)
      end
    end

    private

    def valid_registration_params(overrides = {})
      {
        user: {
          email: "john@example.com",
          password: "password123",
          password_confirmation: "password123"
        }.merge(overrides)
      }
    end
  end
end