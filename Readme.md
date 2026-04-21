# terraform command
terraform init -backend-config="dev.tfbackend"

terraform plan -var-file="dev.tfvars"

terraform apply --auto-approve -var-file="dev.tfvars"

terraform destroy --auto-approve -var-file="dev.tfvars"

terraform apply --target module.vpc --auto-approve -var-file="dev.tfvars"

terraform force-unlock <lock-id>

# terraform output 

- vpc - done
- 10 ec2 (bastion, ha proxy - public subnet . 2 ec2 - db subnet, 2 wccoa - application subnet, 5 k3s - application subnet) - done
- sg - pending ec2
- s3 - (is configured with encryption, versioning, and lifecycle rules, enable log) - done

# Posgresql 17
## Prerequisites
- python3
- curl

## Installation
- Command line:

```bash
bash ansible.sh
```
## Verify
- The output without error.
- Postgresql command line: ssh to postgresql server and change to postgres user.
```bash
$psql
#\du => show the user list what include a replicator user both primary & replica server.
#\l => show all databases both primary & replica server.
```

# k3s cluster
## Prerequisites
- python3
- curl
- k3s source
- helm

## Installation
- Command line:

```bash
bash ansible.sh
```
## Verify
- The output without error.
- Kubectl command line: ssh to ansible server and change to user what installed kubectl.
- add the kube config (path: .kube/config)
```bash
apiVersion: v1
clusters:
- cluster:
    certificate-authority-data: LS0tLS1CRUdJTiBDRVJUSUZJQ0FURS0tLS0tCk1JSUJkekNDQVIyZ0F3SUJBZ0lCQURBS0JnZ3Foa2pPUFFRREFqQWpNU0V3SHdZRFZRUUREQmhyTTNNdGMyVnkKZG1WeUxXTmhRREUzTXpVMU16UTVPREV3SGhjTk1qUXhNak13TURVd016QXhXaGNOTXpReE1qSTRNRFV3TXpBeApXakFqTVNFd0h3WURWUVFEREJock0zTXRjMlZ5ZG1WeUxXTmhRREUzTXpVMU16UTVPREV3V1RBVEJnY3Foa2pPClBRSUJCZ2dxaGtqT1BRTUJCd05DQUFRN3ZYdG1nS1VOemMxYW54RDdGbGdiQm15bzZKZklWWWUwbk5RZEQwSGcKT2xObFJQZlBsclcxVVJNNWhCWHVpZ0Q0QWYrSnhtSmRPVGh5bEozU28rK2RvMEl3UURBT0JnTlZIUThCQWY4RQpCQU1DQXFRd0R3WURWUjBUQVFIL0JBVXdBd0VCL3pBZEJnTlZIUTRFRmdRVUVGSUREZjNmNWw1VWp0RkFoOUZiCkIzWHgwdXd3Q2dZSUtvWkl6ajBFQXdJRFNBQXdSUUloQU5WUlNFU0xpTWF4K3YyR0xEUjhvQXoxZ2ZTOGp4WGoKQ3BUenVhNm9panF2QWlBcGxRam5PMGhycHBSb1dwbGtrMTA4c00yMVBCWDR1ekNPaFdZcTB1MzA2UT09Ci0tLS0tRU5EIENFUlRJRklDQVRFLS0tLS0K
    server: https://13.238.254.88:6443
  name: default
contexts:
- context:
    cluster: default
    user: default
  name: default
current-context: default
kind: Config
preferences: {}
users:
- name: default
  user:
    client-certificate-data: LS0tLS1CRUdJTiBDRVJUSUZJQ0FURS0tLS0tCk1JSUJrVENDQVRlZ0F3SUJBZ0lJTGNVLzN3UWJLRUV3Q2dZSUtvWkl6ajBFQXdJd0l6RWhNQjhHQTFVRUF3d1kKYXpOekxXTnNhV1Z1ZEMxallVQXhOek0xTlRNME9UZ3hNQjRYRFRJME1USXpNREExTURNd01Wb1hEVEkxTVRJegpNREExTURNd01Wb3dNREVYTUJVR0ExVUVDaE1PYzNsemRHVnRPbTFoYzNSbGNuTXhGVEFUQmdOVkJBTVRESE41CmMzUmxiVHBoWkcxcGJqQlpNQk1HQnlxR1NNNDlBZ0VHQ0NxR1NNNDlBd0VIQTBJQUJQMUQrcGJkdnhIUUFlM0kKMHpsd2pjY1NKTm5NdHIwL09DKzRMWEp5ZmNSUkRDZnJHaG1uYmlNaWp2S0JNa3RKeDc5aHNoYXN3Zi9nWXFrQgpja200bWhTalNEQkdNQTRHQTFVZER3RUIvd1FFQXdJRm9EQVRCZ05WSFNVRUREQUtCZ2dyQmdFRkJRY0RBakFmCkJnTlZIU01FR0RBV2dCU2RHUmpSYU1QdTdoNFRYOVh2Ky9ld0ljWUFCREFLQmdncWhrak9QUVFEQWdOSUFEQkYKQWlCdkRUS3FKUXpOQmtTN0o4WnpqTW52a0tGdEV0bE9Nd3Bhd3c2Z2FkMHdid0loQUxxRzJBUGYxb2w1V2p1YgphY05ET1lZMStNRUdtbFlscVJmLzdXeDBqckQvCi0tLS0tRU5EIENFUlRJRklDQVRFLS0tLS0KLS0tLS1CRUdJTiBDRVJUSUZJQ0FURS0tLS0tCk1JSUJkakNDQVIyZ0F3SUJBZ0lCQURBS0JnZ3Foa2pPUFFRREFqQWpNU0V3SHdZRFZRUUREQmhyTTNNdFkyeHAKWlc1MExXTmhRREUzTXpVMU16UTVPREV3SGhjTk1qUXhNak13TURVd016QXhXaGNOTXpReE1qSTRNRFV3TXpBeApXakFqTVNFd0h3WURWUVFEREJock0zTXRZMnhwWlc1MExXTmhRREUzTXpVMU16UTVPREV3V1RBVEJnY3Foa2pPClBRSUJCZ2dxaGtqT1BRTUJCd05DQUFUQU1WYmtIUWovLzEwRzlYa2NOaDJHWFI3aDMwWDVMMVBrR3hnTWQ2SEUKL25tdDNHYmE4QWhkbnhmMFJSN0ZHQUZvUmozTnlESStMVXo5bWlEVWxiQlhvMEl3UURBT0JnTlZIUThCQWY4RQpCQU1DQXFRd0R3WURWUjBUQVFIL0JBVXdBd0VCL3pBZEJnTlZIUTRFRmdRVW5Sa1kwV2pEN3U0ZUUxL1Y3L3YzCnNDSEdBQVF3Q2dZSUtvWkl6ajBFQXdJRFJ3QXdSQUlnWkVmeXZ3UWQzc1JhMUl0c2txNit5QVd1WHdqczBaVUIKVXI5cDJQQ3VDVUFDSURQbkN1VC9PSGNzR3RSLzg5NHViOVUrMVlsYlVaUUN3ZEgrRFF2UUxsT1oKLS0tLS1FTkQgQ0VSVElGSUNBVEUtLS0tLQo=
    client-key-data: LS0tLS1CRUdJTiBFQyBQUklWQVRFIEtFWS0tLS0tCk1IY0NBUUVFSU5TMyswejRtUlhIc3lGSnNRL0VwYmorTy84QUljWlpmbEJGMDZpTEdJV3hvQW9HQ0NxR1NNNDkKQXdFSG9VUURRZ0FFL1VQNmx0Mi9FZEFCN2NqVE9YQ054eElrMmN5MnZUODRMN2d0Y25KOXhGRU1KK3NhR2FkdQpJeUtPOG9FeVMwbkh2Mkd5RnF6Qi8rQmlxUUZ5U2JpYUZBPT0KLS0tLS1FTkQgRUMgUFJJVkFURSBLRVktLS0tLQo=
```
- execute some kubectl command for checking
```bash
$ kubectl get no => show 2 master nodes & 3 worker nodes
$ kubectl get pod -n kube-system => show all pods into the kube-system namespace
```