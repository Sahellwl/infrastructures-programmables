Preuves fiche 3 : CI en échec sur la PR 1 (port 22 ouvert volontairement)

check	fail
terraform (dev/application) / dev/application	fail
terraform (dev/network) / dev/network	pass

### terraform/environments/dev/application

| Étape | Statut |
|---|---|
| Format | réussi |
| Initialisation | réussi |
| Validation | réussi |
| Checkov | ÉCHEC |
| Plan | réussi |
| Infracost | réussi |

**Règles Checkov en échec**

- CKV_AWS_24: "Ensure no security groups allow ingress from 0.0.0.0:0 to port 22" (module.application.aws_security_group.web)

<details><summary>Plan Terraform</summary>

```
data.terraform_remote_state.network: Reading...
module.application.data.aws_ssm_parameter.ami: Reading...
module.application.data.aws_ssm_parameter.ami: Read complete after 0s [id=/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64]
data.terraform_remote_state.network: Read complete after 0s
module.application.aws_security_group.web: Refreshing state... [id=sg-0c1134b5a4821550a]
module.application.aws_instance.web: Refreshing state... [id=i-0c3a15c2221fcc173]

Terraform used the selected providers to generate the following execution
plan. Resource actions are indicated with the following symbols:
  ~ update in-place

Terraform will perform the following actions:

  # module.application.aws_security_group.web will be updated in-place
  ~ resource "aws_security_group" "web" {
        id                     = "sg-0c1134b5a4821550a"
      ~ ingress                = [
          + {
              + cidr_blocks      = [
                  + "0.0.0.0/0",
                ]
              + description      = "SSH"
              + from_port        = 22
              + ipv6_cidr_blocks = []
              + prefix_list_ids  = []
              + protocol         = "tcp"
              + security_groups  = []
              + self             = false
              + to_port          = 22
            },
            # (1 unchanged element hidden)
        ]
        name                   = "heh-dev-web"
        tags                   = {
            "Name" = "heh-dev-web"
        }
        # (9 unchanged attributes hidden)
    }

Plan: 0 to add, 1 to change, 0 to destroy.

```

</details>
<details><summary>Estimation des coûts (Infracost)</summary>

```
Project: main

 Name                                                 Monthly Qty  Unit     Monthly Cost   
                                                                                           
 module.application.aws_instance.web                                                       
 ├─ Instance usage (Linux/UNIX, on-demand, t3.micro)          730  hours           $7.59   
 ├─ EC2 detailed monitoring                                     7  metrics         $2.10   
 └─ root_block_device                                                                      
    └─ Storage (general purpose SSD, gp2)                       8  GB              $0.80   
                                                                                           
 OVERALL TOTAL                                                                   $10.49 

*Usage costs can be estimated by updating Infracost Cloud settings, see docs for other options.

──────────────────────────────────
2 cloud resources were detected:
∙ 1 was estimated
∙ 1 was free

┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┳━━━━━━━━━━━━━━━┳━━━━━━━━━━━━━┳━━━━━━━━━━━━┓
┃ Project                                            ┃ Baseline cost ┃ Usage cost* ┃ Total cost ┃
┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━╋━━━━━━━━━━━━━━━╋━━━━━━━━━━━━━╋━━━━━━━━━━━━┫
┃ main                                               ┃           $10 ┃           - ┃        $10 ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┻━━━━━━━━━━━━━━━┻━━━━━━━━━━━━━┻━━━━━━━━━━━━┛

```

</details>

