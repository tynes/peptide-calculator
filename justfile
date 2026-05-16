serve port="8080":
    #!/usr/bin/env bash
    if [ "$(uname)" = "Darwin" ]; then
        ip=$(ifconfig | grep 'inet ' | grep -v '127.0.0.1' | awk '{print $2}' | head -1)
    else
        ip=$(ip route get 1 2>/dev/null | awk '{print $7; exit}' || echo "unknown")
    fi
    echo "Serving at http://$ip:{{port}}"
    python3 -m http.server {{port}} --bind 0.0.0.0
