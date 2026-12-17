{{/*
  Create the name of the service account to use
*/}}

{{- define "default.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "default.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
  Service account for the migration hook. Hooks are applied before release
  resources, so this must not depend on default.serviceAccountName when
  serviceAccount.create is true. The hook creates this account itself.
*/}}
{{- define "default.migration.serviceAccountName" -}}
{{- $sa := .Values.migration.serviceAccount | default dict -}}
{{- if $sa.create -}}
{{- printf "%s-migration" (include "default.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- default "default" $sa.name -}}
{{- end -}}
{{- end -}}
