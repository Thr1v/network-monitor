using './main.bicep'

param location = 'uksouth'
param namePrefix = 'network-monitor-lab'
param vmSize = 'Standard_B2s'
param adminUsername = 'monitoradmin'
// Deliberately not a deployable SSH key; static validation example only.
param adminSshPublicKey = 'REPLACE_WITH_VALID_SSH_PUBLIC_KEY'
