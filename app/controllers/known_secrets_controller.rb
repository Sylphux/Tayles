class KnownSecretsController < ApplicationController
  def create
    puts params
    secret = Secret.find(params[:secret_id])

    if params[:user_id]
      add_secret_to_user(secret, User.find(params[:user_id]))
    elsif params[:team_id]
      team = Team.find(params[:team_id])
      for user in team.users do
        add_secret_to_user(secret, user)
      end
    else
      nil
    end

  end

  def destroy
    known_secret = KnownSecret.find(params[:id])
    node = known_secret.secret.node
    if known_secret.destroy!
      puts "### Success destroying known secret ###"
    end
  end

  private

  def add_secret_to_user(secret, user)
    if !(user.nodes.include? secret.node) # if user doesnt know the secret's node
      if KnownNode.create(user: user, node: secret.node)
        puts "#### Success assigning node knownledge ###"
      end
    end

    if !(user.secrets.include? secret)
      if KnownSecret.create(secret: secret, user: user)
        puts "#### Success assigning secret ###"
      end
    end
  end
end
