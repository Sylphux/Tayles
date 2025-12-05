class WorldDeleter
    def self.call(the_world)
      the_node = the_world.node
      for ownership in the_world.world_owners do # On delete les ownership
        ownership.destroy!
      end
      for team in the_world.teams do # on delete les teams du monde et les invitations en cours
        for invite in team.team_invites do
          invite.destroy!
        end
        team.destroy!
      end
      the_world.node_id = nil
      the_node.world_id = nil
      if the_world.save && the_node.save
        for node in the_world.nodes do
          if node.node_type != "World"
            for known in node.known_nodes do
              known.destroy!
            end
            for secret in node.secrets do
              for known in secret.known_secrets do
                known.destroy!
              end
              secret.destroy!
            end
            if node.node_type == "Character"
              for team_link in node.team_linkers do
                team_link.node_id = nil
                team_link.save
              end
            end
            node.destroy!
          end
        end
        the_world.destroy!
      end
    end
end