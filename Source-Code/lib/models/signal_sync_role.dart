enum SignalSyncRole {
  citizen,
  trafficAuthority,
  maintenanceTeam,
}

extension SignalSyncRoleDetails on SignalSyncRole {
  String get title => switch (this) {
        SignalSyncRole.citizen => 'Citizen',
        SignalSyncRole.trafficAuthority => 'Traffic Authority',
        SignalSyncRole.maintenanceTeam => 'Maintenance Team',
      };

  String get description => switch (this) {
        SignalSyncRole.citizen =>
          'Report a broken signal in your neighborhood and follow its progress.',
        SignalSyncRole.trafficAuthority =>
          'Review community reports and coordinate traffic-signal response.',
        SignalSyncRole.maintenanceTeam =>
          'Review repair assignments and keep field work organized.',
      };

  String get signInTitle => switch (this) {
        SignalSyncRole.citizen => 'Citizen sign in',
        SignalSyncRole.trafficAuthority => 'Authority sign in',
        SignalSyncRole.maintenanceTeam => 'Maintenance team sign in',
      };

  String get accountLabel => switch (this) {
        SignalSyncRole.citizen => 'Email or phone',
        SignalSyncRole.trafficAuthority => 'Work email',
        SignalSyncRole.maintenanceTeam => 'Team email',
      };
}
