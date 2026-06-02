# SonarQube - Guia Completo de Administração, Análise e Troubleshooting

## O que é o SonarQube?

O SonarQube é uma plataforma de análise estática de código que identifica:

* Bugs
* Vulnerabilidades
* Code Smells
* Duplicação de código
* Débito técnico
* Cobertura de testes
* Problemas de manutenção

É amplamente utilizado em pipelines DevOps para garantir qualidade e segurança antes do deploy.

---


# Comandos SonarQube 

## Inicialização

### Iniciar SonarQube

```bash
docker start sonarqube
```

### Reiniciar SonarQube

```bash
docker restart sonarqube
```

### Parar SonarQube

```bash
docker stop sonarqube
```

### Ver containers

```bash
docker ps
```

### Ver todos os containers

```bash
docker ps -a
```

---

# Acesso

```text
URL:
http://localhost:9000

Usuário:
admin

Senha:
admin
```

---

# Logs

## Logs em tempo real

```bash
docker logs -f sonarqube
```

## Últimas 100 linhas

```bash
docker logs --tail 100 sonarqube
```

## Entrar no container

```bash
docker exec -it sonarqube bash
```

## Diretório de logs

```bash
cd logs
```

Arquivos importantes:

```text
sonar.log
web.log
ce.log
es.log
```

---

# Sonar Scanner

## Executar análise

```bash
sonar-scanner
```

## Executar com token

```bash
sonar-scanner \
-Dsonar.token=TOKEN
```

## Definir servidor

```bash
sonar-scanner \
-Dsonar.host.url=http://localhost:9000
```

## Executar com parâmetros completos

```bash
sonar-scanner \
-Dsonar.projectKey=meu-projeto \
-Dsonar.sources=. \
-Dsonar.host.url=http://localhost:9000 \
-Dsonar.token=TOKEN
```

---

# Arquivo sonar-project.properties

```properties
sonar.projectKey=meu-projeto

sonar.projectName=Meu Projeto

sonar.sources=.

sonar.host.url=http://localhost:9000

sonar.token=TOKEN
```

---

# Docker

## Baixar imagem

```bash
docker pull sonarqube:lts-community
```

## Criar rede

```bash
docker network create sonarqube
```

## PostgreSQL

```bash
docker run -d \
--name postgres-sonar \
--network sonarqube \
-e POSTGRES_USER=sonar \
-e POSTGRES_PASSWORD=sonar \
-e POSTGRES_DB=sonarqube \
postgres:15
```

## SonarQube

```bash
docker run -d \
--name sonarqube \
--network sonarqube \
-p 9000:9000 \
-e SONAR_JDBC_URL=jdbc:postgresql://postgres-sonar:5432/sonarqube \
-e SONAR_JDBC_USERNAME=sonar \
-e SONAR_JDBC_PASSWORD=sonar \
sonarqube:lts-community
```

---

# Docker Compose

## Subir ambiente

```bash
docker compose up -d
```

## Parar ambiente

```bash
docker compose down
```

## Ver logs

```bash
docker compose logs -f
```

---

# PostgreSQL

## Entrar no banco

```bash
docker exec -it postgres-sonar psql -U sonar
```

## Backup

```bash
pg_dump -U sonar sonarqube > backup.sql
```

## Restore

```bash
psql -U sonar sonarqube < backup.sql
```

---

# GitHub Actions

## Exemplo de execução

```yaml
- name: SonarQube Scan
  run: sonar-scanner
```

---

# Jenkins

## Executar Scanner

```groovy
sh 'sonar-scanner'
```

---

# Troubleshooting

## Verificar porta 9000

Linux

```bash
sudo lsof -i :9000
```

Windows

```powershell
netstat -ano | findstr :9000
```

---

## Testar acesso

```bash
curl http://localhost:9000
```

---

## Testar conectividade

```bash
ping localhost
```

---

## Testar DNS

```bash
ping google.com
```

---

# Elasticsearch

## Erro

```text
max virtual memory areas vm.max_map_count is too low
```

## Corrigir

```bash
sudo sysctl -w vm.max_map_count=262144
```

## Persistir

```bash
echo "vm.max_map_count=262144" | sudo tee -a /etc/sysctl.conf
```

---

# Recursos do Sistema

## CPU

```bash
lscpu
```

## Memória

```bash
free -h
```

## Disco

```bash
df -h
```

## Processos

```bash
top
```

---

# Tokens

## Criar Token

```text
Administration
→ Security
→ Users
→ Generate Token
```

---

# Métricas

## Coverage

Meta recomendada:

```text
>= 80%
```

## Duplications

Meta recomendada:

```text
< 3%
```

## Vulnerabilities

Meta recomendada:

```text
0 críticas
```

## Bugs

Meta recomendada:

```text
0 críticos
```

---

# Quality Gate

## Fluxo

```text
Código
  ↓
Build
  ↓
Testes
  ↓
Sonar Scan
  ↓
Quality Gate
  ↓
Deploy
```

---

# Comandos Docker Mais Utilizados

```bash
docker ps

docker ps -a

docker logs -f sonarqube

docker restart sonarqube

docker stop sonarqube

docker start sonarqube

docker exec -it sonarqube bash

docker exec -it postgres-sonar bash
```

---

# Comandos Sonar Mais Utilizados

```bash
sonar-scanner

sonar-scanner -Dsonar.token=TOKEN

sonar-scanner -Dsonar.projectKey=projeto

sonar-scanner -Dsonar.sources=.

sonar-scanner -Dsonar.host.url=http://localhost:9000
```

---

