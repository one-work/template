module Auth
  module Board::UsersPrepend

    def autonym
      @user = current_user
    end

    private
    def user_params
      params.fetch(:user, {}).permit(
        :name,
        :bio,
        :avatar,
        :locale,
        :plate_number,
        :timezone,
        :id_name,
        :id_number
      )
    end
  end
end