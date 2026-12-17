# Commandes HolmesGPT utilisées

## Variables d'environnement

```
export OPENROUTER_API_KEY="cle-api"
export CLASSIFIER_MODEL="openrouter/meta/muse-ember-1.1:free"
export SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
export REQUESTS_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt
export TOOL_MEMORY_LIMIT_MB=2048

```

Si vous utilisez python 3.14 qui n'est actuellement pas supporté par HolmesGPT, la documentation indique de renseigner l'option suivante pour controurner le problème

```
export DISABLE_PROMETHEUS_TOOLSET=true
```

## Diagnostic manuel
```
holmes ask "pourquoi le pod broken-image est-il en échec ?"   
--model="openrouter/meta/muse-ember-1.1:free" --no-interactive

holmes ask "pourquoi le pod broken-crash est-il en échec ?"   
--model="openrouter/meta/muse-ember-1.1:free" --no-interactive

holmes ask "pourquoi le pod broken-pending est-il en échec ?"   
--model="openrouter/meta/muse-ember-1.1:free" --no-interactive

holmes ask "pourquoi le pod broken-oom est-il en échec ?"   
--model="openrouter/meta/muse-ember-1.1:free" --no-interactive
```
## Investigation Alertmanager
```
kubectl port-forward -n monitoring svc/monitoring-kube-prometheus-alertmanager 9093:9093 \&
holmes investigate alertmanager --alertmanager-url http://localhost:9093
```
