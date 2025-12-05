class TeamInvitesController < ApplicationController
    def create
        if team_belongs_to_user(Team.find(params[:team_id]))
            if TeamInvite.where(invited_email_id: params[:email], team_id: params[:team_id], status: "Accepted") == [] && TeamInvite.where(invited_email_id: params[:email], team_id: params[:team_id], status: "Pending") == []
                if !Team.find(params[:team_id]).users.include? User.where(email: params[:email]).first
                    invite = TeamInvite.new(invited_email_id: params[:email], user: current_user, team_id: params[:team_id], status: "Pending")
                    if invite.invited_email_id != current_user.email && invite.save
                        redirect_to team_path(invite.team.id)
                    end
                end
            end
        end
    end

    def update
        invite = TeamInvite.find(params[:id])
        if params[:choice] == "Accept"
            new_link = TeamLinker.new(user: current_user, team: invite.team)
            new_known_node = KnownNode.new(user: current_user, node: invite.team.world.node)
            if new_link.save && new_known_node.save
                invite.status = "Accepted"
                invite.save
                redirect_to node_path(invite.team.world.node.id)
            else
                redirect_to :dashboard
            end
        elsif params[:choice] == "Decline"
            invite.status = "Declined"
            invite.save
            redirect_to :dashboard
        end
    end

    def destroy
        team = TeamInvite.find(params[:id]).team
        if TeamInvite.find(params[:id]).destroy
            redirect_to team_path(team.id)
        end
    end
end
