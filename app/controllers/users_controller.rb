class UsersController < ApplicationController
  def new
    @user = User.new
  end
  
  def create
    encrypted_pass = BCrypt::Password.create(params[:user][:pass])
    @user = User.new(uid: params[:user][:uid], pass: encrypted_pass)
    
    if @user.save
        redirect_to top_main_path, notice: "ユーザー登録が完了しました。"
    else
        render "new", status: :unprocessable_entity
    end
  end
end
