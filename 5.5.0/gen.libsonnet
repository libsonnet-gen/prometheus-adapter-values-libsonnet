{
  certManager: {
    // Default: `"43800h0m0s"`
    withCaCertDuration(caCertDuration): { certManager+: { caCertDuration: caCertDuration } },
    // Set the privateKey of the CA and the serving Certificate. Left empty, cert-manager picks its default (RSA 2048). See https://cert-manager.io/docs/reference/api-docs/#cert-manager.io/v1.CertificatePrivateKey caCertPrivateKey: algorithm: ECDSA size: 384
    withCaCertPrivateKey(caCertPrivateKey): { certManager+: { caCertPrivateKey: caCertPrivateKey } },
    // Set the privateKey of the CA and the serving Certificate. Left empty, cert-manager picks its default (RSA 2048). See https://cert-manager.io/docs/reference/api-docs/#cert-manager.io/v1.CertificatePrivateKey caCertPrivateKey: algorithm: ECDSA size: 384
    //
    // **Note:** This function merges passed data with existing values
    withCaCertPrivateKeyMixin(caCertPrivateKey): { certManager+: { caCertPrivateKey+: caCertPrivateKey } },
    // Set the revisionHistoryLimit on the Certificates. See https://cert-manager.io/docs/reference/api-docs/#cert-manager.io/v1.CertificateSpec Defaults to nil.
    withCaCertRevisionHistoryLimit(caCertRevisionHistoryLimit): { certManager+: { caCertRevisionHistoryLimit: caCertRevisionHistoryLimit } },
    // Default: `"8760h0m0s"`
    withCertDuration(certDuration): { certManager+: { certDuration: certDuration } },
    withCertPrivateKey(certPrivateKey): { certManager+: { certPrivateKey: certPrivateKey } },
    // **Note:** This function merges passed data with existing values
    withCertPrivateKeyMixin(certPrivateKey): { certManager+: { certPrivateKey+: certPrivateKey } },
    withCertRevisionHistoryLimit(certRevisionHistoryLimit): { certManager+: { certRevisionHistoryLimit: certRevisionHistoryLimit } },
    // Default: `false`
    withEnabled(enabled): { certManager+: { enabled: enabled } },
  },
  hostNetwork: {
    // Default: `false`
    withEnabled(enabled): { hostNetwork+: { enabled: enabled } },
  },
  image: {
    // Transforms each element using the function f.
    mapPullSecrets(f): { image+: { pullSecrets: std.map(f, super.pullSecrets) } },
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    withPullSecrets(pullSecrets): { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // **Note:** This function appends passed data to existing values
    withPullSecretsMixin(pullSecrets): { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // Default: `"registry.k8s.io/prometheus-adapter/prometheus-adapter"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `""`
    withTag(tag): { image+: { tag: tag } },
  },
  livenessProbe: {
    httpGet: {
      // Default: `"/healthz"`
      withPath(path): { livenessProbe+: { httpGet+: { path: path } } },
      // Default: `"https"`
      withPort(port): { livenessProbe+: { httpGet+: { port: port } } },
      // Default: `"HTTPS"`
      withScheme(scheme): { livenessProbe+: { httpGet+: { scheme: scheme } } },
    },
    withHttpGet(httpGet): { livenessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { livenessProbe+: { httpGet+: httpGet } },
    // Default: `30`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapEnv(f): { env: std.map(f, super.env) },
  // Transforms each element using the function f.
  mapExtraArguments(f): { extraArguments: std.map(f, super.extraArguments) },
  // Transforms each element using the function f.
  mapExtraContainers(f): { extraContainers: std.map(f, super.extraContainers) },
  // Transforms each element using the function f.
  mapExtraManifests(f): { extraManifests: std.map(f, super.extraManifests) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  podDisruptionBudget: {
    // Default: `false`
    withEnabled(enabled): { podDisruptionBudget+: { enabled: enabled } },
    // Default: `1`
    withMaxUnavailable(maxUnavailable): { podDisruptionBudget+: { maxUnavailable: maxUnavailable } },
    withMinAvailable(minAvailable): { podDisruptionBudget+: { minAvailable: minAvailable } },
    withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } },
  },
  podSecurityContext: {
    // Default: `10001`
    withFsGroup(fsGroup): { podSecurityContext+: { fsGroup: fsGroup } },
  },
  prometheus: {
    // Default: `""`
    withPath(path): { prometheus+: { path: path } },
    // Default: `9090`
    withPort(port): { prometheus+: { port: port } },
    // Default: `"http://prometheus.default.svc"`
    withUrl(url): { prometheus+: { url: url } },
  },
  rbac: {
    customMetrics: {
      // Transforms each element using the function f.
      mapResources(f): { rbac+: { customMetrics+: { resources: std.map(f, super.resources) } } },
      withResources(resources): { rbac+: { customMetrics+: { resources: if std.isArray(v=resources) then resources else [resources] } } },
      // **Note:** This function appends passed data to existing values
      withResourcesMixin(resources): { rbac+: { customMetrics+: { resources+: if std.isArray(v=resources) then resources else [resources] } } },
    },
    externalMetrics: {
      // Transforms each element using the function f.
      mapResources(f): { rbac+: { externalMetrics+: { resources: std.map(f, super.resources) } } },
      withResources(resources): { rbac+: { externalMetrics+: { resources: if std.isArray(v=resources) then resources else [resources] } } },
      // **Note:** This function appends passed data to existing values
      withResourcesMixin(resources): { rbac+: { externalMetrics+: { resources+: if std.isArray(v=resources) then resources else [resources] } } },
    },
    // Default: `true`
    withCreate(create): { rbac+: { create: create } },
    withCustomMetrics(customMetrics): { rbac+: { customMetrics: customMetrics } },
    // **Note:** This function merges passed data with existing values
    withCustomMetricsMixin(customMetrics): { rbac+: { customMetrics+: customMetrics } },
    withExternalMetrics(externalMetrics): { rbac+: { externalMetrics: externalMetrics } },
    // **Note:** This function merges passed data with existing values
    withExternalMetricsMixin(externalMetrics): { rbac+: { externalMetrics+: externalMetrics } },
    // Default: `false`
    withUseAuthReaderClusterRole(useAuthReaderClusterRole): { rbac+: { useAuthReaderClusterRole: useAuthReaderClusterRole } },
  },
  readinessProbe: {
    httpGet: {
      // Default: `"/healthz"`
      withPath(path): { readinessProbe+: { httpGet+: { path: path } } },
      // Default: `"https"`
      withPort(port): { readinessProbe+: { httpGet+: { port: port } } },
      // Default: `"HTTPS"`
      withScheme(scheme): { readinessProbe+: { httpGet+: { scheme: scheme } } },
    },
    withHttpGet(httpGet): { readinessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { readinessProbe+: { httpGet+: httpGet } },
    // Default: `30`
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  rules: {
    // Transforms each element using the function f.
    mapCustom(f): { rules+: { custom: std.map(f, super.custom) } },
    // Transforms each element using the function f.
    mapExternal(f): { rules+: { external: std.map(f, super.external) } },
    withCustom(custom): { rules+: { custom: if std.isArray(v=custom) then custom else [custom] } },
    // **Note:** This function appends passed data to existing values
    withCustomMixin(custom): { rules+: { custom+: if std.isArray(v=custom) then custom else [custom] } },
    // Default: `true`
    withDefault(default): { rules+: { default: default } },
    withExisting(existing): { rules+: { existing: existing } },
    withExternal(external): { rules+: { external: if std.isArray(v=external) then external else [external] } },
    // **Note:** This function appends passed data to existing values
    withExternalMixin(external): { rules+: { external+: if std.isArray(v=external) then external else [external] } },
  },
  securityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      withDrop(drop): { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    seccompProfile: {
      // Default: `"RuntimeDefault"`
      withType(type): { securityContext+: { seccompProfile+: { type: type } } },
    },
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { securityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { securityContext+: { capabilities+: capabilities } },
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { securityContext+: { runAsNonRoot: runAsNonRoot } },
    // Default: `10001`
    withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
    withSeccompProfile(seccompProfile): { securityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { securityContext+: { seccompProfile+: seccompProfile } },
  },
  service: {
    ipDualStack: {
      // Transforms each element using the function f.
      mapIpFamilies(f): { service+: { ipDualStack+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      // Default: `false`
      withEnabled(enabled): { service+: { ipDualStack+: { enabled: enabled } } },
      withIpFamilies(ipFamilies): { service+: { ipDualStack+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { service+: { ipDualStack+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // Default: `"PreferDualStack"`
      withIpFamilyPolicy(ipFamilyPolicy): { service+: { ipDualStack+: { ipFamilyPolicy: ipFamilyPolicy } } },
    },
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    withIpDualStack(ipDualStack): { service+: { ipDualStack: ipDualStack } },
    // **Note:** This function merges passed data with existing values
    withIpDualStackMixin(ipDualStack): { service+: { ipDualStack+: ipDualStack } },
    // Default: `443`
    withPort(port): { service+: { port: port } },
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    withName(name): { serviceAccount+: { name: name } },
  },
  strategy: {
    rollingUpdate: {
      // Default: `"25%"`
      withMaxSurge(maxSurge): { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } },
      // Default: `"25%"`
      withMaxUnavailable(maxUnavailable): { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } },
    },
    withRollingUpdate(rollingUpdate): { strategy+: { rollingUpdate: rollingUpdate } },
    // **Note:** This function merges passed data with existing values
    withRollingUpdateMixin(rollingUpdate): { strategy+: { rollingUpdate+: rollingUpdate } },
    // Default: `"RollingUpdate"`
    withType(type): { strategy+: { type: type } },
  },
  tls: {
    // Default: `"# Public CA file that signed the APIService"`
    withCa(ca): { tls+: { ca: ca } },
    // Default: `"# Public key of the APIService"`
    withCertificate(certificate): { tls+: { certificate: certificate } },
    // Default: `false`
    withEnable(enable): { tls+: { enable: enable } },
    // Default: `"# Private key of the APIService"`
    withKey(key): { tls+: { key: key } },
  },
  withAffinity(affinity): { affinity: affinity },
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Default: `true`
  withAutomountServiceAccountToken(automountServiceAccountToken): { automountServiceAccountToken: automountServiceAccountToken },
  withCertManager(certManager): { certManager: certManager },
  // **Note:** This function merges passed data with existing values
  withCertManagerMixin(certManager): { certManager+: certManager },
  withCustomAnnotations(customAnnotations): { customAnnotations: customAnnotations },
  // **Note:** This function merges passed data with existing values
  withCustomAnnotationsMixin(customAnnotations): { customAnnotations+: customAnnotations },
  withCustomLabels(customLabels): { customLabels: customLabels },
  // **Note:** This function merges passed data with existing values
  withCustomLabelsMixin(customLabels): { customLabels+: customLabels },
  withDeploymentAnnotations(deploymentAnnotations): { deploymentAnnotations: deploymentAnnotations },
  // **Note:** This function merges passed data with existing values
  withDeploymentAnnotationsMixin(deploymentAnnotations): { deploymentAnnotations+: deploymentAnnotations },
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  withEnv(env): { env: if std.isArray(v=env) then env else [env] },
  // **Note:** This function appends passed data to existing values
  withEnvMixin(env): { env+: if std.isArray(v=env) then env else [env] },
  withExtraArguments(extraArguments): { extraArguments: if std.isArray(v=extraArguments) then extraArguments else [extraArguments] },
  // **Note:** This function appends passed data to existing values
  withExtraArgumentsMixin(extraArguments): { extraArguments+: if std.isArray(v=extraArguments) then extraArguments else [extraArguments] },
  withExtraContainers(extraContainers): { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // **Note:** This function appends passed data to existing values
  withExtraContainersMixin(extraContainers): { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  withExtraManifests(extraManifests): { extraManifests: if std.isArray(v=extraManifests) then extraManifests else [extraManifests] },
  // **Note:** This function appends passed data to existing values
  withExtraManifestsMixin(extraManifests): { extraManifests+: if std.isArray(v=extraManifests) then extraManifests else [extraManifests] },
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withHostNetwork(hostNetwork): { hostNetwork: hostNetwork },
  // **Note:** This function merges passed data with existing values
  withHostNetworkMixin(hostNetwork): { hostNetwork+: hostNetwork },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // Default: `6443`
  withListenPort(listenPort): { listenPort: listenPort },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  // Default: `4`
  withLogLevel(logLevel): { logLevel: logLevel },
  // Default: `"1m"`
  withMetricsRelistInterval(metricsRelistInterval): { metricsRelistInterval: metricsRelistInterval },
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  withPodLabels(podLabels): { podLabels: podLabels },
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withPrometheus(prometheus): { prometheus: prometheus },
  // **Note:** This function merges passed data with existing values
  withPrometheusMixin(prometheus): { prometheus+: prometheus },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // Default: `1`
  withReplicas(replicas): { replicas: replicas },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // Default: `10`
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  withRules(rules): { rules: rules },
  // **Note:** This function merges passed data with existing values
  withRulesMixin(rules): { rules+: rules },
  // Default: `""`
  withRuntimeClassName(runtimeClassName): { runtimeClassName: runtimeClassName },
  // Default: `""`
  withSchedulerName(schedulerName): { schedulerName: schedulerName },
  withSecurityContext(securityContext): { securityContext: securityContext },
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withStartupProbe(startupProbe): { startupProbe: startupProbe },
  // **Note:** This function merges passed data with existing values
  withStartupProbeMixin(startupProbe): { startupProbe+: startupProbe },
  withStrategy(strategy): { strategy: strategy },
  // **Note:** This function merges passed data with existing values
  withStrategyMixin(strategy): { strategy+: strategy },
  withTls(tls): { tls: tls },
  // **Note:** This function merges passed data with existing values
  withTlsMixin(tls): { tls+: tls },
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
}
