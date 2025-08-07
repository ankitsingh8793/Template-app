module BxBlockFollowers
  class FollowerPolicy < ::BxBlockFollowers::ApplicationPolicy
    def following?
      true
    end

    def show?
      scope.where(:id => record.id).exists?
    end

    def create?
      true
    end
  end
end
