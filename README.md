\# Terraform – Azure Front Door Active/Active Lab



This repository contains a Terraform lab that deploys an \*\*active/active, multi-region web application\*\* using \*\*Azure Front Door (Standard)\*\* in front of \*\*Azure App Service\*\*.



The goal of this lab is to demonstrate global routing, health probing, and automatic failover using Azure-native services and Infrastructure as Code.



---



\## Architecture Overview



\- Azure Front Door (Standard)

\- Two Azure App Services:

&nbsp; - Central US

&nbsp; - West Europe

\- Active/Active traffic routing

\- Health probes determine origin availability

\- Automatic failover when a region becomes unavailable



Traffic flow:



Client → Azure Front Door → App Service (Central US / West Europe)



---



\## What This Lab Demonstrates



\- Layer 7 global load balancing with Azure Front Door  

\- Multi-region application design  

\- Active/active high availability  

\- Health-based routing and failover  

\- Terraform state management and dependency handling  

\- Real-world Azure Front Door deployment behaviour (propagation, ordering, health checks)



---



\## Deployed Resources



\- Resource Group  

\- App Service Plan (Central US)  

\- App Service (Central US)  

\- App Service Plan (West Europe)  

\- App Service (West Europe)  

\- Azure Front Door Profile (Standard)  

\- Front Door Endpoint  

\- Origin Group  

\- Two Origins (one per region)  

\- Default Route (`/\*`)  



---



\## How to Deploy



\### Prerequisites

\- Azure subscription  

\- Terraform installed  

\- Azure CLI authenticated (`az login`)  



\### Deploy

```bash

terraform init

terraform plan

terraform apply

```



---



\## Testing the Setup



1\. Access the Front Door endpoint URL.  

2\. Confirm the App Service default page loads.  

3\. Stop one App Service (for example, Central US).  

4\. Refresh the Front Door URL.  

5\. Traffic continues via the remaining healthy region.  

6\. Restart the stopped App Service.



This confirms active/active routing and failover.



---



\## Notes



\- Azure Front Door is globally distributed and can take several minutes to fully propagate.

\- HTTP and HTTPS behaviour depends on route configuration.

\- This lab intentionally mirrors real-world Azure behaviour rather than a simplified demo.



---



\## Cleanup



```bash

terraform destroy

```



---



\## Author



Rob Richley



