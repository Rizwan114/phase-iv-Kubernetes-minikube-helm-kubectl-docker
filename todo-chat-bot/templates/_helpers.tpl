{{/*
Expand the name of the chart.
*/}}
{{- define "todo-chat-bot.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
*/}}
{{- define "todo-chat-bot.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Backend fullname
*/}}
{{- define "todo-chat-bot.backend.fullname" -}}
{{- printf "%s-backend" (include "todo-chat-bot.fullname" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Frontend fullname
*/}}
{{- define "todo-chat-bot.frontend.fullname" -}}
{{- printf "%s-frontend" (include "todo-chat-bot.fullname" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "todo-chat-bot.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "todo-chat-bot.labels" -}}
helm.sh/chart: {{ include "todo-chat-bot.chart" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Backend labels
*/}}
{{- define "todo-chat-bot.backend.labels" -}}
{{ include "todo-chat-bot.labels" . }}
{{ include "todo-chat-bot.backend.selectorLabels" . }}
{{- end }}

{{/*
Frontend labels
*/}}
{{- define "todo-chat-bot.frontend.labels" -}}
{{ include "todo-chat-bot.labels" . }}
{{ include "todo-chat-bot.frontend.selectorLabels" . }}
{{- end }}

{{/*
Backend selector labels
*/}}
{{- define "todo-chat-bot.backend.selectorLabels" -}}
app.kubernetes.io/name: {{ include "todo-chat-bot.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/component: backend
{{- end }}

{{/*
Frontend selector labels
*/}}
{{- define "todo-chat-bot.frontend.selectorLabels" -}}
app.kubernetes.io/name: {{ include "todo-chat-bot.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/component: frontend
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "todo-chat-bot.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "todo-chat-bot.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}
