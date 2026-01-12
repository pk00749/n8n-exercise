{{/*
Expand the name of the chart.
*/}}
{{- define "myapp.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a fully qualified app name.
*/}}
{{- define "myapp.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "myapp.name" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "myapp.labels" -}}
app.kubernetes.io/name: {{ include "myapp.name" . }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version | replace "+" "_" }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
根据 secretName + secretKey 拼出数据库 URL
用法：include "myapp.databaseURL" (dict "Values" .Values "SecretName" "myapp-db1" "UserKey" "username" "PwdKey" "password")
*/}}
{{- define "myapp.databaseURL" -}}
{{- $secretName := .SecretName -}}
{{- $userKey := .UserKey -}}
{{- $pwdKey := .PwdKey -}}
{{- $host := .Values.database.host -}}
{{- $port := .Values.database.port -}}
{{- $db := .Values.database.dbname -}}
{{- printf "mysql://$(%s):$(%s)@%s:%v/%s" $userKey $pwdKey $host $port $db -}}
{{- end }}
