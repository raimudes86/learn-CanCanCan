# frozen_string_literal: true

class Ability
  include CanCan::Ability

  def initialize(user)
    user ||= User.new

    # roleがadminならモデル操作を行え、管理者画面を閲覧可能
    if user.has_role?(:admin)
      can :manage, :all
      can :access_admin_page, :all

    # roleがmanagerはモデル操作可能,管理者画面は閲覧不可
    elsif user.has_role?(:manager)
      can :manage, :all
      cannot :access_admin_page, :all

    elsif user.has_role?(:read_only)
      can :read, :all
      cannot :access_admin_page, :all

    else
      cannnot :read, :all
    end
  end
end
