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
tofu apply
```
You will be prompted with the IP which you can SSH into and create the runner.

Then navigate to `/delivery` and do the same.