#!/bin/bash
cat > /tmp/config.json <<EOF
{"log":{"level":"warn"},"inbounds":[{"type":"vmess","tag":"in","listen":"0.0.0.0","listen_port":${PORT:-8080},"users":[{"uuid":"94585254-4dd6-4a87-b491-56d01380d9d1","alterId":0}],"transport":{"type":"ws","path":"/ws"}}],"outbounds":[{"type":"direct","tag":"out"}]}
EOF
exec sing-box run -c /tmp/config.json
