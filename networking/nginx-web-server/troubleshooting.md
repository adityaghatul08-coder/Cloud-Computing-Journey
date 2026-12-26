# NGINX Troubleshooting

## Check Server Status

```bash
sudo service nginx status
```

## Check Configuration

```bash
sudo nginx -t
```

## Check Listening Ports

```bash
sudo ss -ltnp
```

## Check HTTP Response

```bash
curl -I http://localhost
```

## View Error Logs

```bash
sudo tail -n 20 /var/log/nginx/error.log
```

## View Access Logs

```bash
sudo tail -n 20 /var/log/nginx/access.log
```

## Restart NGINX

```bash
sudo service nginx restart
```

## Common Issues

| Issue | Possible Cause |
|---|---|
| Connection refused | Server is not running |
| 403 Forbidden | Incorrect permissions |
| 404 Not Found | Missing file or incorrect path |
| 502 Bad Gateway | Backend server unavailable |
| Port already in use | Another service is using the port |# NGINX Troubleshooting

## Check Server Status

```bash
sudo service nginx status
```

## Check Configuration

```bash
sudo nginx -t
```

## Check Listening Ports

```bash
sudo ss -ltnp
```

## Check HTTP Response

```bash
curl -I http://localhost
```

## View Error Logs

```bash
sudo tail -n 20 /var/log/nginx/error.log
```

## View Access Logs

```bash
sudo tail -n 20 /var/log/nginx/access.log
```

## Restart NGINX

```bash
sudo service nginx restart
```

## Common Issues

| Issue | Possible Cause |
|---|---|
| Connection refused | Server is not running |
| 403 Forbidden | Incorrect permissions |
| 404 Not Found | Missing file or incorrect path |
| 502 Bad Gateway | Backend server unavailable |
| Port already in use | Another service is using the port |
