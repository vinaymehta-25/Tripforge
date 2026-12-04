{{/* Env vars shared by the backend container and the migration init container. */}}
{{- define "tripforge.backendEnv" -}}
{{- range $k, $v := .Values.backend.env }}
- name: {{ $k }}
  value: {{ $v | quote }}
{{- end }}
- name: SECRET_KEY
  valueFrom:
    secretKeyRef:
      name: {{ .Values.secretName }}
      key: SECRET_KEY
- name: DATABASE_URL
  valueFrom:
    secretKeyRef:
      name: {{ .Values.secretName }}
      key: DATABASE_URL
{{- end -}}
