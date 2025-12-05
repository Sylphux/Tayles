class UsersController < ApplicationController
    before_action :verify_show_access, only: [ :show ]

    def show
        @user = current_user
        @nodes_created = 0
        @secrets_created = 0
        @characters_played = []
        for w in current_user.worlds do
            for n in w.nodes do
                @nodes_created += 1
                @secrets_created += n.secrets.count
            end
        end
        for t in current_user.teams do
            @characters_played.push get_player_character(t, current_user)
        end
    end

end

private

def verify_show_access
    if params[:id].to_i != current_user.id
        puts "params"
        puts params[:id]
        puts "user id"
        puts current_user.id
        redirect_to :dashboard
    end
end