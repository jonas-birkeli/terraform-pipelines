## Prerequisits
Fill out the .env.example and run
```bash
mv .env.example .env
```

Then run
```bash
source set-env.sh
```
to use the variables in the project.


#### Run the project
Run this command first in the `/bootstrap` directory to create the runner VM.
```bash
terraform apply
```
You will be prompted with the IP which you can SSH into and create the runner.

Then navigate to `/delivery` and do the same.


## Project structure
I have included the runner VM in this project for easy setup.

Note that the runner takes github secrets into consideration, and the runner must be manually setup to not include secrets in cloud-init.

#### Workflow
I have split the workflows into three separate stages, based on the branch being pushed upstream.

<!-- BEGIN_TF_DOCS -->
## Requirements

No requirements.

## Providers

No providers.

## Modules

No modules.

## Resources

No resources.

## Inputs

No inputs.

## Outputs

No outputs.
<!-- END_TF_DOCS -->