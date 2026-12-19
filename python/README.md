# Python for GRC  

Level 1 examples based on examples from **GRC Engieering for AWS** by AJ Yawn  
Level 2 takes these PoCs and wires them to real AWS activity  

### Level 1, Unwired: compliant_s3.py  
This takes a json (buckets.json) file as input and checks for evide the existence of encryption on the bucket e.g. AES256.  
It returns a .csv file/table listing the Bucket Name and Encryption as true of false.  This is evidence capture.  

Additionally, it prints non-compliant s3 buckets to the screen so the engineer, analyst or auditor can see what needs to be fixed or ticketed, depending on the role.  

Usage:  
`python3 compliant_s3.py`  

### Level 2, Wired: create buckets.json from a live account  
Take the first example and create our own buckets.json file from a live AWS environment.  

Assumptions: you have ran `aws configure` for the account you are going to query.  

Verify "whoami" the AWS CLI way. You do not need --profile if using the default profile:  
`aws sts get-caller-identity --profile {profile name}`  

Create getbuckets.sh  
`$ vi getbuckets.sh`  
`$ chmod +x getbuckets.sh`  
`$ ./getbuckets.sh`  

You should see the following:  
Saved s3 bucket report to buckets.json  

`$python3 compliant_s3.py`  

This produces the file **encryption_reprt.csv**  

When you open it with Excel, etc. you shoud now see something like the following...which is a more detailed view that reflects your s3 encryption statuses:  

| Bucket Name   | Encrypted | Algorithm | BucketKeyEnabled |  
| :--------: | :-------: | :-------: | :-------: |  
| myBucke56789  | Ture    | aws:kms |  TRUE |  
| myBucket1234 | True   | AES256 |  TRUE |  
| devBucket2288    | True    | AES256  |FALSE |  
| prodBucket1337 | True |  AES256 | FALSE  |  


**...COMPLETE...**  
From Unwired --> Wired  




