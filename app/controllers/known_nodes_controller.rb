class KnownNodesController < ApplicationController
    def destroy
        puts "### In known nodes destroy ###"
        @known_node = KnownNode.find(params[:id])
        @node = @known_node.node
        if @known_node.destroy
            puts "### Succes destroying knownledge ###"
        end
    end

    def create
        @node = Node.find(params[:node_id])

        if params[:team_id]
            for user in Team.find(params[:team_id]).users do
                if !(user.nodes.include? @node)
                    if KnownNode.create(user: user, node: @node)
                        puts "### #{user} now knows #{@node} ###"
                    end
                end
            end
        end

        if params[:user_id]
            user = User.find(params[:user_id])
            if KnownNode.create(user: user, node: @node)
            end
        end
    end
end
