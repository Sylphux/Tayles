class TeamLinkersController < ApplicationController
    def create
    end

    def destroy
        team = TeamLinker.find(params[:id]).team
        if TeamLinker.find(params[:id]).destroy
            redirect_to team_path(team.id)
        end
    end

    def update
        @team_linker = TeamLinker.find(params[:id])
        if @team_linker.update(team_linker_params)
            redirect_to team_path(@team_linker.team.id)
        end
    end

    private

    def team_linker_params
      params.permit(:user_id, :node_id, :id)
    end
end
